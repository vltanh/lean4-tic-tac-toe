module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_200000200400 : Winning 30 0x19 0x200000200400 :=
  nodePacked 51 1 false
    [(0x3000784070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff4dff07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 50 48 (.force 12 8 (.force 38 25 (.force 9 6 (.force 14 26 (.fork 13 5 15))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200000201000 : Winning 30 0x19 0x200000201000 :=
  nodePacked 15 1 false
    [(0xffffdfffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000408100,
     True.intro⟩

public theorem win_19_200000204000 : Winning 30 0x19 0x200000204000 :=
  nodePacked 51 1 false
    [(0x3000780070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xfff4dff07bd0bfe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x804080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200000208000 : Winning 30 0x19 0x200000208000 :=
  nodePacked 60 1 false
    [(0xefeececfeace6ee6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x2000001000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))),
    (0x11011005110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 28 44 (.fork 25 19 51)))))),
    (0x100010000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_20020000801,
     True.intro⟩

public theorem win_19_202000001000 : Winning 30 0x19 0x202000001000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x4fefd0dfff0fef60, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x10090000d00080, .force 1 2 (.force 21 61 (.force 42 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))),
    (0x8000040000200000, .force 2 1 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 55 38 (.force 63 42 (.force 23 43 (.force 39 7 (.force 51 59 (.force 19 35 (.fork 27 15 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000200002 : Winning 30 0x19 0x400000200002 :=
  nodePacked 41 2 false
    [(0xefeeaccfee8eee64, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x11113001110080, .force 12 8 (.force 9 6 (.force 25 57 (.force 22 60 (.force 19 28 (.fork 51 35 38)))))),
    (0x1000, .force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 35 34 (.force 37 45 (.force 38 44 (.force 47 42 (.force 43 39 (.force 63 23 (.fork 15 26 31))))))))))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 48 18 26)))))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_20040000082,
     True.intro⟩

public theorem win_19_400000200004 : Winning 30 0x19 0x400000200004 :=
  nodePacked 60 1 false
    [(0xefeeaeefeeceeee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100000000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000200020 : Winning 30 0x19 0x400000200020 :=
  nodePacked 51 1 false
    [(0x7000200060006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xffd0bb91ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x44000010000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))),
    (0x400000000, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_400000002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_400000020220000,
     True.intro⟩

public theorem win_19_400000200040 : Winning 30 0x19 0x400000200040 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff2bff0ffd0ffa0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_400000000240100,
     True.intro⟩

public theorem win_19_400000200080 : Winning 30 0x19 0x400000200080 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff0bff0ffd8ff60, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 12 8 (.force 36 24 (.force 9 6 (.force 13 5 (.force 14 15 (.force 38 26 (.fork 37 25 39)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000200100 : Winning 30 0x19 0x400000200100 :=
  nodePacked 5 1 false
    [(0xffffbfffffdf7206, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 1 2 (.force 6 7 (.fork 9 12 13)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_400000200140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_400000200180,
     True.intro⟩

public theorem win_19_400000200200 : Winning 30 0x19 0x400000200200 :=
  nodePacked 60 1 false
    [(0xefeeaeefeecee0e6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x1000011011100, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x100000000c00, .force 1 2 (.force 8 12 (.force 40 20 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))),
    (0x10011000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000200400 : Winning 30 0x19 0x400000200400 :=
  nodePacked 51 1 false
    [(0x1000300070006, .force 12 8 (.force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xdff2bdf0ddd0fbe0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36))))))))))),
    (0x2004020022000000, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x400000000, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000201000 : Winning 30 0x19 0x400000201000 :=
  nodePacked 15 1 false
    [(0x7fffbfffdfdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 29, 63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200000408020,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_108d_200000408012),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_200040408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000200000408000,
     True.intro⟩

public theorem win_19_400000204000 : Winning 30 0x19 0x400000204000 :=
  nodePacked 60 1 false
    [(0xafeeaeefaeceaee6, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x10001100, .force 1 2 (.force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 15 11 (.fork 5 6 10))))))),
    (0x11011001110000, .force 22 41 (.force 12 8 (.force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44)))))),
    (0x100000000000, .force 1 2 (.force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37)))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_b00000000000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_e00000000000001,
     True.intro⟩

public theorem win_19_400000208000 : Winning 30 0x19 0x400000208000 :=
  nodePacked 51 1 false
    [(0x5000200070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfff0bbb1ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0xc00080000, .force 1 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 36 39 (.force 48 24 (.force 41 60 (.fork 33 18 45))))))))))),
    (0x2044000000000, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000002 : Winning 30 0x19 0x402000000002 :=
  nodePacked 21 2 false
    [(0x7f0fb39fff0fc084, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x30000000902c20, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x40000000000240, .force 42 63 (.force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1100, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 55 (.force 6 54 (.force 7 5 (.force 11 15 (.force 26 56 (.force 31 16 (.force 19 27 (.fork 35 44 51)))))))))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))))),
    (0x80004000000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.force 26 58 (.force 22 62 (.force 30 18 (.force 60 41 (.fork 20 23 40))))))))))),
    (0x80000c0000000000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000004 : Winning 30 0x19 0x402000000004 :=
  nodePacked 60 1 false
    [(0xefee0eceeeeeeee2, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x10100000000100, .force 20 40 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 17 34 (.force 19 35 (.fork 25 12 28))))))))),
    (0x1000, .force 20 40 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 17 34 (.force 19 35 (.fork 25 28 29))))))))),
    (0x1a11101110000, .force 41 22 (.force 12 8 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57)))))),
    (0x10000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 17 34 (.force 19 35 (.fork 25 12 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000020 : Winning 30 0x19 0x402000000020 :=
  nodePacked 21 1 false
    [(0x1000020000d00002, .force 12 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))))),
    (0xe0000c0000000004, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffb1dfff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000040 : Winning 30 0x19 0x402000000040 :=
  nodePacked 60 1 false
    [(0xc0000e0200e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x2fff90ddff0fffa0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x210000100000, .force 12 8 (.force 44 28 (.force 41 22 (.force 38 35 (.force 21 55 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000080 : Winning 30 0x19 0x402000000080 :=
  nodePacked 22 1 false
    [(0xe0000c0000b00006, .force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0xfffb1dfff0fff60, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))),
    (0x1000020000000000, .force 12 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000100 : Winning 30 0x19 0x402000000100 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))))),
    (0xfffb1dfff0ffee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x20000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000200 : Winning 30 0x19 0x402000000200 :=
  nodePacked 60 1 false
    [(0xefee0eceeeeee0e6, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x11901111011d00, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x210000100000, .force 1 2 (.force 12 8 (.force 41 22 (.force 21 61 (.force 38 55 (.fork 44 28 35))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000000400 : Winning 30 0x19 0x402000000400 :=
  nodePacked 60 1 false
    [(0xc0000e0200e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x2fff90ddff0ffbe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x210000100000, .force 41 22 (.force 12 8 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_402000001000 : Winning 30 0x19 0x402000001000 :=
  nodePacked 60 1 false
    [(0x6, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))))),
    (0x2fff90dddf0fefe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10200100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 57 54 (.force 25 9 (.fork 17 29 34))))))))),
    (0x40002e0000e00000, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 1 2 (.force 34 35 (.fork 17 49 51))))))))]
    [29, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_800000002000108,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_800040002000008,
     True.intro⟩

public theorem win_19_402000004000 : Winning 30 0x19 0x402000004000 :=
  nodePacked 21 1 false
    [(0x3000020000000006, .force 12 8 (.force 38 55 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xfffb1dfbf0fbba0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x440, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x80000c0000d00000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_402040004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_4000402000004000,
     True.intro⟩

public theorem win_19_402000008000 : Winning 30 0x19 0x402000008000 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff4bfd0fff07fe0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_408000002000100,
     True.intro⟩

public theorem win_19_800000200100 : Winning 30 0x19 0x800000200100 :=
  nodePacked 48 1 false
    [(0xfff07ff0ffd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_800000100208000,
     True.intro⟩

public theorem win_19_800000201000 : Winning 30 0x19 0x800000201000 :=
  nodePacked 15 1 false
    [(0xffff7fffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_100000408100,
     True.intro⟩

public theorem win_19_802000001000 : Winning 30 0x19 0x802000001000 :=
  nodePacked 42 1 false
    [(0xfff58ddff0fefe0, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x10000500000, .force 1 2 (.force 21 63 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))),
    (0x4000200200800000, .force 1 2 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0x3000020000000000, .force 2 1 (.force 21 63 (.force 38 55 (.force 46 34 (.force 62 22 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 6 54 (.force 10 14 (.fork 5 7 15)))))))))]
    [1, 2, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_84001004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_84001002,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200109_40084001000,
     True.intro⟩

public theorem win_19_842000000000 : Winning 30 0x19 0x842000000000 :=
  nodePacked 32 1 false
    [(0x6, .force 48 16 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0xfff47350fff0ffe0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xb088e000f0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_1000000200100 : Winning 30 0x19 0x1000000200100 :=
  nodePacked 15 1 false
    [(0xfffeffffffdf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000400c00,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1189_8000000400a10),
     True.intro⟩

public theorem win_19_1000000201000 : Winning 30 0x19 0x1000000201000 :=
  nodePacked 15 1 false
    [(0xfffeffeffedf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8000008408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8008000408000,
     True.intro⟩

public theorem win_19_1002000001000 : Winning 30 0x19 0x1002000001000 :=
  nodePacked 15 1 false
    [(0xfffeffcffeff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_8004008008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800c000008000,
     True.intro⟩

public theorem win_19_2000000200100 : Winning 30 0x19 0x2000000200100 :=
  nodePacked 48 1 false
    [(0xfff0fff0ffd0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [1, 2, 16, 17, 18, 19, 32, 33, 34, 35, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200090,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200180,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200082,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1002000a0,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200280,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100202080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200084,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1100b_100202204),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200480,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100202800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200880,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100208080,
     True.intro⟩

public theorem win_19_2000000201000 : Winning 30 0x19 0x2000000201000 :=
  nodePacked 48 1 false
    [(0xfff0ffb0fdd0efe0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4002000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 19, 32, 33, 34, 35, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200090,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200180,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200082,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_10000002000a0,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200280,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000202080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200084,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1100b_1000000202204),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200480,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_1000000202800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000200880,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000208080,
     True.intro⟩

public theorem win_19_2002000001000 : Winning 30 0x19 0x2002000001000 :=
  nodePacked 21 1 false
    [(0x3000000000400006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x4ffd70defd0fcfe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8b0100900000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [13, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2002000003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_2002002001000,
     True.intro⟩

public theorem win_19_4000000200002 : Winning 30 0x19 0x4000000200002 :=
  nodePacked 41 2 false
    [(0xedb3fdb7ed97eca4, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x248004802080240, .force 12 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48)))))),
    (0x400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x10000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.force 60 22 (.force 20 40 (.force 36 52 (.force 37 39 (.force 33 45 (.fork 48 18 24))))))))))),
    (0x1000000000000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.force 17 34 (.force 18 16 (.force 22 28 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [8, 12] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_4020000008002,
     True.intro⟩

public theorem win_19_4000000200004 : Winning 30 0x19 0x4000000200004 :=
  nodePacked 60 1 false
    [(0xeeeaeeebeecaeee2, .force 20 40 (.force 36 52 (.force 12 8 (.force 28 44 (.fork 24 16 48))))),
    (0x10001100, .force 22 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x111011001110000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54)))))),
    (0x100000000000, .force 20 40 (.force 12 8 (.force 22 41 (.force 6 9 (.force 7 5 (.fork 52 36 37))))))]
    [18, 34] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_70000000000001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_e0000000000001,
     True.intro⟩

public theorem win_19_4000000200020 : Winning 30 0x19 0x4000000200020 :=
  nodePacked 51 1 false
    [(0x3000784050006, .force 35 19 (.force 12 8 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0xffd0ffd07bd0ffc0, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0xa0000, .force 12 8 (.force 2 1 (.force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 46 29 (.force 59 55 (.force 27 11 (.force 39 15 (.force 47 35 (.force 37 32 (.fork 45 33 44)))))))))))))))),
    (0x800000000, .force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 19 28 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_2224000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_20224000,
     True.intro⟩

public theorem win_19_4000000200040 : Winning 30 0x19 0x4000000200040 :=
  nodePacked 48 1 false
    [(0xeeeaeeeefeceeea6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111001101100, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_244100,
     True.intro⟩

public theorem win_19_4000000200080 : Winning 30 0x19 0x4000000200080 :=
  nodePacked 48 1 false
    [(0xeeeaeecefe8eee66, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110113001501100, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_284100,
     True.intro⟩

public theorem win_19_4000000200100 : Winning 30 0x19 0x4000000200100 :=
  nodePacked 48 1 false
    [(0xfff0fff07bd0fee0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 19, 26, 31, 32, 33, 34, 35, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200810,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200900,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200802,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200820,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200a00,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100202800,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_4100204000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_80000100204000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200804,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200840,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200c00,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_100204800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100200880,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_100208800,
     True.intro⟩

public theorem win_19_4000000200200 : Winning 30 0x19 0x4000000200200 :=
  nodePacked 48 1 false
    [(0xeeeaeeeefecee0e6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111001101d00, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_200204100,
     True.intro⟩

public theorem win_19_4000000200400 : Winning 30 0x19 0x4000000200400 :=
  nodePacked 48 1 false
    [(0xa000e840e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xfff0fff07bd0fbe0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x10000, .force 1 2 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_400204100,
     True.intro⟩

public theorem win_19_4000000201000 : Winning 30 0x19 0x4000000201000 :=
  nodePacked 15 1 false
    [(0xfffbffffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2000000408100,
     True.intro⟩

public theorem win_19_4000000208000 : Winning 30 0x19 0x4000000208000 :=
  nodePacked 48 1 false
    [(0xeeeaceeebece6ee6, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110311041101100, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [32] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600020_20004028000001),
     True.intro⟩

public theorem win_19_4002000001000 : Winning 30 0x19 0x4002000001000 :=
  nodePacked 60 1 false
    [(0x6, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46)))))))),
    (0x2ffbd0ddff0fefe0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10200100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))))),
    (0xc0002e0000e00000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_8000000200100 : Winning 30 0x19 0x8000000200100 :=
  nodePacked 15 1 false
    [(0xfff7ffffffdf7006, .force 7 11 (.fork 5 6 10)),
    (0x800, .force 1 2 (.force 5 10 (.force 9 13 (.fork 6 7 12))))]
    [5, 6, 7, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000400840,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000400820,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000400810,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000400c00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000400a00,
     True.intro⟩

public theorem win_19_8000000201000 : Winning 30 0x19 0x8000000201000 :=
  nodePacked 15 1 false
    [(0xfff7ffbffddf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 25, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000000408100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1000004408000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_1002000408000,
     True.intro⟩

public theorem win_19_8002000001000 : Winning 30 0x19 0x8002000001000 :=
  nodePacked 38 1 false
    [(0x2800000000000002, .force 21 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.force 16 31 (.force 18 30 (.fork 48 32 33)))))))))))),
    (0x767f09fff8fef60, .force 1 2 (.force 21 55 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x4010010000000080, .force 1 2 (.force 21 55 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))),
    (0x80000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.fork 35 34 44))))))))))]
    [2, 20, 21, 22, 41, 42, 55, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000000002000081,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000000202000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000020002000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000002002000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000000006000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8000000002400001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_a000000002000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_8001000002000001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_9000000002000001,
     True.intro⟩

public theorem win_19_10000000200100 : Winning 30 0x19 0x10000000200100 :=
  nodePacked 12 1 false
    [(0xdfeffdffffdf0800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))),
    (0x2000020000002000, .force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [1, 2, 5, 6, 7, 9, 10, 14, 15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200204,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000202004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200044,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000200804,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_100b_2000000208004,
     True.intro⟩

public theorem win_19_10000000201000 : Winning 30 0x19 0x10000000201000 :=
  nodePacked 48 1 false
    [(0xffe4fff07bd0efe0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2000084000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000280400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000000288000,
     True.intro⟩

public theorem win_19_10002000001000 : Winning 30 0x19 0x10002000001000 :=
  nodePacked 21 1 false
    [(0x7000000000100006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0xfef71deff0fef60, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8c0100800000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x20000000000, .force 2 1 (.force 55 38 (.force 63 42 (.force 43 23 (.force 51 59 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))]
    [7, 22, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_10002000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_10002000401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8010002000001000,
     True.intro⟩

public theorem win_19_10002000400000 : Winning 30 0x19 0x10002000400000 :=
  nodePacked 7 1 false
    [(0xffefffdfffbfec06, .force 12 8 (.fork 6 5 9)),
    (0x1300, .force 15 11 (.fork 5 6 10))]
    [5, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_10002000400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_99_10002000400040,
     True.intro⟩

public theorem win_19_10040000000002 : Winning 30 0x19 0x10040000000002 :=
  nodePacked 5 2 false
    [(0xffeffbffffff7304, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 6 7 (.fork 12 8 9))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_10040000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_10040000000082,
     True.intro⟩

public theorem win_19_10040000000004 : Winning 30 0x19 0x10040000000004 :=
  nodePacked 15 1 false
    [(0xbfeffbffffbf7302, .force 7 11 (.fork 5 6 10)),
    (0x40, .force 10 5 (.force 8 12 (.fork 11 7 9))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7, 22, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000000042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000000012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000200002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_2080020000000002,
     True.intro⟩

public theorem win_19_10040000000020 : Winning 30 0x19 0x10040000000020 :=
  nodePacked 41 1 false
    [(0xe5a7e9b7edbfec86, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0x208000000000240, .force 1 2 (.force 21 61 (.force 38 55 (.force 44 35 (.force 12 8 (.fork 60 22 28)))))),
    (0x1800000000000100, .force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x1000, .force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x100810400000, .force 12 8 (.force 9 6 (.force 25 57 (.force 38 51 (.force 21 55 (.fork 1 2 61)))))),
    (0x40000002000000, .force 1 2 (.force 8 12 (.force 21 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 38 (.force 51 59 (.force 39 7 (.force 19 35 (.fork 27 15 31))))))))))),
    (0x4000000000, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 8 (.force 9 6 (.force 25 57 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10040000000040 : Winning 30 0x19 0x10040000000040 :=
  nodePacked 38 1 false
    [(0x800000006, .force 12 8 (.force 21 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x870fe9b7ed9faaa0, .force 12 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x800000002001100, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 5 10 53))))))))))),
    (0x6040120010404400, .force 12 8 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x1020000000000000, .force 12 8 (.force 1 2 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2020000400020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2002000000400020,
     True.intro⟩

public theorem win_19_10040000000080 : Winning 30 0x19 0x10040000000080 :=
  nodePacked 22 1 false
    [(0xe7a7e0b7edb7ec26, .force 60 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0x800000000000340, .force 1 2 (.force 41 60 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))),
    (0x40000000001000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 55 38 (.force 63 43 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 53 5 (.fork 48 18 58))))))))))))),
    (0x8190810080000, .force 1 2 (.force 12 8 (.force 6 9 (.force 41 60 (.force 21 61 (.fork 38 54 55)))))),
    (0x2000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 38 55 (.force 35 44 (.force 19 51 (.force 31 27 (.force 26 16 (.force 14 50 (.force 63 43 (.force 15 47 (.fork 12 8 13))))))))))))),
    (0x4000000000, .force 1 2 (.force 12 8 (.force 9 6 (.force 13 5 (.force 41 60 (.force 21 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.force 5 15 (.force 38 54 (.force 21 55 (.force 53 37 (.force 23 20 (.force 25 51 (.force 19 28 (.force 29 17 (.fork 63 43 46))))))))))))),
    (0x1000000000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 54 (.force 55 21 (.force 51 25 (.force 59 63 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_10040000000100 : Winning 30 0x19 0x10040000000100 :=
  nodePacked 5 1 false
    [(0xf7effbfffdff7206, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 6 7 (.force 9 12 (.fork 1 2 13)))]
    [6, 7, 25, 59] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3d_10040000000142),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_10040000000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_10040002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_810040000000100,
     True.intro⟩

public theorem win_19_10040000000200 : Winning 30 0x19 0x10040000000200 :=
  nodePacked 38 1 false
    [(0x6000000800000006, .force 12 8 (.force 21 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x870fe9b7ed9fe0e0, .force 12 8 (.force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x800000002001d00, .force 21 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 48 18 26))))))))))),
    (0x400000, .force 12 8 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x1060100010000000, .force 12 8 (.force 1 2 (.force 55 21 (.force 51 25 (.force 59 63 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))),
    (0x20000000000, .force 12 8 (.force 1 2 (.force 21 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 36 24 (.force 37 39 (.force 15 26 (.fork 5 10 53)))))))))))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2020000400400,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2002000000400400,
     True.intro⟩

public theorem win_19_10040000000400 : Winning 30 0x19 0x10040000000400 :=
  nodePacked 38 1 false
    [(0xe1a7e9b7e9bfa8a2, .force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))),
    (0x1000000000004004, .force 12 8 (.force 21 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x40020000400040, .force 55 21 (.force 12 8 (.force 51 25 (.force 59 63 (.force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))))),
    (0x800000002001300, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 39 36 (.force 15 27 (.fork 48 18 26))))))))))),
    (0x208100810000000, .force 1 2 (.force 12 8 (.force 21 55 (.force 41 61 (.force 22 60 (.fork 6 9 54))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_2004000400040,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20800a_42000000400040,
     True.intro⟩

public theorem win_19_10040000001000 : Winning 30 0x19 0x10040000001000 :=
  nodePacked 15 1 false
    [(0xffeffbffffff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_80020000008100,
     True.intro⟩

end TicTacToe.Qubic
