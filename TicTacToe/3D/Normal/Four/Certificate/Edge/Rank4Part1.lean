module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_99_2000004000200002 : Winning 29 0x99 0x2000004000200002 :=
  nodePacked 41 2 false
    [(0xdffffdbfffdfec04, .force 12 8 (.fork 6 5 9)),
    (0x1360, .force 15 11 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_149_24800400000 : Winning 29 0x149 0x24800400000 :=
  nodePacked 44 1 false
    [(0xffffedb7ffbfeca6, .fork 12 4 9),
    (0x1010, .force 2 1 (.force 10 14 (.force 15 5 (.fork 11 7 9)))),
    (0x200, .force 2 1 (.force 10 14 (.force 5 15 (.fork 4 7 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_149_124000400000 : Winning 29 0x149 0x124000400000 :=
  nodePacked 35 1 false
    [(0xffffedb7ffbfeca6, .fork 12 4 9),
    (0x1210, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_149_40024800000000 : Winning 29 0x149 0x40024800000000 :=
  nodePacked 44 1 false
    [(0xffbfedb7ffffeca6, .fork 12 4 9),
    (0x1010, .force 2 1 (.force 10 14 (.force 15 5 (.fork 11 7 9)))),
    (0x200, .force 4 12 (.force 5 7 (.force 10 15 (.fork 2 1 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_149_40124000000000 : Winning 29 0x149 0x40124000000000 :=
  nodePacked 35 1 false
    [(0xffbfedb7ffffeca6, .fork 12 4 9),
    (0x1210, .force 2 1 (.force 51 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229_2000200042 : Winning 29 0x229 0x2000200042 :=
  nodePacked 41 2 false
    [(0xe0fef0dffa8f7094, .force 10 15 (.force 11 8 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))),
    (0x1050005100100, .force 15 10 (.force 11 7 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))),
    (0xc00, .force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.force 17 34 (.force 18 16 (.force 26 30 (.force 24 27 (.fork 48 33 36)))))))))),
    (0x400000, .force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0xd00080000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))))),
    (0x1000000000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200229_20002001402,
     True.intro⟩

public theorem win_229_2000200044 : Winning 29 0x229 0x2000200044 :=
  nodePacked 41 1 false
    [(0xe0fef0dffa8f7092, .force 10 15 (.force 11 8 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))),
    (0xd010d0005100900, .force 13 1 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 15 10 14))))))),
    (0x8000, .force 1 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))))),
    (0x400000, .force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x200000000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))))),
    (0x1000000000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200229_20002000444,
     True.intro⟩

public theorem win_229_2000200404 : Winning 29 0x229 0x2000200404 :=
  nodePacked 41 1 false
    [(0xedb7ed97ed97a992, .force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))),
    (0x1000, .force 57 25 (.force 60 22 (.force 20 40 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 13 49))))))))),
    (0x4000, .force 6 12 (.force 7 4 (.force 57 25 (.force 60 22 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 13 49)))))))))),
    (0x208000802080000, .force 13 1 (.force 12 6 (.force 14 15 (.force 4 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x100010400000, .force 13 1 (.force 25 57 (.force 12 6 (.force 14 15 (.force 8 4 (.force 38 51 (.force 26 50 (.force 56 11 (.fork 24 27 40))))))))),
    (0x4000000000, .force 1 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))))),
    (0x1040000000000000, .force 13 1 (.force 12 6 (.force 14 15 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51))))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200229_20002000444,
     True.intro⟩

public theorem win_229_2000200802 : Winning 29 0x229 0x2000200802 :=
  nodePacked 41 2 false
    [(0xedb7ed97ed9fe594, .force 12 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x4000000040, .force 15 10 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 26 30 (.fork 27 24 39))))))))),
    (0x1000, .force 15 10 (.force 57 25 (.force 60 22 (.force 51 54 (.force 19 35 (.force 27 39 (.force 40 20 (.force 23 31 (.fork 43 42 63))))))))),
    (0x400000, .force 10 15 (.force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29))))))))),
    (0x208000802000000, .force 12 6 (.force 4 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))),
    (0x1040100010000000, .force 10 15 (.force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229_2000202040 : Winning 29 0x229 0x2000202040 :=
  nodePacked 25 1 false
    [(0xed00040000000006, .force 10 15 (.force 8 11 (.force 12 4 (.force 38 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0xb7f9dffd9f5090, .force 2 1 (.force 41 57 (.force 22 60 (.force 42 62 (.force 8 59 (.fork 10 11 15)))))),
    (0x8d00, .force 2 1 (.force 41 57 (.force 22 60 (.force 42 62 (.force 40 43 (.force 19 28 (.force 51 35 (.force 34 17 (.fork 38 12 46))))))))),
    (0x1000020000400000, .force 10 15 (.force 8 11 (.force 12 4 (.force 42 59 (.force 26 58 (.force 38 51 (.force 34 46 (.force 50 14 (.fork 2 1 18))))))))),
    (0x248000000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 2 1 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229_2000208004 : Winning 29 0x229 0x2000208004 :=
  nodePacked 41 1 false
    [(0xedb6cd97a9976d92, .force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))),
    (0x4000000040, .force 1 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))))),
    (0x1048300850480000, .force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0x200000002000000, .force 60 22 (.force 20 40 (.force 12 6 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))))]
    [12, 26, 48] (by decide +kernel)
    ⟨moveForcesPacked 13 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2010e1_4000408118),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200229_24002001004,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200229_8020002001004,
     True.intro⟩

public theorem win_229_1000000000000052 : Winning 29 0x229 0x1000000000000052 :=
  nodePacked 63 2 false
    [(0x421802084014004, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 8 11 (.fork 25 57 59)))))),
    (0x6bde7bdf7bde3980, .force 21 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8400, .force 43 23 (.force 42 21 (.force 41 40 (.force 25 57 (.force 59 8 (.force 11 27 (.force 51 55 (.force 38 12 (.fork 35 19 44))))))))),
    (0x40000200000, .force 23 43 (.force 15 10 (.force 31 47 (.force 7 11 (.force 27 19 (.fork 39 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229_1000000000000054 : Winning 29 0x229 0x1000000000000054 :=
  nodePacked 21 1 false
    [(0xbde7bde7bde3982, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4401800184014000, .force 10 15 (.force 8 11 (.force 13 1 (.force 37 53 (.force 25 49 (.fork 42 59 63)))))),
    (0xa000040000008000, .force 13 1 (.force 37 53 (.force 25 49 (.force 57 41 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x20002000000000, .force 1 13 (.force 10 15 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200229_1000000000000454,
     True.intro⟩

public theorem win_229_1000000000002050 : Winning 29 0x229 0x1000000000002050 :=
  nodePacked 21 1 false
    [(0x6bde7bdefbde1982, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4004, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000, .force 1 2 (.force 61 41 (.force 53 37 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0x421002104010000, .force 1 2 (.force 10 15 (.force 8 11 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))),
    (0x40000000000, .force 1 2 (.force 10 15 (.force 11 8 (.force 37 53 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 33 18 45))))))))),
    (0x8000800000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_249_4021400 : Winning 29 0x249 0x4021400 :=
  nodePacked 42 1 false
    [(0x7476403200000026, .force 63 21 (.force 43 23 (.force 41 40 (.force 25 57 (.force 59 8 (.force 27 11 (.force 51 55 (.force 35 19 (.fork 39 15 47))))))))),
    (0x20200090, .force 2 1 (.force 22 62 (.force 41 60 (.force 40 43 (.force 38 54 (.force 44 35 (.force 32 36 (.force 46 34 (.fork 47 37 45))))))))),
    (0x301bb8ddb0de900, .force 2 1 (.force 22 62 (.force 38 54 (.force 21 63 (.force 4 55 (.force 7 5 (.force 20 23 (.fork 52 36 37)))))))),
    (0x888004000d00000, .force 1 2 (.force 5 13 (.force 4 7 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 38 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_249_2000004001400 : Winning 29 0x249 0x2000004001400 :=
  nodePacked 42 1 false
    [(0x5000000000020006, .force 63 21 (.force 43 23 (.force 41 40 (.force 25 57 (.force 59 8 (.force 27 11 (.force 51 55 (.force 35 19 (.fork 39 15 47))))))))),
    (0x2ffdf0fd7b0ce9b0, .force 63 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0xb0080010000, .force 2 1 (.force 22 62 (.force 38 54 (.force 21 63 (.force 4 55 (.force 7 5 (.force 20 23 (.fork 52 36 37)))))))),
    (0x200500000, .force 1 2 (.force 5 13 (.force 4 7 (.force 21 63 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0xa00000, .force 2 1 (.force 22 62 (.force 41 60 (.force 40 43 (.force 38 54 (.force 44 35 (.force 32 36 (.force 46 34 (.fork 47 37 45))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 38 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_220104 : Winning 29 0x100b 0x220104 :=
  nodePacked 25 4 false
    [(0xefb7edbfed95e0b0, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x40, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 5 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))))),
    (0x40000000000c00, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x1000120010480000, .force 9 6 (.force 13 5 (.force 37 49 (.force 38 51 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x8004000000000, .force 9 6 (.force 13 5 (.force 41 57 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_c00822,
     True.intro⟩

public theorem win_100b_220804 : Winning 29 0x100b 0x220804 :=
  nodePacked 25 4 false
    [(0xedb7edb7ed9da1b0, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x4640, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x1240120810400000, .force 9 6 (.force 13 5 (.force 37 49 (.force 38 51 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x8004000000000, .force 9 6 (.force 13 5 (.force 41 57 (.force 37 49 (.force 33 45 (.force 48 18 (.fork 15 14 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_222004 : Winning 29 0x100b 0x222004 :=
  nodePacked 25 4 false
    [(0xefb7edbfed95cdb0, .force 6 9 (.force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44))))),
    (0x240, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x1048100010480000, .force 8 4 (.force 9 6 (.force 41 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0x20000000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_40000c00810,
     True.intro⟩

public theorem win_100b_a00104 : Winning 29 0x100b 0xa00104 :=
  nodePacked 22 4 false
    [(0xefb7edbfed17e0b0, .force 6 9 (.force 38 54 (.force 25 51 (.force 60 41 (.fork 28 19 44))))),
    (0x40000000000e40, .force 60 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 20 40 (.force 24 16 (.force 36 48 (.force 52 4 (.fork 37 7 39))))))))),
    (0x104010080000, .force 9 6 (.force 13 5 (.force 41 60 (.force 25 57 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))),
    (0x2000000, .force 6 9 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 7 52 (.force 5 4 (.fork 15 10 11))))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 37 39 (.fork 52 4 7)))))))))),
    (0x8000000000000, .force 6 9 (.force 38 54 (.force 60 41 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 37 39 (.fork 52 4 7))))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_1202004 : Winning 29 0x100b 0x1202004 :=
  nodePacked 51 4 false
    [(0xfff4fff06ac0cff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000784170000, .force 9 6 (.force 25 38 (.force 41 57 (.force 22 60 (.fork 19 28 35))))),
    (0x810080000, .force 4 8 (.force 6 9 (.force 7 5 (.force 38 25 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 15 11 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_4200024 : Winning 29 0x100b 0x4200024 :=
  nodePacked 25 4 false
    [(0xed97ed9f6996ed90, .force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x1240120010400240, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x8000000080000, .force 9 6 (.force 41 57 (.force 60 22 (.force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))]
    [16, 31, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_2480840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_12400840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_4002400840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_40000002400840,
     True.intro⟩

public theorem win_100b_4200804 : Winning 29 0x100b 0x4200804 :=
  nodePacked 41 4 false
    [(0xedb7edb7699ea1b0, .force 9 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x248004802004040, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))),
    (0x600, .force 8 4 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43))))))),
    (0x400000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 43 40 (.force 38 51 (.force 46 34 (.fork 63 23 29)))))))),
    (0x1000100010000000, .force 9 6 (.force 4 8 (.force 13 5 (.force 25 57 (.force 51 38 (.force 17 34 (.fork 49 33 37)))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20800b_24800000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20800b_124000000014,
     True.intro⟩

public theorem win_100b_6000804 : Winning 29 0x100b 0x6000804 :=
  nodePacked 41 4 false
    [(0x4ffff0ffa083e7f0, .force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))),
    (0xd00501c0000, .force 6 9 (.force 21 61 (.force 22 60 (.force 38 54 (.fork 4 8 55))))),
    (0xa000000000200000, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))),
    (0x400000, .force 4 8 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.fork 60 20 28))))))),
    (0x1000000000000000, .force 6 9 (.force 21 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 4 8 55)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20800b_e000000014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20800b_7000000014,
     True.intro⟩

public theorem win_100b_6008004 : Winning 29 0x100b 0x6008004 :=
  nodePacked 38 4 false
    [(0x80000000000110, .force 6 9 (.force 22 54 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43)))))),
    (0xc77ee997e09f6ee0, .force 4 8 (.force 21 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))),
    (0x2000000000200000, .force 6 9 (.force 4 8 (.force 7 5 (.force 22 54 (.force 37 52 (.force 36 39 (.force 41 60 (.force 44 35 (.force 32 40 (.fork 48 16 24)))))))))),
    (0x400000, .force 4 8 (.force 9 6 (.force 13 5 (.force 21 55 (.force 61 41 (.force 29 45 (.fork 63 42 46))))))),
    (0x800140810000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 21 61 (.fork 4 8 55))))),
    (0x1000020000000000, .force 4 8 (.force 9 6 (.force 5 13 (.force 21 55 (.force 42 63 (.force 34 46 (.force 37 53 (.force 36 39 (.force 51 17 (.force 35 19 (.fork 32 33 47)))))))))))]
    [24, 27, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_44400001080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_444000001080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_44002001080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_8044000001080,
     True.intro⟩

public theorem win_100b_100200104 : Winning 29 0x100b 0x100200104 :=
  nodePacked 51 4 false
    [(0xfff0fff0ffd0eef0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 25 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35))))),
    (0x800080000, .force 25 38 (.force 9 6 (.force 13 5 (.force 41 57 (.force 22 60 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_100200204 : Winning 29 0x100b 0x100200204 :=
  nodePacked 51 4 false
    [(0xfff0fff0ffd0edf0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x1000000010000, .force 38 25 (.force 17 34 (.force 33 49 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 37 45 (.force 4 8 (.fork 7 5 52)))))))))),
    (0x6000600040000, .force 4 8 (.force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 36 39 (.force 48 24 (.fork 15 11 26))))))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 38 (.force 22 28 (.force 26 30 (.force 24 27 (.force 41 60 (.force 56 11 (.fork 8 4 40)))))))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_10000020810001,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700000_10000020840001,
     True.intro⟩

public theorem win_100b_10000200014 : Winning 29 0x100b 0x10000200014 :=
  nodePacked 38 5 false
    [(0xedb7ecbfed97eda0, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))),
    (0x1240120010400240, .force 51 25 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x80000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))),
    (0x2000000, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_8000020000040082,
     True.intro⟩

public theorem win_100b_10000200024 : Winning 29 0x100b 0x10000200024 :=
  nodePacked 51 4 false
    [(0xffd0fed1ffd0efd0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 38 25 (.force 6 9 (.force 17 34 (.force 33 49 (.force 22 54 (.force 41 60 (.force 37 45 (.force 36 39 (.fork 48 18 24)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000010801004,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000100010800004,
     True.intro⟩

public theorem win_100b_10000200044 : Winning 29 0x100b 0x10000200044 :=
  nodePacked 51 4 false
    [(0xfff0fef1ffd0abb0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x90000, .force 17 34 (.force 49 33 (.force 50 48 (.force 25 38 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0x7000600060000, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))),
    (0x800000000, .force 25 38 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 22 28 (.force 41 60 (.force 9 57 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000080880004,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000088800004,
     True.intro⟩

public theorem win_100b_10000200104 : Winning 29 0x100b 0x10000200104 :=
  nodePacked 51 4 false
    [(0xfef0fef1fed0eef0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1004000000840004,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000400840004,
     True.intro⟩

public theorem win_100b_10000200204 : Winning 29 0x100b 0x10000200204 :=
  nodePacked 51 4 false
    [(0xfff0fef1ffd0edf0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x6000000050000, .force 35 19 (.force 38 25 (.force 41 44 (.force 4 8 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 33 45 (.fork 34 17 32)))))))))),
    (0x400000000, .force 35 19 (.force 38 25 (.force 41 44 (.force 4 8 (.force 22 60 (.force 6 54 (.force 7 5 (.force 37 52 (.force 33 45 (.force 36 39 (.fork 48 18 24))))))))))),
    (0x1000000000000, .force 38 25 (.force 17 34 (.force 33 49 (.force 35 19 (.force 41 44 (.force 37 45 (.force 36 39 (.force 22 60 (.force 4 8 (.fork 52 7 20))))))))))]
    [17, 19, 33, 35] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1010000000810004,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1020000000810004,
     moveForcesPacked 35 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700020_1020000000810014),
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000000810024,
     True.intro⟩

public theorem win_100b_10000200404 : Winning 29 0x100b 0x10000200404 :=
  nodePacked 51 4 false
    [(0xfff0fef1ffd0abb0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x800084000, .force 6 9 (.force 38 25 (.force 22 54 (.force 41 60 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0x7000600070000, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_1000000080880004,
     True.intro⟩

public theorem win_100b_10000200804 : Winning 29 0x100b 0x10000200804 :=
  nodePacked 51 4 false
    [(0xfff0fef1ffd0e7f0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_10000202004 : Winning 29 0x100b 0x10000202004 :=
  nodePacked 25 4 false
    [(0xedb7ecb7ed9f89b0, .force 9 6 (.force 41 57 (.force 38 51 (.force 44 35 (.fork 60 22 28))))),
    (0x1240120010404640, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x800000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 38 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0x4000000000, .force 9 6 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0x8000000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 41 57 (.force 42 59 (.force 60 22 (.force 44 28 (.force 38 35 (.force 46 34 (.force 45 47 (.fork 15 5 30)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_10000208004 : Winning 29 0x100b 0x10000208004 :=
  nodePacked 51 4 false
    [(0xfff0fef1ffd06ff0, .force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))),
    (0x7000600070000, .force 9 6 (.force 25 38 (.force 41 57 (.force 19 35 (.fork 22 28 60))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_20000200014 : Winning 29 0x100b 0x20000200014 :=
  nodePacked 38 5 false
    [(0xfdf0fd91fdd0cde0, .force 51 25 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x6002c00002000, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x10000, .force 6 9 (.force 54 22 (.force 51 25 (.force 57 60 (.force 17 34 (.force 49 33 (.force 53 61 (.force 55 52 (.force 63 59 (.fork 48 50 58)))))))))),
    (0x200000000080000, .force 9 6 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.fork 13 5 15))))))),
    (0x200000000, .force 25 51 (.force 6 9 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 14 50 (.force 15 13 (.fork 48 36 37)))))))))))]
    [9, 17, 18, 25, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_20004000482,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_a0004000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_28004000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_60004000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_8020004000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_8000020004000082,
     True.intro⟩

public theorem win_100b_20000200044 : Winning 29 0x100b 0x20000200044 :=
  nodePacked 48 4 false
    [(0xfff0fdf0ffd8abb0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 34 51 (.fork 32 35 44)))))))),
    (0xe000e00060000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))]
    [10, 14, 32] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_b0000000008001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_70000000008001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_22000000808001,
     True.intro⟩

public theorem win_100b_20000200104 : Winning 29 0x100b 0x20000200104 :=
  nodePacked 48 4 false
    [(0xfff0fdf0ffd8eef0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x900000000, .force 33 18 (.force 49 17 (.force 9 6 (.force 13 5 (.force 36 24 (.force 50 51 (.force 14 15 (.force 38 26 (.fork 37 25 39))))))))),
    (0x4000000000000, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))]
    [16, 17, 18, 33, 34, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000828001,
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002622000_a000020800003),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_22000000808001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_2000000080a001,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_a0000020008001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000808201,
     moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20026000a0_30004020008001),
     True.intro⟩

public theorem win_100b_20000200204 : Winning 29 0x100b 0x20000200204 :=
  nodePacked 48 4 false
    [(0xfdf0fdf0fdd8edf0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 34 51 (.fork 32 35 44)))))))),
    (0xe000e00060000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [25, 32, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000008089,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_2000000080a001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20000000008881,
     True.intro⟩

public theorem win_100b_20000200404 : Winning 29 0x100b 0x20000200404 :=
  nodePacked 48 4 false
    [(0xfff0fdf0ffd8abb0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x4000, .force 6 9 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 36 24 (.force 33 18 (.force 17 49 (.force 34 51 (.force 4 8 (.force 20 52 (.force 32 35 (.fork 40 44 60)))))))),
    (0xe000e00060000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))]
    [6, 32] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_b0000000008001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_a0000020008001,
     True.intro⟩

public theorem win_100b_20000200804 : Winning 29 0x100b 0x20000200804 :=
  nodePacked 48 4 false
    [(0xfef0fdf0fbd8e7f0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 9 6 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0xe000e00060000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x100000000, .force 9 6 (.force 13 5 (.force 33 18 (.force 49 17 (.force 24 36 (.force 14 15 (.force 50 51 (.force 26 38 (.fork 25 27 37)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_28008000008001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_20008008008001,
     True.intro⟩

public theorem win_100b_20000202004 : Winning 29 0x100b 0x20000202004 :=
  nodePacked 48 4 false
    [(0xfff0fdd0fdd8cff0, .force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))),
    (0x10000, .force 9 6 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51))))))))),
    (0xe002e02060000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600020_20000000808201,
     True.intro⟩

public theorem win_100b_20100000014 : Winning 29 0x100b 0x20100000014 :=
  nodePacked 51 5 false
    [(0xfff0fdf0fff0efe0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x1000000010000, .force 35 19 (.force 9 6 (.force 25 38 (.force 17 34 (.force 49 33 (.fork 13 5 37)))))),
    (0x400020000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 38 (.force 42 59 (.force 26 58 (.force 27 24 (.force 21 63 (.force 31 16 (.fork 19 23 35))))))))))),
    (0x6000a000c0000, .force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 9 6 (.force 5 13 (.force 37 53 (.force 39 36 (.fork 15 10 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_20100000044 : Winning 29 0x100b 0x20100000044 :=
  nodePacked 51 4 false
    [(0xfff0fdf0fff0abb0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7000a000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 4 8 (.fork 21 55 63))))),
    (0x400000000, .force 8 4 (.force 25 38 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))]
    [10, 14, 17] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_80880041,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_88800041,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004740000_100000c0800041),
     True.intro⟩

public theorem win_100b_20100000104 : Winning 29 0x100b 0x20100000104 :=
  nodePacked 51 4 false
    [(0xfff0fdf0fff0eef0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x50000000d0000, .force 9 6 (.force 13 5 (.force 25 38 (.force 49 37 (.fork 17 33 34))))),
    (0x2000a00000000, .force 34 17 (.force 38 25 (.force 42 46 (.force 9 6 (.force 21 63 (.force 5 13 (.force 37 53 (.force 39 36 (.fork 15 10 27))))))))),
    (0x400000000, .force 9 6 (.force 13 5 (.force 25 38 (.force 49 37 (.force 33 17 (.fork 48 18 50))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10000000840041,
     True.intro⟩

public theorem win_100b_20100000204 : Winning 29 0x100b 0x20100000204 :=
  nodePacked 25 4 false
    [(0x8800000020200110, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x77f7b9badddfece0, .force 8 4 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x400000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38)))))))),
    (0x404000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 7 6 (.fork 15 10 11)))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_8000002800000820,
     True.intro⟩

public theorem win_100b_20100000404 : Winning 29 0x100b 0x20100000404 :=
  nodePacked 25 4 false
    [(0xfff0a9b0fdf0abb0, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7100a000f4000, .force 6 9 (.force 8 4 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34)))))),
    (0x400000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38)))))))),
    (0x404000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.fork 6 7 9)))))))),
    (0x8000000000000, .force 8 4 (.force 6 9 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 62 61 (.force 14 30 (.fork 26 27 50)))))))))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_2800000e00,
     True.intro⟩

public theorem win_100b_20100000804 : Winning 29 0x100b 0x20100000804 :=
  nodePacked 51 4 false
    [(0xfef0fdf0fbf0e7f0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7000a000d0000, .force 34 17 (.force 38 25 (.force 42 46 (.force 21 63 (.fork 4 8 55))))),
    (0x400020000, .force 38 25 (.force 9 6 (.force 5 13 (.force 4 8 (.force 21 55 (.force 42 63 (.force 37 53 (.force 39 36 (.fork 15 10 27)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_8000000820041,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_400820041,
     True.intro⟩

public theorem win_100b_20100002004 : Winning 29 0x100b 0x20100002004 :=
  nodePacked 25 4 false
    [(0xfff0a9b0fdf0cff0, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7500e000d0000, .force 4 8 (.force 6 9 (.force 5 7 (.force 38 51 (.force 21 55 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0x8000000020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 59 (.force 26 58 (.force 27 24 (.force 63 21 (.force 29 46 (.force 23 43 (.force 31 19 (.fork 15 5 47))))))))))),
    (0x4000000000, .force 6 9 (.force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 38 51 (.force 21 55 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_20100008004 : Winning 29 0x100b 0x20100008004 :=
  nodePacked 51 4 false
    [(0xfff0fdd0fbf06ff0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7002a040d0000, .force 4 8 (.force 34 17 (.force 38 25 (.force 21 55 (.fork 42 46 63))))),
    (0x400020000, .force 9 6 (.force 8 4 (.force 10 11 (.force 25 38 (.force 42 59 (.force 26 58 (.force 27 24 (.force 21 63 (.force 31 16 (.fork 19 23 35))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_20800000024 : Winning 29 0x100b 0x20800000024 :=
  nodePacked 38 4 false
    [(0x8080000000200110, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x7777b9b3fdddeec0, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x808400400020000, .force 4 8 (.force 6 9 (.force 22 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0x40000000000, .force 25 51 (.force 4 8 (.force 6 9 (.force 21 55 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46))))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_40084000280,
     True.intro⟩

public theorem win_100b_20800000204 : Winning 29 0x100b 0x20800000204 :=
  nodePacked 25 4 false
    [(0x77f7b9b3dddfece0, .force 38 51 (.force 8 4 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x800000400000000, .force 38 51 (.force 4 8 (.force 21 55 (.force 63 42 (.fork 29 17 46))))),
    (0x440000000000, .force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.fork 26 27 31)))))))))]
    [4, 8, 21, 29, 38, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_802000000824,
     moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200400800b_10000002100a4),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_802000400820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_802000100820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_842000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_8000802000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_1000802000000820,
     True.intro⟩

public theorem win_100b_20800002004 : Winning 29 0x100b 0x20800002004 :=
  nodePacked 38 4 false
    [(0x200110, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 24 16 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))),
    (0x77f7b9b3dddfcee0, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x8808440420000000, .force 4 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 37 52 (.force 55 21 (.fork 39 23 36)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208809_40084000180,
     True.intro⟩

public theorem win_100b_20800008004 : Winning 29 0x100b 0x20800008004 :=
  nodePacked 38 4 false
    [(0x80000000000110, .force 6 9 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))))),
    (0x777739b37ddd6ee0, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8808c40480020000, .force 4 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 37 52 (.force 39 36 (.fork 55 21 23))))))),
    (0x200000, .force 4 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37))))))))),
    (0x2000000, .force 4 8 (.force 9 6 (.force 5 13 (.force 21 55 (.force 42 63 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100b_22000000014 : Winning 29 0x100b 0x22000000014 :=
  nodePacked 33 5 false
    [(0xfff4fdd0fdf8cfe0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x2002000, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x1000100010000, .force 9 6 (.force 17 49 (.force 51 34 (.force 5 13 (.force 25 38 (.force 21 29 (.force 42 63 (.force 8 59 (.fork 10 11 15))))))))),
    (0x8000800020000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x400000000, .force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))))]
    [18, 49] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_402200804,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_2000002200804,
     True.intro⟩

public theorem win_100b_22000000024 : Winning 29 0x100b 0x22000000024 :=
  nodePacked 21 4 false
    [(0x80000000000110, .force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x8070080000d00c40, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))),
    (0x7d0fd19dfd0fe080, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0x200004000000200, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))))]
    [25, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100b_22002000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100b_22200000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20100b_222000000024,
     True.intro⟩

public theorem win_100b_22000000044 : Winning 29 0x100b 0x22000000044 :=
  nodePacked 33 4 false
    [(0xfff4fdd0fdf88bb0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0xa000802022000, .force 4 8 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0x1000100010000, .force 8 4 (.force 17 49 (.force 51 34 (.force 35 19 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))),
    (0x40000, .force 4 8 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))),
    (0x400000000, .force 4 8 (.force 49 17 (.force 48 18 (.force 50 51 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_2200444,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_2204404,
     True.intro⟩

public theorem win_100b_22000000104 : Winning 29 0x100b 0x22000000104 :=
  nodePacked 51 4 false
    [(0xfff4cd90fff0eef0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x90000, .force 9 6 (.force 5 13 (.force 10 15 (.force 25 38 (.force 17 34 (.force 33 49 (.force 21 29 (.force 42 63 (.force 26 58 (.force 24 27 (.fork 48 18 36))))))))))),
    (0x40000, .force 34 17 (.force 38 25 (.force 42 46 (.force 9 6 (.force 13 5 (.force 14 15 (.force 26 50 (.force 58 10 (.force 19 35 (.force 21 63 (.force 4 55 (.force 31 16 (.force 23 27 (.force 20 22 (.force 60 40 (.force 44 28 (.force 57 54 (.force 56 59 (.fork 52 36 48))))))))))))))))))),
    (0x104100000000, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x800000000, .force 38 25 (.force 9 6 (.force 13 5 (.force 14 15 (.force 17 34 (.force 33 49 (.force 26 50 (.force 18 48 (.force 16 19 (.force 21 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))))))),
    (0x2000000000000, .force 9 6 (.force 5 13 (.force 25 38 (.force 10 15 (.force 17 34 (.force 21 29 (.force 42 63 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35)))))))))))]
    [17, 33, 34, 45, 48] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_10000000841001,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_841011,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_841081,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_841101,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_2004700000_4000841001,
     True.intro⟩

public theorem win_100b_22000000204 : Winning 29 0x100b 0x22000000204 :=
  nodePacked 25 4 false
    [(0x8820000020200130, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x77d79999dddfecc0, .force 8 4 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x400000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38)))))))),
    (0x404000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))))]
    [33, 45, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_e000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_7000000820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_8000006000000820,
     True.intro⟩

public theorem win_100b_22000000404 : Winning 29 0x100b 0x22000000404 :=
  nodePacked 33 4 false
    [(0xfff4fdd0fdf88bb0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0xa000800026000, .force 6 9 (.force 8 4 (.force 48 18 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))),
    (0x1000100010000, .force 8 4 (.force 6 9 (.force 17 49 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))),
    (0x40000, .force 4 8 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))),
    (0x402000000, .force 8 4 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_2200444,
     True.intro⟩

public theorem win_100b_22000000804 : Winning 29 0x100b 0x22000000804 :=
  nodePacked 33 4 false
    [(0xfef4fdd0f9f8c7f0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0xa000802022000, .force 9 6 (.force 8 4 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))),
    (0x1000100010000, .force 9 6 (.force 8 4 (.force 17 49 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))))),
    (0x40000, .force 9 6 (.force 4 8 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x400000000, .force 9 6 (.force 8 4 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_4002200014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_2800b_80000002200014,
     True.intro⟩

public theorem win_100b_22000002004 : Winning 29 0x100b 0x22000002004 :=
  nodePacked 25 4 false
    [(0xfff08901f9f04ff0, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7501c040d8000, .force 4 8 (.force 6 9 (.force 5 7 (.force 38 51 (.force 21 55 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0xc000020000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 59 (.force 21 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))),
    (0x40000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 38 51 (.force 21 55 (.force 29 17 (.force 22 54 (.force 23 20 (.fork 63 43 46))))))))),
    (0x8000000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 59 (.force 26 58 (.force 27 24 (.force 63 21 (.force 29 46 (.force 23 43 (.force 31 19 (.fork 15 5 47)))))))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_e000000810,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208089_7000000810,
     True.intro⟩

public theorem win_100b_22000008004 : Winning 29 0x100b 0x22000008004 :=
  nodePacked 48 4 false
    [(0xfff0fdd0fdf84ff0, .force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))),
    (0xe000c02062000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x10000, .force 9 6 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51)))))))))]
    [32, 33] (by decide +kernel)
    ⟨moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20026200a0_30020020808008)),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600020_2000400000b000,
     True.intro⟩

end TicTacToe.Qubic
