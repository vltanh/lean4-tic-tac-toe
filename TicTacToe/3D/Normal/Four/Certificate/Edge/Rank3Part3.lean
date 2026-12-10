module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_2000011000 : Winning 30 0x19 0x2000011000 :=
  nodePacked 21 1 false
    [(0x7000000020500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfffb0dfdf8eefe0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xb0000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000400000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000021000 : Winning 30 0x19 0x2000021000 :=
  nodePacked 21 1 false
    [(0x7010000000500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfeff0dfff8def60, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000080, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 19 51 (.force 22 60 (.force 28 25 (.force 23 20 (.force 31 27 (.force 26 16 (.fork 30 18 29))))))))))),
    (0xb0000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 35 44 (.fork 33 18 34))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000041000 : Winning 30 0x19 0x2000041000 :=
  nodePacked 21 1 false
    [(0x7000000020500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfffb8dfdf0befe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000400000800000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34))))))))),
    (0x30000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.force 63 43 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000081000 : Winning 30 0x19 0x2000081000 :=
  nodePacked 60 1 false
    [(0x10000000000006, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 42 63 (.fork 34 17 46)))))))),
    (0xfeff0dfed87ef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000e0010600080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10002100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2000101000 : Winning 30 0x19 0x2000101000 :=
  nodePacked 21 1 false
    [(0x7777200275476e66, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x800048000808080, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x9b1d8a080100, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x8000400000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [38, 51, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_6000101000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20001b_8002000101004),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_80002000101000,
     True.intro⟩

public theorem win_19_2000200100 : Winning 30 0x19 0x2000200100 :=
  nodePacked 48 1 false
    [(0xffd4ffd07bd0fec0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x84080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 5, 16, 17, 18, 32, 33, 34, 51, 53] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100700000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100600400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100608000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100e00000,
     True.intro⟩

public theorem win_19_2000201000 : Winning 30 0x19 0x2000201000 :=
  nodePacked 51 1 false
    [(0xffd0ffd1fdd0cfc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000002002000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x10000, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [1, 2, 5, 17, 18, 19, 33, 34, 35, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200080,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1800b_1000002200204),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002200800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000002201000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000022200000,
     True.intro⟩

public theorem win_19_2000400002 : Winning 30 0x19 0x2000400002 :=
  nodePacked 7 2 false
    [(0xffffffdfffbf7304, .force 15 11 (.fork 5 6 10)),
    (0x8c00, .force 12 8 (.fork 6 5 9))]
    [5, 6] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1099_2000400122),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400042,
     True.intro⟩

public theorem win_19_2000400004 : Winning 30 0x19 0x2000400004 :=
  nodePacked 7 1 false
    [(0xbffffbdfffbfec02, .force 12 8 (.fork 6 5 9)),
    (0x1300, .force 15 11 (.fork 5 6 10))]
    [5, 6, 42, 62] (by decide +kernel)
    ⟨moveForcesPacked 15 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1099_4000200142),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400044,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_99_24000200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_99_2000004000200002,
     True.intro⟩

public theorem win_19_2000400020 : Winning 30 0x19 0x2000400020 :=
  nodePacked 21 1 false
    [(0x7767bb9bfd9dee46, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x1100, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 51 19 (.fork 34 17 46))))))),
    (0x8800400400020000, .force 1 2 (.force 12 8 (.force 9 6 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x2000000, .force 42 63 (.force 1 2 (.force 41 61 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 35 19 44))))))),
    (0x40000000000, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 41 57 (.fork 1 2 61))))))),
    (0x88000000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))]
    [7, 38, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_20004000a0,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20100b_22002000024),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_10002000400020,
     True.intro⟩

public theorem win_19_2000400040 : Winning 30 0x19 0x2000400040 :=
  nodePacked 38 1 false
    [(0x7767bb9bfd9dee26, .force 12 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x2001100, .force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 42 63 (.force 40 43 (.force 36 32 (.fork 20 52 60)))))))),
    (0x808000400020000, .force 12 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x8080400000200000, .force 12 8 (.force 1 2 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [7, 42, 52] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2002002020,
     moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200400808b_1024000200824))),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2002002000020,
     True.intro⟩

public theorem win_19_2000400080 : Winning 30 0x19 0x2000400080 :=
  nodePacked 52 1 false
    [(0xeee0cc08fea0fe60, .force 2 1 (.force 20 36 (.force 60 40 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))),
    (0x230000080000, .force 1 2 (.force 36 20 (.force 12 8 (.force 48 24 (.force 56 60 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x4000001000000, .force 1 2 (.force 20 36 (.force 60 40 (.force 48 56 (.force 8 12 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x100210c000000000, .force 2 1 (.force 36 20 (.force 12 8 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))]
    [1, 2, 8, 16, 17, 18, 20, 32, 33, 34, 36, 48, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_112400000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12420000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12440000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12400008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_12408000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_91001_812400000,
     True.intro⟩

public theorem win_19_2000400100 : Winning 30 0x19 0x2000400100 :=
  nodePacked 7 1 false
    [(0xffffffdfffbf7006, .force 15 11 (.fork 5 6 10)),
    (0x200, .force 5 6 (.fork 15 10 11))]
    [5, 6, 10, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400120,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400500,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000400900,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_2000408100,
     True.intro⟩

public theorem win_19_2000400200 : Winning 30 0x19 0x2000400200 :=
  nodePacked 51 1 false
    [(0x1000b04058006, .force 12 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46))))),
    (0xffe4ffd0fbb07d60, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44)))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 36 32 (.fork 48 18 24))))))))))))),
    (0x2000000000000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_202480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_212400000,
     True.intro⟩

public theorem win_19_2000400400 : Winning 30 0x19 0x2000400400 :=
  nodePacked 51 1 false
    [(0x5000b04048006, .force 12 8 (.force 38 25 (.force 21 55 (.force 42 63 (.fork 34 17 46))))),
    (0xffe0ffd0fbb17b60, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x400020000, .force 1 2 (.force 12 8 (.force 38 25 (.force 21 55 (.force 41 61 (.fork 35 19 44)))))),
    (0x2000000080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 25 38 (.force 21 29 (.force 41 61 (.fork 9 6 57)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_402480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_412400000,
     True.intro⟩

public theorem win_19_2000401000 : Winning 30 0x19 0x2000401000 :=
  nodePacked 48 1 false
    [(0x8880cc88eca0ef60, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x7764331011100000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 49 2))))),
    (0x80000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4002000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 16, 2, 32, 7, 52, 17, 18, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002400002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000002400002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002400004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000002400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002480000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000002480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002400020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002400040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000002400040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002400400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000002408000,
     True.intro⟩

public theorem win_19_2000402000 : Winning 30 0x19 0x2000402000 :=
  nodePacked 48 1 false
    [(0xefeceeceecaece66, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1000111011101100, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x100000000, .force 2 1 (.force 12 8 (.force 36 24 (.force 6 9 (.force 5 7 (.force 52 20 (.fork 10 14 15)))))))]
    [7, 25, 49, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000002480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2002002400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000002402000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_2000012400000,
     True.intro⟩

public theorem win_19_2000404000 : Winning 30 0x19 0x2000404000 :=
  nodePacked 48 1 false
    [(0xefeeeeceeeaeae66, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1000111011101100, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))))))),
    (0x100000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 11 15 (.force 56 60 (.force 41 26 (.force 21 61 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000002480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4000012400000,
     True.intro⟩

public theorem win_19_2000408000 : Winning 30 0x19 0x2000408000 :=
  nodePacked 48 1 false
    [(0xefeeeeceeeae6e66, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1000111011101100, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [7, 32, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000002480000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000002400100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_8000012400000,
     True.intro⟩

public theorem win_19_2000801000 : Winning 30 0x19 0x2000801000 :=
  nodePacked 60 1 false
    [(0x2, .force 41 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 38 44 (.force 55 21 (.force 53 54 (.force 63 58 (.fork 51 19 59)))))))))))),
    (0x4, .force 41 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 21 61 (.force 25 29 (.force 38 55 (.fork 42 46 63))))))))))))),
    (0xfeff0dfff0fef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000e0000600080, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))),
    (0x10010000100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 54 6 (.force 51 57 (.fork 34 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2001001000 : Winning 30 0x19 0x2001001000 :=
  nodePacked 48 1 false
    [(0xfff4ffd0eee0efe0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10180000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200400400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000200408000,
     True.intro⟩

public theorem win_19_2002001000 : Winning 30 0x19 0x2002001000 :=
  nodePacked 15 1 false
    [(0xfff5ff9ffdff4306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 13, 38, 49, 51] (by decide +kernel)
    ⟨moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_4004008042),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4004008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4004008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4004008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4004008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400400c000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_6004008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4004004008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1004004008000,
     True.intro⟩

public theorem win_19_2004001000 : Winning 30 0x19 0x2004001000 :=
  nodePacked 15 1 false
    [(0xfbfffbdffbff6306, .force 5 10 (.fork 7 6 11)),
    (0x400040000000000, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4002008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4002008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4002008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4002008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_4002008100,
     True.intro⟩

public theorem win_19_2008001000 : Winning 30 0x19 0x2008001000 :=
  nodePacked 60 1 false
    [(0x6, .force 20 40 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0xfffd8ddf70fefe0, .force 2 1 (.force 20 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))),
    (0x10200100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xe000260000e00000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2010001000 : Winning 30 0x19 0x2010001000 :=
  nodePacked 60 1 false
    [(0x10000000080006, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0xfefb0dfcd87ef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.fork 40 20 43))))),
    (0xe0004e0022600080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x10000100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 38 55 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2020001000 : Winning 30 0x19 0x2020001000 :=
  nodePacked 60 1 false
    [(0x6, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0x2fff90dddf0fefe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10200100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0x40002e0000e00000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_800000002000108,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_40002000108,
     True.intro⟩

public theorem win_19_2040001000 : Winning 30 0x19 0x2040001000 :=
  nodePacked 21 1 false
    [(0x7000000000500006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfff71debf0fefe0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x40000800000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8a0100000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2080001000 : Winning 30 0x19 0x2080001000 :=
  nodePacked 60 1 false
    [(0x10000000000006, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0xfeff0df7f8fef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000e0000600080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x10000100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2100001000 : Winning 30 0x19 0x2100001000 :=
  nodePacked 42 1 false
    [(0x4020000000800020, .force 1 2 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xfdff0deff1fefc0, .force 63 21 (.force 2 1 (.force 43 23 (.force 22 62 (.fork 41 40 60))))),
    (0x80000400000, .force 1 2 (.force 21 63 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))),
    (0x3000030000000000, .force 2 1 (.force 21 63 (.force 38 55 (.force 46 34 (.force 62 22 (.force 14 30 (.force 26 50 (.fork 10 6 58)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 6 54 (.force 10 14 (.fork 5 7 15)))))))))]
    [1, 2, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_4011004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_4011002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_40004011000,
     True.intro⟩

public theorem win_19_2200001000 : Winning 30 0x19 0x2200001000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x4feff0ddff0fef60, .force 60 22 (.force 40 20 (.force 1 2 (.force 42 43 (.fork 21 61 63))))),
    (0x10090000d00080, .force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x40000000000, .force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 55 38 (.force 63 42 (.force 23 43 (.force 39 7 (.force 51 59 (.force 19 35 (.fork 27 15 31))))))))),
    (0x8000000000000000, .force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.force 60 22 (.force 40 20 (.fork 42 43 46)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20002028000,
     True.intro⟩

public theorem win_19_2400001000 : Winning 30 0x19 0x2400001000 :=
  nodePacked 21 1 false
    [(0x2, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 18 30 (.force 16 31 (.fork 48 32 33)))))))))))),
    (0x4, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 7 5 (.force 11 15 (.force 41 60 (.force 1 61 (.force 26 56 (.force 31 16 (.force 19 27 (.fork 35 44 51))))))))))))),
    (0xfffb8dbdf0fefe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 38 55 (.force 2 1 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x400000, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 42 63 (.force 43 40 (.force 39 47 (.force 15 27 (.force 5 10 (.fork 7 6 11))))))))))),
    (0x7000400020000000, .force 2 1 (.force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 19 51 (.force 22 60 (.force 28 25 (.force 20 23 (.force 16 24 (.force 18 17 (.fork 26 30 31))))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.force 24 56 (.force 27 26 (.force 15 39 (.force 5 10 (.fork 7 6 11))))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000002 : Winning 30 0x19 0x2800000002 :=
  nodePacked 21 2 false
    [(0x7777bb93fdddeee4, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x100, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 29 46 (.fork 25 17 51)))))))),
    (0x1000, .force 55 38 (.force 63 42 (.force 23 43 (.force 20 22 (.force 39 7 (.force 52 36 (.force 51 59 (.force 54 53 (.fork 60 40 57))))))))),
    (0x8808440402020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x80000000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000004 : Winning 30 0x19 0x2800000004 :=
  nodePacked 21 1 false
    [(0x7777bb97ddddeee2, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x100, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 25 51 (.fork 29 17 46)))))))),
    (0x1000, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 39 7 (.force 51 59 (.force 27 15 (.force 19 31 (.force 25 28 (.fork 17 29 34)))))))))),
    (0x8808440022020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x80004000000000, .force 12 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 25 57 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000020 : Winning 30 0x19 0x2800000020 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0xffff1d7ff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000040 : Winning 30 0x19 0x2800000040 :=
  nodePacked 60 1 false
    [(0xefeeec86eeeeeea6, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x11001111011100, .force 22 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x110000100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x24000000000, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000080 : Winning 30 0x19 0x2800000080 :=
  nodePacked 21 1 false
    [(0x70000a0000900006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0xfeff1d7ff0fff60, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2800400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_10002800000080,
     True.intro⟩

public theorem win_19_2800000100 : Winning 30 0x19 0x2800000100 :=
  nodePacked 21 1 false
    [(0x6, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 12 9 (.force 29 46 (.fork 25 17 51)))))))),
    (0xffff1d7ff0ffee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000900000, .force 38 55 (.force 1 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 9 12 (.fork 5 7 13))))))),
    (0x7000000000400000, .force 2 1 (.force 38 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 48 33 (.force 16 32 (.fork 17 19 51)))))))),
    (0x20000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 34 46 (.force 51 17 (.force 57 54 (.fork 25 9 12))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000200 : Winning 30 0x19 0x2800000200 :=
  nodePacked 60 1 false
    [(0xe0000c0000600086, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0xfeff0d7ff8ffd60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10010000100000, .force 2 1 (.force 22 41 (.force 42 62 (.force 21 63 (.force 38 55 (.force 54 6 (.force 34 46 (.fork 51 17 57)))))))),
    (0x20000000000, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800000400 : Winning 30 0x19 0x2800000400 :=
  nodePacked 60 1 false
    [(0xe000264200a00006, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0xfffc895ff0ffbe0, .force 2 1 (.force 22 41 (.force 42 62 (.force 21 63 (.fork 20 23 40))))),
    (0x110000100000, .force 12 8 (.force 9 6 (.force 41 22 (.force 25 57 (.force 38 51 (.force 21 55 (.fork 1 2 61))))))),
    (0x400000, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800001000 : Winning 30 0x19 0x2800001000 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 55 38 (.force 63 42 (.force 23 43 (.force 39 7 (.force 51 59 (.force 27 15 (.force 31 19 (.force 26 16 (.force 25 24 (.fork 17 29 34)))))))))),
    (0x4fff61d6ef0fefe0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x9a0110900000, .force 38 55 (.force 42 63 (.force 2 1 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 22 60 (.force 6 54 (.force 7 5 (.force 11 15 (.force 20 23 (.force 26 56 (.force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))))))))]
    [22, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2800401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8000002800001000,
     True.intro⟩

public theorem win_19_2800004000 : Winning 30 0x19 0x2800004000 :=
  nodePacked 21 1 false
    [(0x7777bb97ddddaee6, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888404022021100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_2800008000 : Winning 30 0x19 0x2800008000 :=
  nodePacked 21 1 false
    [(0x7774bb93f9dd4ee6, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a404402023100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2804008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_1002800008000,
     True.intro⟩

public theorem win_19_3000001000 : Winning 30 0x19 0x3000001000 :=
  nodePacked 38 1 false
    [(0x2, .force 21 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.force 10 15 (.force 14 2 (.force 41 60 (.force 26 50 (.force 31 16 (.force 19 27 (.fork 35 44 51))))))))))))),
    (0x4, .force 21 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 7 5 (.force 11 15 (.force 41 60 (.force 1 61 (.force 26 56 (.force 31 16 (.force 19 27 (.fork 35 44 51))))))))))))),
    (0xf6ef08ffe8fef60, .force 1 2 (.force 21 55 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x4010080000500080, .force 21 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x3000030000000000, .force 2 1 (.force 21 55 (.force 42 63 (.force 46 34 (.force 62 22 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))),
    (0x40000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 60 22 (.force 40 20 (.force 42 43 (.force 51 19 (.fork 34 17 46)))))))))]
    [21, 24, 48, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_20002020001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_402020001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000002020001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2000000002020001,
     True.intro⟩

public theorem win_19_4000200100 : Winning 30 0x19 0x4000200100 :=
  nodePacked 12 1 false
    [(0x800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))),
    (0xffffffbfffdf2000, .force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [1, 2, 5, 6, 7, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200104,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104b_20000200224),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200204,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000202004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_20000200804,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104d_40000408202),
     True.intro⟩

public theorem win_19_4000201000 : Winning 30 0x19 0x4000201000 :=
  nodePacked 15 1 false
    [(0xfff7ffbffddf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 25, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2004408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1002000408000,
     True.intro⟩

public theorem win_19_6000001000 : Winning 30 0x19 0x6000001000 :=
  nodePacked 51 1 false
    [(0xfff0ff00fbf1afe0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x2000004004000, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x100000000, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x4000000000000, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [1, 2, 17, 18, 19, 33, 34, 35, 36, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006000800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000007000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100000e000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_1000006001000,
     True.intro⟩

public theorem win_19_8000200100 : Winning 30 0x19 0x8000200100 :=
  nodePacked 48 1 false
    [(0xfff0ff707bd8fee0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x884000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_108208000,
     True.intro⟩

public theorem win_19_8000201000 : Winning 30 0x19 0x8000201000 :=
  nodePacked 15 1 false
    [(0xffffff7fffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000408100,
     True.intro⟩

public theorem win_19_a000001000 : Winning 30 0x19 0xa000001000 :=
  nodePacked 38 1 false
    [(0x6, .force 21 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 7 5 (.force 11 15 (.force 41 60 (.force 26 56 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))))))))),
    (0xf6ff01fff0fef60, .force 21 55 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x4010090000500000, .force 21 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))),
    (0x3000020000000000, .force 2 1 (.force 21 55 (.force 42 63 (.force 46 34 (.force 62 22 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))),
    (0x40000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.force 60 22 (.force 40 20 (.fork 42 43 46)))))))))]
    [7, 21, 23, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_22002001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_20022000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_200022000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2000000022000001,
     True.intro⟩

public theorem win_19_10000200002 : Winning 30 0x19 0x10000200002 :=
  nodePacked 41 2 false
    [(0xecf7fcb7ec97eca4, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))),
    (0x80000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 38 54 (.force 35 44 (.force 51 25 (.fork 34 17 46))))))))))),
    (0x2000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 22 60 (.force 42 62 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))))),
    (0x200000010000000, .force 22 60 (.force 12 8 (.force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 44)))))),
    (0x800000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 38 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x4000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [6, 8, 9, 12, 22, 24, 51, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000800402,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000800082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000800022,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20000808002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_60000800002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_28000800002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_1020000800002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000800002,
     True.intro⟩

public theorem win_19_10000200004 : Winning 30 0x19 0x10000200004 :=
  nodePacked 15 1 false
    [(0xfffffeffffdf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 11 7 (.force 8 12 (.fork 10 5 9))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400012,
     True.intro⟩

public theorem win_19_10000200020 : Winning 30 0x19 0x10000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0xffd0fed1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_10002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_10020220000,
     True.intro⟩

public theorem win_19_10000200040 : Winning 30 0x19 0x10000200040 :=
  nodePacked 51 1 false
    [(0x6000000004406, .force 17 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xfff0fef1ffd0bba0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x1000000090000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x600060000, .force 1 2 (.force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14)))))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_10000240800,
     True.intro⟩

public theorem win_19_10000200080 : Winning 30 0x19 0x10000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff0fef1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10000200100 : Winning 30 0x19 0x10000200100 :=
  nodePacked 15 1 false
    [(0xfefffefffedf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10, 24, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000400c00,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1189_80000400a10),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80008400800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800080000400800,
     True.intro⟩

public theorem win_19_10000200200 : Winning 30 0x19 0x10000200200 :=
  nodePacked 17 1 false
    [(0x6, .force 51 34 (.force 19 35 (.force 18 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))),
    (0xfff4fef1ffd0fde0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x1000200050000, .force 2 1 (.force 51 34 (.force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))),
    (0x80000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000800000000, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_10200200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10029_10200208000,
     True.intro⟩

public theorem win_19_10000200400 : Winning 30 0x19 0x10000200400 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff4fef07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 12 8 (.force 25 38 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 26 30 (.force 41 60 (.fork 9 6 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10000201000 : Winning 30 0x19 0x10000201000 :=
  nodePacked 15 1 false
    [(0xfffffeffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80000408100,
     True.intro⟩

public theorem win_19_10000204000 : Winning 30 0x19 0x10000204000 :=
  nodePacked 51 1 false
    [(0x3000780070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff4fef07bd0bfe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x804080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10000208000 : Winning 30 0x19 0x10000208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0fef1ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10001200000 : Winning 30 0x19 0x10001200000 :=
  nodePacked 15 1 false
    [(0xfefffefffedf7206, .force 7 11 (.fork 5 6 10)),
    (0x100000000000040, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 8)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [5, 8] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80008400040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80008400800,
     True.intro⟩

public theorem win_19_12000001000 : Winning 30 0x19 0x12000001000 :=
  nodePacked 21 1 false
    [(0x3000000000400004, .force 55 38 (.force 63 42 (.force 51 59 (.force 34 17 (.force 35 19 (.force 32 33 (.force 16 48 (.force 31 26 (.force 15 47 (.force 7 11 (.fork 5 6 10))))))))))),
    (0xfffe0dfef0fefe0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1a0010100000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x4000040000800000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_12000001002,
     True.intro⟩

public theorem win_19_20002400000 : Winning 30 0x19 0x20002400000 :=
  nodePacked 9 1 false
    [(0xfffffdffedb7eca6, .fork 12 6 8),
    (0x40, .force 8 12 (.force 10 11 (.force 5 15 (.fork 1 2 13)))),
    (0x1100, .force 1 2 (.force 5 13 (.force 15 10 (.fork 7 6 11))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_149_24800400000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_149_124000400000,
     True.intro⟩

public theorem win_19_22000001000 : Winning 30 0x19 0x22000001000 :=
  nodePacked 15 1 false
    [(0xffffddddffff6306, .force 5 10 (.fork 7 6 11))]
    [5, 6, 7, 10, 11, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_44400008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_444000008000,
     True.intro⟩

end TicTacToe.Qubic
