module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_8004000008200 : Winning 29 0x1029 0x8004000008200 :=
  nodePacked 37 1 false
    [(0xc000040000000006, .force 4 8 (.force 7 6 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x10000000400dd0, .force 1 2 (.force 21 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))),
    (0x3fc7fb1ff79f6000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 2 1 (.force 42 62 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 60)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000402000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000002020041,
     True.intro⟩

public theorem win_1029_8004000200010 : Winning 29 0x1029 0x8004000200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff77ffbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [9] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_226610000_1020090060008)),
     True.intro⟩

public theorem win_1029_8004008008000 : Winning 29 0x1029 0x8004008008000 :=
  nodePacked 39 1 false
    [(0x2206, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 37 53 (.fork 22 20 52))))))),
    (0xfff7ff3ff7ff4d90, .force 1 2 (.fork 9 6 13))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8000402000201,
     True.intro⟩

public theorem win_1029_800800000a000 : Winning 29 0x1029 0x800800000a000 :=
  nodePacked 27 1 false
    [(0xfff7ff7ff7ff4c06, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 9 6 (.force 8 4 (.force 11 10 (.force 59 43 (.force 25 42 (.force 26 24 (.fork 41 56 57)))))))]
    [4, 6, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000400004101,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000400000141,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000400002101,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000400000301,
     True.intro⟩

public theorem win_1029_8008000208000 : Winning 29 0x1029 0x8008000208000 :=
  nodePacked 27 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfff7ff7ff7df4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000404000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8000404000201,
     True.intro⟩

public theorem win_1029_800c000008000 : Winning 29 0x1029 0x800c000008000 :=
  nodePacked 27 1 false
    [(0xfff7ff0ff7ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 36, 37] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8004400000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8004400000201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8404400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8044400000001,
     True.intro⟩

public theorem win_1029_8020000200002 : Winning 29 0x1029 0x8020000200002 :=
  nodePacked 61 2 false
    [(0xdff7fdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x280, .force 15 10 (.force 13 14 (.force 45 29 (.force 60 30 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))))))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_206610000_1004081040008),
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_1040080040008,
     True.intro⟩

public theorem win_1029_8040000400004 : Winning 29 0x1029 0x8040000400004 :=
  nodePacked 62 1 false
    [(0xbff7fbffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x240, .force 8 4 (.force 15 10 (.force 14 13 (.force 30 46 (.force 60 45 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_8040004000400 : Winning 29 0x1029 0x8040004000400 :=
  nodePacked 58 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xfbf7fbfffbff8990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_1020020090001),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_1004020090001),
     True.intro⟩

public theorem win_1029_9000000008040 : Winning 29 0x1029 0x9000000008040 :=
  nodePacked 25 1 false
    [(0x6, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x4880100010480110, .force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.force 29 17 (.fork 63 42 46)))))),
    (0x2770e95fe1b76e80, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x20000000000, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 21 23 63)))))))),
    (0x40000000000, .force 4 8 (.force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))),
    (0x1000000000000000, .force 8 4 (.force 1 2 (.force 9 13 (.force 42 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))),
    (0x8000000000000000, .force 8 4 (.force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 40 20 (.fork 42 43 59)))))))]
    [26, 27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8008000002001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8008000020001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8008004000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8008400000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8088000000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8808000000001400,
     True.intro⟩

public theorem win_1029_9000000008200 : Winning 29 0x1029 0x9000000008200 :=
  nodePacked 37 1 false
    [(0x30000f0000800006, .force 21 53 (.force 4 8 (.force 7 6 (.force 38 55 (.force 52 22 (.fork 36 20 39)))))),
    (0x4fd0f05ff70f6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x500000, .force 2 1 (.force 4 8 (.force 7 6 (.force 21 53 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))),
    (0x20000000200000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62))))))))),
    (0x8000000000000000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 20 40 (.fork 21 23 53))))))]
    [27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008000400000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008000000020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8088000000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8808000000000041,
     True.intro⟩

public theorem win_1029_9000004008000 : Winning 29 0x1029 0x9000004008000 :=
  nodePacked 37 1 false
    [(0xfff0ff5ff3ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008040400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008040000020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8088040000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8808040000000001,
     True.intro⟩

public theorem win_1029_9000008008000 : Winning 29 0x1029 0x9000008008000 :=
  nodePacked 39 1 false
    [(0x2206, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 22 20 (.fork 37 52 53))))))),
    (0xfff0ff5ff3ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 26, 37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8008000400000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8008040400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8008000400200001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8088000400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8808000400000001,
     True.intro⟩

public theorem win_1029_9002000008000 : Winning 29 0x1029 0x9002000008000 :=
  nodePacked 26 1 false
    [(0xfff0ff5ff3ff6c06, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8008040000020001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8008040400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8808040000000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209408_8088040000000001,
     True.intro⟩

public theorem win_1029_9008000008000 : Winning 29 0x1029 0x9008000008000 :=
  nodePacked 27 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfff0ff5ff3ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8008000400000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8008000400000201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8008000400200001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8008040400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8808000400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8088000400000001,
     True.intro⟩

public theorem win_1029_a000000008040 : Winning 29 0x1029 0xa000000008040 :=
  nodePacked 25 1 false
    [(0x6, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x4880100210480110, .force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.force 53 37 (.force 29 17 (.fork 63 42 46))))))),
    (0x2770e97de5b56e80, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))),
    (0x1000000000020000, .force 8 4 (.force 1 2 (.force 9 13 (.force 42 59 (.force 63 21 (.force 43 23 (.fork 41 40 57))))))),
    (0x20000000000, .force 8 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 21 23 63)))))))),
    (0x40000000000, .force 4 8 (.force 1 2 (.force 9 13 (.force 41 57 (.force 21 61 (.force 53 37 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))))),
    (0x8000000000000000, .force 8 4 (.force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 40 20 (.fork 42 43 59)))))))]
    [27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8080000020001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8080400000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8088000000001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8880000000001400,
     True.intro⟩

public theorem win_1029_a000000008200 : Winning 29 0x1029 0xa000000008200 :=
  nodePacked 37 1 false
    [(0xdd40ff1ff70f6006, .force 4 8 (.force 7 6 (.force 21 53 (.force 55 38 (.force 22 52 (.fork 23 20 39)))))),
    (0x90004000000dd0, .force 21 53 (.force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))),
    (0x2200000000900000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x20000000200000, .force 2 1 (.force 4 8 (.force 7 6 (.force 22 52 (.force 42 62 (.force 32 47 (.force 41 60 (.force 48 16 (.fork 33 18 45))))))))),
    (0x400000, .force 2 1 (.force 4 8 (.force 7 6 (.force 21 53 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))))]
    [27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_88000400000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_88000000020041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8088000000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_888000000000041,
     True.intro⟩

public theorem win_1029_a000008008000 : Winning 29 0x1029 0xa000008008000 :=
  nodePacked 39 1 false
    [(0x2206, .force 4 8 (.force 7 6 (.force 23 55 (.force 63 43 (.force 21 42 (.force 22 20 (.fork 37 52 53))))))),
    (0xfff0ff7ff7ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_88000400000201,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_8088000400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29028_888000400000001,
     True.intro⟩

public theorem win_1029_a008000008000 : Winning 29 0x1029 0xa008000008000 :=
  nodePacked 27 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfff0ff7ff7ff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_808000400000041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_808000400000201,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_8808000400000001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_29408_888000400000001,
     True.intro⟩

public theorem win_1029_b000000008000 : Winning 29 0x1029 0xb000000008000 :=
  nodePacked 50 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfff0ff5ff3ff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_222000410000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_222080400000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_222000400008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_222000400080,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_1000222000400000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_216200000_10222000400000,
     True.intro⟩

public theorem win_1029_d000000008000 : Winning 29 0x1029 0xd000000008000 :=
  nodePacked 49 1 false
    [(0xfff0ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x1d0, .force 1 2 (.force 13 9 (.force 37 25 (.force 21 53 (.force 33 17 (.fork 41 45 61))))))]
    [9, 26, 27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_222004080000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_222004008000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_222004000800,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_1222004000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202610000_100222004000000,
     True.intro⟩

public theorem win_1029_e000000008000 : Winning 29 0x1029 0xe000000008000 :=
  nodePacked 48 1 false
    [(0x2246, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0xfff0ff7ff7ff4d90, .force 9 6 (.fork 1 2 13))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_40124000000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_20044040800,
     True.intro⟩

public theorem win_1029_20000000000412 : Winning 29 0x1029 0x20000000000412 :=
  nodePacked 38 2 false
    [(0xef97edb7edb7e984, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x1040000000000240, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 43 40 (.fork 63 21 23))))))),
    (0x8000800080000, .force 6 9 (.force 22 54 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x400000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x10000000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 22 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x20000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x100000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 41 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000000414 : Winning 29 0x1029 0x20000000000414 :=
  nodePacked 51 1 false
    [(0xef97edb7edb7a982, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54))))),
    (0x200, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0x800084000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 41 60 (.force 42 46 (.force 43 40 (.fork 63 21 23)))))))),
    (0x1040124012400000, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 6 13))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_800000008001a0,
     True.intro⟩

public theorem win_1029_20000000000442 : Winning 29 0x1029 0x20000000000442 :=
  nodePacked 60 2 false
    [(0x1000000110, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0xeedeeeeeeeeeaa80, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101100111010000, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))),
    (0x10000100000, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 8 4 (.force 42 59 (.force 46 34 (.fork 63 21 29))))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0000000000120,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_d0000000000120,
     True.intro⟩

public theorem win_1029_20000000000450 : Winning 29 0x1029 0x20000000000450 :=
  nodePacked 51 1 false
    [(0x2000000000002, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xffd0fff0fff1eb80, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x5000700060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.fork 1 2 13)))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_800000008001a0,
     True.intro⟩

public theorem win_1029_20000000000482 : Winning 29 0x1029 0x20000000000482 :=
  nodePacked 60 2 false
    [(0xeedeeeeeeeeeea44, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110110, .force 9 6 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000000484 : Winning 29 0x1029 0x20000000000484 :=
  nodePacked 60 1 false
    [(0xef97edb7edb7e012, .force 6 9 (.force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54))))),
    (0x100010000100, .force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.force 1 61 (.fork 9 6 13)))))),
    (0x48024802480a00, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0001000000100,
     True.intro⟩

public theorem win_1029_200000000004c0 : Winning 29 0x1029 0x200000000004c0 :=
  nodePacked 60 1 false
    [(0xe000060000e00002, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0xfdff8ffff0feb10, .force 2 1 (.force 22 41 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 2 1 (.force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.fork 28 19 44))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0001000000100,
     True.intro⟩

public theorem win_1029_20000000000c02 : Winning 29 0x1029 0x20000000000c02 :=
  nodePacked 60 2 false
    [(0xeedeeeeeeeeee2c4, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110110, .force 9 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 41 22 (.force 8 4 (.force 9 6 (.force 40 20 (.force 42 43 (.fork 25 57 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000002480 : Winning 29 0x1029 0x20000000002480 :=
  nodePacked 51 1 false
    [(0xedd7edb7edb7c916, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x1200120810480240, .force 25 38 (.force 8 4 (.force 42 59 (.force 17 34 (.fork 21 29 63))))),
    (0x4002000000, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000002c00 : Winning 29 0x1029 0x20000000002c00 :=
  nodePacked 60 1 false
    [(0xeedeeeeeeeeec2c6, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110110, .force 9 6 (.force 41 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008012 : Winning 29 0x1029 0x20000000008012 :=
  nodePacked 38 2 false
    [(0xed07ed3fe5b76d84, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x12d0008008000240, .force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 41 44 (.force 43 40 (.fork 63 21 23))))))),
    (0x80000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.force 20 40 (.force 21 23 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))),
    (0x400000, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.force 60 28 (.force 40 20 (.force 42 43 (.force 46 34 (.fork 63 21 29))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 63 21 23))))))))),
    (0x10000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x20000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x100000000000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 41 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x8000000000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 28 44 (.force 20 40 (.force 21 23 (.force 25 19 (.force 29 17 (.fork 63 42 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008014 : Winning 29 0x1029 0x20000000008014 :=
  nodePacked 51 1 false
    [(0xef97edb7edb76d82, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x240, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))),
    (0x1040124012400000, .force 19 35 (.force 17 34 (.force 18 16 (.force 9 6 (.force 1 13 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008042 : Winning 29 0x1029 0x20000000008042 :=
  nodePacked 60 2 false
    [(0xeedeeeeeeeee6e84, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x110, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x101011101110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.force 62 2 (.fork 63 21 61))))))),
    (0x100010000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008044 : Winning 29 0x1029 0x20000000008044 :=
  nodePacked 60 1 false
    [(0xeeceeeeeeeef2a82, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x10000000000110, .force 41 22 (.force 44 28 (.force 40 20 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x101011101100000, .force 41 22 (.force 4 8 (.force 44 28 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62))))))),
    (0x100010000000, .force 40 20 (.force 41 22 (.force 42 43 (.force 8 4 (.force 25 59 (.force 57 9 (.fork 51 38 54)))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0004000000100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_70004000000100,
     True.intro⟩

public theorem win_1029_20000000008050 : Winning 29 0x1029 0x20000000008050 :=
  nodePacked 51 1 false
    [(0x6, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xffd2fff0fff06f80, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x1000900090000, .force 25 38 (.force 17 34 (.force 1 2 (.force 13 9 (.fork 49 33 37))))),
    (0x4000600060000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008082 : Winning 29 0x1029 0x20000000008082 :=
  nodePacked 60 2 false
    [(0xeedeeeeeeeee6e44, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x101011101110110, .force 9 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008084 : Winning 29 0x1029 0x20000000008084 :=
  nodePacked 51 1 false
    [(0xef97edb7edb76d12, .force 6 9 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x1040120810480240, .force 4 8 (.force 34 17 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0x4002000000, .force 19 35 (.force 17 34 (.force 18 16 (.force 9 6 (.force 1 13 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_200000000080c0 : Winning 29 0x1029 0x200000000080c0 :=
  nodePacked 51 1 false
    [(0x5000b000d0006, .force 4 8 (.force 34 17 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0xffd2fff0fff06f10, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008104 : Winning 29 0x1029 0x20000000008104 :=
  nodePacked 51 1 false
    [(0xedd7edb7edb72892, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x200000000000240, .force 34 17 (.force 38 25 (.force 42 46 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))),
    (0x1000124012404400, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 9 6 13)))))),
    (0x800080000, .force 34 17 (.force 6 9 (.force 4 7 (.force 38 25 (.force 42 46 (.fork 21 55 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008140 : Winning 29 0x1029 0x20000000008140 :=
  nodePacked 51 1 false
    [(0x6, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xffd2fff0fff06e90, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x1000900090000, .force 25 38 (.force 17 34 (.force 1 2 (.force 13 9 (.fork 49 33 37))))),
    (0x4000600060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 1 2 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008280 : Winning 29 0x1029 0x20000000008280 :=
  nodePacked 60 1 false
    [(0xeeceeeeeeeef6c46, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111101111000110, .force 22 41 (.force 2 1 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008840 : Winning 29 0x1029 0x20000000008840 :=
  nodePacked 51 1 false
    [(0x5000b000d0006, .force 25 38 (.force 8 4 (.force 17 34 (.force 21 29 (.fork 42 59 63))))),
    (0xffd2fff0fff06790, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 19 35 (.force 1 2 (.force 25 38 (.force 22 28 (.force 9 13 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000008a00 : Winning 29 0x1029 0x20000000008a00 :=
  nodePacked 51 1 false
    [(0x77d7bbbbdddd64c6, .force 8 4 (.force 17 34 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0x8800444022200010, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x400020000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600010_70004000000100,
     True.intro⟩

public theorem win_1029_2000000000a080 : Winning 29 0x1029 0x2000000000a080 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0xffd4fff0fff04f50, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x800080000, .force 4 8 (.force 34 17 (.force 38 25 (.force 42 46 (.fork 21 55 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000200044 : Winning 29 0x1029 0x20000000200044 :=
  nodePacked 48 1 false
    [(0xeedeeeeeeeceaa82, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 33 18 (.force 15 10 (.force 14 13 (.force 26 37 (.force 24 36 (.force 25 27 (.fork 38 50 51))))))),
    (0x1001004000, .force 10 15 (.force 32 16 (.force 8 4 (.force 9 11 (.force 1 13 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000020002005,
     True.intro⟩

public theorem win_1029_20000000200440 : Winning 29 0x1029 0x20000000200440 :=
  nodePacked 48 1 false
    [(0x200c020e000e0002, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xdfd2fdf0ffd0eb90, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000000020002005,
     True.intro⟩

public theorem win_1029_20000000208040 : Winning 29 0x1029 0x20000000208040 :=
  nodePacked 48 1 false
    [(0xefceeeee6ace6e86, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111195100110, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 25 37 (.fork 51 38 50)))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000408040 : Winning 29 0x1029 0x20000000408040 :=
  nodePacked 38 1 false
    [(0x7757bb3bd59f6e86, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880408028200110, .force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000000, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 34 46 (.force 41 61 (.force 35 44 (.fork 51 17 19)))))))),
    (0x8000400000000, .force 4 8 (.force 1 2 (.force 13 9 (.force 21 55 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))),
    (0x40000000000, .force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000000408200 : Winning 29 0x1029 0x20000000408200 :=
  nodePacked 51 1 false
    [(0x7797bbbbdd9d6c86, .force 17 34 (.force 8 4 (.force 25 38 (.force 21 29 (.fork 42 59 63))))),
    (0x840444022200150, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x8000000400020000, .force 4 8 (.force 38 25 (.force 21 55 (.force 1 2 (.force 41 61 (.fork 35 19 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000004000012 : Winning 29 0x1029 0x20000004000012 :=
  nodePacked 51 2 false
    [(0xef97edb7e0b7ed84, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x240, .force 38 25 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x800080000, .force 6 9 (.force 38 25 (.force 22 54 (.force 34 17 (.force 10 15 (.force 2 14 (.fork 42 46 62))))))),
    (0x1000124012400000, .force 6 9 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))),
    (0x40000009000000, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000004000042 : Winning 29 0x1029 0x20000004000042 :=
  nodePacked 51 2 false
    [(0x7793bbbbd99dae84, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.fork 42 59 63))))),
    (0x404022200110, .force 17 34 (.force 19 35 (.force 15 10 (.force 27 39 (.force 11 7 (.force 43 59 (.fork 23 31 63))))))),
    (0x844000000404000, .force 34 17 (.force 4 8 (.force 38 25 (.force 42 46 (.fork 21 55 63))))),
    (0x8000040400020000, .force 19 35 (.force 25 38 (.force 22 28 (.force 8 4 (.force 10 15 (.force 9 11 (.fork 41 57 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000004000044 : Winning 29 0x1029 0x20000004000044 :=
  nodePacked 42 1 false
    [(0x77d7bbbb59deaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x800004000000110, .force 15 10 (.force 14 13 (.force 63 21 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))),
    (0x2004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 1 13 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))),
    (0x80084004a0210000, .force 8 4 (.force 10 15 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_400002000000070,
     True.intro⟩

public theorem win_1029_20000004000440 : Winning 29 0x1029 0x20000004000440 :=
  nodePacked 42 1 false
    [(0x70000b0000c00002, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0xfdff0fffb1feb90, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x8000000000200000, .force 2 1 (.force 8 4 (.force 22 62 (.force 25 59 (.force 28 19 (.fork 60 41 44))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_400002000000070,
     True.intro⟩

public theorem win_1029_20000080000044 : Winning 29 0x1029 0x20000080000044 :=
  nodePacked 48 1 false
    [(0xeecefeee6eeeaa82, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1110010110110110, .force 33 18 (.force 15 10 (.force 14 13 (.force 26 37 (.force 24 36 (.force 25 27 (.fork 38 50 51))))))),
    (0x1001004000, .force 10 15 (.force 8 4 (.force 9 11 (.force 32 16 (.force 1 13 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000010020002004,
     True.intro⟩

public theorem win_1029_20000080000440 : Winning 29 0x1029 0x20000080000440 :=
  nodePacked 48 1 false
    [(0xe0006000e0002, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0xffd0fff87ff0eb90, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000010020002004,
     True.intro⟩

public theorem win_1029_20000200008040 : Winning 29 0x1029 0x20000200008040 :=
  nodePacked 60 1 false
    [(0xeeceeeeceeef6e86, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111101111000110, .force 22 41 (.force 2 1 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20000200008200 : Winning 29 0x1029 0x20000200008200 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x4fdff0fdff0f6dd0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 28 44 (.force 4 8 (.force 22 41 (.force 25 19 (.force 6 7 (.fork 38 51 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20002000000012 : Winning 29 0x1029 0x20002000000012 :=
  nodePacked 63 2 false
    [(0xcdd0ccf0cef08c4, .force 46 29 (.force 15 10 (.force 47 31 (.force 45 44 (.force 14 13 (.fork 30 60 62)))))),
    (0x7302731073106300, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x800080008400, .force 43 23 (.force 42 21 (.force 41 40 (.force 9 6 (.force 25 57 (.force 59 8 (.fork 51 38 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20002000000042 : Winning 29 0x1029 0x20002000000042 :=
  nodePacked 63 2 false
    [(0x57d7b99bddddee84, .force 46 29 (.force 42 21 (.force 38 34 (.force 8 4 (.fork 25 51 59))))),
    (0x808000000000110, .force 46 29 (.force 43 23 (.force 42 21 (.force 38 34 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))),
    (0x2000464422220000, .force 43 23 (.force 4 8 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20002000008040 : Winning 29 0x1029 0x20002000008040 :=
  nodePacked 48 1 false
    [(0xefceeeceeeee6e86, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x1010111011100110, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20002004008000 : Winning 29 0x1029 0x20002004008000 :=
  nodePacked 48 1 false
    [(0x8cce8ccf88ef0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7)),
    (0x40, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x200, .force 1 2 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_20004000000044 : Winning 29 0x1029 0x20004000000044 :=
  nodePacked 22 1 false
    [(0x6adeecaeeeaeaa82, .force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))),
    (0x100011101110110, .force 60 41 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44))))))),
    (0x4000, .force 10 15 (.force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))))),
    (0x8401000010000000, .force 4 8 (.force 15 10 (.force 14 13 (.force 60 41 (.force 20 40 (.force 52 36 (.fork 7 11 37))))))),
    (0x120000000000, .force 15 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.force 46 62 (.force 63 29 (.force 31 47 (.fork 21 16 42)))))))))),
    (0x1000000000000000, .force 8 4 (.force 15 10 (.force 14 13 (.force 7 11 (.force 37 52 (.force 48 26 (.force 18 33 (.force 16 32 (.force 19 17 (.force 28 25 (.fork 24 20 36)))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_40002000000222,
     True.intro⟩

end TicTacToe.Qubic
