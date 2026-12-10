module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000808000000 : Winning 30 0x200003 0x2000000808000000 :=
  nodePacked 12 2 false
    [(0x777bbb3f5ddeeec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xd888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000820000000 : Winning 30 0x200003 0x2000000820000000 :=
  nodePacked 48 2 false
    [(0x5bdedbd65bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x420002000008420, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))),
    (0x180010000, .force 3 2 (.force 33 18 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.fork 41 45 60)))))))),
    (0x4000000, .force 32 16 (.force 2 3 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))),
    (0x40000000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 26 31 (.force 37 15 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000004000,
     True.intro⟩

public theorem win_200003_2000000880000000 : Winning 30 0x200003 0x2000000880000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0xdffffff77fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001000002000 : Winning 30 0x200003 0x2000001000002000 :=
  nodePacked 29 2 false
    [(0x5f77bbafddddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001000008000 : Winning 30 0x200003 0x2000001000008000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xdff4ffe0ffd07ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001002000000 : Winning 30 0x200003 0x2000001002000000 :=
  nodePacked 15 2 false
    [(0xbdefbce79de7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001008000000 : Winning 30 0x200003 0x2000001008000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff4ffe0f7d0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 18 30 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000001020000000 : Winning 30 0x200003 0x2000001020000000 :=
  nodePacked 48 2 false
    [(0x5bdedbce5bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 18 33 (.fork 22 20 30))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000040000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000040000,
     True.intro⟩

public theorem win_200003_2000001080000000 : Winning 30 0x200003 0x2000001080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4ffe07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002000002000 : Winning 30 0x200003 0x2000002000002000 :=
  nodePacked 25 2 false
    [(0x5f773b9eddddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88404000001110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))))),
    (0x800100020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 40 43 (.fork 60 20 22))))))))]
    [29, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1444,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_20002b_8000000000001444),
     moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_20002d_40000001442),
     True.intro⟩

public theorem win_200003_2000002008000000 : Winning 30 0x200003 0x2000002008000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdff4ffd0f7d0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000002020000000 : Winning 30 0x200003 0x2000002020000000 :=
  nodePacked 13 2 false
    [(0x12e2124002001110, .force 3 2 (.force 5 9 (.force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))),
    (0x808000800000040, .force 5 9 (.force 3 2 (.force 15 10 (.force 14 12 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))))),
    (0x4515ed97cd9f8880, .force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0x4400, .force 9 5 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 19 28 (.force 31 27 (.force 51 35 (.fork 12 6 38))))))))))),
    (0x8000000010400000, .force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48))))))))))]
    [2, 3, 5, 9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_20000000001404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_2000001404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_1414,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_1484,
     True.intro⟩

public theorem win_200003_2000002080000000 : Winning 30 0x200003 0x2000002080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xdff4ffd07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004000002000 : Winning 30 0x200003 0x2000004000002000 :=
  nodePacked 37 2 false
    [(0x5bde9b9a5bde5bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000008420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.fork 33 32 45))))))))))),
    (0x8401440584010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000000e00,
     True.intro⟩

public theorem win_200003_2000004000008000 : Winning 30 0x200003 0x2000004000008000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0x4000000000400008, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x1bd0bb90fb987bd0, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x22000000000020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60))))))))))),
    (0x40d000b04070400, .force 5 53 (.force 9 13 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 12)))))))),
    (0x400400000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))))))),
    (0x8000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004008000000 : Winning 30 0x200003 0x2000004008000000 :=
  nodePacked 15 2 false
    [(0x800080000003bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xd7fff7bff7df4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000004020000000 : Winning 30 0x200003 0x2000004020000000 :=
  nodePacked 48 2 false
    [(0x5bde5b9e0bde5fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x84208420d4008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000004000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000004000000,
     True.intro⟩

public theorem win_200003_2000004080000000 : Winning 30 0x200003 0x2000004080000000 :=
  nodePacked 37 2 false
    [(0x9dc7b9e7bde7bdc, .force 5 53 (.force 15 10 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x22000000000420, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 26 48 (.force 30 18 (.fork 60 41 45))))))))),
    (0x200000000008000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0xd401840104010000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008000001000 : Winning 30 0x200003 0x2000008000001000 :=
  nodePacked 48 2 false
    [(0x5bde7b5e7bde6fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420042084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008000002000 : Winning 30 0x200003 0x2000008000002000 :=
  nodePacked 29 2 false
    [(0x5f77bb3fd5dd4eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444008009110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008000008000 : Winning 30 0x200003 0x2000008000008000 :=
  nodePacked 51 2 false
    [(0x5777fb3bdddd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008008000000 : Winning 30 0x200003 0x2000008008000000 :=
  nodePacked 15 2 false
    [(0x5ddc7b5f73de7bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x8223842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008020000000 : Winning 30 0x200003 0x2000008020000000 :=
  nodePacked 5 2 false
    [(0x5bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 3 2 (.force 51 34 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))))),
    (0x200000008000, .force 13 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))),
    (0xdfffdf7fdfdf0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_800000700,
     True.intro⟩

public theorem win_200003_2000008080000000 : Winning 30 0x200003 0x2000008080000000 :=
  nodePacked 51 2 false
    [(0x5777fb3b5dddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000000100 : Winning 30 0x200003 0x2000010000000100 :=
  nodePacked 37 2 false
    [(0xede7ade7ade7adc, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0xd001840184010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000400,
     True.intro⟩

public theorem win_200003_2000010000002000 : Winning 30 0x200003 0x2000010000002000 :=
  nodePacked 17 2 false
    [(0x7000b000d000c, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0xdff0def0dfd0dff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 23 20 43)))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 33 49 (.force 42 63 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 10 58 (.fork 15 5 37))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80000444,
     True.intro⟩

public theorem win_200003_2000010000008000 : Winning 30 0x200003 0x2000010000008000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xdff4fef0ffd07ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000100000 : Winning 30 0x200003 0x2000010000100000 :=
  nodePacked 15 2 false
    [(0xbfefade7bce7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd401042184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010000800000 : Winning 30 0x200003 0x2000010000800000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdffffeffff5f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010002000000 : Winning 30 0x200003 0x2000010002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xdffffefffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010008000000 : Winning 30 0x200003 0x2000010008000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xdff4fef0f7d0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000010020000000 : Winning 30 0x200003 0x2000010020000000 :=
  nodePacked 37 2 false
    [(0x5bded0de5bde5fdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x84010a0184010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 52 22 (.force 6 4 (.fork 9 12 13))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80000d00,
     True.intro⟩

public theorem win_200003_2000010080000000 : Winning 30 0x200003 0x2000010080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff4fef07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000008000 : Winning 30 0x200003 0x2000020000008000 :=
  nodePacked 51 2 false
    [(0x5777f0bbdddd6eec, .force 63 42 (.force 55 59 (.force 17 34 (.force 38 4 (.fork 25 12 29))))),
    (0x88800d4022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000100000 : Winning 30 0x200003 0x2000020000100000 :=
  nodePacked 15 2 false
    [(0x200020007adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xdfffddffdfcf0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020000800000 : Winning 30 0x200003 0x2000020000800000 :=
  nodePacked 12 2 false
    [(0x10000000400aeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdefffdfffb5f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020008000000 : Winning 30 0x200003 0x2000020008000000 :=
  nodePacked 51 2 false
    [(0x577799bbd5ddcfec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880644022003010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000020080000000 : Winning 30 0x200003 0x2000020080000000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xddd0fdf17fd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 35 19 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000008000 : Winning 30 0x200003 0x2000040000008000 :=
  nodePacked 17 2 false
    [(0x4000000000000004, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 38 12 (.force 26 14 (.force 13 37 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 37 5 13))))))))),
    (0x9dd0fbf0ff987ff0, .force 3 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x224000c00050000, .force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))),
    (0x3000300000000, .force 3 2 (.force 51 34 (.force 35 19 (.force 25 29 (.force 38 12 (.force 4 55 (.force 41 44 (.force 57 9 (.fork 60 22 54))))))))),
    (0x8000000000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 12 6 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000100000 : Winning 30 0x200003 0x2000040000100000 :=
  nodePacked 5 2 false
    [(0x400020002040105c, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x9fffdbffdf8f4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x2300, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))),
    (0xc00, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040000800000 : Winning 30 0x200003 0x2000040000800000 :=
  nodePacked 5 2 false
    [(0x400020002040105c, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x9fffdbffdf1f4080, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x2300, .force 3 2 (.force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))),
    (0xc00, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x8000, .force 3 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040008000000 : Winning 30 0x200003 0x2000040008000000 :=
  nodePacked 17 2 false
    [(0x42250000004d000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38))))))),
    (0x9dd0fbf1f790fff0, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x2000200000000, .force 3 2 (.force 25 29 (.force 51 34 (.force 38 12 (.force 35 19 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))),
    (0xc00000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8000000000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 12 6 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000040020000000 : Winning 30 0x200003 0x2000040020000000 :=
  nodePacked 48 2 false
    [(0x40000008004c000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 51 50 (.fork 17 33 34)))))))),
    (0x9ff4dbf0df90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000600020000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56))))))))))]
    [13, 16, 32, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0040000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_a0040000000002,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_a0040000000004,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0040000000000,
     True.intro⟩

public theorem win_200003_2000040080000000 : Winning 30 0x200003 0x2000040080000000 :=
  nodePacked 17 2 false
    [(0x2250000000d000c, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38))))))),
    (0xddd0fbf07fd0fff0, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x2000300000000, .force 3 2 (.force 25 29 (.force 51 34 (.force 38 12 (.force 35 19 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))),
    (0xc00000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))),
    (0x8000000000000, .force 3 2 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 12 6 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000000100 : Winning 30 0x200003 0x2000080000000100 :=
  nodePacked 15 2 false
    [(0x200020003adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0xdfffd7ffdfdf4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000002000 : Winning 30 0x200003 0x2000080000002000 :=
  nodePacked 17 2 false
    [(0x7808b000d000c, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0xdff05770dfd0dff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_800000000444,
     True.intro⟩

public theorem win_200003_2000080000008000 : Winning 30 0x200003 0x2000080000008000 :=
  nodePacked 51 2 false
    [(0x3808b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xdff47770ffd07ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000100000 : Winning 30 0x200003 0x2000080000100000 :=
  nodePacked 12 2 false
    [(0x5777b3bfddcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080000800000 : Winning 30 0x200003 0x2000080000800000 :=
  nodePacked 12 2 false
    [(0x80000000800aeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xd7fff7fff75f4000, .force 3 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000080008000000 : Winning 30 0x200003 0x2000080008000000 :=
  nodePacked 48 2 false
    [(0x53fe73de735673dc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842084888420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80700000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80e00000000000,
     True.intro⟩

public theorem win_200003_2000080020000000 : Winning 30 0x200003 0x2000080020000000 :=
  nodePacked 48 2 false
    [(0xa808e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xdff45770dfd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0400000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0400000000000,
     True.intro⟩

public theorem win_200003_2000080080000000 : Winning 30 0x200003 0x2000080080000000 :=
  nodePacked 51 2 false
    [(0x3808b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdff477707fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000000100 : Winning 30 0x200003 0x2000100000000100 :=
  nodePacked 51 2 false
    [(0x57778bbbddddceec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880640022003010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x4400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000002000 : Winning 30 0x200003 0x2000100000002000 :=
  nodePacked 29 2 false
    [(0x5f770bbfddddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080e40000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))),
    (0x4000000000, .force 17 25 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000008000 : Winning 30 0x200003 0x2000100000008000 :=
  nodePacked 51 2 false
    [(0x5777ebbbdddd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000100000 : Winning 30 0x200003 0x2000100000100000 :=
  nodePacked 51 2 false
    [(0x57778bbbddcdcfec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880644022003010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100000800000 : Winning 30 0x200003 0x2000100000800000 :=
  nodePacked 48 2 false
    [(0x5bdeebde7b5e7bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100002000000 : Winning 30 0x200003 0x2000100002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffeffffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100008000000 : Winning 30 0x200003 0x2000100008000000 :=
  nodePacked 12 2 false
    [(0x5f77ab3fd5dd6eec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x8110, .force 63 42 (.force 3 2 (.force 9 6 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x808844c022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100020000000 : Winning 30 0x200003 0x2000100020000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 19 28 35))))))))),
    (0xdfffcfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000800800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008800800000,
     True.intro⟩

public theorem win_200003_2000100080000000 : Winning 30 0x200003 0x2000100080000000 :=
  nodePacked 51 2 false
    [(0x5777ebbb5dddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000100100000000 : Winning 30 0x200003 0x2000100100000000 :=
  nodePacked 25 2 false
    [(0x5f770a8eddddeeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080c46000001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x200020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000400,
     True.intro⟩

public theorem win_200003_2000108000000000 : Winning 30 0x200003 0x2000108000000000 :=
  nodePacked 51 2 false
    [(0x5777eb3bddddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 19 28 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000000100 : Winning 30 0x200003 0x2000200000000100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xdff4dff0dfd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 37 5 (.fork 26 15 30))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000100000000,
     True.intro⟩

end TicTacToe.Qubic
