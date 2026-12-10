module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_1048000000001000 : Winning 29 0x200029 0x1048000000001000 :=
  nodePacked 57 1 false
    [(0x2000020000000006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xcd95ed9feddfefd0, .force 1 2 (.force 61 41 (.fork 53 37 49))),
    (0x22002000000000, .force 1 2 (.force 41 61 (.fork 9 13 25)))]
    [25, 28, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_842000200001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_842000200020,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_8000842000200000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_20842000200000,
     True.intro⟩

public theorem win_200029_1101000000000010 : Winning 29 0x200029 0x1101000000000010 :=
  nodePacked 52 1 false
    [(0x6aceffdfff9f7346, .force 37 53 (.force 7 22 (.fork 15 10 11))),
    (0x8400000000400480, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20002000008800, .force 1 2 (.force 9 13 (.force 41 61 (.force 12 6 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1101000000001000 : Winning 29 0x200029 0x1101000000001000 :=
  nodePacked 52 1 false
    [(0x6ecee3cfee0fef56, .force 63 42 (.force 37 53 (.force 22 7 (.fork 23 20 43)))),
    (0x80000c0000d00080, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))))]
    [24, 28, 36, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_9000a00000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_b000800000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_9000800040008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_d000800000008,
     True.intro⟩

public theorem win_200029_1101000000040000 : Winning 29 0x200029 0x1101000000040000 :=
  nodePacked 52 1 false
    [(0x6ecef3dfff0bff56, .force 63 42 (.force 37 53 (.force 22 7 (.fork 23 20 43)))),
    (0x80200c2000d00080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1101000200000000 : Winning 29 0x200029 0x1101000200000000 :=
  nodePacked 52 1 false
    [(0x6ecef3ddff0fff56, .force 63 42 (.force 37 53 (.force 22 7 (.fork 23 20 43)))),
    (0x80200c2000d00080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1101020000000000 : Winning 29 0x200029 0x1101020000000000 :=
  nodePacked 52 1 false
    [(0x6ecef0dffb0ff756, .force 63 42 (.force 37 53 (.force 22 7 (.fork 23 20 43)))),
    (0x80200d2000d00080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_8104800000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_381001_8024800000008,
     True.intro⟩

public theorem win_200029_1208000000000004 : Winning 29 0x200029 0x1208000000000004 :=
  nodePacked 54 1 false
    [(0xed87ff9ffd9f2002, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.fork 37 52 53))))),
    (0x10004002405bd0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x20002000008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 6 38 (.force 4 7 (.fork 12 8 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1208000000000040 : Winning 29 0x200029 0x1208000000000040 :=
  nodePacked 54 1 false
    [(0x1147bde7bde7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0xcc80840084008000, .force 1 2 (.force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x2023002100010000, .force 2 1 (.force 10 15 (.force 42 63 (.force 62 22 (.fork 58 26 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1208000000000400 : Winning 29 0x200029 0x1208000000000400 :=
  nodePacked 54 1 false
    [(0x8010001200f206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 38)))))),
    (0x40004000d0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0xed37efbfed9f0900, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 22 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1208000000001000 : Winning 29 0x200029 0x1208000000001000 :=
  nodePacked 54 1 false
    [(0xed07ef9feddf2002, .force 53 37 (.force 15 10 (.force 7 11 (.force 4 6 (.fork 55 38 52))))),
    (0x80000000008404, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 38)))))),
    (0x30002000004bd0, .force 2 1 (.force 42 63 (.force 62 22 (.force 58 50 (.fork 10 15 26)))))]
    [25, 28, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_808044002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_800044402000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_800044002001000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_800444002000000,
     True.intro⟩

public theorem win_200029_2000002002002000 : Winning 29 0x200029 0x2000002002002000 :=
  nodePacked 49 1 false
    [(0x200020000000206, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdfdd8dddd0fddd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd000050200d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2022002002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2202002002000000,
     True.intro⟩

public theorem win_200029_2000002020002000 : Winning 29 0x200029 0x2000002020002000 :=
  nodePacked 45 1 false
    [(0xcffddcdf0d0f5bd6, .force 15 10 (.force 60 30 (.force 20 40 (.fork 22 23 41)))),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x10000300d0d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10440000c_8000e00000001,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10440000c_e00020001,
     True.intro⟩

public theorem win_200029_2000004004004000 : Winning 29 0x200029 0x2000004004004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x10000000000bfd0, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xdafbf9bffbdf0000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13))))),
    (0x400060000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000008008008000 : Winning 29 0x200029 0x2000008008008000 :=
  nodePacked 51 1 false
    [(0x80204022007756, .force 34 17 (.force 37 53 (.force 35 19 (.force 42 63 (.fork 32 33 47))))),
    (0xdf77df3fd5df0880, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 25 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000202000002000 : Winning 29 0x200029 0x2000202000002000 :=
  nodePacked 29 1 false
    [(0x5ffd0998dddfcc06, .force 63 42 (.force 12 46 (.force 6 9 (.fork 4 7 8)))),
    (0x20000000013d0, .force 25 17 (.force 63 42 (.force 23 43 (.force 22 20 (.force 28 19 (.force 31 30 (.fork 15 10 47))))))),
    (0x8000d44500000000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [25, 33, 41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_10005000200010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1000d000000010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_10007000000010,
     True.intro⟩

public theorem win_200029_2000202020000000 : Winning 29 0x200029 0x2000202020000000 :=
  nodePacked 13 1 false
    [(0x206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xdfffdddddfdfddd0, .fork 1 2 9)]
    [33, 41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_8000b000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_8000e000800000,
     True.intro⟩

public theorem win_200029_2001000001001000 : Winning 29 0x200029 0x2001000001001000 :=
  nodePacked 36 1 false
    [(0x5000470020d00006, .force 15 10 (.force 37 53 (.force 38 39 (.force 7 11 (.fork 4 6 55))))),
    (0xbdeb8efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8420000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 52 20 (.fork 37 22 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2001001000001000 : Winning 29 0x200029 0x2001001000001000 :=
  nodePacked 24 1 false
    [(0x5020400020500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xbdeb8efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x30000800000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x40000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x8400000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 19 35 (.force 16 18 (.force 28 20 (.fork 25 22 29)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2002002000002000 : Winning 29 0x200029 0x2002002000002000 :=
  nodePacked 25 1 false
    [(0xd000070200d20002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 51))))),
    (0x200000000004, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0xdddd8dddd0ddfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [29, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_90002000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_b0002000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_d0002000000080,
     True.intro⟩

public theorem win_200029_2004004004000000 : Winning 29 0x200029 0x2004004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xdffbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2008000002001000 : Winning 29 0x200029 0x2008000002001000 :=
  nodePacked 38 1 false
    [(0xdf77ffbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000000b90, .force 2 1 (.force 10 15 (.force 14 6 (.force 26 50 (.fork 42 58 63))))),
    (0x8440, .force 55 4 (.force 63 42 (.force 23 43 (.force 39 7 (.fork 37 36 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2008000008008000 : Winning 29 0x200029 0x2008000008008000 :=
  nodePacked 39 1 false
    [(0x80000000000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 48 58 (.force 35 47 (.force 32 16 (.fork 33 18 34))))))),
    (0x777787f770f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd800870080d00000, .force 1 2 (.force 37 53 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 36 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2008004000001000 : Winning 29 0x200029 0x2008004000001000 :=
  nodePacked 25 1 false
    [(0x22002000002206, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47))))))),
    (0xdfd5ff9ffddfcdd0, .force 1 2 (.force 13 9 (.fork 37 49 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2008008000008000 : Winning 29 0x200029 0x2008008000008000 :=
  nodePacked 27 1 false
    [(0x5bd6705673567bd6, .force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58)))))),
    (0x80000c0000000400, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.force 31 26 (.force 23 19 (.force 22 20 (.fork 41 45 60))))))))))),
    (0x421832984090000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59))))))),
    (0x800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2022000000000100 : Winning 29 0x200029 0x2022000000000100 :=
  nodePacked 57 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x20202200bed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xdddddfdfdddf4000, .force 1 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2022000000001000 : Winning 29 0x200029 0x2022000000001000 :=
  nodePacked 57 1 false
    [(0x5001420020000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x9dcb8fddf0defd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x10200d20000, .force 1 2 (.force 9 13 (.force 25 41 (.force 42 63 (.force 8 59 (.fork 10 11 15)))))),
    (0x8400040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 2 1 (.force 55 38 (.force 23 39 (.force 22 20 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2220000000000100 : Winning 29 0x200029 0x2220000000000100 :=
  nodePacked 49 1 false
    [(0x20002206, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xddddffdddddddcd0, .force 1 2 (.force 17 33 (.force 25 29 (.fork 13 9 37)))),
    (0x2202020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2220000000001000 : Winning 29 0x200029 0x2220000000001000 :=
  nodePacked 49 1 false
    [(0x2222022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xddddffddddddcdd0, .force 1 2 (.force 17 33 (.force 13 9 (.fork 25 29 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2220000000008000 : Winning 29 0x200029 0x2220000000008000 :=
  nodePacked 49 1 false
    [(0xddddffdddddd5dd0, .force 1 2 (.force 17 33 (.force 25 29 (.fork 13 9 37)))),
    (0x2000200, .force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59)))))))))),
    (0x2220022000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2008200020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2008200020000004,
     True.intro⟩

public theorem win_200029_4000000000070000 : Winning 29 0x200029 0x4000000000070000 :=
  nodePacked 19 1 false
    [(0x3ff7737777507bd6, .force 51 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x8400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x80088c8888800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000000000b0000 : Winning 29 0x200029 0x40000000000b0000 :=
  nodePacked 18 1 false
    [(0xbfdeffddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4008000002001000 : Winning 29 0x200029 0x4008000002001000 :=
  nodePacked 38 1 false
    [(0xbf77ffbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008cd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x300, .force 4 55 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4008004000001000 : Winning 29 0x200029 0x4008004000001000 :=
  nodePacked 25 1 false
    [(0x2027202220022002, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 31 27 47))))))),
    (0x4, .force 29 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x9fd0df9dddddcdd0, .force 29 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 9))))),
    (0x200, .force 29 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4044002000000000 : Winning 29 0x200029 0x4044002000000000 :=
  nodePacked 58 1 false
    [(0x3bbafbdffbdf7bd6, .force 10 15 (.fork 42 26 63)),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8001040004000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4044800000000000 : Winning 29 0x200029 0x4044800000000000 :=
  nodePacked 58 1 false
    [(0x3b9a7bdeffdfffd6, .force 53 37 (.fork 63 42 48)),
    (0x8021042100000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4064000000000000 : Winning 29 0x200029 0x4064000000000000 :=
  nodePacked 58 1 false
    [(0x3b0bfbfffbdf7bd6, .force 10 15 (.fork 42 26 63)),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040004000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_880e00000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_808e00000000,
     True.intro⟩

public theorem win_200029_4404002000000000 : Winning 29 0x200029 0x4404002000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 23 20 (.fork 63 42 43)))))),
    (0xbbb70defb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x4000400, .force 1 2 (.force 42 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xb0008f0100d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4404800000000000 : Winning 29 0x200029 0x4404800000000000 :=
  nodePacked 54 1 false
    [(0xbb0b7b9efbdf7006, .force 15 10 (.force 7 11 (.force 53 37 (.force 55 52 (.fork 4 6 38))))),
    (0xb0004104008dd0, .force 1 2 (.force 41 61 (.force 9 13 (.force 57 25 (.fork 60 22 51))))),
    (0x42000000200, .force 2 1 (.force 10 15 (.force 6 14 (.force 38 22 (.fork 4 7 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4424000000000000 : Winning 29 0x200029 0x4424000000000000 :=
  nodePacked 54 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.force 22 38 (.force 20 23 (.fork 60 40 41)))))),
    (0xb9bf0fffb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x4000400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 22 55))))),
    (0x30000f0000d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600188_100030001000800,
     True.intro⟩

public theorem win_200029_4440002000000000 : Winning 29 0x200029 0x4440002000000000 :=
  nodePacked 50 1 false
    [(0x2, .force 42 63 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 14 26 (.fork 12 8 13))))))),
    (0x4, .force 42 63 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.fork 40 20 43))))))))),
    (0x140004000d3d0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x4000400, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xbbbabfdfbbdf2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4440800000000000 : Winning 29 0x200029 0x4440800000000000 :=
  nodePacked 50 1 false
    [(0x206, .force 37 53 (.force 15 10 (.force 48 26 (.force 42 63 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 51 34 49)))))))),
    (0x80004000c000d5d0, .force 53 37 (.force 1 2 (.force 61 41 (.force 49 57 (.force 33 17 (.fork 48 18 51)))))),
    (0x3bbb3fff3fdf2800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000007000000 : Winning 29 0x200029 0x8000000007000000 :=
  nodePacked 27 1 false
    [(0x2346, .force 15 10 (.force 37 53 (.force 39 51 (.force 38 36 (.force 55 4 (.fork 7 11 23)))))),
    (0x9c10, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x7ffdffdff0df0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x2002000004000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800000000b000000 : Winning 29 0x200029 0x800000000b000000 :=
  nodePacked 26 1 false
    [(0x7fdeffdff0df7bd6, .force 15 10 (.fork 37 48 53)),
    (0x8400, .force 1 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))),
    (0x21002000000000, .force 1 2 (.force 15 10 (.force 11 7 (.fork 41 56 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000021001000 : Winning 29 0x200029 0x8000000021001000 :=
  nodePacked 46 1 false
    [(0x7202220202022006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x9dc9dcddcddcdd0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0x420002000000200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_800842000000100,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_800842002000000,
     True.intro⟩

public theorem win_200029_8000000024001000 : Winning 29 0x200029 0x8000000024001000 :=
  nodePacked 46 1 false
    [(0x220a20420b022006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x59d49d9dd0ddcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x420000000000200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41))))))),
    (0x1002000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 42 34 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_1008842000000000,
     True.intro⟩

public theorem win_200029_8000000800008002 : Winning 29 0x200029 0x8000000800008002 :=
  nodePacked 4 2 false
    [(0x7fff7ff77fdf6c04, .force 6 7 (.fork 12 8 9)),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 12 8 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0x80, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x1300, .force 7 6 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_8000000880008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_8000800800008002,
     True.intro⟩

public theorem win_200029_8000000800008004 : Winning 29 0x200029 0x8000000800008004 :=
  nodePacked 4 1 false
    [(0x7fff7ff77fdf6c02, .force 6 7 (.fork 12 8 9)),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 12 8 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))),
    (0x80, .force 12 8 (.force 9 6 (.force 1 13 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x1300, .force 6 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_8000000880008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200039_8000800800008004,
     True.intro⟩

public theorem win_200029_800000080000a000 : Winning 29 0x200029 0x800000080000a000 :=
  nodePacked 12 1 false
    [(0x7fff7ff77fdf4c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 40 20 (.force 42 43 (.force 44 28 (.fork 32 36 47)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_800000088000a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_800080080000a000,
     True.intro⟩

public theorem win_200029_8000000880008000 : Winning 29 0x200029 0x8000000880008000 :=
  nodePacked 47 1 false
    [(0x2, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 6 7 (.fork 12 8 9))))))))))),
    (0x4, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x4bde59d43fd07fd0, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x4210423400f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x3000220000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000001000100010 : Winning 29 0x200029 0x8000001000100010 :=
  nodePacked 52 1 false
    [(0x7fcfffcfff8f7046, .force 15 10 (.force 7 11 (.fork 37 22 53))),
    (0x408d80, .force 37 53 (.force 1 2 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x20002000000200, .force 1 2 (.force 41 61 (.force 60 22 (.force 15 10 (.force 11 7 (.fork 56 26 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000001001001000 : Winning 29 0x200029 0x8000001001001000 :=
  nodePacked 48 1 false
    [(0x7fdebfcfdadf6bd6, .force 37 53 (.fork 15 10 26)),
    (0x20002004008400, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8021001001000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8401001001000000,
     True.intro⟩

public theorem win_200029_8000002001000002 : Winning 29 0x200029 0x8000002001000002 :=
  nodePacked 22 2 false
    [(0x6ffffcdffe0fffd4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 16 31 (.force 18 30 (.fork 48 32 33))))))),
    (0x1000030000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000002001000004 : Winning 29 0x200029 0x8000002001000004 :=
  nodePacked 22 1 false
    [(0x6ffffcdffe0fffd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 41 60 61)))))),
    (0x1000030000000000, .force 23 20 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000010001000100 : Winning 29 0x200029 0x8000010001000100 :=
  nodePacked 56 1 false
    [(0x7adefcdffadf7256, .force 37 53 (.force 15 10 (.force 11 7 (.fork 26 41 48)))),
    (0x8c80, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x421022004000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000020004001000 : Winning 29 0x200029 0x8000020004001000 :=
  nodePacked 17 1 false
    [(0x3000000000006, .force 15 10 (.force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.force 22 20 (.fork 25 28 29))))))),
    (0x7adcbddfd9ddc5d0, .force 37 53 (.force 1 2 (.force 13 9 (.fork 25 29 49)))),
    (0x420002002002200, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000000, .force 29 25 (.force 1 2 (.force 9 13 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [11, 29, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220029_8000020004001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220029_8000020024001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_8001124000000000,
     True.intro⟩

public theorem win_200029_8000400001001000 : Winning 29 0x200029 0x8000400001001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25))))))),
    (0x5ffe9defdedfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1000010400020001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1008010000020001,
     True.intro⟩

public theorem win_200029_8000400004001000 : Winning 29 0x200029 0x8000400004001000 :=
  nodePacked 29 1 false
    [(0x2000200000002002, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x5fff9dffdbdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45))),
    (0x200, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 41))))),
    (0x20000000000, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000800800008000 : Winning 29 0x200029 0x8000800800008000 :=
  nodePacked 31 1 false
    [(0x4, .force 16 26 (.force 48 32 (.force 37 53 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x59dc55575ddd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2620220022002200, .force 2 1 (.force 16 26 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))),
    (0x3002000020000, .force 26 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [1, 39, 43] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_440040004100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_444040004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_4440040004000000,
     True.intro⟩

public theorem win_200029_8001000001001000 : Winning 29 0x200029 0x8001000001001000 :=
  nodePacked 36 1 false
    [(0x2602220202022002, .force 53 37 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 20 (.fork 55 38 54)))))),
    (0x59dc9dcddcddcdd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2000000200, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 15 10 (.force 4 52 (.fork 7 6 11)))))))]
    [2, 29, 46, 53] (by decide +kernel)
    ⟨moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_603011_2042002800100),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_8021000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_8401000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_8001000200800008,
     True.intro⟩

public theorem win_200029_8004004000004000 : Winning 29 0x200029 0x8004004000004000 :=
  nodePacked 26 1 false
    [(0x7fda7f9e7bde3fd6, .force 16 31 (.force 48 32 (.fork 37 15 53))),
    (0x21802180018000, .force 1 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 40 20 (.force 24 8 (.force 25 27 (.fork 9 13 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8004004004000000 : Winning 29 0x200029 0x8004004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0x7ffbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8010000000100010 : Winning 29 0x200029 0x8010000000100010 :=
  nodePacked 36 1 false
    [(0x2200220220020206, .force 37 53 (.force 38 39 (.force 15 10 (.force 48 26 (.force 12 24 (.force 25 51 (.fork 13 14 49))))))),
    (0x5dcdddcdddcdddc0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x22002002002000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8020000000000102 : Winning 29 0x200029 0x8020000000000102 :=
  nodePacked 51 2 false
    [(0x7bd6bbbbdddd6004, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 7 4 (.fork 15 10 11)))))),
    (0x444022001ad0, .force 19 35 (.force 17 34 (.force 16 18 (.force 31 26 (.force 27 23 (.fork 15 10 39)))))),
    (0x8400, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x400020000, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 25 24 28)))))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000120001002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000400120000002,
     True.intro⟩

public theorem win_200029_8020000000000104 : Winning 29 0x200029 0x8020000000000104 :=
  nodePacked 48 1 false
    [(0x7fdeffde7bde7ad2, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))),
    (0x180010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
