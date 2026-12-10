module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank3

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_9_1000000000000002 : Winning 31 0x9 0x1000000000000002 :=
  nodePacked 15 2 false
    []
    [2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000000006,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000000084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000000044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000000022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000000042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000000012,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000008002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000000090,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000000180,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000080004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000040004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000020004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000010004,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000104),
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_100b_8000004000000014),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000200004,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000020100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000004,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_100b_8000002000000014),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000400100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000080000004,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000008000100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000800100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000080100,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000080002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000020002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000040002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000010002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000008000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000400010,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000002000000104),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000040010,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_100b_8000000020000014),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000200002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000000400002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000020010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8000000080000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000800010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000008000010,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8000000000080010,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8002000000000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8002000000000004,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1049_8001000000000204),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8080000000000004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8040000000000004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8020000000000004,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8002000000000104),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8080000000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8020000000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_1009_8040000000000002,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_100b_8002000000000014),
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_8080000000000210),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8080000000000100,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8008000000000010,
     True.intro⟩

public theorem win_9_1000000000000010 : Winning 31 0x9 0x1000000000000010 :=
  nodePacked 33 1 false
    [(0xeff0fff0fff8ffe0, .force 48 18 (.force 1 2 (.force 32 16 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000010000, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x4000100000000, .force 1 2 (.force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [1, 2, 17, 18, 34, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000002,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000200,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800000010,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800008000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000800001000,
     True.intro⟩

public theorem win_9_1000000000000020 : Winning 31 0x9 0x1000000000000020 :=
  nodePacked 18 1 false
    [(0xeee4fff1fff0ffd0, .force 1 2 (.force 33 48 (.force 17 49 (.force 51 34 (.fork 19 16 35))))),
    (0x10000, .force 2 1 (.force 34 50 (.force 51 17 (.force 35 19 (.fork 33 32 48))))),
    (0x112000800000000, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32)))))]
    [1, 2, 17, 19, 33, 34, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040040,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040400,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000040200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000048000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_29_8000000000041000,
     True.intro⟩

public theorem win_9_1000000000000040 : Winning 31 0x9 0x1000000000000040 :=
  nodePacked 33 1 false
    [(0xeee2fff0fff1ffb0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x114000000080000, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x100000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))]
    [1, 2, 17, 18, 34, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000002,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000200,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400000010,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8000000400008000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2d_8000000400001002),
     True.intro⟩

public theorem win_9_1000000000001000 : Winning 31 0x9 0x1000000000001000 :=
  nodePacked 51 1 false
    [(0xa0f00001eff0a0f0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x4f00eff000014f00, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 34, 33, 18, 19, 35, 28, 44, 48] (by decide +kernel)
    ⟨moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     moveForcesPacked 34 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8008000000000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1009_8008000000000040,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 34 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_104b_8008000000000224)),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_104b_8008000000000224)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8008000000000010,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1009_8008000000000010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1009_8008000000008000,
     True.intro⟩

public theorem win_9_1000000000008000 : Winning 31 0x9 0x1000000000008000 :=
  nodePacked 17 1 false
    [(0xeee4dfd1bbf07ff0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x112002804000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [1, 2, 16, 18, 19, 30, 33, 34, 45, 48, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1049_8001000000000204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000000040,
     moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1049_8001000000000204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1048000000000000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2b_1008000000000204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1208000000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_29_1008000000008000,
     True.intro⟩

public theorem win_9_1000000000100000 : Winning 31 0x9 0x1000000000100000 :=
  nodePacked 15 1 false
    [(0xefffffffffef0100, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x4000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 4, 5, 6, 7, 9, 10, 11, 12, 13] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000104),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000014),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_101b_8000000000800184)),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000204),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000024),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000800010,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000404),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000044),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000000800100,
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020008004),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_100b_8000000020000804),
     True.intro⟩

public theorem win_9_1000000000200000 : Winning 31 0x9 0x1000000000200000 :=
  nodePacked 4 1 false
    [(0x200040000800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0xefffdfffbfdf2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [1, 2, 5, 6, 7, 8, 9, 10, 12, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19_1000000000204000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1b_1000000000208004),
     True.intro⟩

public theorem win_9_1000000000400000 : Winning 31 0x9 0x1000000000400000 :=
  nodePacked 9 1 false
    [(0xefffefffefbf2010, .force 2 1 (.force 6 12 (.force 10 14 (.force 15 5 (.fork 11 7 8))))),
    (0x100010004080, .force 1 2 (.force 5 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 5 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [1, 2, 5, 6, 10, 11, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000040,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000000010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_29_8000040000001000,
     True.intro⟩

public theorem win_9_1000000000800000 : Winning 31 0x9 0x1000000000800000 :=
  nodePacked 6 1 false
    [(0x2010, .force 2 1 (.force 10 14 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x4100, .force 1 2 (.force 9 12 (.force 5 13 (.force 15 10 (.fork 7 4 11))))),
    (0xefffffffff7f0800, .force 12 9 (.force 2 1 (.force 4 8 (.force 10 14 (.fork 5 7 15)))))]
    [1, 2, 5, 7, 9, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000100004,
     moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_8400000000210),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000100040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000100010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000100400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000100200,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2b_8000000000108004),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_29_8000000000101000,
     True.intro⟩

public theorem win_9_1000000001000000 : Winning 31 0x9 0x1000000001000000 :=
  nodePacked 15 1 false
    [(0x10, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0x100, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x2000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14))))),
    (0xeffffffffeff4000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 7, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008000100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1009_8000000008008000,
     True.intro⟩

public theorem win_9_1000000008000000 : Winning 31 0x9 0x1000000008000000 :=
  nodePacked 15 1 false
    [(0x10, .force 11 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0x100, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0xeffffffff7ff2000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14))))),
    (0x4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 7, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040002,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040040,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000040004,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8000000000048000,
     True.intro⟩

public theorem win_9_1000000010000000 : Winning 31 0x9 0x1000000010000000 :=
  nodePacked 51 1 false
    [(0xeff0eff1eff0eff0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 12, 17, 18, 19, 33, 34, 35, 44, 48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000040,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000020,
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1049_8080000000000210),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000400,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000000100,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1009_8880000000000000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1009_8080000000008000,
     True.intro⟩

public theorem win_9_1000000080000000 : Winning 31 0x9 0x1000000080000000 :=
  nodePacked 33 1 false
    [(0xeff0fff17ff0fff0, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000000010000, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x4000000080000, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [1, 2, 17, 18, 34, 35, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000002,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000004,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000200,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000400,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000040,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000000010,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000008000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_29_8100000000001000,
     True.intro⟩

public theorem win_9_3000000000000000 : Winning 31 0x9 0x3000000000000000 :=
  nodePacked 15 1 false
    [(0x10, .force 11 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0x100, .force 7 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))),
    (0x2000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14))))),
    (0xfffffffffff4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 7, 9, 10, 11, 12, 62, 63] (by decide +kernel)
    ⟨moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1049_8080000000000210),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000100,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000040,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000400,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000004,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000020,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000200,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000000002,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8080000000008000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1009_8880000000000000,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     True.intro⟩

public theorem win_9_9000000000000000 : Winning 31 0x9 0x9000000000000000 :=
  nodePacked 12 1 false
    [(0x80, .force 8 4 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x800, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0xfb0000ffff2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0xf04ffff00004000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [1, 2, 4, 8, 5, 10, 6, 9, 15, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1009_8008000000000010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1009_8008000000000010,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1049_8008000000000204),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104b_8008000000000224)),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104b_8008000000000224)),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1009_8008000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1009_8008000000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1009_8008000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1009_8088000000000000,
     True.intro⟩

public theorem win_21_6 : Winning 31 0x21 0x6 :=
  nodePacked 21 3 false
    [(0x7fde7bdefbde3b98, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020020000,
     True.intro⟩

public theorem win_21_a : Winning 31 0x21 0xa :=
  nodePacked 21 2 false
    [(0x7bde7bdefbde7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000002020004),
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20002020004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2420000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000200820),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002020000,
     True.intro⟩

public theorem win_21_12 : Winning 31 0x21 0x12 :=
  nodePacked 21 2 false
    [(0x7fde7bdefbde7bcc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020020,
     True.intro⟩

public theorem win_21_14 : Winning 31 0x21 0x14 :=
  nodePacked 21 1 false
    [(0x7bde7bde7bde7bca, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020000020,
     True.intro⟩

public theorem win_21_18 : Winning 31 0x21 0x18 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bde7bc6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000002000024),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002000020,
     True.intro⟩

public theorem win_21_42 : Winning 31 0x21 0x42 :=
  nodePacked 21 2 false
    [(0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x7fde7bdf7bde3b98, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_122000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_422000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000022000,
     True.intro⟩

public theorem win_21_50 : Winning 31 0x21 0x50 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bde3b8a, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000002020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000002020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_102020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000002020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000002020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000002020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_402020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000002020,
     True.intro⟩

public theorem win_21_82 : Winning 31 0x21 0x82 :=
  nodePacked 21 2 false
    [(0x7fde7bdf7bde7b5c, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000020200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000020200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000020200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000020200,
     True.intro⟩

public theorem win_21_90 : Winning 31 0x21 0x90 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bde7b4e, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_228,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_224,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000000220,
     True.intro⟩

public theorem win_21_402 : Winning 31 0x21 0x402 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020020000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000002020004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000020000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000002020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000000020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20000b_2000000002000024),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000001020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_3000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000001000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000000000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000028,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_2000000000028004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000080000020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000020400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000040000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000004020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000004000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000040000000020,
     True.intro⟩

public theorem win_21_802 : Winning 31 0x21 0x802 :=
  nodePacked 21 2 false
    [(0x7bde7bde7bde73dc, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000200000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000028,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000024,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240000000020,
     True.intro⟩

public theorem win_21_810 : Winning 31 0x21 0x810 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bde70ce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x300, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000200000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000020008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000420000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000020004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240000020000,
     True.intro⟩

public theorem win_21_8002 : Winning 31 0x21 0x8002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020020000,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20002020004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000022000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20020000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000002020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20002000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000021000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000001020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20001000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_30000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000028000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20080000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000008020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20008000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a0000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000400020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000024000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000020400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20040000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000004020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20004000020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_60000000020,
     True.intro⟩

public theorem win_21_10002 : Winning 31 0x21 0x10002 :=
  nodePacked 21 2 false
    []
    [2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_122000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100220,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_110020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_121000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_101020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100120,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_100000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_900020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000a0,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_128000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80100020,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_100400700d000_c003008002401))))),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_800000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100820,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_800000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_500020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100060,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_124000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_104020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000000000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400000100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4100020,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100420,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_400000120000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000100020,
     True.intro⟩

public theorem win_21_20002 : Winning 31 0x21 0x20002 :=
  nodePacked 21 2 false
    [(0x7fdc7bdcfbdc7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 33, 37, 42, 47, 48, 49, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_b0,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_38,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400030,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_70,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_34,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000030,
     True.intro⟩

public theorem win_21_20004 : Winning 31 0x21 0x20004 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40020010000,
     True.intro⟩

public theorem win_21_20008 : Winning 31 0x21 0x20008 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bdc7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2410000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008080_1000000202800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40002010000,
     True.intro⟩

public theorem win_21_20010 : Winning 31 0x21 0x20010 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc7bce, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010020,
     True.intro⟩

public theorem win_21_20040 : Winning 31 0x21 0x20040 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc3b9a, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_112000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_412000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000012000,
     True.intro⟩

public theorem win_21_20080 : Winning 31 0x21 0x20080 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc7b5e, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_110200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000000010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000000010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80000010200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_410200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40000010200,
     True.intro⟩

public theorem win_21_20100 : Winning 31 0x21 0x20100 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40020000010,
     True.intro⟩

public theorem win_21_20200 : Winning 31 0x21 0x20200 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc70de, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_102010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_402010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000002010,
     True.intro⟩

public theorem win_21_20400 : Winning 31 0x21 0x20400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000210,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010010,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_1028000000400),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000010000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000001010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_3000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000100000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000001000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000010000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000090,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000018000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000080000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000800000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000008000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000080000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000050,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000004010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000000010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000040000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000004010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_6000000000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000400000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000040000000010,
     True.intro⟩

public theorem win_21_20800 : Winning 31 0x21 0x20800 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bdc70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x300, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000200000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000200000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000200000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_280000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_200000000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_240000000010,
     True.intro⟩

public theorem win_21_21000 : Winning 31 0x21 0x21000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bdc6bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2100010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000018,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000014,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40002000010,
     True.intro⟩

public theorem win_21_22000 : Winning 31 0x21 0x22000 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbdc5bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000000000000210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_100210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000000000000210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_218,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000000000000210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_80000000210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_400210,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_214,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_40000000210,
     True.intro⟩

public theorem win_21_24000 : Winning 31 0x21 0x24000 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bdc3b9a, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x44, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x80000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200000010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000200000010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200000010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280000010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200000010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240000010000,
     True.intro⟩

public theorem win_21_28000 : Winning 31 0x21 0x28000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 18, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000030,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20020010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20002010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000012000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20020000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000002010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_220000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20002000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000210,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000100010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010010,
     moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_20000b_20000011004),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20010000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000001010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_120000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20001000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000110,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_30000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000800010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000090,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20080010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20008010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000018,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000018000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20080000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000008010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_820000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20008000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000810,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_a0000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000400010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000050,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20040010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20004010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000014,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000014000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20000010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20040000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000004010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_4000020000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_420000000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20004000010,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_20000000410,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_60000000010,
     True.intro⟩

public theorem win_21_30000 : Winning 31 0x21 0x30000 :=
  nodePacked 3 1 false
    [(0x80, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xfffffffffff04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 18, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_30400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_31000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_38000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_70000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_b0000,
     True.intro⟩

public theorem win_21_40002 : Winning 31 0x21 0x40002 :=
  nodePacked 21 2 false
    [(0x7bde7bdf7bda7bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010020000,
     True.intro⟩

public theorem win_21_40004 : Winning 31 0x21 0x40004 :=
  nodePacked 21 1 false
    [(0x7bda7bdafbda3b9a, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x4040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 34, 37, 42, 47, 48, 50, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_b0000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_70000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40030000000,
     True.intro⟩

public theorem win_21_40008 : Winning 31 0x21 0x40008 :=
  nodePacked 21 1 false
    [(0x7bde7bdd7bda7bd6, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 33, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_12400000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2004008080_1104000000800),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40012000000,
     True.intro⟩

public theorem win_21_40010 : Winning 31 0x21 0x40010 :=
  nodePacked 21 1 false
    [(0x7bde7bdefbda7bce, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000020,
     True.intro⟩

public theorem win_21_40040 : Winning 31 0x21 0x40040 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bda3b9a, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10102000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10402000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10002004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010002000,
     True.intro⟩

public theorem win_21_40080 : Winning 31 0x21 0x40080 :=
  nodePacked 21 1 false
    [(0x7bde7bdefbda7b5e, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10100200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000208,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010000200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10400200,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10000204,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010000200,
     True.intro⟩

public theorem win_21_40100 : Winning 31 0x21 0x40100 :=
  nodePacked 21 1 false
    [(0x7bde7bdefbda70de, .force 42 63 (.force 37 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0xa00, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10020020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000020100000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_1010000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000020000008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_8010000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10080020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000020400000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10000020000004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10040020000000,
     True.intro⟩

public theorem win_21_40200 : Winning 31 0x21 0x40200 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bda70de, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x900, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1002000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8002000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2040010000000,
     True.intro⟩

public theorem win_21_40400 : Winning 31 0x21 0x40400 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 11, 12, 13, 14, 15, 16, 17, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010000020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2002000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010200000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2001000010000000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_10c0000000400),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010100000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000001010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000110000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000100010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000010010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010000080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2008000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a000000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010800000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000008010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000810000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000800010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000080010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000014000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010000040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2004000010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_6000000010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_2010400000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000004010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000410000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000400010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000040010000000,
     True.intro⟩

public theorem win_21_40800 : Winning 31 0x21 0x40800 :=
  nodePacked 12 1 false
    [(0x4, .force 4 8 (.force 6 7 (.force 9 3 (.force 15 10 (.fork 13 1 14))))),
    (0xfffffffffffb2000, .force 4 8 (.force 6 7 (.force 10 15 (.force 3 9 (.fork 2 1 14)))))]
    [1, 3, 4, 6, 7, 8, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004010,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104b_800a204)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1006000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_1004800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_29_100c000,
     True.intro⟩

public theorem win_21_41000 : Winning 31 0x21 0x41000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bda6bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000002010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000002010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000002010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_82010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_42010000000,
     True.intro⟩

public theorem win_21_42000 : Winning 31 0x21 0x42000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bda5bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_210100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_210000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_210400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_210000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40210000000,
     True.intro⟩

public theorem win_21_44000 : Winning 31 0x21 0x44000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bda3b9a, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x44, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000200010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200010100000,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008020_10c0000000100),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000200010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_280010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_200010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_240010000000,
     True.intro⟩

public theorem win_21_48000 : Winning 31 0x21 0x48000 :=
  nodePacked 21 1 false
    []
    [1, 2, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 20, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20030000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20012000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010002000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10020020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10220000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_22010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20210000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_220010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010100000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20011000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000010,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010001000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000100,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10120000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_21010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20110000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_120010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_30010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010800000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010080000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20090000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20018000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010008000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10020080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10820000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_28010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20810000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_820010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_a0010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010400000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010040000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20050000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20014000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010004000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10020040000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4020010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_4000020010000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200003_10420000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_24010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20410000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_420010000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_60010000000,
     True.intro⟩

public theorem win_21_50000 : Winning 31 0x21 0x50000 :=
  nodePacked 3 1 false
    [(0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0xfffffffffff02800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 4, 6, 9, 10, 12, 15, 17, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_50400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_51000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_58000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_70000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29_d0000,
     True.intro⟩

public theorem win_21_60000 : Winning 31 0x21 0x60000 :=
  nodePacked 21 1 false
    [(0x7bde7bdf7bd07bde, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x400000080000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 19, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80010010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_10010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40010010000,
     True.intro⟩

public theorem win_21_80002 : Winning 31 0x21 0x80002 :=
  nodePacked 21 2 false
    [(0x7fde7bdf7bd67bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1120000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001020000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1420000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1020004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001020000,
     True.intro⟩

public theorem win_21_80010 : Winning 31 0x21 0x80010 :=
  nodePacked 21 1 false
    [(0x7fde7bdf7bd67bce, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x80000000, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [10, 15, 16, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1100020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001000020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1400020,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000024,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001000020,
     True.intro⟩

public theorem win_21_a0000 : Winning 31 0x21 0xa0000 :=
  nodePacked 21 1 false
    [(0x7fde7bdefbd07bde, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x100000000, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))]
    [10, 15, 16, 18, 26, 37, 42, 47, 48, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_2000000001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_20001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1110000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_11010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1000000001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_8000000001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_80001010000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1410000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_1010004,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_200003_40001010000,
     True.intro⟩

end TicTacToe.Qubic
