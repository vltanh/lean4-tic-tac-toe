module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208408_20002000004020 : Winning 29 0x208408 0x20002000004020 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x7bdf7bdf7bde3bd6, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 23 43 (.force 42 0 (.force 22 20 (.force 62 2 (.fork 60 41 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20002000400080 : Winning 29 0x208408 0x20002000400080 :=
  nodePacked 52 0 false
    [(0x8ccf0de7b8e7b00, .force 0 5 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 48 56 (.force 16 32 (.fork 26 31 58))))))))),
    (0x7703030104110000, .force 0 5 (.force 2 1 (.force 6 14 (.force 9 12 (.force 11 8 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))))),
    (0x80080000000, .force 0 5 (.force 2 1 (.force 6 14 (.force 9 12 (.force 8 11 (.force 42 63 (.force 59 25 (.force 58 26 (.force 56 57 (.force 60 48 (.fork 40 20 24)))))))))))]
    [0, 1, 2, 4, 5, 6, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284400001_1000100240008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284400001_1000100140008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284400001_1000100840008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284400001_1000100060008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284400001_1000100050008,
     moveForcesPacked 0 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284600001_10001000d0008),
     moveForcesPacked 0 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284e00001_8001000100150008)),
     moveForcesPacked 0 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_284600001_1040100050008),
     True.intro⟩

public theorem win_208408_20042000000020 : Winning 29 0x208408 0x20042000000020 :=
  nodePacked 12 0 false
    [(0x8ccf08ce8ccf6007, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2))]
    [6, 9, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_20042000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_20042000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_20042100000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_20842000000020,
     True.intro⟩

public theorem win_208408_20042000000080 : Winning 29 0x208408 0x20042000000080 :=
  nodePacked 22 0 false
    [(0x2000000000000056, .force 20 23 (.force 60 41 (.fork 0 5 40))),
    (0x20, .force 41 60 (.force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0xcfdf79deff9f7b00, .force 0 5 (.force 1 2 (.fork 41 60 61))),
    (0x1000000000000000, .force 0 5 (.force 2 1 (.force 6 14 (.force 23 20 (.force 38 54 (.force 55 4 (.force 63 43 (.force 51 59 (.fork 12 9 25)))))))))]
    [0, 32, 41, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40024000000018,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40024800000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40064000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40124000000010,
     True.intro⟩

public theorem win_208408_30002000000020 : Winning 29 0x208408 0x30002000000020 :=
  nodePacked 22 0 false
    [(0x5401230200000007, .force 7 11 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))),
    (0x2b0ed8ddff0f7bd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x8000040000900000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 41 60 (.fork 1 0 61))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_e0004000000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_d0004000000040,
     True.intro⟩

public theorem win_208408_30002000000080 : Winning 29 0x208408 0x30002000000080 :=
  nodePacked 22 0 false
    [(0x21, .force 60 41 (.force 23 20 (.force 63 43 (.force 31 47 (.force 26 16 (.fork 30 18 45)))))),
    (0xef0fdc5dff0f7b56, .force 20 23 (.force 60 41 (.fork 0 5 40))),
    (0x1000238200900000, .force 0 5 (.force 42 63 (.fork 2 1 62)))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_e0004000000010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_d0004000000010,
     True.intro⟩

public theorem win_208408_800002020000020 : Winning 29 0x208408 0x800002020000020 :=
  nodePacked 22 0 false
    [(0x7000260000002007, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0x7ffd1dfdf0f5bd0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x8000080000900000, .force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000002000000021 : Winning 29 0x208408 0x2000002000000021 :=
  nodePacked 26 1 false
    [(0x5776735e73567356, .force 7 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0x800000008000880, .force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 60 41 (.fork 30 18 45)))))),
    (0x8089888180890000, .force 42 58 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 56 40 41)))))),
    (0x40000000000, .force 31 16 (.force 11 7 (.force 9 8 (.force 41 56 (.force 22 60 (.force 30 18 (.force 28 29 (.fork 25 19 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000002000000022 : Winning 29 0x208408 0x2000002000000022 :=
  nodePacked 9 0 false
    [(0xdfffffdfffdf7055, .fork 11 7 8),
    (0x80, .force 8 11 (.force 12 6 (.force 4 0 (.force 14 13 (.force 38 55 (.force 26 50 (.force 42 58 (.fork 25 51 59))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2000002000000122,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208608_2000002000000822,
     True.intro⟩

public theorem win_208408_2000002000000024 : Winning 29 0x208408 0x2000002000000024 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x5bff7bdf7bde7bd2, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000002000000030 : Winning 29 0x208408 0x2000002000000030 :=
  nodePacked 2 0 false
    [(0xdfefffdfff9f2003, .force 6 14 (.force 11 7 (.fork 9 8 12))),
    (0x404040, .force 7 11 (.force 0 1 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x10000000001980, .force 6 14 (.force 0 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x200, .force 7 11 (.force 14 6 (.force 0 1 (.force 13 12 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_20000020000000a0 : Winning 29 0x208408 0x20000020000000a0 :=
  nodePacked 22 0 false
    [(0x1000010000000001, .force 23 20 (.force 63 43 (.force 31 47 (.force 19 27 (.force 25 28 (.force 16 26 (.fork 17 18 29))))))),
    (0x4bff72df7b0e7b06, .force 23 20 (.force 63 43 (.force 42 0 (.force 26 58 (.fork 31 16 47))))),
    (0x400880084010000, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x8000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45)))))))]
    [4, 6, 20, 23, 42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_40000040000000d0,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4000004000000070,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4000004000800050,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4000004000100050,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_4000024000000050,
     True.intro⟩

public theorem win_208408_2000002000000120 : Winning 29 0x208408 0x2000002000000120 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x5bff7bde7bde7ad6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000002000000220 : Winning 29 0x208408 0x2000002000000220 :=
  nodePacked 0 1 false
    [(0x57f7735777575154, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x808888008880880, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.fork 2 1 62))))))),
    (0x880002000, .force 1 2 (.force 11 7 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))))]
    [1, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208409_2000002000000222,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20840b_2000042000000224),
     moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208489_a000002000000a20),
     True.intro⟩

public theorem win_208408_2000002000000820 : Winning 29 0x208408 0x2000002000000820 :=
  nodePacked 63 0 false
    [(0x400000004000001, .force 31 47 (.force 23 43 (.force 27 19 (.force 39 51 (.force 55 7 (.force 22 20 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))))))),
    (0x5bff7bdf7bde73d6, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080010000, .force 23 43 (.force 22 20 (.force 42 0 (.force 26 58 (.force 30 18 (.fork 60 41 45))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 47 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204008089_2080440802),
     True.intro⟩

public theorem win_208408_2000002000001020 : Winning 29 0x208408 0x2000002000001020 :=
  nodePacked 63 0 false
    [(0x400040104010001, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x5bff7bde7bde6bd6, .force 31 47 (.force 26 16 (.fork 42 0 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000002000004020 : Winning 29 0x208408 0x2000002000004020 :=
  nodePacked 63 0 false
    [(0x400040004010001, .force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x5bff7bdf7bde3bd6, .force 31 47 (.force 42 0 (.fork 26 16 58))),
    (0x800080000000, .force 43 23 (.force 42 0 (.force 41 40 (.force 26 58 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_2000042000000020 : Winning 29 0x208408 0x2000042000000020 :=
  nodePacked 51 0 false
    [(0x57777356f7577357, .force 7 11 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x880000000000880, .force 19 35 (.force 27 39 (.force 23 31 (.force 22 20 (.force 25 28 (.force 38 12 (.force 60 41 (.fork 54 6 57)))))))),
    (0x80000, .force 7 11 (.force 39 27 (.force 23 55 (.force 22 20 (.force 60 41 (.force 54 57 (.force 6 38 (.force 14 2 (.fork 12 9 13))))))))),
    (0x88008800000, .force 11 7 (.force 35 19 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 34 17 (.force 18 50 (.fork 33 32 48))))))))),
    (0x8000000800000000, .force 7 11 (.force 39 27 (.force 55 23 (.force 38 4 (.force 12 25 (.force 6 9 (.fork 14 2 13)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204001009_10002080440000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_204001009_2080440080,
     True.intro⟩

public theorem win_208408_2010002000000020 : Winning 29 0x208408 0x2010002000000020 :=
  nodePacked 22 0 false
    [(0x5000270200000007, .force 7 11 (.force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47)))))),
    (0xfefd8ddff0f7bd0, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x8000000000900000, .force 11 7 (.force 9 8 (.force 6 12 (.force 14 2 (.force 38 54 (.force 26 50 (.fork 41 56 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_8000002020000020 : Winning 29 0x208408 0x8000002020000020 :=
  nodePacked 22 0 false
    [(0x7f2fbf0fdf0f0103, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13))))))),
    (0x902004, .force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x9000d0000048d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45))))))),
    (0x200, .force 7 11 (.force 23 20 (.force 41 60 (.force 55 39 (.force 38 4 (.force 6 54 (.force 2 14 (.fork 1 0 61)))))))),
    (0x40000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000004040008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000204040000040,
     True.intro⟩

public theorem win_208408_8000002200000020 : Winning 29 0x208408 0x8000002200000020 :=
  nodePacked 41 0 false
    [(0x7000400020005007, .force 11 7 (.force 26 56 (.force 31 16 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))),
    (0x350, .force 1 61 (.force 0 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56))))))),
    (0x880, .force 1 61 (.force 2 0 (.force 6 14 (.force 12 9 (.force 22 60 (.force 62 42 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xfffbddddfdf2000, .force 1 61 (.force 2 0 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208408_8000022000000020 : Winning 29 0x208408 0x8000022000000020 :=
  nodePacked 22 0 false
    [(0x7e2fdd0dfb0f0103, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13))))))),
    (0x4, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 12 9 (.force 25 51 (.force 19 28 (.force 17 29 (.force 16 18 (.fork 31 26 27))))))))))),
    (0x40000000004250, .force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.force 17 29 (.force 0 34 (.force 1 2 (.force 33 49 (.fork 18 16 48))))))))))),
    (0x1000, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.force 26 50 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))))),
    (0x19000d000902000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 42 62 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))))),
    (0x4000000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 20 23 (.force 62 42 (.force 54 38 (.force 50 58 (.force 34 18 (.force 51 17 (.fork 60 40 57))))))))))))]
    [7, 11, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000044000000050,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000044000000140,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000044400000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_1000444000000040,
     True.intro⟩

public theorem win_208408_8020002000000020 : Winning 29 0x208408 0x8020002000000020 :=
  nodePacked 12 0 false
    [(0x8ce8ccf8ccf6007, .force 9 6 (.fork 11 7 8)),
    (0x7310731073100990, .force 6 9 (.fork 14 13 2))]
    [6, 9, 48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8020002000000060,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209408_8020002000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8021002000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_209408_8420002000000020,
     True.intro⟩

public theorem win_208408_a000002000000020 : Winning 29 0x208408 0xa000002000000020 :=
  nodePacked 22 0 false
    [(0xf2fff0fff0f0103, .force 7 11 (.force 23 20 (.force 55 39 (.force 38 4 (.force 6 54 (.force 14 2 (.fork 12 9 13))))))),
    (0x4000000000002204, .force 60 41 (.force 7 11 (.force 23 20 (.force 39 55 (.force 51 27 (.force 19 35 (.force 25 28 (.force 38 12 (.fork 54 6 57))))))))),
    (0x9000d0000058d0, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.force 42 62 (.force 26 58 (.fork 30 18 45))))))),
    (0x40000000900000, .force 11 7 (.force 9 8 (.force 6 12 (.force 2 14 (.force 0 1 (.force 41 60 (.force 62 42 (.force 26 56 (.force 18 30 (.force 16 31 (.fork 48 32 33)))))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601201_d000004000000040,
     True.intro⟩

public theorem win_209080_8004002000008 : Winning 29 0x209080 0x8004002000008 :=
  nodePacked 60 0 false
    [(0x2ff50d970dd70f77, .force 28 44 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))),
    (0xc000000000004000, .force 30 45 (.force 28 44 (.force 31 29 (.force 26 16 (.force 22 18 (.fork 37 48 52)))))),
    (0x2022080000000, .force 45 30 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63))))),
    (0x900000000000, .force 45 30 (.force 13 14 (.force 61 29 (.force 41 1 (.force 37 33 (.force 52 22 (.fork 48 26 56)))))))]
    [13, 19, 28, 29, 30, 35, 45, 46] (by decide +kernel)
    ⟨transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_9002004000080,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_b002004000000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_9002004002000,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_9002004000020,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_9002004000200,
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_d002004000000,
     moveForcesPacked 44 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_28d008_9002004002040),
     transportedSparse sym100 (by decide +kernel) (by decide +kernel) win_289008_9002004000400,
     True.intro⟩

public theorem win_209080_8004002000020 : Winning 29 0x209080 0x8004002000020 :=
  nodePacked 63 0 false
    [(0x421042504030401, .force 47 31 (.force 46 29 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x7bd67b9a79dc6b5e, .force 31 47 (.force 26 16 (.force 42 0 (.force 58 10 (.fork 48 37 53))))),
    (0x800080000000, .force 42 0 (.force 3 11 (.force 43 23 (.force 9 6 (.force 41 40 (.force 61 1 (.fork 60 22 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8004002000040 : Winning 29 0x209080 0x8004002000040 :=
  nodePacked 22 0 false
    [(0xeca6dd9df99b6737, .force 3 11 (.force 37 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))),
    (0x1000020000000808, .force 14 13 (.force 37 52 (.force 5 53 (.force 0 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))))),
    (0x351202204040000, .force 3 11 (.force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8004002000200 : Winning 29 0x209080 0x8004002000200 :=
  nodePacked 41 0 false
    [(0xd29, .force 61 1 (.force 13 14 (.force 45 29 (.force 37 33 (.force 22 52 (.force 30 60 (.fork 26 18 48))))))),
    (0xec06fd9ffd9f6006, .force 3 11 (.force 22 60 (.force 37 52 (.force 5 53 (.force 4 6 (.fork 0 8 10)))))),
    (0x13f1002000400050, .force 61 1 (.force 3 11 (.force 13 14 (.force 29 45 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8004002000400 : Winning 29 0x209080 0x8004002000400 :=
  nodePacked 37 0 false
    [(0xffd7ff9ffddf6107, .force 5 53 (.force 6 4 (.fork 3 9 11))),
    (0x20000000000a78, .force 22 52 (.force 20 23 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 30 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_209080_8004002000800 : Winning 29 0x209080 0x8004002000800 :=
  nodePacked 37 0 false
    [(0x20000000000771, .force 22 52 (.force 26 48 (.force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))))),
    (0xffd7ff9ffddf600e, .force 5 53 (.force 0 10 (.fork 4 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_b4 : Winning 29 0x210041 0xb4 :=
  nodePacked 22 1 false
    [(0xf0800f800090000a, .force 38 54 (.force 48 32 (.force 26 31 (.force 50 14 (.force 51 49 (.force 17 34 (.fork 18 19 30))))))),
    (0xf7ff07fff0eff00, .force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.fork 41 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_4b0 : Winning 29 0x210041 0x4b0 :=
  nodePacked 22 1 false
    [(0xff7fff7f2800fb0e, .force 20 23 (.force 28 24 (.force 19 25 (.force 26 31 (.fork 18 17 30))))),
    (0x800080d70e0000, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.fork 20 23 40))))),
    (0x900000, .force 38 54 (.force 48 32 (.force 26 31 (.force 18 30 (.force 50 14 (.force 51 49 (.fork 17 19 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_40b0 : Winning 29 0x210041 0x40b0 :=
  nodePacked 22 1 false
    [(0x3bbb7bbf7b9e3b0a, .force 54 38 (.force 26 31 (.force 42 63 (.force 62 2 (.fork 58 10 50))))),
    (0xc444844084008404, .force 20 23 (.force 28 24 (.force 60 40 (.force 12 44 (.fork 3 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_80b0 : Winning 29 0x210041 0x80b0 :=
  nodePacked 3 1 false
    [(0x6, .force 26 31 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 32 (.fork 18 30 33)))))),
    (0x7bff7bff7bde0900, .force 2 1 (.force 10 14 (.force 26 31 (.fork 42 58 63)))),
    (0x8400840084007600, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_40000b0 : Winning 29 0x210041 0x40000b0 :=
  nodePacked 60 1 false
    [(0xa0100c0000000006, .force 20 40 (.force 28 24 (.force 12 44 (.force 22 23 (.fork 3 9 41))))),
    (0x31000d00008, .force 48 32 (.force 63 42 (.force 58 53 (.force 62 61 (.force 54 50 (.force 57 51 (.fork 56 52 59))))))),
    (0x4feff0effb0eff00, .force 40 20 (.force 42 63 (.force 41 43 (.force 1 61 (.fork 3 2 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_800000b0 : Winning 29 0x210041 0x800000b0 :=
  nodePacked 3 1 false
    [(0x6, .force 48 32 (.force 18 33 (.force 17 19 (.force 29 25 (.force 63 42 (.fork 12 9 46)))))),
    (0x4ffff1ff7f0eff00, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000d00000, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_400000000b0 : Winning 29 0x210041 0x400000000b0 :=
  nodePacked 25 1 false
    [(0xfffffbff0080ff0e, .force 26 31 (.force 17 29 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0x200e0000, .force 48 32 (.force 26 31 (.force 37 15 (.force 49 13 (.force 51 50 (.force 12 38 (.fork 24 27 36))))))),
    (0xdd500000, .force 17 29 (.force 51 34 (.force 19 18 (.force 3 35 (.fork 12 9 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_10000000000b0 : Winning 29 0x210041 0x10000000000b0 :=
  nodePacked 22 1 false
    [(0x3bba7bbf7b9e7b0a, .force 54 38 (.force 26 31 (.force 42 63 (.force 58 10 (.fork 62 2 50))))),
    (0xc444844084008404, .force 20 23 (.force 28 24 (.force 60 40 (.force 12 44 (.fork 3 9 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_4000000000000b0 : Winning 29 0x210041 0x4000000000000b0 :=
  nodePacked 22 1 false
    [(0xfb7fff7f2800ff0e, .force 20 23 (.force 28 24 (.force 19 25 (.force 26 31 (.fork 18 17 30))))),
    (0x800080539e0000, .force 26 31 (.force 42 63 (.force 2 62 (.force 14 10 (.fork 38 50 54))))),
    (0x84000000, .force 42 63 (.force 20 23 (.force 60 40 (.force 3 41 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210041_80000000000000b0 : Winning 29 0x210041 0x80000000000000b0 :=
  nodePacked 3 1 false
    [(0x6, .force 26 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))),
    (0x7772fff0ffd0ff00, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x88d000f000e0000, .force 1 2 (.force 12 9 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 28 24 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210081_80000070 : Winning 29 0x210081 0x80000070 :=
  nodePacked 22 1 false
    [(0x7bce7bde7f9e7f0e, .force 32 48 (.force 42 63 (.fork 37 47 52))),
    (0x8431842100008000, .force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.force 51 34 (.force 60 40 (.fork 3 35 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210081_100000070 : Winning 29 0x210081 0x100000070 :=
  nodePacked 3 1 false
    [(0x7fff7bde7bde7706, .force 15 11 (.force 63 42 (.fork 31 26 47))),
    (0x84008800, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000842000000000, .force 1 2 (.force 11 15 (.force 41 61 (.fork 26 31 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210081_1000000010101000 : Winning 29 0x210081 0x1000000010101000 :=
  nodePacked 44 1 false
    [(0x6bdecbde0bce0f5e, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x21200060006020, .force 31 26 (.force 63 42 (.force 15 47 (.force 3 11 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0x80008000, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.force 52 22 (.force 55 54 (.force 38 4 (.fork 39 23 36)))))))),
    (0x4000000, .force 32 48 (.force 36 40 (.force 42 63 (.force 37 47 (.force 38 39 (.force 35 41 (.fork 34 33 46))))))),
    (0x2100000000, .force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 3 (.force 41 56 (.force 43 40 (.force 59 27 (.fork 8 9 25))))))))),
    (0x40000000000, .force 26 31 (.force 48 32 (.force 37 15 (.force 52 22 (.force 53 5 (.force 63 58 (.force 55 54 (.force 38 4 (.fork 39 23 36))))))))),
    (0x8400000000000000, .force 26 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 6 (.force 3 11 (.force 38 55 (.force 41 35 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210081_1000100000101000 : Winning 29 0x210081 0x1000100000101000 :=
  nodePacked 28 1 false
    [(0xbde2bde4bce6b5e, .force 42 63 (.force 26 31 (.force 10 58 (.force 15 5 (.fork 48 32 37))))),
    (0xe420c42000000420, .force 31 26 (.force 29 30 (.force 17 25 (.force 18 19 (.force 48 32 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))))),
    (0x8000, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.force 22 52 (.force 19 25 (.force 18 17 (.fork 26 30 31)))))))),
    (0x4000000, .force 32 48 (.force 42 63 (.force 37 47 (.force 53 5 (.force 52 22 (.force 55 54 (.force 39 23 (.fork 38 4 36)))))))),
    (0xa0000000, .force 48 32 (.force 63 42 (.force 53 58 (.force 37 5 (.force 22 52 (.force 19 25 (.force 18 17 (.fork 26 15 30)))))))),
    (0x1000100000000, .force 31 26 (.force 29 30 (.force 17 25 (.force 42 63 (.force 34 51 (.force 38 46 (.force 55 4 (.force 23 39 (.fork 19 18 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210081_1000100010100000 : Winning 29 0x210081 0x1000100010100000 :=
  nodePacked 12 1 false
    [(0x6d37abbfcdccee6e, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x82c8444022020000, .force 48 32 (.force 4 8 (.force 5 6 (.force 37 53 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210801_4008088 : Winning 29 0x210801 0x4008088 :=
  nodePacked 25 1 false
    [(0x7376bb9bd9dc6366, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x400404420021410, .force 42 63 (.force 59 8 (.force 43 27 (.force 40 41 (.force 20 60 (.force 22 23 (.fork 28 19 24))))))),
    (0x88002000000000, .force 48 32 (.force 17 29 (.force 19 18 (.force 22 28 (.force 23 20 (.force 42 63 (.force 59 8 (.fork 27 31 43)))))))),
    (0x8800040000000000, .force 17 29 (.force 18 19 (.force 48 32 (.force 51 34 (.force 49 50 (.force 37 13 (.force 53 5 (.force 61 57 (.fork 1 33 41)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_614001_100000400b000,
     True.intro⟩

public theorem win_210801_80008088 : Winning 29 0x210801 0x80008088 :=
  nodePacked 51 1 false
    [(0x7777bbbb0ddc6766, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x404472021010, .force 48 32 (.force 50 49 (.force 63 42 (.force 58 53 (.force 59 55 (.force 57 56 (.fork 54 60 62))))))),
    (0x880040000000000, .force 17 34 (.force 19 18 (.force 48 32 (.force 25 29 (.force 28 22 (.force 24 20 (.fork 12 36 38)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401088_1011000000010001,
     True.intro⟩

public theorem win_210801_20000008088 : Winning 29 0x210801 0x20000008088 :=
  nodePacked 22 1 false
    [(0xfff6fd5f41007776, .force 23 20 (.force 31 26 (.force 19 27 (.force 25 28 (.fork 17 18 29))))),
    (0xa60e0000, .force 20 23 (.force 24 28 (.force 40 60 (.force 8 56 (.force 48 32 (.fork 12 4 36)))))),
    (0x10100000, .force 26 31 (.force 32 48 (.force 42 63 (.force 47 37 (.force 58 10 (.force 62 2 (.force 50 54 (.force 14 38 (.fork 30 18 46))))))))),
    (0x800000, .force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.force 24 20 (.force 48 32 (.force 12 36 (.force 4 8 (.force 55 38 (.force 63 42 (.force 59 51 (.force 46 29 (.force 53 58 (.force 52 54 (.fork 60 44 56))))))))))))))),
    (0x900a008000000, .force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210801_100000000008088 : Winning 29 0x210801 0x100000000008088 :=
  nodePacked 25 1 false
    [(0x76ff72ff705e7676, .force 26 31 (.force 27 24 (.force 59 43 (.fork 42 8 63)))),
    (0x89008d800100, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8800040000000000, .force 31 26 (.force 17 29 (.force 19 18 (.force 22 28 (.fork 23 20 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210801_8000000000008088 : Winning 29 0x210801 0x8000000000008088 :=
  nodePacked 51 1 false
    [(0x7ff2f7d900007772, .force 31 26 (.force 17 34 (.force 19 18 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))),
    (0x50022595c0004, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 10 9 (.force 42 59 (.fork 26 31 58))))))),
    (0x4000000, .force 17 34 (.force 48 32 (.force 25 29 (.force 12 38 (.force 24 36 (.force 28 20 (.fork 19 18 22))))))),
    (0x20000000, .force 17 34 (.force 19 18 (.force 48 32 (.force 31 26 (.force 23 27 (.force 22 20 (.force 25 28 (.force 12 38 (.force 8 4 (.force 9 10 (.force 41 57 (.force 1 61 (.fork 49 33 50)))))))))))))]
    [17, 23, 25, 31, 34, 43] (by decide +kernel)
    ⟨moveForcesPacked 31 26 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym21 (by decide +kernel) (by decide +kernel) win_2400608420_20444004000081)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401088_1001000000110001,
     moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 26 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200208b001_b000800204008)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401088_1011000000010001,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401088_1001000000010201,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100401088_1001010000010001,
     True.intro⟩

public theorem win_218001_104000088 : Winning 29 0x218001 0x104000088 :=
  nodePacked 51 1 false
    [(0x77f7b3b0d95c6e66, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x800080022001110, .force 17 34 (.force 19 18 (.force 27 39 (.force 63 42 (.fork 31 23 47))))),
    (0xe00820000, .force 39 27 (.force 63 42 (.force 55 59 (.force 38 4 (.force 37 36 (.fork 5 10 53)))))),
    (0x8000444000000000, .force 27 39 (.force 17 34 (.force 25 29 (.force 19 18 (.force 22 28 (.fork 23 20 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_180000088 : Winning 29 0x218001 0x180000088 :=
  nodePacked 12 1 false
    [(0x7f77b33a7d5c6e66, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x8080004000000110, .force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))))),
    (0x84c8402820000, .force 4 8 (.force 5 10 (.force 14 13 (.force 37 53 (.force 26 48 (.fork 38 50 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_400000004000088 : Winning 29 0x218001 0x400000004000088 :=
  nodePacked 12 1 false
    [(0x7356b33bf95c6e66, .force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0x10, .force 5 10 (.force 42 63 (.force 13 14 (.force 37 53 (.force 48 32 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))),
    (0x1004000000100, .force 10 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))),
    (0x88a84c8402820000, .force 10 5 (.force 13 14 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_408008004000000 : Winning 29 0x218001 0x408008004000000 :=
  nodePacked 60 1 false
    [(0xa8a08e0800c0000e, .force 10 5 (.force 20 40 (.force 24 28 (.force 48 32 (.force 36 12 (.fork 52 4 56)))))),
    (0x43567077fb0e7ff0, .force 42 63 (.force 40 20 (.force 41 43 (.force 1 61 (.fork 3 2 22))))),
    (0x1010000100000, .force 10 5 (.force 30 45 (.force 63 42 (.force 62 61 (.force 46 14 (.force 29 12 (.fork 31 28 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_80000000800000a0 : Winning 29 0x218001 0x80000000800000a0 :=
  nodePacked 4 1 false
    [(0x7ef0fe0e78de0e4e, .force 12 8 (.force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 51))))))),
    (0x100, .force 38 55 (.force 48 32 (.force 37 26 (.force 39 36 (.force 51 27 (.force 17 34 (.force 49 50 (.fork 25 12 13)))))))),
    (0x1000, .force 38 55 (.force 48 32 (.force 37 26 (.force 39 36 (.force 51 27 (.force 17 34 (.force 49 50 (.fork 25 13 29)))))))),
    (0x4000004006000, .force 12 8 (.force 32 48 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 37 47 (.fork 39 27 36)))))))),
    (0x102011003000000, .force 12 8 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 48 32 37))))),
    (0x100000000, .force 12 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 48 37 (.force 24 36 (.fork 25 27 51))))))),
    (0x2000000000, .force 12 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 48 32 (.force 24 36 (.fork 25 27 51))))))),
    (0x4000000000, .force 12 8 (.force 13 14 (.force 48 32 (.force 26 37 (.force 36 24 (.force 20 52 (.force 22 23 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000, .force 12 8 (.force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 51 55))))))),
    (0x1000000000000, .force 12 8 (.force 14 13 (.force 38 55 (.force 50 26 (.force 51 25 (.force 34 17 (.force 2 18 (.force 6 10 (.fork 3 1 9))))))))),
    (0x8000000000000, .force 12 8 (.force 13 14 (.force 48 32 (.force 36 24 (.force 37 26 (.force 25 49 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000000080000480 : Winning 29 0x218001 0x8000000080000480 :=
  nodePacked 60 1 false
    [(0x6eeefeee6ece6a0e, .force 48 32 (.force 52 56 (.force 20 40 (.force 36 4 (.fork 24 12 28))))),
    (0x11011101170, .force 30 45 (.force 48 32 (.force 56 52 (.force 26 37 (.force 22 18 (.fork 41 3 11)))))),
    (0x111000100000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 18 26 (.force 19 17 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000000084000080 : Winning 29 0x218001 0x8000000084000080 :=
  nodePacked 12 1 false
    [(0x6e6e, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x110, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x7fffffff7bde0000, .force 8 4 (.force 14 13 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000000180000080 : Winning 29 0x218001 0x8000000180000080 :=
  nodePacked 25 1 false
    [(0x2423222000002622, .force 17 29 (.force 19 18 (.force 51 34 (.force 27 39 (.force 24 26 (.fork 28 20 22)))))),
    (0x5bdcdddc5ddc595c, .force 29 17 (.force 5 10 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))),
    (0x220020000, .force 5 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000002080000080 : Winning 29 0x218001 0x8000002080000080 :=
  nodePacked 20 1 false
    [(0x6eee6ace0e8e6f6e, .force 60 40 (.force 24 28 (.force 48 32 (.force 52 56 (.fork 36 4 12))))),
    (0x110000031001010, .force 22 23 (.force 48 32 (.force 60 40 (.force 30 45 (.force 18 26 (.fork 3 33 41)))))),
    (0x50040000000, .force 5 10 (.force 28 24 (.force 22 23 (.force 19 25 (.force 17 18 (.force 51 34 (.force 3 35 (.force 41 60 (.fork 1 2 61))))))))),
    (0x1901100000000, .force 22 23 (.force 5 10 (.force 60 40 (.force 30 45 (.force 18 26 (.force 19 17 (.fork 28 24 25))))))),
    (0x1000000000000000, .force 5 10 (.force 24 28 (.force 48 32 (.force 12 36 (.force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 25 27 51)))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_238001_8000002082002000,
     True.intro⟩

public theorem win_218001_8000008080000020 : Winning 29 0x218001 0x8000008080000020 :=
  nodePacked 3 1 false
    [(0xe000600062206, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7ff0ff787fd05dd0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x1000100080000, .force 1 2 (.force 11 7 (.force 41 61 (.force 56 26 (.force 60 22 (.force 40 20 (.force 8 24 (.force 9 10 (.fork 12 4 6)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000008080000400 : Winning 29 0x218001 0x8000008080000400 :=
  nodePacked 3 1 false
    [(0xe000600060006, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7ff0ff787fd07bf0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x1000100080000, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000008084000000 : Winning 29 0x218001 0x8000008084000000 :=
  nodePacked 12 1 false
    [(0x6e6e, .force 8 4 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x110, .force 5 10 (.force 37 53 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0x7fffff7f7bde0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_8000008180000000 : Winning 29 0x218001 0x8000008180000000 :=
  nodePacked 3 1 false
    [(0x86, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))),
    (0x3f70, .force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 18 48 (.fork 17 19 49))))))),
    (0x7fffff7e7fde4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_218001_800000a080000000 : Winning 29 0x218001 0x800000a080000000 :=
  nodePacked 3 1 false
    [(0x2, .force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 5 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 51 12 34))))))))),
    (0x4, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 25 57 (.force 48 32 (.force 18 33 (.fork 17 19 29)))))))))),
    (0x3ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x7fffff0f7fde4000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [36, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_800000b080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_218009_800000e080000000,
     True.intro⟩

end TicTacToe.Qubic
