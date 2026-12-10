module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_8000020000000200 : Winning 30 0x29 0x8000020000000200 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 17 19 (.force 15 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x7df0fdf0fdf8fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 49 51 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))))),
    (0xe000e00060000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52))))))),
    (0x100000000, .force 15 10 (.force 37 26 (.force 21 53 (.force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 19 16 (.force 25 29 (.force 22 28 (.fork 7 11 52)))))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000022200000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000220200000000,
     True.intro⟩

public theorem win_29_8000020000000400 : Winning 30 0x29 0x8000020000000400 :=
  nodePacked 12 1 false
    [(0x7ffffdffffffe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000004000000600,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_8000004000000442),
     True.intro⟩

public theorem win_29_8000800000000800 : Winning 30 0x29 0x8000800000000800 :=
  nodePacked 48 1 false
    [(0x80000006, .force 15 10 (.force 37 26 (.force 21 53 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x7ff07ff07ff877d0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))),
    (0x4000600040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808000800000000,
     True.intro⟩

public theorem win_29_8001000000000200 : Winning 30 0x29 0x8001000000000200 :=
  nodePacked 12 1 false
    [(0x7bdeffffffff6006, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 7, 8, 10, 11, 15, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8001000000000042,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_8001000000000640),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001000000000280,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_912d_8001000000000e12))),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_8001000000000442),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_912d_8001000000000e12))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8021000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8401000000000040,
     True.intro⟩

public theorem win_29_8400000000000002 : Winning 30 0x29 0x8400000000000002 :=
  nodePacked 48 2 false
    [(0x6afcddddbbb97354, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x102000000000880, .force 33 18 (.force 15 10 (.force 32 16 (.force 37 26 (.force 42 47 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000220240460000, .force 16 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 26 37 (.force 21 31 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))),
    (0x2000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))))))]
    [10, 15, 26] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000400400000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008400000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000404000000002,
     True.intro⟩

public theorem win_29_8400000000000004 : Winning 30 0x29 0x8400000000000004 :=
  nodePacked 48 1 false
    [(0x6afeddddbbbb3312, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.force 21 53 (.fork 41 45 61)))))))))))),
    (0x4008880, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 53 (.fork 41 45 61))))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))))))),
    (0x200040000, .force 32 16 (.force 15 10 (.force 7 11 (.force 37 26 (.force 42 47 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))),
    (0x1100222040400000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000000010 : Winning 30 0x29 0x8400000000000010 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x7bf0fff0fff8ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000000040 : Winning 30 0x29 0x8400000000000040 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 42 47 (.force 21 53 (.fork 41 45 61)))))))))))),
    (0x7bf2fff0fff0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 7 11 (.force 37 26 (.force 42 47 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000000200 : Winning 30 0x29 0x8400000000000200 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x7bf2fff0fff0fdd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8400000000000400 : Winning 30 0x29 0x8400000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 53 (.fork 41 45 61))))))))))))),
    (0x7bf2fbf0fbf0fbd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 1 2 (.force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 41 60 (.force 25 57 (.force 27 24 (.force 51 39 (.fork 19 28 35))))))))))))),
    (0xc000e000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 53 (.force 22 52 (.fork 41 60 61)))))))))))]
    [1, 26, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000400400000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000404400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000440400000000,
     True.intro⟩

public theorem win_29_8400000000001000 : Winning 30 0x29 0x8400000000001000 :=
  nodePacked 48 1 false
    [(0xa000d000b0006, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x7bf4bff0dff0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 21 31 (.fork 41 56 61)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401400000000000,
     True.intro⟩

public theorem win_29_8400000000008000 : Winning 30 0x29 0x8400000000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7bf47ff07ff07fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x20006000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x8000900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008400000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088400000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808400000000000,
     True.intro⟩

public theorem win_29_8401000000000000 : Winning 30 0x29 0x8401000000000000 :=
  nodePacked 53 1 false
    [(0x2, .force 21 37 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 54 52 (.force 39 23 (.force 51 27 (.force 17 34 (.force 19 35 (.force 60 57 (.force 25 29 (.fork 22 28 41))))))))))))),
    (0x4004, .force 37 21 (.force 15 10 (.force 7 11 (.force 22 52 (.force 6 4 (.force 9 12 (.force 13 1 (.force 25 49 (.fork 41 57 60))))))))),
    (0x50, .force 21 37 (.force 1 2 (.force 9 13 (.force 41 61 (.force 60 22 (.force 25 57 (.force 40 20 (.force 42 43 (.force 8 59 (.force 56 24 (.fork 11 10 26))))))))))),
    (0x7bdeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0xd00, .force 21 37 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))),
    (0x3000, .force 21 37 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 54 52 (.force 39 23 (.force 51 27 (.force 60 57 (.force 41 22 (.fork 1 2 61)))))))))))]
    [9, 15] (by decide +kernel)
    ⟨moveForcesPacked 21 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600111_810040002001000),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600110_800044002000000,
     True.intro⟩

public theorem win_100a_6000001 : Winning 30 0x100a 0x6000001 :=
  nodePacked 15 2 false
    [(0xfffffffff0ff0d94, .force 9 6 (.fork 13 5 14))]
    [5, 6, 9, 13, 14, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000008020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000008200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000008040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000008010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000008100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_444000008000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44400008000,
     True.intro⟩

public theorem win_100a_6000004 : Winning 30 0x100a 0x6000004 :=
  nodePacked 15 0 false
    [(0xfffffffff0ff0991, .force 9 6 (.fork 13 5 14)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000000820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000000a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000000840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000000c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44000000810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_444000000800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44400000800,
     True.intro⟩

public theorem win_100a_6000010 : Winning 30 0x100a 0x6000010 :=
  nodePacked 41 0 false
    [(0x90000000001, .force 9 6 (.force 61 21 (.force 60 22 (.force 63 62 (.force 29 46 (.fork 13 5 45)))))),
    (0x4, .force 6 9 (.force 21 61 (.force 22 60 (.force 38 54 (.force 35 44 (.force 23 20 (.force 63 43 (.force 46 29 (.fork 42 0 34))))))))),
    (0x4ffff0ffa083efe0, .force 0 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x240000, .force 2 0 (.force 6 9 (.force 14 10 (.force 15 13 (.force 60 22 (.force 30 45 (.force 46 62 (.force 28 44 (.fork 29 31 63))))))))),
    (0x50480000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))))),
    (0x8000000000100000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 37 53 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))),
    (0x40000000000, .force 2 0 (.force 9 6 (.force 60 22 (.force 61 21 (.force 63 62 (.force 29 46 (.fork 13 5 45))))))),
    (0x1000000000000000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 61 (.force 37 53 (.force 45 33 (.force 63 42 (.force 43 23 (.force 46 29 (.force 47 44 (.fork 15 10 31))))))))))),
    (0x2000000000000000, .force 2 0 (.force 6 9 (.force 14 10 (.force 15 13 (.force 60 22 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000000800,
     True.intro⟩

public theorem win_100a_6000020 : Winning 30 0x100a 0x6000020 :=
  nodePacked 41 0 false
    [(0x911011000080191, .force 61 21 (.force 60 22 (.force 28 44 (.force 63 62 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))),
    (0x4, .force 6 9 (.force 21 61 (.force 22 60 (.force 38 54 (.force 4 55 (.force 23 20 (.force 63 43 (.fork 0 8 42)))))))),
    (0xa6eee8cfa0a26e40, .force 0 2 (.force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x142050058000, .force 6 9 (.force 21 61 (.force 22 60 (.force 38 54 (.force 4 55 (.force 23 20 (.force 63 43 (.fork 0 2 8)))))))),
    (0x5000000000100000, .force 0 2 (.force 9 6 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0x400000, .force 0 2 (.force 9 6 (.force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000000200,
     True.intro⟩

public theorem win_100a_6000040 : Winning 30 0x100a 0x6000040 :=
  nodePacked 41 0 false
    [(0x10000000001, .force 61 21 (.force 60 22 (.force 28 44 (.force 63 62 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))),
    (0xffff0fff00fefb0, .force 21 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))),
    (0x5000000000100000, .force 0 2 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xa000080000a00000, .force 0 2 (.force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))),
    (0x400000, .force 0 2 (.force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28)))))))),
    (0x40000000000, .force 2 0 (.force 60 22 (.force 28 44 (.force 61 21 (.force 63 62 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))))]
    [2, 24, 27] (by decide +kernel)
    ⟨moveForcesPacked 21 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004408081_11000002200c00)),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000000400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000000400,
     True.intro⟩

public theorem win_100a_6000100 : Winning 30 0x100a 0x6000100 :=
  nodePacked 42 0 false
    [(0xffff0fff08feef0, .force 0 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x90000500000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))))),
    (0x200000, .force 2 0 (.force 6 9 (.force 22 62 (.force 41 60 (.force 38 54 (.force 34 46 (.force 35 44 (.force 33 32 (.fork 18 48 50))))))))),
    (0x7000020000000000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0x8000000000000000, .force 2 0 (.force 9 6 (.force 13 5 (.force 15 14 (.force 7 11 (.force 22 62 (.force 41 60 (.force 61 21 (.force 40 43 (.force 37 52 (.fork 45 29 33)))))))))))]
    [0, 2, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_6000000011,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_6000000012,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_7000000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_e000000010,
     True.intro⟩

public theorem win_100a_6000200 : Winning 30 0x100a 0x6000200 :=
  nodePacked 41 0 false
    [(0x10000000001, .force 61 21 (.force 60 22 (.force 28 44 (.force 63 62 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))),
    (0xffff0fff08fedf0, .force 0 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x5000000000100000, .force 0 2 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xa000080000200000, .force 0 2 (.force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))),
    (0x400000, .force 0 2 (.force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28)))))))),
    (0x40000000000, .force 2 0 (.force 60 22 (.force 28 44 (.force 61 21 (.force 63 62 (.force 29 46 (.force 45 13 (.fork 30 15 31))))))))]
    [2, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_6000000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000000020,
     True.intro⟩

public theorem win_100a_6000400 : Winning 30 0x100a 0x6000400 :=
  nodePacked 41 0 false
    [(0x5, .force 6 9 (.force 21 61 (.force 22 60 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))))),
    (0xbfff0fff00febf0, .force 21 61 (.force 22 60 (.force 23 20 (.force 63 43 (.fork 0 2 42))))),
    (0x5000010000100000, .force 0 2 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xa000080000a00000, .force 60 22 (.force 28 44 (.force 0 2 (.force 4 8 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))),
    (0x400000, .force 0 2 (.force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28))))))))]
    [24, 27, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_6000400040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_40006000000040,
     True.intro⟩

public theorem win_100a_6002000 : Winning 30 0x100a 0x6002000 :=
  nodePacked 41 0 false
    [(0x40000000005, .force 6 9 (.force 21 61 (.force 22 60 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))))),
    (0xffdd1dfd00fcff0, .force 0 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x5000000000100000, .force 0 2 (.force 9 6 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))),
    (0xa000280020a00000, .force 0 2 (.force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))),
    (0x400000, .force 0 2 (.force 9 6 (.force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28)))))))))]
    [24, 27, 37, 49] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_e000002000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_7000002000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_6002002000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208003_2006000002000,
     True.intro⟩

public theorem win_100a_7000000 : Winning 30 0x100a 0x7000000 :=
  nodePacked 27 0 false
    [(0x3002000000101, .force 9 6 (.force 13 5 (.force 15 14 (.force 7 11 (.force 39 51 (.force 23 55 (.force 31 19 (.fork 63 43 47)))))))),
    (0x30, .force 6 9 (.force 2 0 (.force 14 10 (.force 15 13 (.force 11 7 (.force 43 59 (.force 23 63 (.force 51 39 (.fork 19 31 35))))))))),
    (0xfffcffdff0ff4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11))))),
    (0x400, .force 9 6 (.force 2 0 (.force 13 5 (.force 15 14 (.force 7 11 (.force 39 51 (.force 23 55 (.force 63 43 (.fork 31 19 47)))))))))]
    [2, 6, 9, 11, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_21808_22200080,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_21808_22200040,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_21808_22200200,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2b808_22204082)),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_21808_22200100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_21808_22200001,
     True.intro⟩

public theorem win_100a_e000000 : Winning 30 0x100a 0xe000000 :=
  nodePacked 24 0 false
    [(0x9000a000000aff0, .force 0 2 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))),
    (0xf6fff5fff0ff4000, .force 0 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [0, 2] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28081_22200008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28081_22200800,
     True.intro⟩

public theorem win_100a_20800000001 : Winning 30 0x100a 0x20800000001 :=
  nodePacked 15 2 false
    [(0xffffedb7ffff0d94, .force 13 14 (.fork 9 5 6))]
    [5, 6, 9, 13, 14, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_488020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_488200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_488040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_488010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_488100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_2488000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_10488000,
     True.intro⟩

public theorem win_100a_20800000004 : Winning 30 0x100a 0x20800000004 :=
  nodePacked 15 0 false
    [(0xffffedb7ffff0991, .force 13 14 (.fork 9 5 6)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_480820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_480a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_480840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_480c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_480810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_2480800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_10480800,
     True.intro⟩

public theorem win_100a_20800000010 : Winning 30 0x100a 0x20800000010 :=
  nodePacked 38 0 false
    [(0xb9bbb9b3b9bba9a0, .force 6 9 (.force 2 0 (.force 22 54 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x4000404004400, .force 0 2 (.force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46)))))))))),
    (0x4640440040440000, .force 2 0 (.force 25 51 (.force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 26 50 (.force 24 27 (.fork 48 36 37)))))))))]
    [0, 2, 6, 9, 25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_8400000a,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000022,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000402,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_40084000002,
     True.intro⟩

public theorem win_100a_20800000040 : Winning 30 0x100a 0x20800000040 :=
  nodePacked 38 0 false
    [(0x7777b9b7ddddaaa0, .force 25 51 (.force 0 2 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 63 42 46)))))),
    (0x80000000020000, .force 0 2 (.force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34)))))),
    (0x800000020000000, .force 0 2 (.force 4 8 (.force 21 55 (.force 42 63 (.force 51 25 (.fork 34 17 46)))))),
    (0x440000000000, .force 0 2 (.force 4 8 (.force 21 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.fork 26 27 31))))))))))]
    [0, 2, 4, 8, 10, 14, 21, 25, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000028,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_840000a0,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000022,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000024,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000060,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000030,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_20084000020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_40084000020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_8000000084000020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_1000000084000020,
     True.intro⟩

public theorem win_100a_20800000100 : Winning 30 0x100a 0x20800000100 :=
  nodePacked 38 0 false
    [(0x4640440440440c05, .force 9 6 (.force 13 5 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0xb9bbb9b3b9bba0b0, .force 6 9 (.force 2 0 (.force 22 54 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x4004000, .force 0 2 (.force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 4 52 (.fork 21 23 55))))))))))),
    (0x4000000000000, .force 9 6 (.force 13 5 (.force 15 14 (.force 25 51 (.force 37 49 (.force 48 26 (.fork 36 24 39)))))))]
    [6, 9, 25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_84000024,
     moveForcesPacked 25 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200400800b_10000002100a4)),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208c01_40084000024),
     True.intro⟩

public theorem win_100a_20800000800 : Winning 30 0x100a 0x20800000800 :=
  nodePacked 38 0 false
    [(0x8800440420200105, .force 9 6 (.force 13 5 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x8080008000010, .force 6 9 (.force 2 0 (.force 22 54 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x76f7b1b3d1dfe6e0, .force 25 51 (.force 0 2 (.force 8 4 (.force 42 59 (.force 63 21 (.fork 46 29 34)))))),
    (0x2000000, .force 0 2 (.force 4 8 (.force 9 6 (.force 5 13 (.force 21 55 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_4084004000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208801_4000084004000,
     True.intro⟩

public theorem win_100a_24800000000 : Winning 30 0x100a 0x24800000000 :=
  nodePacked 44 0 false
    [(0x101, .force 60 28 (.force 9 6 (.force 13 5 (.force 15 14 (.force 45 30 (.force 29 61 (.fork 46 47 63))))))),
    (0x10, .force 9 6 (.force 5 13 (.force 60 28 (.force 0 2 (.force 10 15 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 11 56))))))))),
    (0x4000000040ae60, .force 60 28 (.force 0 2 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xffbfedb7ffbf4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_18801_84200080,
     True.intro⟩

public theorem win_100a_60000000001 : Winning 30 0x100a 0x60000000001 :=
  nodePacked 15 2 false
    [(0x7ffff0ffffdf0d94, .force 13 14 (.fork 9 5 6))]
    [5, 6, 9, 13, 14, 21, 40, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_2004408000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44408000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4448000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000004408000,
     True.intro⟩

public theorem win_100a_60000000004 : Winning 30 0x100a 0x60000000004 :=
  nodePacked 15 0 false
    [(0xbffff0ffffbf0991, .force 13 14 (.fork 9 5 6)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13, 22, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_20004400800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44400800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4440800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_100000004400800,
     True.intro⟩

public theorem win_100a_60000000010 : Winning 30 0x100a 0x60000000010 :=
  nodePacked 15 0 false
    [(0xfffff0ffffff0d85, .force 13 14 (.fork 9 5 6)),
    (0x20, .force 14 13 (.force 2 0 (.fork 6 9 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x4000, .force 9 6 (.force 5 13 (.fork 0 2 10)))]
    [9, 13, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4402040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4402010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44402000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4442000,
     True.intro⟩

public theorem win_100a_60000000020 : Winning 30 0x100a 0x60000000020 :=
  nodePacked 48 0 false
    [(0x4000000100400001, .force 24 36 (.force 33 18 (.force 49 17 (.force 51 50 (.force 25 38 (.force 26 27 (.fork 37 13 15))))))),
    (0xbff4f0f0ffb8efd0, .force 33 18 (.force 17 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 18 33 (.force 6 9 (.force 2 0 (.force 14 10 (.force 15 13 (.force 50 34 (.fork 26 37 38))))))),
    (0xa000e00060000, .force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))]
    [2, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_8020000000008002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_8000000080008002,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_8000800000008002,
     True.intro⟩

public theorem win_100a_60000000040 : Winning 30 0x100a 0x60000000040 :=
  nodePacked 15 0 false
    [(0xfdfff0fffdff0990, .force 13 14 (.force 5 9 (.fork 0 2 10)))]
    [0, 2, 5, 9, 10, 13, 14, 25, 40, 43, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4408200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400240,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400600,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400210,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4400300,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4004400200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_44400200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4440200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_40000004400200,
     True.intro⟩

public theorem win_100a_60000000100 : Winning 30 0x100a 0x60000000100 :=
  nodePacked 25 0 false
    [(0xffd0709cfdd0cc05, .force 9 6 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.fork 51 38 50)))))),
    (0x248003002f0000, .force 9 6 (.force 13 5 (.force 15 14 (.force 37 49 (.force 48 26 (.force 38 51 (.fork 36 24 39))))))),
    (0x3002000000000, .force 9 6 (.force 13 5 (.force 15 14 (.force 7 11 (.force 51 38 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))),
    (0x4000000000, .force 9 6 (.force 13 5 (.force 2 0 (.force 15 14 (.force 7 11 (.force 37 49 (.force 26 48 (.force 22 52 (.force 28 19 (.force 30 18 (.fork 60 44 45))))))))))),
    (0x8000000000000, .force 9 6 (.force 13 5 (.force 2 0 (.force 15 14 (.force 7 11 (.force 37 49 (.force 22 52 (.force 28 19 (.force 60 44 (.force 30 45 (.fork 26 18 48)))))))))))]
    [4, 5, 6, 7, 9, 13, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000006,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000042,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000402,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000004002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000022,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000012,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22200000002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_222000000002,
     True.intro⟩

public theorem win_100a_60000000200 : Winning 30 0x100a 0x60000000200 :=
  nodePacked 25 0 false
    [(0x20702020000060e0, .force 0 2 (.force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))))),
    (0x8000, .force 0 2 (.force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.fork 26 27 31)))))))))),
    (0x1705d09ddd9d0000, .force 0 2 (.force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 7 6 (.fork 15 10 11))))))))))]
    [0, 2, 4, 8, 10, 11, 17, 21, 22, 29, 33, 38, 40, 43, 49, 51, 55, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000028,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000024,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000022,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000000220,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000002020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000800020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000400020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22004000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000100020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_2a000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_62000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22200000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_222000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_80022000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_8000022000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_4000022000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_2000022000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_100022000000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000022000000020,
     True.intro⟩

public theorem win_100a_60000000400 : Winning 30 0x100a 0x60000000400 :=
  nodePacked 26 0 false
    [(0x7ff0f01ef0de0900, .force 2 0 (.force 9 6 (.force 13 5 (.force 15 14 (.force 37 48 (.force 25 49 (.force 27 24 (.fork 51 38 39)))))))),
    (0x100010000, .force 9 6 (.force 13 5 (.force 14 15 (.force 0 2 (.force 4 8 (.force 38 50 (.force 21 55 (.force 25 51 (.force 17 29 (.fork 49 33 37)))))))))),
    (0x800000a009200000, .force 9 6 (.force 13 5 (.force 14 15 (.force 0 2 (.force 38 50 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x4000000000, .force 2 0 (.force 9 6 (.force 13 5 (.force 15 14 (.force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.force 60 45 (.force 25 49 (.fork 28 19 44))))))))))),
    (0x1000000000000, .force 9 6 (.force 13 5 (.force 14 15 (.force 0 2 (.force 4 8 (.force 38 50 (.force 21 55 (.force 25 51 (.force 49 37 (.fork 17 29 33)))))))))),
    (0x2000000000000, .force 9 6 (.force 13 5 (.force 14 15 (.force 0 2 (.force 4 8 (.force 38 50 (.force 21 55 (.force 16 31 (.force 25 51 (.force 48 32 (.fork 24 27 36))))))))))),
    (0xc000000000000, .force 2 0 (.force 9 6 (.force 13 5 (.force 15 14 (.force 7 11 (.force 37 48 (.force 22 52 (.force 30 18 (.force 60 45 (.force 28 44 (.fork 25 19 49)))))))))))]
    [0, 2, 4, 5, 6, 7, 9, 13, 14, 15, 25, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000008020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_220000000a0,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000004020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000420,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000060,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000024,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000220,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000120,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22000000030,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209808_220000000a1),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201a08_22002000060),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_222000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201808_22200000020,
     True.intro⟩

public theorem win_100a_60000000800 : Winning 30 0x100a 0x60000000800 :=
  nodePacked 25 0 false
    [(0xfed0709cf9d0c505, .force 9 6 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.fork 51 38 50)))))),
    (0x20000020e0, .force 0 2 (.force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))))),
    (0x50000000d0000, .force 0 2 (.force 9 6 (.force 13 5 (.force 49 37 (.force 51 38 (.fork 17 33 34)))))),
    (0x20800300220000, .force 9 6 (.force 13 5 (.force 15 14 (.force 37 49 (.force 26 48 (.force 51 38 (.fork 27 24 39))))))),
    (0x8004000000000, .force 0 2 (.force 4 8 (.force 9 6 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))))),
    (0x2000000000000, .force 38 51 (.force 0 2 (.force 9 6 (.force 5 13 (.force 4 8 (.force 21 55 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 15 10 26))))))))))]
    [4, 9, 26, 40, 43, 56] (by decide +kernel)
    ⟨moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2004008003_1000000600810),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22000002020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22002002000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_22200002000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_222000002000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_2022000002000,
     True.intro⟩

public theorem win_100a_60000002000 : Winning 30 0x100a 0x60000002000 :=
  nodePacked 48 0 false
    [(0x1, .force 33 18 (.force 49 17 (.force 36 24 (.force 51 50 (.force 19 35 (.force 38 25 (.force 39 37 (.force 27 15 (.force 23 31 (.force 55 7 (.fork 63 43 59))))))))))),
    (0xbff4f0d0fdb8cff0, .force 33 18 (.force 17 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))),
    (0x4000000000410000, .force 18 33 (.force 6 9 (.force 2 0 (.force 14 10 (.force 50 34 (.force 51 49 (.fork 38 25 26))))))),
    (0xa002e02060000, .force 9 6 (.force 24 36 (.force 0 2 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))))]
    [2, 32, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_8020000000008040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_8000000000808200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_8000000080008040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_8000800000008040,
     True.intro⟩

public theorem win_100a_60000008000 : Winning 30 0x100a 0x60000008000 :=
  nodePacked 48 0 false
    [(0x100000001, .force 33 18 (.force 9 6 (.force 49 17 (.force 51 50 (.force 25 38 (.fork 13 5 37)))))),
    (0x4000000c00400004, .force 9 6 (.force 13 5 (.force 33 18 (.force 49 17 (.force 25 37 (.fork 51 38 50)))))),
    (0xbff0f0f0ffb86ff0, .force 33 18 (.force 17 49 (.force 0 2 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 18 33 (.force 2 0 (.force 50 34 (.force 51 49 (.force 38 25 (.force 14 26 (.fork 6 9 10))))))),
    (0xe000200060000, .force 9 6 (.force 24 36 (.force 0 2 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_8000004080008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_8000804000008000,
     True.intro⟩

public theorem win_100a_60000400000 : Winning 30 0x100a 0x60000400000 :=
  nodePacked 15 0 false
    [(0xbffff0ffffbf0d91, .force 13 14 (.fork 9 5 6)),
    (0x4000000000000020, .force 2 0 (.force 14 13 (.fork 6 9 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x6000, .force 7 11 (.force 6 9 (.force 5 4 (.fork 0 2 10))))]
    [2, 9, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_20004400800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_20004400040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_20044400000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_20004440000,
     True.intro⟩

public theorem win_100a_70000000000 : Winning 30 0x100a 0x70000000000 :=
  nodePacked 43 0 false
    [(0x4000000000400101, .force 63 23 (.force 9 6 (.force 13 5 (.force 15 14 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))),
    (0x30, .force 6 9 (.force 63 23 (.force 46 29 (.force 2 0 (.force 14 10 (.force 15 13 (.force 47 31 (.force 30 62 (.fork 45 44 60))))))))),
    (0xbffff0ffffbf4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11))))),
    (0xc00, .force 9 6 (.force 13 5 (.force 15 14 (.force 2 0 (.force 63 23 (.force 31 47 (.force 29 46 (.force 45 61 (.fork 30 28 60))))))))),
    (0x2000, .force 6 9 (.force 0 2 (.force 4 8 (.force 7 5 (.force 23 63 (.force 39 55 (.force 35 47 (.force 51 19 (.fork 15 11 27)))))))))]
    [2, 6, 9, 15] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_28011_22200100,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_28011_22200400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_28011_22200020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_28011_22200008,
     True.intro⟩

public theorem win_100a_a0000000001 : Winning 30 0x100a 0xa0000000001 :=
  nodePacked 15 2 false
    [(0xfffff0ffffff0d94, .force 13 14 (.fork 9 5 6))]
    [5, 6, 9, 13, 14, 40, 42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_448020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_448200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_448040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_448010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_448100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_40448000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4448000,
     True.intro⟩

public theorem win_100a_a0000000004 : Winning 30 0x100a 0xa0000000004 :=
  nodePacked 15 0 false
    [(0xfffff0ffffff0991, .force 13 14 (.fork 9 5 6)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13, 40, 42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_440820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_440a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_440840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_440c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_440810,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_40440800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4440800,
     True.intro⟩

public theorem win_100a_a0000000010 : Winning 30 0x100a 0xa0000000010 :=
  nodePacked 15 0 false
    [(0xfffff0ffffff0d85, .force 13 14 (.fork 9 5 6)),
    (0x20, .force 14 13 (.force 2 0 (.fork 6 9 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x4000, .force 9 6 (.force 5 13 (.fork 0 2 10)))]
    [9, 13, 40, 42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_442040,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_900b_302804),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_40442000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_4442000,
     True.intro⟩

public theorem win_100a_a0000000040 : Winning 30 0x100a 0xa0000000040 :=
  nodePacked 48 0 false
    [(0x100004401, .force 33 18 (.force 49 17 (.force 24 36 (.force 51 50 (.force 25 38 (.force 26 27 (.fork 37 13 15))))))),
    (0xfff4f0f0fff8abb0, .force 33 18 (.force 17 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 33 18 (.force 17 49 (.force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 40 60 (.force 34 51 (.fork 32 35 44))))))))),
    (0xa000e00060000, .force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 32 16 (.fork 40 44 60))))))]
    [2, 40, 42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_22800000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_2800080008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_8002800000008000,
     True.intro⟩

public theorem win_100a_a0000000100 : Winning 30 0x100a 0xa0000000100 :=
  nodePacked 42 0 false
    [(0xb9bbb1bbb9bba0b0, .force 2 0 (.force 6 9 (.force 22 62 (.force 38 54 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x4644000044404e40, .force 0 2 (.force 63 21 (.force 46 29 (.force 34 38 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))))),
    (0x404402040000, .force 0 2 (.force 9 6 (.force 5 13 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))]
    [0, 2] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_c00011,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_c00012,
     True.intro⟩

public theorem win_100a_a0000000200 : Winning 30 0x100a 0xa0000000200 :=
  nodePacked 25 0 false
    [(0x8800000028200910, .force 0 2 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x77f7b0bbd5dfe4e0, .force 0 2 (.force 8 4 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34)))))),
    (0x400000000, .force 0 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38))))))))),
    (0x404000000000, .force 0 2 (.force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))))]
    [0, 2, 40, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_202000000028,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_202000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_202200000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_222000000020,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_8000202000000820),
     True.intro⟩

public theorem win_100a_b0000000000 : Winning 30 0x100a 0xb0000000000 :=
  nodePacked 42 0 false
    [(0x910, .force 2 0 (.force 6 9 (.force 22 62 (.force 38 54 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0xe660, .force 0 2 (.force 21 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0xfffff0ffffff0080, .force 0 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [0, 2] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_d00001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20100c_d00002,
     True.intro⟩

public theorem win_100a_e0000000000 : Winning 30 0x100a 0xe0000000000 :=
  nodePacked 40 0 false
    [(0x10, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.force 60 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 11 56))))))))),
    (0xae60, .force 0 2 (.force 20 60 (.force 4 8 (.force 36 52 (.force 48 24 (.fork 32 16 44)))))),
    (0xbffff0ffffbf4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11)))))]
    [0, 2, 8, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21108_22200001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21108_22200010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21108_22200002,
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21109_4022200010),
     moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21109_80000022200010),
     True.intro⟩

public theorem win_100a_120800000000 : Winning 30 0x100a 0x120800000000 :=
  nodePacked 38 0 false
    [(0x105, .force 9 6 (.force 13 5 (.force 25 51 (.force 37 49 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x10, .force 6 9 (.force 22 54 (.force 2 0 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0xae60, .force 25 51 (.force 0 2 (.force 8 4 (.force 42 59 (.force 63 21 (.fork 46 29 34)))))),
    (0xffffedb7ffff4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a_8020000000001 : Winning 30 0x100a 0x8020000000001 :=
  nodePacked 15 2 false
    [(0xfff7fdfbfffd0d94, .force 13 14 (.fork 9 5 6))]
    [5, 6, 9, 13, 14, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8008000408000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000008408000,
     True.intro⟩

public theorem win_100a_8020000000004 : Winning 30 0x100a 0x8020000000004 :=
  nodePacked 15 0 false
    [(0xfff7fdffffff0991, .force 13 14 (.fork 9 5 6)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400820,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1189_8000000400a10),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400810,
     True.intro⟩

public theorem win_100a_8020000000010 : Winning 30 0x100a 0x8020000000010 :=
  nodePacked 15 0 false
    [(0xfff7fdffffff0d85, .force 13 14 (.fork 9 5 6)),
    (0x20, .force 14 13 (.force 6 9 (.fork 2 0 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x4000, .force 9 6 (.force 5 13 (.fork 0 2 10)))]
    [9, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000402040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000402010,
     True.intro⟩

public theorem win_100a_8020000000020 : Winning 30 0x100a 0x8020000000020 :=
  nodePacked 15 0 false
    [(0xfdf7fdfffdff0990, .force 14 13 (.force 6 9 (.fork 2 0 10))),
    (0x200000002000000, .force 14 13 (.force 2 0 (.fork 6 9 10)))]
    [0, 2, 6, 9, 10, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400060,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400420,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400030,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400120,
     True.intro⟩

public theorem win_100a_8020000000040 : Winning 30 0x100a 0x8020000000040 :=
  nodePacked 15 0 false
    [(0xfdf7fdfffdff0990, .force 13 14 (.force 5 9 (.fork 0 2 10)))]
    [0, 2, 5, 9, 10, 13, 14, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000408200,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1189_8000000400a10),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400220,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400240,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400600,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400210,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8000000400300,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_8004000400200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_48000000400200,
     True.intro⟩

public theorem win_100a_8020000000400 : Winning 30 0x100a 0x8020000000400 :=
  nodePacked 48 0 false
    [(0xeef6eceeeeeeaaa0, .force 24 36 (.force 0 2 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))),
    (0x1100111111100100, .force 9 6 (.force 13 5 (.force 33 18 (.force 49 17 (.force 37 25 (.fork 15 14 26)))))),
    (0x4000, .force 24 36 (.force 0 2 (.force 6 9 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))),
    (0x10000, .force 9 6 (.force 13 5 (.force 33 18 (.force 15 14 (.force 2 0 (.force 37 26 (.fork 49 17 25)))))))]
    [0, 2, 4, 6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_80020000208000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_a0020000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_80020000108000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_90020000008000,
     True.intro⟩

public theorem win_100a_8020000000800 : Winning 30 0x100a 0x8020000000800 :=
  nodePacked 13 0 false
    [(0xfef7fdfffbffc595, .fork 9 5 6),
    (0x20, .force 6 9 (.force 2 0 (.fork 14 10 15))),
    (0x40, .force 15 14 (.force 5 9 (.fork 0 2 10)))]
    [9, 26, 56] (by decide +kernel)
    ⟨moveForcesPacked 0 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_109d_1000004000004142)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1098_8040000400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1098_1004004000004000,
     True.intro⟩

public theorem win_100a_4000060000000000 : Winning 30 0x100a 0x4000060000000000 :=
  nodePacked 15 0 false
    [(0xbffff0ffffbf0d91, .force 9 6 (.fork 13 5 14)),
    (0x400020, .force 2 0 (.force 14 13 (.fork 6 9 10))),
    (0x40, .force 13 14 (.force 5 9 (.fork 0 2 10))),
    (0x6000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 0 2 5))))]
    [2, 9, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_100000004400800,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_100000004400040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_100000044400000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_100000004440000,
     True.intro⟩

public theorem win_100a_8000020000000001 : Winning 30 0x100a 0x8000020000000001 :=
  nodePacked 15 2 false
    [(0x7ffff9ffffdf0d94, .force 13 14 (.fork 9 5 6))]
    [5, 6, 9, 13, 14, 21, 42] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000408020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000408200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000408040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000408010,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000408100,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1002000408000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000004408000,
     True.intro⟩

public theorem win_100a_8000020000000004 : Winning 30 0x100a 0x8000020000000004 :=
  nodePacked 15 0 false
    [(0x7ffffdffffff0991, .force 13 14 (.fork 9 5 6)),
    (0x4000, .force 11 7 (.force 9 6 (.force 10 8 (.fork 5 0 13))))]
    [5, 6, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000400820,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000400a00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000400840,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000400c00,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1089_1000000400810,
     True.intro⟩

public theorem win_100a_8000020000000010 : Winning 30 0x100a 0x8000020000000010 :=
  nodePacked 48 0 false
    [(0x100000001, .force 9 6 (.force 33 18 (.force 49 17 (.force 51 50 (.force 25 38 (.fork 13 5 37)))))),
    (0x7ff0fdf0fff8efe0, .force 33 18 (.force 17 49 (.force 0 2 (.force 32 16 (.fork 34 35 51))))),
    (0x8000000030000, .force 6 9 (.force 2 0 (.force 14 10 (.force 15 13 (.force 26 37 (.force 50 38 (.fork 18 33 34))))))),
    (0x6000e00040000, .force 9 6 (.force 5 13 (.force 24 36 (.force 0 2 (.force 10 15 (.force 8 11 (.force 16 32 (.force 20 28 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_20040000028000,
     True.intro⟩

end TicTacToe.Qubic
