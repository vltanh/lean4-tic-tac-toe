module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_19_80400000000100 : Winning 30 0x19 0x80400000000100 :=
  nodePacked 22 1 false
    [(0xc000000040a04006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2f7fb0ffbf1fbee0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0xd0000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8010200000000800,
     True.intro⟩

public theorem win_19_80400000000200 : Winning 30 0x19 0x80400000000200 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x4f7fb0ffff0ffde0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 12 8 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80400000000400 : Winning 30 0x19 0x80400000000400 :=
  nodePacked 60 1 false
    [(0xc0000e8000e00086, .force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44))))),
    (0x2f7fb07fff0ffb60, .force 22 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x10000100000, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 44 28 (.fork 38 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80400000001000 : Winning 30 0x19 0x80400000001000 :=
  nodePacked 63 1 false
    [(0x4f7fb0bbff0fefe0, .force 23 43 (.force 21 42 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x100000, .force 2 1 (.force 42 21 (.force 22 62 (.force 43 23 (.fork 41 40 60))))),
    (0x2000004400000000, .force 2 1 (.force 43 23 (.force 42 21 (.force 41 40 (.fork 22 60 62))))),
    (0x90000000000, .force 21 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))))]
    [1, 2, 21, 22, 23, 41, 42, 60] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40140000020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40100040020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40100008020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40100000028,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_401000000a0,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_1000040100000020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_1040100000020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_60100000020,
     True.intro⟩

public theorem win_19_80400000004000 : Winning 30 0x19 0x80400000004000 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xbf72bff0bff0bfe0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 36 24 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_11009_444000080000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_d00000080000000,
     True.intro⟩

public theorem win_19_80400000008000 : Winning 30 0x19 0x80400000008000 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x4f7fb0ffff0f7fe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 41 22 (.force 12 8 (.force 9 6 (.force 25 57 (.force 44 28 (.fork 38 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_80800000001000 : Winning 30 0x19 0x80800000001000 :=
  nodePacked 60 1 false
    [(0xe000000000200006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xf7f70ffff8fefe0, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_80402010000,
     True.intro⟩

public theorem win_19_81000000000020 : Winning 30 0x19 0x81000000000020 :=
  nodePacked 41 1 false
    [(0xe0000d0000300006, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0xf7ef0ffff8fffc0, .force 60 22 (.force 1 2 (.force 40 20 (.force 21 61 (.fork 42 43 63))))),
    (0x1000000000400000, .force 1 2 (.force 12 8 (.force 9 6 (.force 25 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_81000000000040 : Winning 30 0x19 0x81000000000040 :=
  nodePacked 22 1 false
    [(0xe000000000000006, .force 12 8 (.force 60 41 (.force 20 40 (.force 21 23 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))),
    (0xf7ef8ffff0fffa0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x30000900000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 19 28 (.force 21 63 (.force 51 35 (.fork 17 29 34)))))))),
    (0x200000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 41 60 (.force 9 57 (.force 11 10 (.force 40 43 (.fork 56 24 26))))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 9 57 (.force 19 28 (.fork 51 35 38))))))))))),
    (0x1000000000000000, .force 2 1 (.force 8 12 (.force 42 62 (.force 59 25 (.force 63 21 (.force 43 23 (.force 11 27 (.force 10 9 (.fork 15 5 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_81000000000080 : Winning 30 0x19 0x81000000000080 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 12 8 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xf7ef17fff0fff60, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000500000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_81000000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_81008000000080,
     True.intro⟩

public theorem win_19_81000000000100 : Winning 30 0x19 0x81000000000100 :=
  nodePacked 22 1 false
    [(0xc000000000a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2e6ef0ffff1ffee0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x50000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 15 11 (.fork 5 6 10)))))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x110080000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 60 41 (.fork 20 23 40)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8018000000000800,
     True.intro⟩

public theorem win_19_81000000000200 : Winning 30 0x19 0x81000000000200 :=
  nodePacked 22 1 false
    [(0xa100000000a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x4e6ef1ffff0ffde0, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x100a0000100000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 19 28 (.force 21 63 (.force 51 35 (.fork 17 29 34)))))))),
    (0x40000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x1000000000000000, .force 2 1 (.force 12 8 (.force 42 62 (.force 63 21 (.force 46 29 (.force 38 34 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_81000000000400 : Winning 30 0x19 0x81000000000400 :=
  nodePacked 22 1 false
    [(0xe000050000b00002, .force 12 8 (.force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))),
    (0x4, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54)))))),
    (0xf7ef8ffff0ffbe0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x20000000000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63)))))))),
    (0x1000000000000000, .force 2 1 (.force 12 8 (.force 42 62 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 6 9 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_81000000001000 : Winning 30 0x19 0x81000000001000 :=
  nodePacked 15 1 false
    [(0xff7effeffeff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18000008008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_18008000008000,
     True.intro⟩

public theorem win_19_81000000004000 : Winning 30 0x19 0x81000000004000 :=
  nodePacked 22 1 false
    [(0xc0000d8000b00086, .force 60 41 (.force 12 8 (.force 28 44 (.force 25 19 (.force 6 9 (.fork 38 51 54)))))),
    (0x2f7ef07fff0fbf60, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x1000020000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_81000000008000 : Winning 30 0x19 0x81000000008000 :=
  nodePacked 22 1 false
    [(0xe000050000b00006, .force 60 41 (.force 12 8 (.force 6 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))),
    (0xf7ef8dffb0f7fe0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x1000020000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_18000002001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_18004000001000,
     True.intro⟩

public theorem win_19_82000000001000 : Winning 30 0x19 0x82000000001000 :=
  nodePacked 22 1 false
    [(0xc000000010a20006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2f7de0fdef1defe0, .force 2 1 (.force 42 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0xd0200000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0x120000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8014000000008000,
     True.intro⟩

public theorem win_19_84000000001000 : Winning 30 0x19 0x84000000001000 :=
  nodePacked 60 1 false
    [(0xc000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x2f7bf07fff0fef60, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0xe8000400080, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_40000402010000,
     True.intro⟩

public theorem win_19_88000000001000 : Winning 30 0x19 0x88000000001000 :=
  nodePacked 63 1 false
    [(0x4f77f0bffd0fefe0, .force 23 43 (.force 21 42 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x100000, .force 2 1 (.force 42 21 (.force 22 62 (.force 43 23 (.fork 41 40 60))))),
    (0x90000000000, .force 21 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))),
    (0x2000000000000000, .force 2 1 (.force 43 23 (.force 42 21 (.force 41 40 (.fork 22 60 62)))))]
    [1, 2, 21, 22, 23, 25, 38, 41, 42, 60] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40040200020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40000240020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40000208020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40000200028,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_400002000a0,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_8000040000200020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_40000200021,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_1000040000200020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_1040000200020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004400400_60000200020,
     True.intro⟩

public theorem win_19_90000000000020 : Winning 30 0x19 0x90000000000020 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 41 57 (.fork 22 20 60)))))))),
    (0x4f0ff0ffff0fffc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000d00000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 9 6 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000000020,
     True.intro⟩

public theorem win_19_90000000000040 : Winning 30 0x19 0x90000000000040 :=
  nodePacked 22 1 false
    [(0xe000000000200006, .force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36))))))))),
    (0xf0ff8ffff0fffa0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x30000900000, .force 2 1 (.force 8 12 (.force 42 62 (.force 25 59 (.force 19 28 (.force 21 63 (.force 51 35 (.fork 17 29 34)))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 9 57 (.force 19 28 (.fork 51 35 38))))))))))),
    (0x1000000000000000, .force 2 1 (.force 8 12 (.force 42 62 (.force 59 25 (.force 63 21 (.force 43 23 (.force 11 27 (.force 10 9 (.fork 15 5 7)))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_d0000000000020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_b0000000000020,
     True.intro⟩

public theorem win_19_90000000000080 : Winning 30 0x19 0x90000000000080 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 63 42 (.force 12 8 (.force 9 6 (.force 29 46 (.force 25 17 (.force 41 57 (.force 23 43 (.fork 22 20 60)))))))),
    (0x4f0ff05fff0fff60, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000100000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))))]
    [22, 23, 37, 39, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90002000000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90008000000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000000080,
     True.intro⟩

public theorem win_19_90000000000100 : Winning 30 0x19 0x90000000000100 :=
  nodePacked 21 1 false
    [(0x2707f8ffff0ffee0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x808000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x4000010000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [1, 2, 20, 22, 41, 42, 53, 54, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000000102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90000000400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90020000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_90040000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_1090000000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_8090000000000100,
     True.intro⟩

public theorem win_19_90000000000200 : Winning 30 0x19 0x90000000000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 12 8 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0xf0ff1ffff0ffde0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd00000, .force 8 12 (.force 1 2 (.force 41 61 (.force 42 63 (.force 59 25 (.force 40 43 (.force 56 24 (.force 26 11 (.fork 58 10 57))))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 24 16 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))),
    (0x80000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 42 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))))),
    (0x8000000000000000, .force 1 2 (.force 8 12 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 24 (.force 26 11 (.force 16 31 (.force 58 10 (.fork 59 25 57)))))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000000200,
     True.intro⟩

public theorem win_19_90000000000400 : Winning 30 0x19 0x90000000000400 :=
  nodePacked 21 1 false
    [(0x6, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.force 38 51 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x2707f8ffff0ffbe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x5008010000d00000, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x20000000000, .force 2 1 (.force 12 8 (.force 9 6 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 9 6 57))))))))),
    (0x800000000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000000000000000, .force 1 2 (.force 8 12 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.force 26 11 (.force 16 31 (.force 48 32 (.force 33 18 (.fork 37 15 45)))))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000000400,
     True.intro⟩

public theorem win_19_90000000001000 : Winning 30 0x19 0x90000000001000 :=
  nodePacked 48 1 false
    [(0xff04fff0fff0efe0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080080400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080088000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080880000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000088080000,
     True.intro⟩

public theorem win_19_90000000004000 : Winning 30 0x19 0x90000000004000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 12 8 (.force 6 9 (.force 5 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.fork 38 51 54))))))))),
    (0x4e0ef0ffff0fbfe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x1101090000d00000, .force 12 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61))))))),
    (0x20000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 53 37 (.fork 23 20 43))))))))))),
    (0x40000000000, .force 1 2 (.force 12 8 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.fork 9 6 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 8 12 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.force 11 26 (.force 10 9 (.fork 15 5 7)))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000004000,
     True.intro⟩

public theorem win_19_90000000008000 : Winning 30 0x19 0x90000000008000 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 12 8 (.force 6 9 (.force 5 7 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 53 37 (.fork 23 20 43)))))))))),
    (0x4f0ff0ffff0f7fe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000d00000, .force 1 2 (.force 12 8 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_b0000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_d0000000008000,
     True.intro⟩

public theorem win_19_a0000000001000 : Winning 30 0x19 0xa0000000001000 :=
  nodePacked 48 1 false
    [(0xff04fff0fff0efe0, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080800400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080808000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000080880000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000088800000,
     True.intro⟩

public theorem win_19_b0000000000000 : Winning 30 0x19 0xb0000000000000 :=
  nodePacked 54 1 false
    [(0x2, .force 12 8 (.force 6 9 (.force 22 38 (.force 5 7 (.force 60 41 (.force 20 40 (.force 44 28 (.force 10 15 (.force 2 14 (.force 42 62 (.fork 21 23 63))))))))))),
    (0xe0a0, .force 1 2 (.force 12 8 (.force 6 9 (.force 22 38 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))))),
    (0xff0fffffffff0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [2, 6, 8, 9, 10, 12] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_100e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_e10,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_40000000000e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_80000000000e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_10000000000e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600140_4000000e00,
     True.intro⟩

public theorem win_19_c0000000001000 : Winning 30 0x19 0xc0000000001000 :=
  nodePacked 15 1 false
    [(0xff0fffffffff6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11, 52, 53] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_30000000008040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_30000000008020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_30000000008010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_30000000008200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_30000000008100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_b0000000008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_70000000008000,
     True.intro⟩

public theorem win_19_d0000000000000 : Winning 30 0x19 0xd0000000000000 :=
  nodePacked 53 1 false
    [(0xff0fffffffff0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x8000, .force 1 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 21 37 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))))))]
    [1, 2, 5, 6, 7, 8, 9, 10, 12, 14] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_11010080,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_11010800,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_11810000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_19010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_91010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_811010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_8011010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_80011010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_8000011010000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_188008_800000011010000,
     True.intro⟩

public theorem win_19_100000000200002 : Winning 30 0x19 0x100000000200002 :=
  nodePacked 41 2 false
    [(0xeeeeeccfee8eee64, .force 60 22 (.force 20 40 (.force 36 52 (.force 12 8 (.force 24 48 (.fork 28 16 44)))))),
    (0x11103000110080, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0x1000000010000000, .force 12 8 (.force 9 6 (.force 25 57 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 49 13 (.fork 48 18 50))))))))))]
    [8, 12, 22, 24, 40] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000000082,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000008002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80060000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80028000000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200809_80020000800002,
     True.intro⟩

public theorem win_19_100000000200004 : Winning 30 0x19 0x100000000200004 :=
  nodePacked 15 1 false
    [(0xfeffffffffdf3302, .force 5 10 (.fork 7 6 11)),
    (0x40, .force 11 7 (.force 8 12 (.fork 10 5 9))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9))),
    (0x4800, .force 5 10 (.force 6 7 (.fork 12 8 9)))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000000400042,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_800000000400012,
     True.intro⟩

public theorem win_19_100000000200020 : Winning 30 0x19 0x100000000200020 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfed0ffd1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100002220000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_18009_100020220000,
     True.intro⟩

public theorem win_19_100000000200040 : Winning 30 0x19 0x100000000200040 :=
  nodePacked 48 1 false
    [(0xc000e000e0006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfef2fff0ffd0ffa0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_801200004,
     True.intro⟩

public theorem win_19_100000000200080 : Winning 30 0x19 0x100000000200080 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfef0fff1ffd0ff60, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000000200100 : Winning 30 0x19 0x100000000200100 :=
  nodePacked 48 1 false
    [(0xfef2fef0fed0fee0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 24, 32, 33, 34, 40, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_b00200000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_d00200000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_900208000,
     True.intro⟩

public theorem win_19_100000000200200 : Winning 30 0x19 0x100000000200200 :=
  nodePacked 48 1 false
    [(0xe000e00060006, .force 32 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfef0fff0ffd8fde0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1800200004,
     True.intro⟩

public theorem win_19_100000000200400 : Winning 30 0x19 0x100000000200400 :=
  nodePacked 51 1 false
    [(0x2000784070006, .force 12 8 (.force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xeee4fff07bd0fbe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x1011000000080000, .force 17 34 (.force 12 8 (.force 25 38 (.force 1 2 (.force 49 33 (.force 13 37 (.fork 9 5 6))))))),
    (0x800000000, .force 2 1 (.force 34 17 (.force 18 50 (.force 12 8 (.force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000000201000 : Winning 30 0x19 0x100000000201000 :=
  nodePacked 48 1 false
    [(0xdef0fdf8ffd0efe0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000020000080000, .force 32 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11049_1000800200210),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1000800208000,
     True.intro⟩

public theorem win_19_100000000204000 : Winning 30 0x19 0x100000000204000 :=
  nodePacked 51 1 false
    [(0x2000780070006, .force 19 35 (.force 12 8 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))),
    (0xeee4fff07bd0bfe0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x1011000804080000, .force 2 1 (.force 12 8 (.force 6 9 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000000208000 : Winning 30 0x19 0x100000000208000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 12 8 (.force 9 6 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))),
    (0xfef0fff1ffd07fe0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 12 8 (.force 9 6 (.force 25 38 (.force 13 5 (.fork 49 33 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_100000001200000 : Winning 30 0x19 0x100000001200000 :=
  nodePacked 5 1 false
    [(0xfefffefffedfec06, .force 6 7 (.fork 12 8 9)),
    (0x100000000c0, .force 8 12 (.force 1 2 (.force 10 15 (.fork 9 11 13)))),
    (0x1200, .force 7 6 (.fork 15 10 11))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_100000001200100,
     True.intro⟩

public theorem win_19_100002000001000 : Winning 30 0x19 0x100002000001000 :=
  nodePacked 21 1 false
    [(0x3000000000400006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x4eff70deff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8b0100900000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x40000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_180000000001000 : Winning 30 0x19 0x180000000001000 :=
  nodePacked 22 1 false
    [(0xa000000000a00006, .force 60 41 (.force 20 40 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0xe7ff07fff1fef60, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0x4000018000000080, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))))),
    (0xc0000000000, .force 1 2 (.force 41 60 (.force 21 61 (.force 20 23 (.force 52 36 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200089_8810000000008000,
     True.intro⟩

public theorem win_19_180000001000000 : Winning 30 0x19 0x180000001000000 :=
  nodePacked 60 1 false
    [(0x6, .force 22 41 (.force 12 8 (.force 40 20 (.force 28 44 (.force 25 19 (.force 6 9 (.fork 38 51 54))))))),
    (0x4e7ff0ffee0effe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10810000, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.fork 40 20 43))))),
    (0x100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 42 63 (.force 12 8 (.force 40 43 (.force 9 6 (.force 5 13 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))))))),
    (0xa0000e0000600000, .force 2 1 (.force 12 8 (.force 40 20 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))),
    (0x10000000000, .force 8 12 (.force 22 41 (.force 2 1 (.force 42 62 (.force 25 59 (.force 19 28 (.force 21 63 (.force 51 35 (.fork 17 29 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_200000000200100 : Winning 30 0x19 0x200000000200100 :=
  nodePacked 48 1 false
    [(0xddf0fdf8ffd0fee0, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x80000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2004020000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_8100208000,
     True.intro⟩

public theorem win_19_200000000201000 : Winning 30 0x19 0x200000000201000 :=
  nodePacked 15 1 false
    [(0xfdffffffffdf6306, .force 7 11 (.fork 5 6 10))]
    [5, 6, 7, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000000408040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000000408020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000000408010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000000408200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1089_400000000408100,
     True.intro⟩

public theorem win_19_200000002400000 : Winning 30 0x19 0x200000002400000 :=
  nodePacked 9 1 false
    [(0xfdffffffedb7eca6, .fork 12 6 8),
    (0x40, .force 8 12 (.force 10 11 (.force 5 15 (.fork 1 2 13)))),
    (0x1100, .force 1 2 (.force 5 13 (.force 15 10 (.fork 7 6 11))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_149_40024800000000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_149_40124000000000,
     True.intro⟩

public theorem win_19_200002000001000 : Winning 30 0x19 0x200002000001000 :=
  nodePacked 21 1 false
    [(0x3000000000400006, .force 55 38 (.force 63 42 (.force 51 59 (.force 19 35 (.force 23 43 (.force 27 31 (.fork 39 7 15))))))),
    (0x4dff70deff0fefe0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x8b0100900000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 10 14 (.fork 5 7 15))))))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.force 63 43 (.force 51 59 (.force 19 35 (.fork 27 15 31)))))))))),
    (0x8000000000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.force 60 22 (.force 40 20 (.fork 42 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_280000000001000 : Winning 30 0x19 0x280000000001000 :=
  nodePacked 60 1 false
    [(0xa000000000a00006, .force 20 40 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11)))))),
    (0x4d7ff0ffff0fefe0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0xe0000400000, .force 1 2 (.force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x10000000000, .force 22 41 (.force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.force 48 56 (.force 32 16 (.fork 37 7 47)))))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004220000_402014000,
     True.intro⟩

public theorem win_19_280000002000000 : Winning 30 0x19 0x280000002000000 :=
  nodePacked 41 1 false
    [(0x40000000006, .force 60 22 (.force 20 40 (.force 52 36 (.force 56 48 (.force 11 26 (.force 15 7 (.force 10 5 (.fork 8 9 12)))))))),
    (0x4d7ff0ffed07ffe0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0xb000090010f80000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400000000200100 : Winning 30 0x19 0x400000000200100 :=
  nodePacked 48 1 false
    [(0xfbf0fff0ffd8fee0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x4000000000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200002,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1100b_80100200024),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_80100208000,
     True.intro⟩

public theorem win_19_400000000201000 : Winning 30 0x19 0x400000000201000 :=
  nodePacked 48 1 false
    [(0xfbf0ffb0fdd8efe0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4004002000000, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2000000000000, .force 16 32 (.force 2 1 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 16, 17, 18, 32, 33, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200040,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000200400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_11009_1080000208000,
     True.intro⟩

public theorem win_19_400002000000002 : Winning 30 0x19 0x400002000000002 :=
  nodePacked 21 2 false
    [(0x7356bb9bfdddeee4, .force 12 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x1100, .force 55 38 (.force 63 42 (.force 23 43 (.force 20 22 (.force 7 39 (.force 36 52 (.force 15 11 (.fork 5 6 10)))))))),
    (0x8809440402020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0xa0004000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 12 8 (.force 9 6 (.force 25 57 (.fork 29 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000004 : Winning 30 0x19 0x400002000000004 :=
  nodePacked 21 1 false
    [(0x7377bb9fddddeee2, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x100, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000, .force 63 42 (.force 23 43 (.force 55 38 (.force 51 59 (.force 19 35 (.force 27 31 (.fork 39 7 15))))))),
    (0x8808440022020000, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x80004000000000, .force 12 8 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 25 57 (.fork 29 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000020 : Winning 30 0x19 0x400002000000020 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xbfff1dfff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000040 : Winning 30 0x19 0x400002000000040 :=
  nodePacked 21 1 false
    [(0x7377bb9fddddeea6, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888404022021100, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000080 : Winning 30 0x19 0x400002000000080 :=
  nodePacked 21 1 false
    [(0x70000a0000900006, .force 12 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0xbeff1dfff0fff60, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 12 8 (.force 6 9 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_400002000400080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200019_410002000000080,
     True.intro⟩

public theorem win_19_400002000000100 : Winning 30 0x19 0x400002000000100 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22)))))))),
    (0xbfff1dfff0ffee0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29))))))),
    (0x20000000000, .force 2 1 (.force 38 55 (.force 42 63 (.force 22 62 (.force 34 46 (.force 6 54 (.force 50 18 (.fork 14 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000200 : Winning 30 0x19 0x400002000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0xbfff1dfff0ffde0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000000400 : Winning 30 0x19 0x400002000000400 :=
  nodePacked 42 1 false
    [(0x70440b0000c00006, .force 12 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25))))),
    (0xbbbf0dfff1ffbe0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x200000, .force 2 1 (.force 12 8 (.force 9 6 (.force 22 62 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))))),
    (0x8000000000000000, .force 2 1 (.force 12 8 (.force 22 62 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.fork 6 9 54))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19_400002000001000 : Winning 30 0x19 0x400002000001000 :=
  nodePacked 60 1 false
    [(0x10000000000006, .force 22 41 (.force 20 40 (.force 21 23 (.force 38 55 (.force 54 6 (.force 51 57 (.force 34 17 (.fork 42 46 63)))))))),
    (0xbeff0dfff8fef60, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0xe0000e0000600080, .force 20 40 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.force 1 2 (.fork 17 49 51)))))))),
    (0x10000100000, .force 41 22 (.force 1 2 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
