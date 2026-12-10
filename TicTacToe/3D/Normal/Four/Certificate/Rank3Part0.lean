module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_b_1000000000000084 : Winning 30 0xb 0x1000000000000084 :=
  nodePacked 48 4 false
    [(0xeff0fff0fff8ff70, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))]
    [16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000080804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000082004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1000000000088004,
     True.intro⟩

public theorem win_b_1000000000002004 : Winning 30 0xb 0x1000000000002004 :=
  nodePacked 51 4 false
    [(0xeff4fff0fff0dff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x100000000, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000804,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000204,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000404,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000104,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000024,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000044,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000000014,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_100b_8002000000008004,
     moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_101b_8002000000002104),
     True.intro⟩

public theorem win_b_1000000002000004 : Winning 30 0xb 0x1000000002000004 :=
  nodePacked 15 4 false
    [(0xeffffffffdff4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 8, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000104,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_101b_8000002000000184),
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_101b_8000002000000124),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000002000008004,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_101b_8000002000000184),
     True.intro⟩

public theorem win_b_1000000020000004 : Winning 30 0xb 0x1000000020000004 :=
  nodePacked 48 4 false
    [(0xeff0fff0dff8fff0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))]
    [16, 17, 18, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000000804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100b_1020000000008004,
     True.intro⟩

public theorem win_b_1000200000000004 : Winning 30 0xb 0x1000200000000004 :=
  nodePacked 15 4 false
    [(0x100, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))),
    (0xefffdfffffff4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [4, 5, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000204,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000104,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_100b_8000000020008004,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_101b_8000000000800184),
     True.intro⟩

public theorem win_19_1000000000200002 : Winning 30 0x19 0x1000000000200002 :=
  nodePacked 15 2 false
    [(0xcffffdffffdf7304, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 8 12 (.fork 10 5 9))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_900b_1020000000a04),
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_902d_1000000404482)),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000040000400004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_c000000000400004,
     True.intro⟩

public theorem win_19_1000000000200004 : Winning 30 0x19 0x1000000000200004 :=
  nodePacked 15 1 false
    [(0xefffffffffdf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 10 5 (.fork 8 9 12))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_900b_1020000000284),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400012,
     True.intro⟩

public theorem win_19_1000000000200020 : Winning 30 0x19 0x1000000000200020 :=
  nodePacked 51 1 false
    [(0x6000000000006, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xefd0ffd1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x90000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 32 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 37 45 (.force 42 47 (.force 22 62 (.force 52 7 (.force 36 20 (.fork 40 43 44))))))))))))))),
    (0x600060000, .force 2 1 (.force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.force 41 57 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 11 27 (.force 7 15 (.force 37 52 (.force 32 47 (.force 48 16 (.fork 49 13 50))))))))))))))))),
    (0x1000000000000, .force 2 1 (.force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 42 62 (.force 10 58 (.fork 6 9 14)))))))))))]
    [35, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000000000220800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000000020220000,
     True.intro⟩

public theorem win_19_1000000000200040 : Winning 30 0x19 0x1000000000200040 :=
  nodePacked 15 1 false
    [(0xefffefffefdf6006, .force 11 7 (.force 8 12 (.fork 10 5 9))),
    (0x100010000000, .force 11 7 (.force 10 5 (.fork 8 9 12)))]
    [5, 7, 8, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400060,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400030,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400220,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400120,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408020,
     True.intro⟩

public theorem win_19_1000000000200080 : Winning 30 0x19 0x1000000000200080 :=
  nodePacked 51 1 false
    [(0x4000000000006, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xeff0fff1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x3000a000d0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46))))))),
    (0x20000, .force 1 2 (.force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 13 5 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26))))))))))),
    (0x400000000, .force 12 8 (.force 1 2 (.force 25 38 (.force 9 6 (.force 13 5 (.force 57 41 (.force 49 37 (.force 53 61 (.force 33 17 (.fork 48 18 50))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1000000000200100 : Winning 30 0x19 0x1000000000200100 :=
  nodePacked 15 1 false
    [(0xefffffffffdf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400a00,
     True.intro⟩

public theorem win_19_1000000000200200 : Winning 30 0x19 0x1000000000200200 :=
  nodePacked 15 1 false
    [(0xefffffffffdf7006, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 8, 10, 11] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_8000000000400442),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400420,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400410,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400600,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000400500,
     True.intro⟩

public theorem win_19_1000000000200400 : Winning 30 0x19 0x1000000000200400 :=
  nodePacked 51 1 false
    [(0x6000000004046, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xeff0fff1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x1000000090000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x600060000, .force 2 1 (.force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.force 41 57 (.force 42 62 (.force 43 40 (.force 63 23 (.force 59 55 (.force 11 27 (.force 7 15 (.force 37 52 (.force 32 47 (.force 48 16 (.fork 49 13 50)))))))))))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000000400200800,
     True.intro⟩

public theorem win_19_1000000000201000 : Winning 30 0x19 0x1000000000201000 :=
  nodePacked 15 1 false
    [(0xefffefffefdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 28, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000080408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000800000408000,
     True.intro⟩

public theorem win_19_1000000000204000 : Winning 30 0x19 0x1000000000204000 :=
  nodePacked 51 1 false
    [(0x446, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xeff0fff1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x1000000090000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x20000, .force 1 2 (.force 19 35 (.force 12 8 (.force 6 9 (.force 7 5 (.force 25 38 (.force 22 28 (.force 37 52 (.force 49 13 (.force 48 50 (.force 26 15 (.fork 18 30 33)))))))))))),
    (0x6000e00040000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 15 11 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000004 : Winning 30 0x23 0x2000010000000004 :=
  nodePacked 17 3 false
    [(0xd000fc40f9f01098, .force 13 9 (.force 15 10 (.force 49 33 (.force 37 25 (.force 51 34 (.fork 48 26 50)))))),
    (0xff1009004090000, .force 49 33 (.force 51 34 (.force 13 9 (.force 25 37 (.force 15 10 (.fork 12 38 14)))))),
    (0x20002042b00, .force 15 10 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))),
    (0x2002b00000040, .force 51 34 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 25 38 (.force 42 59 (.fork 21 29 63)))))))),
    (0xc400, .force 49 33 (.force 51 34 (.force 13 9 (.force 25 37 (.force 12 38 (.force 8 4 (.force 21 29 (.fork 42 59 63)))))))),
    (0xc000400000000, .force 13 9 (.force 15 10 (.force 49 33 (.force 37 25 (.force 48 26 (.force 32 16 (.force 21 53 (.fork 42 47 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000008 : Winning 30 0x23 0x2000010000000008 :=
  nodePacked 37 2 false
    [(0x5bde7ade7bde7bd4, .force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 21 53 63))))),
    (0x8400, .force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 47 (.fork 21 53 63)))))))),
    (0x8420840080210000, .force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))),
    (0x1000104000000, .force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 59 (.fork 21 53 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000010 : Winning 30 0x23 0x2000010000000010 :=
  nodePacked 48 2 false
    [(0x5fde7ade7bde7bcc, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8020842084208400, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 13 9 (.force 3 2 (.force 15 10 (.force 37 26 (.force 49 25 (.fork 33 17 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000040 : Winning 30 0x23 0x2000010000000040 :=
  nodePacked 21 2 false
    [(0x9dc7ade7bde7b9c, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4008400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0xd400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x223002100000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 2 3 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000200 : Winning 30 0x23 0x2000010000000200 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xdff4fef0fff0fdd0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000400 : Winning 30 0x23 0x2000010000000400 :=
  nodePacked 21 2 false
    [(0x4, .force 13 9 (.force 42 63 (.force 37 53 (.force 49 25 (.force 17 33 (.force 32 47 (.force 48 16 (.fork 51 34 50)))))))),
    (0xd028c020d0d0d8, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x5f0fd23fdf0f0900, .force 3 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x2200, .force 3 2 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x8000040000000000, .force 2 3 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))),
    (0x20000000000000, .force 9 13 (.force 3 2 (.force 63 42 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000000800 : Winning 30 0x23 0x2000010000000800 :=
  nodePacked 21 2 false
    [(0x9dc7ade7bde73dc, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 9 13 (.force 37 53 (.force 3 2 (.force 6 12 (.force 7 4 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))))),
    (0x223002004018000, .force 3 2 (.force 63 42 (.force 9 13 (.force 12 6 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0xd400840180000000, .force 37 53 (.force 3 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000001000 : Winning 30 0x23 0x2000010000001000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xdff4fef0fff0efd0, .force 3 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 13 9 (.force 15 10 (.force 37 26 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23_2000010000002000 : Winning 30 0x23 0x2000010000002000 :=
  nodePacked 21 2 false
    [(0x59dc5adedbde5bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400, .force 37 53 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x8000, .force 3 2 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x8401840104010000, .force 37 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x222002000000000, .force 3 2 (.force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_80000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_80000e00,
     True.intro⟩

public theorem win_23_2000010000008000 : Winning 30 0x23 0x2000010000008000 :=
  nodePacked 51 2 false
    [(0x8000c, .force 13 9 (.force 17 34 (.force 49 33 (.force 25 37 (.force 21 29 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0xdff4fef0fff07fd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x800000000, .force 3 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_30002 : Winning 30 0x29 0x30002 :=
  nodePacked 21 2 false
    [(0xcf04, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8000c0000000d0, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))),
    (0x737df03df3503000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8c000f000c800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [18, 19, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_200030002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2000000030002,
     True.intro⟩

public theorem win_29_30004 : Winning 30 0x29 0x30004 :=
  nodePacked 21 1 false
    [(0xef0ffcdfff003012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000004340, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x80, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.fork 48 18 26)))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xf0032000100000, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0004,
     True.intro⟩

public theorem win_29_30010 : Winning 30 0x29 0x30010 :=
  nodePacked 21 1 false
    [(0xa0000c0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4ffff1ffff00ffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xd00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.fork 41 56 61))))))),
    (0x1000020000000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 7 11 (.force 22 52 (.fork 23 20 43))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0010,
     True.intro⟩

public theorem win_29_30040 : Winning 30 0x29 0x30040 :=
  nodePacked 21 1 false
    [(0xc002040200000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffdf8fdff00ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000030000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 42 63 (.fork 22 52 62)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0040,
     True.intro⟩

public theorem win_29_30200 : Winning 30 0x29 0x30200 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4ffff1ffff00fdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x90000c0000d00000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0200,
     True.intro⟩

public theorem win_29_30400 : Winning 30 0x29 0x30400 :=
  nodePacked 21 1 false
    [(0x1000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffdf8fdff00fbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc002050200100000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0xc00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0400,
     True.intro⟩

public theorem win_29_31000 : Winning 30 0x29 0x31000 :=
  nodePacked 21 1 false
    [(0xf0000e0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0xffff1ffff00efd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.fork 41 56 61)))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_71000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b1000,
     True.intro⟩

public theorem win_29_38000 : Winning 30 0x29 0x38000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xffff1ffff007fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x20000000000, .force 37 53 (.force 42 63 (.force 47 32 (.force 2 1 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_78000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b8000,
     True.intro⟩

public theorem win_29_50002 : Winning 30 0x29 0x50002 :=
  nodePacked 21 2 false
    [(0xef0ffcdfff007054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x400080, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0xc0000000800300, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1030032000100000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0002,
     True.intro⟩

public theorem win_29_50004 : Winning 30 0x29 0x50004 :=
  nodePacked 21 1 false
    [(0xef0bfcdbff003012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xccc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x10f0032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc00000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))))))]
    [17, 19, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_400050004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000000050004,
     True.intro⟩

public theorem win_29_50010 : Winning 30 0x29 0x50010 :=
  nodePacked 51 1 false
    [(0x7777f77777727346, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x8800088888808880, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 21 61 (.fork 17 29 34))))))),
    (0x80000000080000, .force 17 34 (.force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400010050,
     True.intro⟩

public theorem win_29_50040 : Winning 30 0x29 0x50040 :=
  nodePacked 21 1 false
    [(0xc000040000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2ffff8ffff00ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x1000030000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63)))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0040,
     True.intro⟩

public theorem win_29_50200 : Winning 30 0x29 0x50200 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xffff8ffff00fdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0200,
     True.intro⟩

public theorem win_29_50400 : Winning 30 0x29 0x50400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2ffff8ffff00fbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d0400,
     True.intro⟩

public theorem win_29_51000 : Winning 30 0x29 0x51000 :=
  nodePacked 21 1 false
    [(0x5000430020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x2fffb8ffdf00efd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_71000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d1000,
     True.intro⟩

public theorem win_29_58000 : Winning 30 0x29 0x58000 :=
  nodePacked 21 1 false
    [(0x2006200422002206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdfd9dddbddd05dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20022000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_78000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d8000,
     True.intro⟩

public theorem win_29_70000 : Winning 30 0x29 0x70000 :=
  nodePacked 19 1 false
    [(0x3356, .force 51 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x8880, .force 1 2 (.force 9 13 (.force 12 6 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0xfffffffffff04000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_10049_e0200,
     True.intro⟩

public theorem win_29_b0000 : Winning 30 0x29 0xb0000 :=
  nodePacked 18 1 false
    [(0x3354, .force 48 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfffffffffff04080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 48 33 (.force 37 26 (.force 22 52 (.force 21 53 (.fork 41 60 61)))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 48 33 (.force 37 26 (.force 22 52 (.force 21 53 (.fork 41 60 61))))))))))]
    [1, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20049_b2,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20049_d1000,
     True.intro⟩

public theorem win_29_d0000 : Winning 30 0x29 0xd0000 :=
  nodePacked 17 1 false
    [(0xd5d0, .force 1 2 (.force 13 9 (.force 49 33 (.force 25 37 (.force 21 29 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))))),
    (0x200, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 51 34 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))),
    (0xfffffffffff02800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20029_d2,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20029_d4,
     True.intro⟩

public theorem win_29_200012 : Winning 30 0x29 0x200012 :=
  nodePacked 41 2 false
    [(0xee7edd9dbb0f7344, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0x1000200000100000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49)))))))))),
    (0x100000040800000, .force 15 10 (.force 7 11 (.force 22 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))))]
    [7, 10, 11, 15, 22, 26, 33, 37, 38, 48, 55] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000902,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000842,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000812,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_24000000802,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_201049_4000104210),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20002000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20004000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_100020000000802,
     True.intro⟩

public theorem win_29_200014 : Winning 30 0x29 0x200014 :=
  nodePacked 51 1 false
    [(0x7f77773777573302, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0x800000000040, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0x8000000000000080, .force 34 17 (.force 35 19 (.force 32 33 (.force 15 10 (.force 39 27 (.force 47 43 (.force 37 42 (.fork 48 16 26)))))))),
    (0x4000, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [10, 11, 15, 19, 23, 27, 31, 35, 38, 39, 43, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_800210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000000210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_210084,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_a10004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8000210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80000000210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_210804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_8210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80000210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80210004,
     True.intro⟩

public theorem win_29_200050 : Winning 30 0x29 0x200050 :=
  nodePacked 51 1 false
    [(0x3000704070002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xff74ffb07bd0ff80, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.force 14 12 (.fork 48 26 50)))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4250000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_80250000,
     True.intro⟩

public theorem win_29_200090 : Winning 30 0x29 0x200090 :=
  nodePacked 38 1 false
    [(0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 26 50 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0xedb7edb7ed9f8900, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x1208100812003200, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))),
    (0x40020000404000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))]
    [1, 2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000002802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000002082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000002042,
     True.intro⟩

public theorem win_29_200102 : Winning 30 0x29 0x200102 :=
  nodePacked 41 2 false
    [(0xeefedcddba0f7254, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0x1000200040900000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 50 14 (.fork 51 19 49)))))))))),
    (0x10001000000, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 37 33 (.fork 26 48 56))))))]
    [7, 10, 11, 15, 22, 26, 33, 37, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000182,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200000000c2,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000092,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_24000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000020082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20002000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_80020000000082,
     True.intro⟩

public theorem win_29_200104 : Winning 30 0x29 0x200104 :=
  nodePacked 6 1 false
    [(0xffffffffffdf7002, .force 15 10 (.fork 7 4 11)),
    (0x200, .force 7 4 (.fork 15 10 11))]
    [4, 7, 10, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200114,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200184,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200504,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200904,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_208104,
     True.intro⟩

public theorem win_29_200110 : Winning 30 0x29 0x200110 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xff72ffb0ffd0fec0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 25 57 (.force 24 27 (.fork 12 6 36)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_104210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_180210000,
     True.intro⟩

public theorem win_29_200140 : Winning 30 0x29 0x200140 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2fff0ffd0fe90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 40 43 (.force 36 44 (.force 12 24 (.force 14 13 (.force 38 50 (.force 34 46 (.fork 51 17 25)))))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_100240004,
     True.intro⟩

public theorem win_29_200180 : Winning 30 0x29 0x200180 :=
  nodePacked 18 1 false
    [(0x2, .force 15 10 (.force 48 33 (.force 16 32 (.force 17 19 (.force 26 37 (.force 22 30 (.force 34 51 (.force 2 50 (.force 42 62 (.force 41 60 (.force 43 40 (.force 46 38 (.force 63 23 (.force 12 29 (.force 9 6 (.force 14 13 (.force 58 53 (.force 56 11 (.fork 57 25 59))))))))))))))))))),
    (0x4, .force 15 10 (.force 48 33 (.force 16 32 (.force 19 17 (.force 26 37 (.force 22 30 (.force 25 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0xfff4fff1ffd0fe50, .force 1 2 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 16 35))))),
    (0xb000a000b0000, .force 2 1 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))),
    (0x400000000, .force 1 2 (.force 33 48 (.force 17 49 (.force 19 16 (.force 51 35 (.force 9 13 (.force 10 15 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_200210 : Winning 30 0x29 0x200210 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xff72ffb0ffd0fdc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x40000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 27 59 (.force 51 39 (.force 19 35 (.fork 23 31 63))))))))))))),
    (0x200000000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_204210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_280210000,
     True.intro⟩

public theorem win_29_200300 : Winning 30 0x29 0x200300 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2fff0ffd0f0d0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x800, .force 10 15 (.force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 40 43 (.force 36 44 (.force 12 24 (.force 14 13 (.force 38 50 (.force 34 46 (.fork 51 17 25)))))))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_700200000,
     True.intro⟩

public theorem win_29_200402 : Winning 30 0x29 0x200402 :=
  nodePacked 41 2 false
    []
    [2, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000046,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000842,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000442,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000142,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200000000c2,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000062,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000000052,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000008042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000002042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000004042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000001042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20800000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20200000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20400000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20100000042,
     moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2004008048_1000000440280),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_60000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_30000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_28000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_22000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_24000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_21000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_820000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_220000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_420000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_120000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000080042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000020042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000040042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000010042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20008000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20002000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20004000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20001000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000800042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000400042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20000100042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20080000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20040000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20010000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_800020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_200020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_400020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_100020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_80020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_40020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_10020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_8000020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2000020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4000020000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1000020000000042,
     True.intro⟩

public theorem win_29_200404 : Winning 30 0x29 0x200404 :=
  nodePacked 6 1 false
    [(0xffffffffffdfe802, .force 4 7 (.fork 12 8 9))]
    [4, 7, 8, 9, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200414,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200504,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_200604,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_201404,
     True.intro⟩

public theorem win_29_200410 : Winning 30 0x29 0x200410 :=
  nodePacked 51 1 false
    [(0xff74ffb07bd0fbc0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x1000000010000, .force 1 2 (.force 17 34 (.force 35 19 (.force 49 33 (.force 13 9 (.force 25 37 (.force 38 12 (.force 41 44 (.force 60 22 (.force 20 40 (.force 57 54 (.force 61 53 (.force 45 29 (.force 15 30 (.force 39 27 (.force 43 47 (.fork 63 23 62))))))))))))))))),
    (0x184000000, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [1, 2, 17, 18, 19, 33, 34, 35, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_400210800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_404210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_480210000,
     True.intro⟩

public theorem win_29_200440 : Winning 30 0x29 0x200440 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0bb90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x800004000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))]
    [1, 2, 16, 17, 18, 19, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240010,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2121d_400240162))),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240040,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_400240084),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240200,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100d_400240402),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400248000,
     True.intro⟩

public theorem win_29_200480 : Winning 30 0x29 0x200480 :=
  nodePacked 12 1 false
    [(0xffffffffffdf8910, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2004c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_202480,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_202c00,
     True.intro⟩

public theorem win_29_200500 : Winning 30 0x29 0x200500 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0f0d0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x100030000, .force 1 2 (.force 18 33 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 37 (.force 22 30 (.force 41 60 (.force 25 57 (.force 27 24 (.force 51 39 (.fork 19 28 35))))))))))))),
    (0xc0006000c0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 38 54 (.force 36 39 (.force 41 60 (.force 57 25 (.force 44 35 (.fork 32 16 40))))))))))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 9, 11] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_500200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_500200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_700200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_d00200000,
     True.intro⟩

public theorem win_29_200600 : Winning 30 0x29 0x200600 :=
  nodePacked 48 1 false
    [(0xfff2fff0ffd0f0d0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 8, 11, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_700200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_e00200000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_600208000,
     True.intro⟩

public theorem win_29_200810 : Winning 30 0x29 0x200810 :=
  nodePacked 38 1 false
    [(0x9bbbb9bbbb9f3380, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))),
    (0x404004000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))))),
    (0x6444460040408000, .force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [1, 2, 6, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000004802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000004082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000004022,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000004042,
     True.intro⟩

public theorem win_29_200c00 : Winning 30 0x29 0x200c00 :=
  nodePacked 9 1 false
    [(0xffffffffffdfd1d0, .fork 1 2 13)]
    [1, 2, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229_200c02,
     moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_269_201c04),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229_202c00,
     True.intro⟩

end TicTacToe.Qubic
