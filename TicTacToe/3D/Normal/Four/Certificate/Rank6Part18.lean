module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20200804a_22000201220 : Winning 27 0x20200804a 0x22000201220 :=
  nodePacked 53 0 false
    [(0x2000c00030005, .force 7 11 (.force 48 18 (.force 63 58 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0xffd4fdd0fdd86d90, .force 0 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x1000100000000, .force 11 7 (.force 0 2 (.force 17 49 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))))),
    (0x8000000000000, .force 0 2 (.force 48 18 (.force 63 58 (.force 47 31 (.force 43 23 (.force 35 39 (.fork 32 16 34)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_224880009_1080002660000,
     True.intro⟩

public theorem win_20200804a_222000200220 : Winning 27 0x20200804a 0x222000200220 :=
  nodePacked 53 0 false
    [(0x2000c00030005, .force 7 11 (.force 48 18 (.force 63 58 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0xffd4ddd1fdd07d90, .force 0 2 (.force 17 49 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0xc0000, .force 11 7 (.force 17 49 (.force 2 0 (.force 14 10 (.force 12 13 (.force 38 51 (.force 22 54 (.force 42 62 (.force 59 8 (.force 27 43 (.fork 26 24 50))))))))))),
    (0x1000000000000, .force 7 11 (.force 17 49 (.force 0 2 (.force 51 34 (.force 19 35 (.force 38 12 (.fork 22 28 54))))))),
    (0x8000000000000, .force 0 2 (.force 48 18 (.force 63 58 (.force 47 31 (.force 43 23 (.force 35 39 (.fork 32 16 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200804a_20022000001220 : Winning 27 0x20200804a 0x20022000001220 :=
  nodePacked 21 0 false
    [(0xffddfddddddd6d95, .fork 17 29 49),
    (0x2000020020000, .force 0 2 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200804a_20222000000220 : Winning 27 0x20200804a 0x20222000000220 :=
  nodePacked 21 0 false
    [(0xffdddddddddd7d95, .fork 17 29 49),
    (0x2000020020000, .force 0 2 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008068_222020002200 : Winning 27 0x202008068 0x222020002200 :=
  nodePacked 61 0 false
    [(0xdfffddddddff5507, .fork 7 4 11),
    (0x90, .force 0 10 (.force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))),
    (0x800, .force 4 7 (.force 0 10 (.force 8 12 (.force 2 1 (.force 42 59 (.force 63 21 (.fork 62 22 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008068_2000222000000202 : Winning 27 0x202008068 0x2000222000000202 :=
  nodePacked 21 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x2090, .force 29 17 (.force 0 10 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))))),
    (0x800, .force 4 7 (.force 0 10 (.force 8 12 (.fork 42 59 63))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202208068_2000222020000202,
     True.intro⟩

public theorem win_202008068_2000222000002200 : Winning 27 0x202008068 0x2000222000002200 :=
  nodePacked 29 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x2, .force 21 17 (.fork 7 4 11)),
    (0x890, .force 17 21 (.force 1 49 (.fork 0 2 10)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_205820009_12750000,
     True.intro⟩

public theorem win_202008068_2000222000200200 : Winning 27 0x202008068 0x2000222000200200 :=
  nodePacked 1 0 false
    [(0x405, .fork 7 4 11),
    (0xdfffdddddddf5990, .fork 0 2 10)]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200806a_2000222000202200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200806a_2000222020200200,
     True.intro⟩

public theorem win_202008068_2000222020000200 : Winning 27 0x202008068 0x2000222020000200 :=
  nodePacked 13 0 false
    [(0xdfffdddddddf5505, .fork 7 4 11),
    (0x890, .force 10 0 (.fork 14 2 12))]
    [1, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200a068_2000222020000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20200a068_2000222020200200,
     True.intro⟩

public theorem win_202008a01_1000004440018 : Winning 27 0x202008a01 0x1000004440018 :=
  nodePacked 30 1 false
    [(0xfdfefdfdb9bb70c6, .force 41 57 (.fork 10 5 8)),
    (0x520, .force 41 57 (.fork 45 37 60)),
    (0x200020000000000, .force 60 45 (.fork 10 5 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008a01_1000004441008 : Winning 27 0x202008a01 0x1000004441008 :=
  nodePacked 30 1 false
    [(0xfdfefdedb8bb60d6, .force 41 57 (.fork 10 5 8)),
    (0x520, .force 41 57 (.fork 45 37 60)),
    (0x200020000000000, .force 60 45 (.fork 10 5 8))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242008a01_1000005441008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242008a01_1001004441008,
     True.intro⟩

public theorem win_202008a01_1000005041008 : Winning 27 0x202008a01 0x1000005041008 :=
  nodePacked 36 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 41 57 (.force 37 45 (.force 39 38 (.force 49 13 (.force 17 1 (.fork 51 27 34))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120040c041_1000007041008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120040c041_100000d041008,
     True.intro⟩

public theorem win_202008a01_1000044040018 : Winning 27 0x202008a01 0x1000044040018 :=
  nodePacked 22 1 false
    [(0xfffefffdb9bb70c6, .fork 10 5 8),
    (0x520, .force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 51 34 (.force 38 12 (.fork 39 27 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008a01_1000044041008 : Winning 27 0x202008a01 0x1000044041008 :=
  nodePacked 22 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 19 28 (.force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 34 51 (.force 32 35 (.force 42 47 (.fork 21 29 63)))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408a01_1000045041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202408a01_1001044041008,
     True.intro⟩

public theorem win_202008a01_1001004041008 : Winning 27 0x202008a01 0x1001004041008 :=
  nodePacked 24 1 false
    [(0xfffeffedb8bb60d6, .fork 10 5 8),
    (0x520, .force 41 57 (.force 37 45 (.force 49 13 (.force 17 1 (.force 51 34 (.force 27 39 (.force 43 59 (.force 42 40 (.fork 21 29 63)))))))))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008a01_1001004441008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203008a01_1001044041008,
     True.intro⟩

public theorem win_20200900a_2000020020222000 : Winning 27 0x20200900a 0x2000020020222000 :=
  nodePacked 45 0 false
    [(0xdffeddcdd0d04ff5, .force 48 18 (.force 24 36 (.fork 26 27 37))),
    (0x100300d0d0000, .force 9 6 (.force 11 7 (.force 0 2 (.fork 10 5 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009021_222000400408 : Winning 27 0x202009021 0x222000400408 :=
  nodePacked 60 1 false
    [(0xa004400026242, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x904, .force 51 38 (.force 17 34 (.force 1 49 (.fork 13 9 14)))),
    (0xefe5dd99fdbd0010, .force 13 14 (.force 1 9 (.force 17 49 (.fork 51 34 38))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002602801_1002220000008088,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002602801_1002020040008088,
     True.intro⟩

public theorem win_202009021_1000222000000408 : Winning 27 0x202009021 0x1000222000000408 :=
  nodePacked 22 1 false
    [(0xefb7dd9dfdbf6006, .force 4 8 (.force 6 7 (.fork 38 51 54))),
    (0x400000000009d0, .force 51 38 (.force 17 34 (.force 1 49 (.fork 13 9 14)))),
    (0x8004000000200, .force 8 4 (.force 14 13 (.force 19 28 (.force 42 59 (.force 62 2 (.force 46 30 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009028_222000400280 : Winning 27 0x202009028 0x222000400280 :=
  nodePacked 52 0 false
    [(0xd01, .force 48 18 (.force 24 36 (.force 38 51 (.force 26 27 (.fork 14 13 50))))),
    (0xffeeddcdb8ab6046, .force 0 10 (.force 48 18 (.force 36 24 (.fork 4 8 20)))),
    (0x1001045140010, .force 0 10 (.force 1 2 (.force 17 49 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009028_222020002001 : Winning 27 0x202009028 0x222020002001 :=
  nodePacked 61 1 false
    [(0xdfffddddddff4506, .force 6 9 (.fork 7 4 11)),
    (0xad0, .force 51 38 (.force 39 27 (.force 35 19 (.force 43 47 (.force 48 18 (.force 49 50 (.force 53 57 (.fork 63 23 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009028_222020002400 : Winning 27 0x202009028 0x222020002400 :=
  nodePacked 61 0 false
    [(0xdfffddddddff4007, .force 6 9 (.fork 7 4 11)),
    (0xbd0, .force 51 38 (.force 35 19 (.force 34 32 (.force 17 0 (.force 48 18 (.fork 49 1 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009028_10222000000280 : Winning 27 0x202009028 0x10222000000280 :=
  nodePacked 22 0 false
    [(0xffe7dd95edb76d57, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 0 10 (.force 2 1 (.force 42 62 (.fork 8 4 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009028_2000222000002001 : Winning 27 0x202009028 0x2000222000002001 :=
  nodePacked 29 1 false
    [(0xad2, .force 21 17 (.force 18 48 (.force 51 38 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 63 23 46))))))),
    (0xdfffdddddddf4504, .force 6 9 (.fork 7 4 11))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009028_2000222000202001,
     True.intro⟩

public theorem win_202009028_2000222000002400 : Winning 27 0x202009028 0x2000222000002400 :=
  nodePacked 29 0 false
    [(0xdfffdddddddf4005, .force 6 9 (.fork 7 4 11)),
    (0x2, .force 21 17 (.force 6 9 (.fork 7 4 11))),
    (0xbd0, .force 51 38 (.force 35 19 (.force 34 32 (.fork 17 0 21))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222009028_2000222000202400,
     True.intro⟩

public theorem win_202009801_1000004440208 : Winning 27 0x202009801 0x1000004440208 :=
  nodePacked 30 1 false
    [(0xeff0dd9db9bb05f6, .force 13 14 (.force 37 49 (.fork 45 41 60))),
    (0xe026000006000, .force 60 45 (.force 28 44 (.force 29 31 (.force 21 17 (.fork 63 42 46))))),
    (0x200000000000, .force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242009801_1001000004440208,
     True.intro⟩

public theorem win_202009801_1000044040208 : Winning 27 0x202009801 0x1000044040208 :=
  nodePacked 22 1 false
    [(0xfbb6fbbdb9bb6006, .force 4 8 (.force 5 10 (.force 6 7 (.fork 38 51 54)))),
    (0x4400400000005f0, .force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38)))),
    (0x8004000000000, .force 8 4 (.force 14 13 (.force 42 59 (.force 2 62 (.fork 10 5 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009808_8020004020280 : Winning 27 0x202009808 0x8020004020280 :=
  nodePacked 0 1 false
    [(0xecb6ececa8a86466, .force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))),
    (0x110, .force 5 10 (.force 13 14 (.force 37 49 (.force 21 53 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x1140111151550000, .force 2 1 (.force 5 10 (.force 8 4 (.force 13 14 (.force 37 49 (.force 21 53 (.fork 42 59 63))))))),
    (0x201000000000000, .force 8 4 (.force 14 13 (.force 42 59 (.force 63 21 (.force 46 29 (.force 62 30 (.fork 2 1 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20201400a_4004084200010 : Winning 27 0x20201400a 0x4004084200010 :=
  nodePacked 55 0 false
    [(0x1000500040005, .force 49 17 (.force 37 13 (.force 41 45 (.force 22 60 (.force 52 7 (.force 53 54 (.fork 57 9 61))))))),
    (0xff7affb879dabfe0, .force 0 2 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_20201400a_84004084200000 : Winning 27 0x20201400a 0x84004084200000 :=
  nodePacked 4 0 false
    [(0xff70ffbd79d0bfe5, .force 17 49 (.fork 18 19 48)),
    (0xb0000000e0000, .force 2 0 (.force 6 10 (.force 9 12 (.fork 5 7 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202109001_1222020002000 : Winning 27 0x202109001 0x1222020002000 :=
  nodePacked 61 1 false
    [(0x7fed8ddddcf4eee, .force 8 4 (.force 60 40 (.force 42 59 (.fork 63 21 62)))),
    (0xc800000000200110, .force 51 38 (.force 17 34 (.force 60 40 (.force 57 54 (.fork 49 1 53))))),
    (0x1000050000000000, .force 5 10 (.force 4 8 (.force 38 51 (.force 21 55 (.force 22 23 (.fork 6 7 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202109001_2001222000002000 : Winning 27 0x202109001 0x2001222000002000 :=
  nodePacked 29 1 false
    [(0x5ffe99ddddcd4ffe, .force 21 17 (.fork 63 42 46)),
    (0x20000, .force 4 8 (.force 5 10 (.force 6 7 (.force 9 3 (.force 38 51 (.force 22 54 (.fork 21 23 55))))))),
    (0x8000440000000000, .force 4 8 (.force 5 10 (.force 6 7 (.force 9 3 (.force 38 51 (.force 22 54 (.fork 21 17 23)))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222109001_2001222000202000,
     True.intro⟩

public theorem win_202200029_1024800000202 : Winning 27 0x202200029 0x1024800000202 :=
  nodePacked 44 2 false
    [(0x7ffe00a55cdd69d4, .force 29 17 (.force 63 42 (.force 46 12 (.force 47 45 (.fork 15 10 31))))),
    (0x8400, .force 37 53 (.force 13 49 (.force 29 17 (.force 63 42 (.force 46 12 (.fork 45 47 61)))))),
    (0x1000, .force 15 10 (.force 11 7 (.force 17 29 (.force 51 34 (.force 27 39 (.force 43 59 (.fork 63 23 42))))))),
    (0xe110a1020000, .force 15 10 (.force 42 63 (.force 8 59 (.force 7 11 (.fork 4 6 12))))),
    (0xc0000000000, .force 15 10 (.force 29 17 (.force 37 53 (.force 13 49 (.force 12 14 (.force 60 28 (.fork 45 30 61))))))),
    (0x8000000000000000, .force 15 10 (.force 17 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.force 19 18 (.force 28 22 (.force 12 60 (.force 13 14 (.fork 37 49 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200029_1124000000202 : Winning 27 0x202200029 0x1124000000202 :=
  nodePacked 35 2 false
    [(0xfff6edb0ddddfdd4, .force 17 29 (.fork 34 32 51)),
    (0x8000020020000, .force 32 34 (.force 42 63 (.fork 37 47 53))),
    (0x500000000, .force 19 51 (.force 22 28 (.force 23 20 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200409_2002000022022 : Winning 27 0x202200409 0x2002000022022 :=
  nodePacked 9 2 false
    [(0xfffdffddfdddc084, .force 8 11 (.fork 12 4 6)),
    (0x1950, .force 48 18 (.force 16 32 (.force 42 63 (.fork 26 31 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202200409_2042000022002 : Winning 27 0x202200409 0x2042000022002 :=
  nodePacked 32 2 false
    [(0xfffcfbdcfdd8d9d4, .fork 48 16 18),
    (0x50200, .force 5 15 (.force 35 34 (.force 19 51 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000000000000, .force 35 34 (.force 51 19 (.force 38 12 (.force 41 44 (.force 60 22 (.fork 57 9 54))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_302200409_2042000022022,
     True.intro⟩

public theorem win_202200409_3002000028002 : Winning 27 0x202200409 0x3002000028002 :=
  nodePacked 26 2 false
    [(0x7bf0fbddf9dd7bf4, .fork 42 58 63),
    (0x8400040000000000, .force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 12 38 (.force 8 4 (.fork 9 6 11)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200409_7002000028002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200409_b002000028002,
     True.intro⟩

public theorem win_202200409_8002002000028002 : Winning 27 0x202200409 0x8002002000028002 :=
  nodePacked 26 2 false
    [(0x7ffc7fdc79d87bf4, .force 48 18 (.fork 16 31 32)),
    (0x100050000, .force 42 58 (.force 8 59 (.force 12 4 (.fork 9 6 11)))),
    (0x1800000000000, .force 31 16 (.force 27 24 (.force 19 23 (.force 51 35 (.force 12 38 (.force 8 4 (.fork 42 58 59)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206200409_8002002080028002,
     True.intro⟩

public theorem win_202208003_1000222040000008 : Winning 27 0x202208003 0x1000222040000008 :=
  nodePacked 22 2 false
    [(0xeffddddd9d9d7ff4, .fork 17 29 49),
    (0x2000020020000, .force 23 20 (.force 19 28 (.force 31 27 (.fork 63 42 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208009_9020001001002 : Winning 27 0x202208009 0x9020001001002 :=
  nodePacked 36 2 false
    [(0x7350b9eddcdf4004, .force 10 5 (.force 11 7 (.force 42 63 (.fork 8 9 59)))),
    (0x20000000000ff0, .force 29 17 (.force 63 42 (.force 31 47 (.force 28 30 (.force 22 19 (.fork 23 20 43)))))),
    (0x8c80440020002000, .force 5 10 (.force 7 11 (.force 4 6 (.force 52 20 (.fork 37 22 53)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200609001_1011004000040018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200609001_1101004000040018,
     True.intro⟩

public theorem win_202208009_9021000001002 : Winning 27 0x202208009 0x9021000001002 :=
  nodePacked 24 2 false
    [(0x7ff079ed70de6ff4, .force 26 27 (.force 31 16 (.fork 63 42 47))),
    (0x80008c010000, .force 10 5 (.force 11 7 (.force 42 63 (.fork 8 9 59)))),
    (0x8000040000000000, .force 26 27 (.force 16 31 (.force 28 20 (.force 19 22 (.fork 17 18 29)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203208009_b021000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_203208009_d021000001002,
     True.intro⟩

public theorem win_202208009_b020000001002 : Winning 27 0x202208009 0xb020000001002 :=
  nodePacked 50 2 false
    [(0x7350b9eddcdf4004, .force 11 7 (.force 10 5 (.force 42 63 (.fork 8 9 59)))),
    (0xca0400000002ff0, .force 29 17 (.force 63 42 (.force 31 47 (.force 28 30 (.force 22 19 (.fork 23 20 43)))))),
    (0x8000040020000000, .force 7 11 (.force 5 10 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1000804421001_1048000000290008,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_1000804421001_1208000000290008,
     True.intro⟩

public theorem win_202208009_d020000001002 : Winning 27 0x202208009 0xd020000001002 :=
  nodePacked 49 2 false
    [(0xffd0fdcdfcdf4bd4, .force 37 13 (.fork 5 10 53)),
    (0x20000000002420, .force 63 42 (.force 43 23 (.force 31 47 (.force 11 7 (.force 26 16 (.fork 27 24 59)))))),
    (0x2000000000, .force 11 7 (.force 42 63 (.force 10 5 (.fork 8 9 59))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000609202_200124002000021,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000609202_200024802000021,
     True.intro⟩

public theorem win_202208201_1020000440028 : Winning 27 0x202208201 0x1020000440028 :=
  nodePacked 60 1 false
    [(0x6ffe59fd0d907dd6, .force 30 45 (.force 29 17 (.force 31 28 (.fork 63 42 47)))),
    (0x8000a40090090000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))),
    (0x20020000, .force 40 20 (.force 42 63 (.force 8 59 (.force 24 56 (.force 26 27 (.fork 10 11 58))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002401803_1110020004002008,
     True.intro⟩

public theorem win_202208201_111000000040028 : Winning 27 0x202208201 0x111000000040028 :=
  nodePacked 60 1 false
    [(0xe0eeddddbddb7dd6, .force 41 57 (.fork 45 30 37)),
    (0xe00222040000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202208201_1001020000040028 : Winning 27 0x202208201 0x1001020000040028 :=
  nodePacked 22 1 false
    [(0x6eee69fd64026dd6, .force 19 28 (.force 23 20 (.force 31 27 (.fork 63 42 47)))),
    (0x100001011000, .force 23 20 (.force 63 42 (.force 31 47 (.fork 19 27 28)))),
    (0x8000840098980000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202608201_1011020000040028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202608201_1101020000040028,
     True.intro⟩

public theorem win_202208201_1011000000040028 : Winning 27 0x202208201 0x1011000000040028 :=
  nodePacked 56 1 false
    [(0x4a000020020002, .force 42 63 (.force 59 8 (.fork 57 41 58))),
    (0xcca4fdfdddd97dd4, .force 41 57 (.force 17 29 (.fork 1 49 61))),
    (0x2200000000000000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38)))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2001404019_400400e001080,
     True.intro⟩

public theorem win_202208201_1101000000040028 : Winning 27 0x202208201 0x1101000000040028 :=
  nodePacked 52 1 false
    [(0x2202202000002002, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0xccecdddddd995dd4, .force 17 29 (.force 49 1 (.force 37 13 (.fork 41 45 57)))),
    (0x20420000, .force 41 57 (.force 61 1 (.force 37 45 (.force 13 49 (.force 12 14 (.force 8 4 (.fork 42 59 63)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2008404019_4004007001080,
     True.intro⟩

public theorem win_202208801_1000004440028 : Winning 27 0x202208801 0x1000004440028 :=
  nodePacked 30 1 false
    [(0x6ffe5bfd099077d6, .force 60 45 (.force 29 17 (.force 31 28 (.fork 63 42 47)))),
    (0x8000a40090090000, .force 17 29 (.force 49 1 (.force 13 37 (.force 12 14 (.fork 51 34 38))))),
    (0x20020000, .force 60 45 (.force 40 20 (.force 42 63 (.force 43 41 (.fork 59 8 27)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242208801_1001000004440028,
     True.intro⟩

public theorem win_202208801_1000044040028 : Winning 27 0x202208801 0x1000044040028 :=
  nodePacked 22 1 false
    [(0x63def0fdb10b76d6, .force 42 63 (.force 59 8 (.force 43 27 (.force 40 41 (.fork 20 23 60))))),
    (0x9c200f0008900100, .force 17 29 (.force 49 1 (.force 13 37 (.force 51 34 (.fork 12 14 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202209200_2022020000020002 : Winning 27 0x202209200 0x2022020000020002 :=
  nodePacked 57 0 false
    [(0xdddcfdcdf0d06db5, .force 3 6 (.force 48 18 (.force 24 36 (.fork 26 27 37)))),
    (0x48, .force 14 13 (.force 38 51 (.force 26 50 (.force 48 37 (.fork 24 27 36))))),
    (0x100300d0d0000, .force 3 6 (.force 11 7 (.force 8 10 (.force 42 59 (.fork 0 4 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202209200_2202020000020002 : Winning 27 0x202209200 0x2202020000020002 :=
  nodePacked 53 0 false
    [(0x8800042000000531, .force 3 6 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x55ddf9ddfddd68cc, .force 5 37 (.force 0 10 (.force 8 4 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202210801_1000004048088 : Winning 27 0x202210801 0x1000004048088 :=
  nodePacked 37 1 false
    [(0x2000020022002, .force 41 45 (.force 9 57 (.force 8 10 (.fork 42 59 63)))),
    (0xfffcffdd99985774, .force 17 29 (.fork 49 1 13))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_203009801_1101222004000000,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_203009801_111222004000000,
     True.intro⟩

public theorem win_202210801_101222004000000 : Winning 27 0x202210801 0x101222004000000 :=
  nodePacked 15 1 false
    [(0x200002042008e, .force 10 5 (.force 42 63 (.fork 8 9 59))),
    (0xeeecddddd99c7770, .force 3 7 (.force 1 2 (.fork 17 29 49)))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202218801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202218801_1101222004000000,
     True.intro⟩

public theorem win_202218001_1222004000800 : Winning 27 0x202218001 0x1222004000800 :=
  nodePacked 56 1 false
    [(0x20060008000c200e, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0xdef0ddd1d9d057f0, .force 17 29 (.force 1 49 (.force 3 2 (.force 51 34 (.fork 19 18 35))))),
    (0x20020000, .force 10 5 (.force 42 63 (.force 8 59 (.force 24 40 (.force 28 20 (.force 22 19 (.force 2 62 (.force 14 6 (.fork 12 4 13))))))))),
    (0x8000400000000, .force 17 29 (.force 5 10 (.force 19 18 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202218001_101222004000000 : Winning 27 0x202218001 0x101222004000000 :=
  nodePacked 11 1 false
    [(0x200002042008e, .force 10 5 (.force 42 63 (.fork 8 9 59))),
    (0xeeecddddd99c7770, .force 3 7 (.force 1 2 (.fork 17 29 49)))]
    [52, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202218801_111222004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202218801_1101222004000000,
     True.intro⟩

public theorem win_20240000b_20004240804 : Winning 27 0x20240000b 0x20004240804 :=
  nodePacked 56 4 false
    [(0xfef1fdf16990f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x2000000020000, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.force 60 57 (.force 20 40 (.force 52 48 (.force 36 4 (.fork 37 7 39))))))))),
    (0x10000000, .force 49 17 (.force 37 13 (.force 52 7 (.force 60 48 (.force 20 40 (.force 36 4 (.force 38 39 (.force 51 12 (.fork 54 6 57))))))))),
    (0x8000800000000, .force 49 17 (.force 37 13 (.force 52 7 (.force 60 48 (.force 40 20 (.force 8 24 (.force 12 4 (.fork 28 19 44))))))))]
    [16, 19, 31, 34, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d400_4084202030,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d400_40842020a0,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d400_80004084202020,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d400_4084202220,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_200041d400_4084202022,
     True.intro⟩

public theorem win_20240000b_20004250004 : Winning 27 0x20240000b 0x20004250004 :=
  nodePacked 31 4 false
    [(0xfef1fdf16880f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x2000000020000, .force 19 28 (.force 27 23 (.force 51 35 (.force 15 39 (.force 5 10 (.force 9 13 (.fork 12 6 38))))))),
    (0x8000800000000, .force 19 28 (.force 23 27 (.force 49 17 (.force 37 13 (.force 7 52 (.force 63 43 (.fork 15 11 47)))))))]
    [11, 19, 20, 24, 28, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20004250804,
     moveForcesPacked 17 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61424000d_50400024b0002)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20004350004,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29242000b_20200052d0004)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20014250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20404250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_4020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_100020004250004,
     True.intro⟩

public theorem win_20240000b_20004260004 : Winning 27 0x20240000b 0x20004260004 :=
  nodePacked 16 4 false
    [(0xfef2fdf0e990f7f0, .force 19 28 (.force 35 51 (.fork 32 34 48))),
    (0x1000800000000, .force 28 19 (.force 20 24 (.force 60 40 (.force 12 44 (.force 38 51 (.fork 6 9 54)))))),
    (0x8000000000000, .force 48 32 (.force 28 19 (.force 24 20 (.force 12 36 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))))))]
    [11, 19, 28, 32, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20004260804,
     moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30241000b_10200042e0004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20014260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20104260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20404260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_4020004260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_100020004260004,
     True.intro⟩

public theorem win_20240000b_200042c0004 : Winning 27 0x20240000b 0x200042c0004 :=
  nodePacked 16 4 false
    [(0xfef0fdf0f990f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x8000800000000, .force 32 48 (.force 49 17 (.force 37 13 (.force 7 52 (.force 11 15 (.force 42 47 (.force 8 59 (.force 9 10 (.fork 12 4 6))))))))),
    (0x2000000000000, .force 32 48 (.force 34 35 (.force 51 17 (.force 38 12 (.force 6 54 (.force 42 46 (.force 37 47 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))))))]
    [11, 17, 32, 34, 48, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_200042c0804,
     moveForcesPacked 32 48 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30241000b_10200042e0004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_201042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_204042c0004,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20024010d3_10024000202328)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_40200042c0004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_1000200042c0004,
     True.intro⟩

public theorem win_20240000b_20014240004 : Winning 27 0x20240000b 0x20014240004 :=
  nodePacked 16 4 false
    [(0xfef0fdf0e998f7f0, .force 17 49 (.force 34 51 (.fork 32 35 48))),
    (0x8000800000000, .force 32 48 (.force 49 17 (.force 37 13 (.force 7 52 (.force 11 15 (.force 42 47 (.force 8 59 (.force 9 10 (.fork 12 4 6))))))))),
    (0x2000000000000, .force 32 48 (.force 34 35 (.force 51 17 (.force 38 12 (.force 6 54 (.force 42 46 (.force 37 47 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))))))]
    [11, 17, 32, 34, 48, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20014240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20014260004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20114240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20414240004,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_20024810d3_12024010200328))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_4020014240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_100020014240004,
     True.intro⟩

public theorem win_20240000b_20084240004 : Winning 27 0x20240000b 0x20084240004 :=
  nodePacked 16 4 false
    [(0xfef1fdf10990f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x2000000020000, .force 19 28 (.force 35 51 (.fork 32 34 48))),
    (0x8000870080000, .force 32 48 (.force 49 17 (.force 37 13 (.force 7 52 (.force 42 47 (.force 8 59 (.force 4 12 (.force 5 6 (.fork 15 10 11)))))))))]
    [11, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20084240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_20484240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_4020084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20241000b_100020084240004,
     True.intro⟩

public theorem win_20240000b_20404240004 : Winning 27 0x20240000b 0x20404240004 :=
  nodePacked 50 4 false
    [(0xfef0fdf16990f7f0, .force 19 28 (.force 49 17 (.fork 51 35 48))),
    (0x20000, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.force 49 48 (.force 37 13 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))))),
    (0x810000000, .force 49 17 (.force 13 37 (.force 5 9 (.force 51 48 (.force 15 10 (.fork 12 14 38)))))),
    (0x1000000000000, .force 19 28 (.force 51 35 (.force 38 12 (.force 6 54 (.force 49 17 (.force 37 13 (.force 7 52 (.force 5 4 (.fork 15 10 11)))))))))]
    [11, 16, 19, 31, 49, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_24800200444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_24000200454,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_240002004c4,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_80024000200444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_24000202444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_24000208444,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200040420b_124000200444,
     True.intro⟩

public theorem win_20240000b_20804240004 : Winning 27 0x20240000b 0x20804240004 :=
  nodePacked 38 4 false
    [(0xfef1fdb17998e7f0, .force 17 49 (.fork 51 12 34)),
    (0x8000000001000, .force 19 28 (.force 49 17 (.force 6 54 (.force 37 13 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))),
    (0x2000000020000, .force 6 54 (.fork 12 9 51))]
    [11, 16, 31, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24800200844,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24000200854,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_80024000200844,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24000200c44,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_24000204844,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200440020b_124000200844,
     True.intro⟩

public theorem win_20240000b_4020004240004 : Winning 27 0x20240000b 0x4020004240004 :=
  nodePacked 34 4 false
    [(0xfef1fdb97998b7f0, .fork 17 49 51),
    (0x2000000020000, .force 19 28 (.fork 35 32 51)),
    (0x8000000000000, .force 32 35 (.force 16 48 (.force 49 17 (.force 37 13 (.force 42 47 (.force 8 59 (.force 12 4 (.force 6 9 (.fork 38 46 54)))))))))]
    [11, 14, 16, 31, 38, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_4020004240804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_4020004244004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_4020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_4020084240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_4024004240004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60240000b_104020004240004,
     True.intro⟩

end TicTacToe.Qubic
