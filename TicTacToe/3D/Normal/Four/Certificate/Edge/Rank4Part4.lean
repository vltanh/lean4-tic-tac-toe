module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_4400008040 : Winning 29 0x1029 0x4400008040 :=
  nodePacked 22 1 false
    [(0xe000280040a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xfff90bbbf1f6f90, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 37 53 (.fork 52 7 36)))))))]
    [42, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_22200001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_202200001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8000002200001020,
     True.intro⟩

public theorem win_1029_4400008200 : Winning 29 0x1029 0x4400008200 :=
  nodePacked 42 1 false
    [(0x6, .force 4 8 (.force 7 6 (.force 21 63 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xfff78bb7f0f6dd0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x7000030000d00000, .force 8 4 (.force 1 2 (.force 25 59 (.force 21 63 (.force 37 53 (.force 17 29 (.fork 49 13 33))))))),
    (0x8000800080200000, .force 4 8 (.force 2 1 (.force 7 6 (.force 22 62 (.force 52 37 (.force 36 20 (.force 48 24 (.fork 60 41 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_6000008040 : Winning 29 0x1029 0x6000008040 :=
  nodePacked 22 1 false
    [(0xe0000c0000800006, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))),
    (0x80000000200010, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0xf7ef00ffb1f6f80, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0x10000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.force 25 59 (.force 28 19 (.fork 60 41 44)))))))),
    (0x20000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.force 25 59 (.force 28 19 (.fork 60 40 44)))))))),
    (0x1000000000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63))))))))]
    [26, 36, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_6002001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_e000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_7000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8006000001020,
     True.intro⟩

public theorem win_1029_6000008200 : Winning 29 0x1029 0x6000008200 :=
  nodePacked 48 1 false
    [(0xe008e02062006, .force 36 24 (.force 4 8 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfff0ff00fdf84dd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [32, 36] (by decide +kernel)
    ⟨moveForcesPacked 36 24 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600082_12020000808008),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2020000008088,
     True.intro⟩

public theorem win_1029_7000008000 : Winning 29 0x1029 0x7000008000 :=
  nodePacked 39 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeff0ffbff4d90, .force 1 2 (.fork 9 6 13)),
    (0x200, .force 1 2 (.force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 22 20 (.fork 41 60 61))))))))]
    [6, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_22200201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_40022200001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8000000022200001,
     True.intro⟩

public theorem win_1029_c000008040 : Winning 29 0x1029 0xc000008040 :=
  nodePacked 22 1 false
    [(0xe0002c0040a00006, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0xff7d00fb71f6f90, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x30000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 52 36 (.fork 37 7 53))))))),
    (0x1000000000000000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63))))))))]
    [27, 36, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_3001001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_b000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_7000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_1003000001020,
     True.intro⟩

public theorem win_1029_c000008200 : Winning 29 0x1029 0xc000008200 :=
  nodePacked 37 1 false
    [(0xef07fc1ff70f6006, .force 4 8 (.force 7 6 (.force 22 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0xd0010000000dd0, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))),
    (0x1000020000d00000, .force 8 4 (.force 1 2 (.force 21 53 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 49 13 33))))))),
    (0x20000000200000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 60)))))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_402020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000002020041,
     True.intro⟩

public theorem win_1029_c008008000 : Winning 29 0x1029 0xc008008000 :=
  nodePacked 51 1 false
    [(0xfff7ff0ff7ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 35 19 (.force 34 17 (.force 33 32 (.force 2 1 (.fork 18 48 50)))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_400400000e000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_400400000d000,
     True.intro⟩

public theorem win_1029_d000008000 : Winning 29 0x1029 0xd000008000 :=
  nodePacked 37 1 false
    [(0xfff7ff0ff7ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))]
    [27, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_422020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000022020001,
     True.intro⟩

public theorem win_1029_e000008000 : Winning 29 0x1029 0xe000008000 :=
  nodePacked 36 1 false
    [(0x4002246, .force 48 24 (.force 4 8 (.force 32 16 (.force 20 52 (.fork 40 44 60))))),
    (0xfff6ff0ff3ff4d90, .force 1 2 (.fork 9 6 13))]
    [27, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28209_400022201000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28209_8000022201000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28209_8000000022201000,
     True.intro⟩

public theorem win_1029_24000008040 : Winning 29 0x1029 0x24000008040 :=
  nodePacked 48 1 false
    [(0xeeaeeca6feae6e86, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110011001100110, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 40 60 (.fork 32 35 44))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [22, 35, 44, 54] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_802000000b000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_802000800a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_802800000a000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_802000000e000,
     True.intro⟩

public theorem win_1029_24800008000 : Winning 29 0x1029 0x24800008000 :=
  nodePacked 44 1 false
    [(0x2246, .force 60 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0xffffedb7ffff4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_b0000008000 : Winning 29 0x1029 0xb0000008000 :=
  nodePacked 42 1 false
    [(0x2246, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0xfffff0ffffff4d90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_10000000000c4 : Winning 29 0x1029 0x10000000000c4 :=
  nodePacked 21 1 false
    [(0x7776bb3bfd5daa02, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88800c402820110, .force 15 10 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x8000440000004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_10000000004c4,
     True.intro⟩

public theorem win_1029_1000000000284 : Winning 29 0x1029 0x1000000000284 :=
  nodePacked 63 1 false
    [(0x77f2bbbbddd9ec42, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x80c044402260010, .force 46 29 (.force 43 23 (.force 15 10 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62))))))),
    (0x100, .force 46 29 (.force 43 23 (.force 42 21 (.force 38 34 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))),
    (0x400020000000, .force 43 23 (.force 42 21 (.force 41 40 (.force 15 10 (.force 47 31 (.force 37 32 (.force 45 33 (.fork 60 22 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000484 : Winning 29 0x1029 0x1000000000484 :=
  nodePacked 21 1 false
    [(0x73d6fbbbddddaa02, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x828004422020110, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 9 6 13)))))),
    (0x4000, .force 6 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0x8400000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 1 61 (.fork 9 6 13)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_10000000004c4,
     True.intro⟩

public theorem win_1029_10000000004c0 : Winning 29 0x1029 0x10000000004c0 :=
  nodePacked 21 1 false
    [(0x5020030000d00002, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x2bdef8ffff0feb10, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x40000000000, .force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 49 13 (.force 17 29 (.fork 1 2 33))))))),
    (0x8400000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 35 19 (.force 41 44 (.fork 1 2 61)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_10000000004c4,
     True.intro⟩

public theorem win_1029_1000000000a04 : Winning 29 0x1029 0x1000000000a04 :=
  nodePacked 21 1 false
    [(0x73d6f3bbd5dde4c2, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x20000000000110, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0x408004422020000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 4 6 8)))))),
    (0x88000c0008000000, .force 4 8 (.force 10 15 (.force 6 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000002480 : Winning 29 0x1029 0x1000000002480 :=
  nodePacked 21 1 false
    [(0xceec0cf8e8f8b10, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x73103b1071504046, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x2000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8000040000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000002c00 : Winning 29 0x1029 0x1000000002c00 :=
  nodePacked 42 1 false
    [(0x57769bbbddddc2c6, .force 8 4 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59))))),
    (0x2888604422020110, .force 9 6 (.force 2 1 (.force 22 62 (.force 41 60 (.force 63 21 (.fork 43 23 40)))))),
    (0x8000000000200000, .force 8 4 (.force 2 1 (.force 6 9 (.force 22 62 (.force 25 59 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000004c00 : Winning 29 0x1029 0x1000000004c00 :=
  nodePacked 42 1 false
    [(0xcee80efae0f80d0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x7310331051d02202, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x80000000004, .force 6 9 (.force 8 4 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59)))))),
    (0x400000000100, .force 9 6 (.force 2 1 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))))),
    (0x8000000000200000, .force 8 4 (.force 2 1 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000008042 : Winning 29 0x1029 0x1000000008042 :=
  nodePacked 21 2 false
    [(0x7776bb9fd9dd6e84, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x88000000000110, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 60 41 44))))))),
    (0x800400026020000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 8 38))))))),
    (0x4000000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))))),
    (0x40000000000, .force 4 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 20 22 (.fork 36 39 52))))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008042,
     True.intro⟩

public theorem win_1029_1000000008044 : Winning 29 0x1029 0x1000000008044 :=
  nodePacked 21 1 false
    [(0x7776bb9bf9dd2a82, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88004000000110, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 45 33 (.force 61 1 (.fork 29 13 46)))))))),
    (0x800400406020000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 8 38))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 19 (.force 32 33 (.force 42 46 (.fork 37 47 53))))))))]
    [10, 14, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000000008444,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_1000000008b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008044,
     True.intro⟩

public theorem win_1029_1000000008050 : Winning 29 0x1029 0x1000000008050 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 35 38))))))),
    (0xffef1dffb0f2b80, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x50000a0004d04400, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 1 2 9)))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008050,
     True.intro⟩

public theorem win_1029_1000000008084 : Winning 29 0x1029 0x1000000008084 :=
  nodePacked 37 1 false
    [(0x7306bb1bfd5d6e42, .force 4 8 (.force 21 53 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0xcd840c402020110, .force 9 6 (.force 1 13 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))),
    (0x8020040000a00000, .force 9 6 (.force 13 1 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_10000000080c0 : Winning 29 0x1029 0x10000000080c0 :=
  nodePacked 37 1 false
    [(0x7f56bb9bdddd6e06, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020110, .force 1 2 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))),
    (0x20000000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.force 42 47 (.fork 8 4 59))))))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000008140 : Winning 29 0x1029 0x1000000008140 :=
  nodePacked 37 1 false
    [(0x3000030000404406, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 39 36 (.force 55 4 (.fork 23 7 43)))))))),
    (0x47def0dffd0f2a90, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x80200c0000100000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 45 33 (.fork 61 21 29))))))))),
    (0x200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 45 33 (.force 29 61 (.force 63 46 (.force 23 43 (.force 55 59 (.fork 7 39 52))))))))))))),
    (0x800000002800000, .force 1 2 (.force 21 53 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000008240 : Winning 29 0x1029 0x1000000008240 :=
  nodePacked 21 1 false
    [(0xceec0cfaa0f0d90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x73103b1051d06006, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x4000000, .force 37 53 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000040000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008240,
     True.intro⟩

public theorem win_1029_1000000008280 : Winning 29 0x1029 0x1000000008280 :=
  nodePacked 22 1 false
    [(0x4000040000000006, .force 4 8 (.force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 21 55 (.fork 20 23 40))))))),
    (0xf7ef05ffb1f6d50, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.fork 41 40 60))))),
    (0xb0800b8000a00000, .force 2 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8000002001410,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8004000001410,
     True.intro⟩

public theorem win_1029_1000000008440 : Winning 29 0x1029 0x1000000008440 :=
  nodePacked 21 1 false
    [(0x5420830080d00002, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x2bde78df7b0f6b90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x40004000000, .force 37 53 (.force 4 8 (.force 38 55 (.force 25 51 (.force 49 13 (.force 17 29 (.fork 1 2 33))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 35 19 (.force 41 44 (.fork 1 2 61)))))))]
    [2, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000000008444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008440,
     True.intro⟩

public theorem win_1029_1000000008840 : Winning 29 0x1029 0x1000000008840 :=
  nodePacked 37 1 false
    [(0x7f56bb9bdddd6086, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020710, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x20000000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.force 42 47 (.fork 8 4 59))))))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000008a00 : Winning 29 0x1029 0x1000000008a00 :=
  nodePacked 21 1 false
    [(0x7000030000500406, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0xffef0dffb8f60d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0004000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.fork 4 8 36))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 44 28 (.force 38 35 (.fork 4 8 55)))))))]
    [8, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000000008b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1002000008a00,
     True.intro⟩

public theorem win_1029_100000000a080 : Winning 29 0x1029 0x100000000a080 :=
  nodePacked 26 1 false
    [(0x9fb08aaf8bab0010, .force 6 9 (.force 2 1 (.force 14 10 (.force 38 50 (.force 22 54 (.force 62 42 (.fork 30 18 46))))))),
    (0x604e715070540002, .force 9 6 (.force 8 4 (.force 11 10 (.force 41 56 (.force 25 57 (.force 59 42 (.fork 27 24 43))))))),
    (0x900, .force 6 9 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 63 21 (.force 43 23 (.fork 41 40 60)))))))),
    (0x4004, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 63 21 (.force 46 29 (.fork 38 34 51)))))))),
    (0x40000000000, .force 9 6 (.force 2 1 (.force 8 4 (.force 11 10 (.force 41 56 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))))]
    [6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8000000000000145,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000000000000145,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_209408_8000000000000125,
     True.intro⟩

public theorem win_1029_1000000018040 : Winning 29 0x1029 0x1000000018040 :=
  nodePacked 37 1 false
    [(0x7f56bb9bddd06e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x884044220e0110, .force 1 2 (.force 21 53 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 4 8 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000020300 : Winning 29 0x1029 0x1000000020300 :=
  nodePacked 21 1 false
    [(0x7000030000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffef0ffff8de0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x40000000800, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 22 52 (.force 54 38 (.force 20 23 (.fork 60 40 41))))))))),
    (0x8000080000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000000020700,
     True.intro⟩

public theorem win_1029_1000000088040 : Winning 29 0x1029 0x1000000088040 :=
  nodePacked 37 1 false
    [(0x30000b0000d04406, .force 4 8 (.force 21 53 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0x4fdef0dfff072b90, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 8 4 (.force 25 49 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000002800000201,
     True.intro⟩

public theorem win_1029_1000000088200 : Winning 29 0x1029 0x1000000088200 :=
  nodePacked 37 1 false
    [(0x30000b0000d00006, .force 4 8 (.force 21 53 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0x4fdef0dfff076dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x8000040000000000, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000408040 : Winning 29 0x1029 0x1000000408040 :=
  nodePacked 38 1 false
    [(0x7f76bb9bc9956e86, .force 51 25 (.force 34 17 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x80000000000110, .force 1 2 (.force 9 13 (.force 25 51 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46))))))),
    (0x80004004100a0000, .force 4 8 (.force 1 2 (.force 9 13 (.force 21 55 (.force 41 61 (.fork 25 51 57)))))),
    (0x200000, .force 8 4 (.force 1 2 (.force 9 13 (.force 25 51 (.force 42 59 (.force 46 34 (.force 41 57 (.force 43 40 (.fork 63 23 29))))))))),
    (0x22000000, .force 4 8 (.force 1 2 (.force 13 9 (.force 21 55 (.force 42 63 (.force 34 46 (.force 41 61 (.force 35 44 (.fork 51 17 19))))))))),
    (0x40000000000, .force 4 8 (.force 21 55 (.force 37 53 (.force 25 51 (.force 17 29 (.force 49 13 (.fork 1 2 33))))))),
    (0x8000000000000, .force 4 8 (.force 1 2 (.force 13 9 (.force 21 55 (.force 61 41 (.force 29 45 (.fork 63 42 46)))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8006000001020,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8002002001020,
     True.intro⟩

public theorem win_1029_1000000800012 : Winning 29 0x1029 0x1000000800012 :=
  nodePacked 60 2 false
    [(0xedb6edb7ed0fed84, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x100010000240, .force 41 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 21 53 (.force 40 20 (.fork 42 43 63))))))),
    (0x248024802700000, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000800042 : Winning 29 0x1029 0x1000000800042 :=
  nodePacked 63 2 false
    [(0x57f6b9bbdd0dee84, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x2808064402720110, .force 15 10 (.force 47 31 (.force 14 13 (.force 11 7 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x400020000000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 8 4 (.force 25 59 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000800044 : Winning 29 0x1029 0x1000000800044 :=
  nodePacked 21 1 false
    [(0x7776bb3bfd5daa02, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88800c402020190, .force 15 10 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0x8000440000004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000000800444,
     True.intro⟩

public theorem win_1029_1000000808040 : Winning 29 0x1029 0x1000000808040 :=
  nodePacked 37 1 false
    [(0x7f56bb9bdd5d6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x8088444400000110, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x22020000, .force 1 2 (.force 21 53 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x20000000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.force 42 47 (.fork 8 4 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000808200 : Winning 29 0x1029 0x1000000808200 :=
  nodePacked 37 1 false
    [(0x7f56bb9bdd5d60c6, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020d10, .force 1 2 (.force 21 53 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x8020040000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 1 2 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000004008040 : Winning 29 0x1029 0x1000004008040 :=
  nodePacked 37 1 false
    [(0x7306bb9bf0dd6e86, .force 4 8 (.force 21 53 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x8d840440b020110, .force 1 2 (.force 21 53 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0x8420040000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 4 8 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000004008400 : Winning 29 0x1029 0x1000004008400 :=
  nodePacked 37 1 false
    [(0x88ee88cf88ef0990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x40, .force 21 53 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x200, .force 21 53 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000040004000401,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8400040000000401,
     True.intro⟩

public theorem win_1029_1000004018000 : Winning 29 0x1029 0x1000004018000 :=
  nodePacked 37 1 false
    [(0x8cee8ccf08ce2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x80000040, .force 21 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x200, .force 21 53 (.force 4 8 (.force 7 6 (.force 22 52 (.force 23 20 (.fork 55 38 39))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000842000000001,
     True.intro⟩

public theorem win_1029_1000004088000 : Winning 29 0x1029 0x1000004088000 :=
  nodePacked 37 1 false
    [(0xfffeffdffbf76c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000004408000 : Winning 29 0x1029 0x1000004408000 :=
  nodePacked 37 1 false
    [(0xfffeffdfbbbb6c06, .force 6 9 (.fork 4 7 8)),
    (0x1d0, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.fork 1 2 9))))))),
    (0x200, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.fork 1 2 41)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_80000e0000000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000044400000001,
     True.intro⟩

public theorem win_1029_1000004808000 : Winning 29 0x1029 0x1000004808000 :=
  nodePacked 37 1 false
    [(0xfffeffdffb7f6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000008008040 : Winning 29 0x1029 0x1000008008040 :=
  nodePacked 51 1 false
    [(0x7776bb9bf0dd6e86, .force 4 8 (.force 38 25 (.force 21 55 (.force 34 17 (.fork 42 46 63))))),
    (0x8880440401220110, .force 1 2 (.force 9 13 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35)))))),
    (0x4000000000, .force 4 8 (.force 17 34 (.force 1 2 (.force 49 33 (.force 13 9 (.force 37 25 (.force 21 53 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 7 36)))))))))))]
    [25, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_5004002000080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_c004002000080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_4004002001080,
     True.intro⟩

public theorem win_1029_1000008008200 : Winning 29 0x1029 0x1000008008200 :=
  nodePacked 37 1 false
    [(0x7f56bb1bd5dd60c6, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x80404422020d10, .force 1 2 (.force 21 53 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x8020040000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 1 2 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000000400020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008000400000041,
     True.intro⟩

public theorem win_1029_1000080008040 : Winning 29 0x1029 0x1000080008040 :=
  nodePacked 37 1 false
    [(0x7f563b9b5ddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020110, .force 1 2 (.force 21 53 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0x20040000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 4 8 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [47, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000000100010041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8001000100000041,
     True.intro⟩

public theorem win_1029_1000084008000 : Winning 29 0x1029 0x1000084008000 :=
  nodePacked 37 1 false
    [(0xcee0ccf08ce2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x10040, .force 21 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x200, .force 21 53 (.force 4 8 (.force 7 6 (.force 38 55 (.force 52 22 (.fork 36 20 39))))))]
    [21, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000042100000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000040100010001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8001040100000001,
     True.intro⟩

public theorem win_1029_1000100008040 : Winning 29 0x1029 0x1000100008040 :=
  nodePacked 37 1 false
    [(0x7f56bb9adddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020110, .force 1 2 (.force 21 53 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 4 8 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000104008000 : Winning 29 0x1029 0x1000104008000 :=
  nodePacked 37 1 false
    [(0x8cee8cce88ef2c06, .force 6 9 (.fork 4 7 8)),
    (0x7310731073104190, .force 9 6 (.fork 1 13 2)),
    (0x40, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x200, .force 4 8 (.force 7 6 (.force 21 53 (.force 22 52 (.force 23 20 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000200008040 : Winning 29 0x1029 0x1000200008040 :=
  nodePacked 37 1 false
    [(0x30000b0000d04406, .force 4 8 (.force 21 53 (.force 63 42 (.force 38 55 (.force 29 46 (.fork 25 17 51)))))),
    (0x4fdef0ddff0f2b90, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 34 17 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000200008200 : Winning 29 0x1029 0x1000200008200 :=
  nodePacked 37 1 false
    [(0x72020a0000d00006, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))),
    (0xddcf1ddff0f6dd0, .force 21 53 (.force 63 42 (.force 1 2 (.force 41 61 (.force 23 43 (.fork 22 20 60)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x8000040000000000, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000204008000 : Winning 29 0x1029 0x1000204008000 :=
  nodePacked 37 1 false
    [(0xfffeffddfbff6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 21 53 (.force 63 42 (.force 1 2 (.force 41 61 (.force 23 43 (.fork 22 20 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000400000300 : Winning 29 0x1029 0x1000400000300 :=
  nodePacked 21 1 false
    [(0x7004030000540006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xffaf0fbff8be0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x800, .force 10 15 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x80000c0000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_1000400000700,
     True.intro⟩

public theorem win_1029_1000400008040 : Winning 29 0x1029 0x1000400008040 :=
  nodePacked 37 1 false
    [(0x7306bb9bdddd6e86, .force 4 8 (.force 21 53 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0x8cd8444000000110, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x22020000, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))),
    (0x20000000200000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000400008200 : Winning 29 0x1029 0x1000400008200 :=
  nodePacked 37 1 false
    [(0x7706bb9bdddd60c6, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))),
    (0x8d8000022020d10, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x20004000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x8000440000000000, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000404008000 : Winning 29 0x1029 0x1000404008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 63 42 (.force 29 46 (.fork 25 17 51))))))),
    (0xfffeffdbfbff4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000800008040 : Winning 29 0x1029 0x1000800008040 :=
  nodePacked 37 1 false
    [(0x7f56bb93dddd6e86, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))),
    (0x88404422020110, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 8 4 (.force 25 49 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000002000080201,
     True.intro⟩

public theorem win_1029_1000800008200 : Winning 29 0x1029 0x1000800008200 :=
  nodePacked 37 1 false
    [(0x30008b8000d00006, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x4fde7057ff0f6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x8000040000000000, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
