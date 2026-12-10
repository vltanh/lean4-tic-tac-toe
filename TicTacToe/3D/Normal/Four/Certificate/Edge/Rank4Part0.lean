module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1b_20200104 : Winning 29 0x1b 0x20200104 :=
  nodePacked 17 5 false
    [(0xfff4fff0dfd8fee0, .force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x100000000, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))]
    [16, 18, 33, 34, 35, 48, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100200014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100200044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100200204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100200404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100200804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100201004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100202004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002b_20000100208004,
     True.intro⟩

public theorem win_1b_20000200104 : Winning 29 0x1b 0x20000200104 :=
  nodePacked 9 5 false
    [(0xfffffdffffdfcc00, .force 6 12 (.fork 5 7 13)),
    (0x1000, .force 5 13 (.force 7 6 (.fork 15 10 11)))]
    [5, 6, 7, 13] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_14d_40000400412,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_14d_40000400212,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_14d_40000400812,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_14d_40000404012,
     True.intro⟩

public theorem win_1b_20000201004 : Winning 29 0x1b 0x20000201004 :=
  nodePacked 51 5 false
    [(0xfff0fde1fed0efe0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x4001001000000, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))]
    [16, 17, 18, 19, 33, 34, 35, 48, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200014,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200084,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000200804,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000201004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1020000202004,
     True.intro⟩

public theorem win_1b_2000020000200004 : Winning 29 0x1b 0x2000020000200004 :=
  nodePacked 5 6 false
    [(0x40, .force 10 15 (.force 8 12 (.fork 9 11 13))),
    (0xdffffdffffdfcc80, .force 12 8 (.fork 9 6 13)),
    (0x3300, .force 7 6 (.fork 15 10 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_1d_80040000001002 : Winning 29 0x1d 0x80040000001002 :=
  nodePacked 15 5 false
    [(0xff7ffbffffff6300, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108b_10020000008044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108b_10020000008024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108b_10020000008014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108b_10020000008204,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108b_10020000008104,
     True.intro⟩

public theorem win_2b_4000008804 : Winning 29 0x2b 0x4000008804 :=
  nodePacked 21 4 false
    [(0xfffd1bfbf0f77d0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0xd0000c0040d00000, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000220000000000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_804000008004 : Winning 29 0x2b 0x804000008004 :=
  nodePacked 21 4 false
    [(0xfff51bf3f0f7fd0, .force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))),
    (0x50000c0040d00000, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000200080000000, .force 63 42 (.force 9 13 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 6 4 12))))))),
    (0x20000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.force 63 42 (.force 46 12 (.force 62 60 (.force 30 14 (.force 28 31 (.force 22 19 (.fork 23 20 43))))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000804000008004,
     True.intro⟩

public theorem win_2b_400000004008004 : Winning 29 0x2b 0x400000004008004 :=
  nodePacked 42 4 false
    [(0xbde70df7b8f7fd0, .force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0x70208b0080500000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))),
    (0x200000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))),
    (0x8000000000000000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 21 29 (.fork 41 57 61))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20040d_20002004008002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20040d_21002000008002,
     True.intro⟩

public theorem win_2b_400020000008004 : Winning 29 0x2b 0x400020000008004 :=
  nodePacked 51 4 false
    [(0xfbf0edb1fff07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x3000200090000, .force 17 34 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 38 (.force 21 29 (.fork 42 59 63))))))),
    (0x4000c00060000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 37 53 (.force 36 39 (.force 52 20 (.force 42 63 (.force 48 24 (.fork 32 16 47))))))))))),
    (0x104000000000, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_4000000000018004 : Winning 29 0x2b 0x4000000000018004 :=
  nodePacked 42 4 false
    [(0xfff70ff7f8e7fd0, .force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))),
    (0x30008b0080500000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))),
    (0x8000000000200000, .force 9 13 (.force 12 6 (.force 8 4 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b_8000000000000484 : Winning 29 0x2b 0x8000000000000484 :=
  nodePacked 41 4 false
    [(0xbdcddddfddd9010, .force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x423202200220900, .force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))),
    (0x2002200, .force 21 61 (.force 37 53 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))))),
    (0x5000000000000000, .force 13 9 (.force 61 21 (.force 45 29 (.force 33 37 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 48 16 18)))))))),
    (0x2000000000000000, .force 9 13 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 12 4 6)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020b_1000000000000544,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20020b_1000000000004144,
     True.intro⟩

public theorem win_2b_8000004000008004 : Winning 29 0x2b 0x8000004000008004 :=
  nodePacked 48 4 false
    [(0x7ff07fb07ff87fd0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x10000, .force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))),
    (0xe000600060000, .force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))),
    (0x900000000, .force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8088000004000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8808000004000004,
     True.intro⟩

public theorem win_2b_8000020000008004 : Winning 29 0x2b 0x8000020000008004 :=
  nodePacked 51 4 false
    [(0x7ff06db17ff07fd0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x10000, .force 17 34 (.force 19 35 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 33 49 (.force 37 53 (.force 36 39 (.fork 48 18 24))))))))))),
    (0xe000e0000, .force 9 13 (.force 12 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 37 53 (.force 36 39 (.force 48 24 (.force 16 32 (.force 50 49 (.fork 26 14 31))))))))))),
    (0x104000000000, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x5000000000000, .force 34 17 (.force 35 19 (.force 32 33 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 25 (.force 21 55 (.force 42 46 (.fork 37 47 53)))))))))),
    (0x2000000000000, .force 17 34 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 25 38 (.force 21 29 (.force 53 37 (.force 42 59 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35)))))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8088020000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2800b_8808020000000004,
     True.intro⟩

public theorem win_2d_2010202 : Winning 29 0x2d 0x2010202 :=
  nodePacked 41 4 false
    [(0xffff0fffd1efdd0, .force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))),
    (0xf0000d0000a00000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 50 34 (.force 38 14 (.force 35 44 (.fork 51 19 49))))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.force 21 53 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_40000000c2 : Winning 29 0x2d 0x40000000c2 :=
  nodePacked 22 4 false
    [(0xffff0bfff1fff10, .force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0xa000030000a00000, .force 42 62 (.force 10 15 (.force 26 58 (.force 18 30 (.force 48 33 (.force 16 32 (.force 17 19 (.fork 34 50 51)))))))),
    (0x40000c0000000000, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x1000000000000000, .force 10 15 (.force 42 62 (.force 26 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_4000002042 : Winning 29 0x2d 0x4000002042 :=
  nodePacked 22 4 false
    [(0xffff8bfff0fdf90, .force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))),
    (0x3000030000900000, .force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))),
    (0xc000040000200000, .force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_14000000042 : Winning 29 0x2d 0x14000000042 :=
  nodePacked 22 4 false
    [(0x3fcffa9fff9f7010, .force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))),
    (0x2000000980, .force 10 15 (.force 42 62 (.force 21 63 (.force 26 58 (.force 18 30 (.force 48 33 (.fork 16 31 32))))))),
    (0xc030040000200200, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x8400, .force 42 62 (.force 21 63 (.force 37 53 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_20040000042 : Winning 29 0x2d 0x20040000042 :=
  nodePacked 21 4 false
    [(0x7fde70df3bde7b90, .force 37 53 (.force 15 10 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x8400, .force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47)))))))),
    (0x890084010000, .force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))),
    (0x21002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x40000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 26 48 (.force 31 16 (.fork 63 43 47)))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_204000000042 : Winning 29 0x2d 0x204000000042 :=
  nodePacked 22 4 false
    [(0xfffd8bfff0fff90, .force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41)))),
    (0x3000030000900000, .force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))),
    (0xc000040000200000, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_1000000100042 : Winning 29 0x2d 0x1000000100042 :=
  nodePacked 63 4 false
    [(0xffef0ffff0fff90, .force 42 21 (.force 22 62 (.force 43 23 (.fork 41 40 60)))),
    (0x7000070000600000, .force 15 10 (.force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x80000800000, .force 42 21 (.force 22 62 (.force 15 10 (.force 47 31 (.force 37 32 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2d_800004000000042 : Winning 29 0x2d 0x800004000000042 :=
  nodePacked 22 4 false
    [(0x7fff0bfff1fff90, .force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0xc0000c0000200000, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x3000030000800000, .force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_400000200140 : Winning 29 0x39 0x400000200140 :=
  nodePacked 48 1 false
    [(0xc000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff2bff0ffd0fe80, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x40000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 56 41 (.force 52 60 (.force 36 20 (.force 24 12 (.force 27 25 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 43 59 63))))))))))))),
    (0x200000000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))))]
    [2] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2000c8009_201000800420002),
     True.intro⟩

public theorem win_39_400000200180 : Winning 29 0x39 0x400000200180 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 15 10 (.force 26 37 (.force 22 30 (.force 14 38 (.force 12 13 (.force 36 24 (.force 20 52 (.fork 60 40 41))))))))))))),
    (0x4, .force 16 32 (.force 18 33 (.force 19 17 (.force 15 10 (.force 26 37 (.force 22 30 (.force 25 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0xfff0bff0ffd8fe40, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 49 51 (.force 10 15 (.force 14 6 (.force 26 38 (.force 42 58 (.fork 22 30 62))))))))),
    (0xe000e00060000, .force 1 2 (.force 32 16 (.force 9 13 (.force 12 6 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 15 10 (.force 37 26 (.fork 13 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_1020000001400 : Winning 29 0x39 0x1020000001400 :=
  nodePacked 21 1 false
    [(0x7f0ef12ffe0feb06, .force 6 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))),
    (0xc0, .force 2 1 (.force 53 37 (.force 42 63 (.force 22 62 (.force 20 23 (.force 55 38 (.fork 52 36 54))))))),
    (0xc008c000900000, .force 2 1 (.force 7 6 (.force 42 63 (.force 22 62 (.fork 37 52 53))))),
    (0x30000000400000, .force 2 1 (.force 7 6 (.force 11 15 (.force 63 42 (.force 43 23 (.force 59 27 (.fork 55 38 51))))))),
    (0x8000040000000000, .force 7 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_1020001001400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_1021000001400,
     True.intro⟩

public theorem win_39_10040000000042 : Winning 29 0x39 0x10040000000042 :=
  nodePacked 60 2 false
    [(0x450320224406cc84, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 21 55 (.fork 20 23 40))))))),
    (0xaaacd99dbbb93300, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x40024000400000, .force 12 8 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_10040000000082 : Winning 29 0x39 0x10040000000082 :=
  nodePacked 22 2 false
    [(0xe4e6b9b3edb7ec04, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0xb08404c12081340, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x20000000000, .force 12 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))),
    (0x1001000000000000, .force 12 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_10040000000180 : Winning 29 0x39 0x10040000000180 :=
  nodePacked 22 1 false
    [(0x308404c10087046, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x200, .force 1 2 (.force 41 60 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))),
    (0x1000000000400, .force 1 2 (.force 9 13 (.force 6 12 (.force 38 54 (.force 21 55 (.force 53 37 (.fork 41 60 61))))))),
    (0xe4e6b9b3edb78800, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x1000000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 51)))))))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000c9_80020004000810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000c9_180020000000810,
     True.intro⟩

public theorem win_39_10040002000100 : Winning 29 0x39 0x10040002000100 :=
  nodePacked 59 1 false
    [(0xf7effbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x40, .force 2 1 (.force 15 10 (.force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))))))),
    (0x8c00, .force 1 2 (.force 6 7 (.fork 9 12 13)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_188008008_842010080000,
     True.intro⟩

public theorem win_39_80000001000044 : Winning 29 0x39 0x80000001000044 :=
  nodePacked 21 1 false
    [(0x73067bde6ace3b82, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x479802184004000, .force 10 15 (.force 12 8 (.force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x8000, .force 12 8 (.force 63 42 (.force 23 43 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x800040010110000, .force 12 8 (.force 15 10 (.force 14 13 (.force 11 7 (.force 37 53 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 51 25 27))))))))),
    (0x8000000000000000, .force 12 8 (.force 15 10 (.force 14 13 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_80000001000444,
     True.intro⟩

public theorem win_39_80010001000100 : Winning 29 0x39 0x80010001000100 :=
  nodePacked 56 1 false
    [(0xfe7ffefffeff7206, .force 7 6 (.fork 15 10 11)),
    (0x40, .force 15 10 (.force 11 7 (.force 26 41 (.force 37 48 (.force 21 53 (.force 31 16 (.fork 63 42 47))))))),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 7 12)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100888008_e90000000,
     True.intro⟩

public theorem win_39_80040002000100 : Winning 29 0x39 0x80040002000100 :=
  nodePacked 59 1 false
    [(0xf77ffbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 7 12)))]
    [6, 7] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_188008088_842000810800),
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_188008008_842000090000,
     True.intro⟩

public theorem win_39_80100000000140 : Winning 29 0x39 0x80100000000140 :=
  nodePacked 21 1 false
    [(0x5000034800d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777e8b7ff0ffe80, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8808040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_80100000000180 : Winning 29 0x39 0x80100000000180 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 15 10 (.force 37 26 (.force 21 53 (.force 32 16 (.fork 42 47 63))))),
    (0xff70ef70ff78fe40, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_31009_100000180880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_31009_100000188080000,
     True.intro⟩

public theorem win_39_100000001200100 : Winning 29 0x39 0x100000001200100 :=
  nodePacked 40 1 false
    [(0xfefffefffedf7206, .force 7 6 (.fork 15 10 11)),
    (0x40, .force 15 10 (.force 60 20 (.force 22 41 (.force 30 45 (.force 26 18 (.force 37 48 (.fork 7 11 52))))))),
    (0x80, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.force 60 20 (.force 22 41 (.force 30 45 (.force 54 38 (.force 51 57 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 18 26 48))))))))))))),
    (0x8c00, .force 6 7 (.force 1 2 (.fork 9 12 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_810040000000100 : Winning 29 0x39 0x810040000000100 :=
  nodePacked 25 1 false
    [(0xf7effbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x8cc0, .force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.force 38 55 (.force 35 44 (.fork 51 12 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_4080000000000140 : Winning 29 0x39 0x4080000000000140 :=
  nodePacked 21 1 false
    [(0xb0002d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x77ff0fffd0ffe80, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x2000040000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x9800000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_39_4080000000000180 : Winning 29 0x39 0x4080000000000180 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xbf72ff70ff70fe40, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.fork 21 53 61))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_31009_4000000180880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_31009_4000000188080000,
     True.intro⟩

public theorem win_39_8000000000200140 : Winning 29 0x39 0x8000000000200140 :=
  nodePacked 48 1 false
    [(0x88c000d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x7772fff0ffd0fe80, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200000000, .force 2 1 (.force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 19 (.fork 34 50 51))))))))))]
    [2, 18] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_20046000c0_50020000100018),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_31009_8000000100240040,
     True.intro⟩

public theorem win_39_8000000000200180 : Winning 29 0x39 0x8000000000200180 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 50 2 (.force 15 10 (.force 26 37 (.force 22 30 (.force 14 38 (.force 12 13 (.force 36 24 (.force 20 52 (.fork 60 40 41))))))))))))),
    (0x4, .force 16 32 (.force 18 33 (.force 19 17 (.force 15 10 (.force 26 37 (.force 22 30 (.force 25 28 (.force 27 24 (.fork 51 35 39))))))))),
    (0x5ff2fdf0ffd0fe40, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 49 51 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))))),
    (0x200c020e000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 12 6 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 15 10 (.force 37 26 (.fork 13 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_59_800000002400100 : Winning 29 0x59 0x800000002400100 :=
  nodePacked 42 1 false
    [(0x10000000003206, .force 21 63 (.force 5 7 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x20000000a0, .force 2 1 (.force 10 14 (.force 26 58 (.force 21 63 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 38 46 55))))))))),
    (0xf7effbdfedb7cc00, .force 1 2 (.force 5 7 (.fork 9 12 13)))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200309_80024800000010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200309_80124000000010,
     True.intro⟩

public theorem win_59_800000002480000 : Winning 29 0x59 0x800000002480000 :=
  nodePacked 28 1 false
    [(0xf7fffbffedb7eca6, .fork 12 8 9),
    (0x1200, .force 2 1 (.force 10 14 (.fork 5 7 15))),
    (0x40000000000, .force 8 12 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1840c_2000000084200002,
     True.intro⟩

public theorem win_59_800000012400000 : Winning 29 0x59 0x800000012400000 :=
  nodePacked 19 1 false
    [(0xf7fffbffedb7eca6, .fork 12 8 9),
    (0x1200, .force 2 1 (.force 10 14 (.fork 5 7 15))),
    (0x40000000000, .force 8 12 (.force 2 1 (.force 10 14 (.fork 5 7 15))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100a9_100000084200800,
     True.intro⟩

public theorem win_69_14014 : Winning 29 0x69 0x14014 :=
  nodePacked 51 1 false
    [(0x7777f77777763302, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x8880088888888c80, .force 17 34 (.force 12 9 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_14084 : Winning 29 0x69 0x14084 :=
  nodePacked 21 1 false
    [(0x7777fbbbdddcac02, .force 42 63 (.force 12 9 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8888044422020110, .force 9 12 (.force 1 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x1200, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_100002012 : Winning 29 0x69 0x100002012 :=
  nodePacked 51 2 false
    [(0xedb5ed96fdb7cd84, .force 35 19 (.force 12 9 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x1242126002401200, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x800080000, .force 34 17 (.force 10 15 (.force 2 14 (.force 12 9 (.force 38 25 (.force 22 54 (.fork 42 46 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_100002082 : Winning 29 0x69 0x100002082 :=
  nodePacked 22 2 false
    [(0xedb7edbeedb7cd14, .force 12 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x248004012081200, .force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 2 62 (.fork 10 14 15)))))),
    (0x1000120000000000, .force 12 9 (.force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2000002012 : Winning 29 0x69 0x2000002012 :=
  nodePacked 51 2 false
    [(0x77f5770775775304, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x880008d088800880, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.fork 10 14 15)))))),
    (0x800000008400, .force 19 35 (.force 17 34 (.force 16 18 (.force 12 9 (.force 25 38 (.force 28 22 (.force 20 24 (.fork 60 40 44)))))))),
    (0x800080000, .force 17 34 (.force 15 10 (.force 11 7 (.force 12 9 (.force 25 38 (.force 21 29 (.force 42 63 (.force 59 8 (.fork 27 39 43)))))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_4004004080004,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_61009_4000004084004,
     True.intro⟩

public theorem win_69_6000000012 : Winning 29 0x69 0x6000000012 :=
  nodePacked 41 2 false
    [(0xe005600044006004, .force 9 12 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 10 11 15))))))),
    (0xf7a900fbb1f0b80, .force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))),
    (0x400, .force 9 12 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 57 25 (.force 51 54 (.force 19 35 (.force 17 34 (.force 16 18 (.force 26 31 (.force 56 11 (.fork 48 32 52))))))))))))),
    (0x1000, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 18 30 (.force 48 33 (.force 16 32 (.force 17 19 (.force 21 31 (.force 23 20 (.fork 63 42 43))))))))))),
    (0x8000, .force 9 12 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 11 10 (.fork 56 24 26)))))))),
    (0x1000000000400000, .force 9 12 (.force 25 57 (.force 10 15 (.force 8 11 (.force 42 59 (.force 43 40 (.fork 63 21 23))))))),
    (0xd0000800000, .force 60 22 (.force 12 9 (.force 44 28 (.force 15 10 (.force 45 30 (.force 13 14 (.force 29 61 (.fork 46 47 63))))))))]
    [21, 36, 39, 55] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200609_20006000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200609_e000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200609_7000802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200609_100000006000802,
     True.intro⟩

public theorem win_69_7000000002 : Winning 29 0x69 0x7000000002 :=
  nodePacked 39 2 false
    [(0xffffff0fffffec04, .force 12 9 (.fork 4 7 8)),
    (0x10, .force 15 10 (.force 51 27 (.force 35 19 (.force 43 47 (.force 34 17 (.force 23 63 (.fork 7 11 55))))))),
    (0x1300, .force 15 10 (.force 51 27 (.force 35 19 (.force 43 47 (.force 34 17 (.force 23 63 (.fork 7 4 11)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_28228_22200082,
     True.intro⟩

public theorem win_69_7000000004 : Winning 29 0x69 0x7000000004 :=
  nodePacked 39 1 false
    [(0xffffff0fffffec02, .force 12 9 (.fork 4 7 8)),
    (0x90, .force 15 10 (.force 9 12 (.force 1 13 (.force 51 27 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0x1300, .force 15 10 (.fork 7 4 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_10000004014 : Winning 29 0x69 0x10000004014 :=
  nodePacked 21 1 false
    [(0x7bde7adf7bde3b82, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8000040000000000, .force 9 12 (.force 1 13 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_10000004084 : Winning 29 0x69 0x10000004084 :=
  nodePacked 21 1 false
    [(0x7bde7adf7bde3b12, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8000040000000000, .force 9 12 (.force 1 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_1002000008800 : Winning 29 0x69 0x1002000008800 :=
  nodePacked 26 1 false
    [(0x2006, .force 12 9 (.fork 4 7 8)),
    (0xfffeffdffbff4590, .force 1 2 (.fork 9 12 13)),
    (0x200, .force 2 1 (.force 10 14 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62))))))),
    (0x1000, .force 2 1 (.force 14 10 (.force 38 50 (.force 22 54 (.force 30 18 (.fork 62 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_69_2002000002002 : Winning 29 0x69 0x2002000002002 :=
  nodePacked 25 2 false
    [(0xfffdffddfdfd5304, .force 15 10 (.fork 7 4 11)),
    (0x8c90, .force 12 9 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208448_80004000800090,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208448_8000c000000090,
     True.intro⟩

public theorem win_99_2000400042 : Winning 29 0x99 0x2000400042 :=
  nodePacked 38 2 false
    [(0x57577517fd1fee04, .force 12 8 (.force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59))))),
    (0x200020, .force 12 8 (.force 15 11 (.force 51 25 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))),
    (0x1100, .force 15 11 (.force 10 5 (.force 21 55 (.force 42 63 (.force 26 58 (.force 14 50 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 46 51))))))))))),
    (0x28280a8800800000, .force 12 8 (.force 15 11 (.force 14 13 (.force 21 55 (.force 26 50 (.force 31 16 (.fork 63 42 47))))))),
    (0x800002000000, .force 12 8 (.force 15 11 (.force 10 5 (.force 21 55 (.force 42 63 (.force 26 58 (.fork 14 13 50))))))),
    (0x8080000000000000, .force 12 8 (.force 15 11 (.force 10 5 (.force 51 25 (.force 39 27 (.force 34 17 (.force 42 46 (.force 26 58 (.fork 14 13 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_99_2000400044 : Winning 29 0x99 0x2000400044 :=
  nodePacked 38 1 false
    [(0x3777bb9bfd9daa22, .force 12 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x1100, .force 15 11 (.force 10 5 (.force 21 55 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 50 14 (.force 33 18 (.force 51 49 (.fork 34 17 46))))))))))),
    (0x400402020000, .force 12 8 (.force 15 11 (.force 10 5 (.force 21 55 (.force 42 63 (.force 26 58 (.fork 14 13 50))))))),
    (0x200000, .force 12 8 (.force 15 11 (.force 51 25 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))),
    (0x808000000000000, .force 12 8 (.force 15 11 (.force 14 13 (.force 10 5 (.force 21 55 (.force 26 50 (.fork 42 58 63))))))),
    (0x8080000000000000, .force 12 8 (.force 15 11 (.force 14 13 (.force 10 5 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25))))))))]
    [10, 14, 42, 62] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209090_2000402220,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209090_2000402022,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209090_2002402020,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209090_2002000402020,
     True.intro⟩

public theorem win_99_2000400120 : Winning 29 0x99 0x2000400120 :=
  nodePacked 21 1 false
    [(0x377f701efd1ffe42, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x4000830102000004, .force 15 11 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59))))),
    (0x800088000800000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 51 19 (.fork 34 17 46))))))),
    (0x4000000000, .force 2 1 (.force 15 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000040000000000, .force 2 1 (.force 15 11 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x80000000000000, .force 1 2 (.force 11 15 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 9 57 (.force 12 6 (.fork 24 27 36))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_99_2000400140 : Winning 29 0x99 0x2000400140 :=
  nodePacked 51 1 false
    [(0x7000712060006, .force 15 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0xffb0ff90edb1fe20, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))]
    [35, 38, 54] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_91009_804220100,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_91009_806220000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_91009_824220000,
     True.intro⟩

public theorem win_99_2000400500 : Winning 29 0x99 0x2000400500 :=
  nodePacked 51 1 false
    [(0x7000f12060006, .force 6 5 (.force 9 12 (.force 15 11 (.force 39 27 (.force 55 23 (.force 21 38 (.fork 63 42 59))))))),
    (0xfff0ffd0edb1f060, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x200, .force 11 15 (.force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48)))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 6 5 (.force 9 12 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_91009_b04200000,
     True.intro⟩

public theorem win_99_2000400900 : Winning 29 0x99 0x2000400900 :=
  nodePacked 21 1 false
    [(0x377f701ef51ff062, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x40008b8108800004, .force 6 5 (.force 42 63 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 9 25)))))),
    (0x2000000, .force 6 5 (.force 2 1 (.force 42 63 (.force 38 55 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x80004000000000, .force 2 1 (.force 6 5 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))),
    (0x8800000000000000, .force 1 2 (.force 6 5 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))]
    [9, 10, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_2000400b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_2000400d00,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20024024bb_12024000208b44)))))),
     True.intro⟩

public theorem win_99_2000408100 : Winning 29 0x99 0x2000408100 :=
  nodePacked 21 1 false
    [(0x377e701ef91f7e62, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x40000b8100800004, .force 42 63 (.force 6 5 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 9 25)))))),
    (0x2000000, .force 6 5 (.force 12 9 (.force 55 38 (.force 63 42 (.force 59 51 (.fork 23 39 43)))))),
    (0x80004000000000, .force 1 2 (.force 6 5 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x8800800000000000, .force 1 2 (.force 6 5 (.force 12 9 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [26, 42, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_2004408100,
     moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20024024bb_12024000209a44)))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200099_1002000408100,
     True.intro⟩

public theorem win_99_24000200002 : Winning 29 0x99 0x24000200002 :=
  nodePacked 61 2 false
    [(0xdfffedb7ffdfec04, .force 12 8 (.fork 6 5 9)),
    (0x60, .force 12 8 (.force 15 11 (.force 13 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))))),
    (0x1300, .force 15 11 (.fork 5 6 10))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400440_1000001041008,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204400440_1001000041008,
     True.intro⟩

public theorem win_99_10002000400020 : Winning 29 0x99 0x10002000400020 :=
  nodePacked 21 1 false
    [(0x3f6f701eff1fff42, .force 63 42 (.force 23 43 (.fork 55 38 39))),
    (0x40008b8100800004, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80004000000000, .force 1 2 (.force 8 12 (.force 11 15 (.force 9 10 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x40000000000, .force 11 15 (.force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.fork 1 2 61))))))),
    (0x8000000000000000, .force 1 2 (.force 11 15 (.force 12 8 (.force 9 6 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_99_10002000400040 : Winning 29 0x99 0x10002000400040 :=
  nodePacked 38 1 false
    [(0x7707bb9bfd9dee26, .force 12 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x2001100, .force 15 11 (.force 10 5 (.force 2 1 (.force 21 55 (.force 42 63 (.force 26 58 (.force 50 14 (.fork 34 18 46)))))))),
    (0x808400400020000, .force 12 8 (.force 15 11 (.force 14 13 (.force 10 5 (.force 21 55 (.force 26 50 (.fork 42 58 63))))))),
    (0x80e0040000200000, .force 12 8 (.force 15 11 (.force 14 13 (.force 2 1 (.force 50 26 (.force 18 34 (.force 48 33 (.fork 51 25 49))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
