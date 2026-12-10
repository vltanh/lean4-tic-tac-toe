module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_c000400000000000 : Winning 30 0x200003 0xc000400000000000 :=
  nodePacked 12 2 false
    [(0x1000000000400004, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 5 10 (.fork 53 37 57))))))))))),
    (0x8, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 24 36 (.force 26 31 (.force 25 27 (.fork 51 38 50))))))))))))),
    (0xae60, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0xfffbbffbf9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [14, 30, 42, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800080000000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800080008000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_88000c0000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880080000000000,
     True.intro⟩

public theorem win_200003_c000800000000000 : Winning 30 0x200003 0xc000800000000000 :=
  nodePacked 5 2 false
    [(0x1bdc5ddf5ddd5ddc, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 48 26 (.force 3 2 (.force 33 18 (.fork 41 45 61)))))),
    (0x4232220a2020000, .force 15 10 (.force 9 13 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))]
    [15, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_4000e0000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_4000c0000000400,
     True.intro⟩

public theorem win_200003_e000000000000000 : Winning 30 0x200003 0xe000000000000000 :=
  nodePacked 60 2 false
    [(0xffffcffff0ffff0, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [2, 3, 20, 22, 23, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000800180000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8001800080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000800080000020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000802080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8020800080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000800080000400,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000800084000000,
     True.intro⟩

public theorem win_200005_84000002 : Winning 30 0x200005 0x84000002 :=
  nodePacked 12 3 false
    [(0x7775bbbd59ddeee8, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 3 41 (.force 6 9 (.force 28 44 (.force 38 54 (.fork 25 19 51))))))))),
    (0x88a404222020000, .force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_40084000010,
     True.intro⟩

public theorem win_200005_84000008 : Winning 30 0x200005 0x84000008 :=
  nodePacked 12 1 false
    [(0x7777bbbb70ddeee2, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x4400020000, .force 8 4 (.force 42 63 (.force 25 59 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x80400009000000, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x808000002000000, .force 4 8 (.force 42 63 (.force 22 62 (.force 23 20 (.force 55 38 (.force 7 39 (.force 5 6 (.fork 37 52 53)))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))]
    [4, 8, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_84001002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_84001004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_40084001000,
     True.intro⟩

public theorem win_200005_84008000 : Winning 30 0x200005 0x84008000 :=
  nodePacked 37 1 false
    [(0x2000000080a, .force 5 53 (.force 42 63 (.force 47 32 (.force 22 62 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x2eff78de7b0f77f0, .force 3 1 (.force 42 63 (.force 47 32 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x5100050100d00000, .force 5 53 (.force 1 3 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x800000000000, .force 63 42 (.force 5 53 (.force 1 3 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_508008_1022200000000,
     True.intro⟩

public theorem win_200005_84100000 : Winning 30 0x200005 0x84100000 :=
  nodePacked 12 1 false
    [(0xceea, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 42 63 (.force 22 62 (.force 3 1 (.force 6 9 (.force 38 54 (.force 34 46 (.fork 51 17 25))))))),
    (0xffffffff7bcf2000, .force 4 8 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_84400000 : Winning 30 0x200005 0x84400000 :=
  nodePacked 18 1 false
    [(0x3000b1889000a, .force 42 63 (.force 34 50 (.force 38 46 (.force 4 55 (.force 51 17 (.fork 12 8 25)))))),
    (0xfff0fff06110fff0, .force 3 1 (.force 48 33 (.force 16 32 (.force 17 19 (.fork 34 50 51))))),
    (0x8000002020000, .force 1 3 (.force 41 61 (.force 42 63 (.force 43 40 (.force 34 50 (.force 38 46 (.force 35 44 (.force 47 39 (.fork 32 33 37))))))))),
    (0x4000000000000, .force 3 1 (.force 48 33 (.force 16 32 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200045_80004000400400,
     True.intro⟩

public theorem win_200005_84800000 : Winning 30 0x200005 0x84800000 :=
  nodePacked 25 1 false
    [(0x7b77bbbf5155eaea, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x488444000001510, .force 17 29 (.force 1 3 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 3 1 (.force 42 63 (.force 22 62 (.force 60 41 (.force 8 59 (.force 12 4 (.fork 28 19 44))))))),
    (0x8000000000000000, .force 17 29 (.force 3 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_508008_1222,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_508008_3202,
     True.intro⟩

public theorem win_200005_10084000000 : Winning 30 0x200005 0x10084000000 :=
  nodePacked 12 1 false
    [(0xceea, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x100000001000110, .force 42 63 (.force 22 62 (.force 3 1 (.force 6 9 (.force 38 54 (.force 34 46 (.fork 51 17 25))))))),
    (0xfefffeff7adf2000, .force 4 8 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_20084000000 : Winning 30 0x200005 0x20084000000 :=
  nodePacked 12 1 false
    [(0x7677b9bf59dde6ea, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 1 (.force 6 9 (.force 42 63 (.force 22 62 (.force 38 54 (.force 34 46 (.fork 51 17 25))))))),
    (0x8888444020020000, .force 4 8 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x2000000, .force 4 8 (.force 3 1 (.force 38 55 (.force 42 63 (.force 22 62 (.fork 6 9 54))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_4084004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_4004084000000,
     True.intro⟩

public theorem win_200005_40084000000 : Winning 30 0x200005 0x40084000000 :=
  nodePacked 10 1 false
    [(0x2, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))),
    (0x5004000005150, .force 1 3 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x8000802000008080, .force 3 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 1 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))),
    (0x7ffa7b9f7bdf2800, .force 3 1 (.force 5 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [3, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40084000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_40084000020,
     True.intro⟩

public theorem win_200005_800084000000 : Winning 30 0x200005 0x800084000000 :=
  nodePacked 15 1 false
    [(0xa, .force 5 10 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x5ff0, .force 42 63 (.force 3 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xffff7fff7bdf2000, .force 3 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_1000000084000000 : Winning 30 0x200005 0x1000000084000000 :=
  nodePacked 51 1 false
    [(0x6377fbbb59ddeaea, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8c80044022001510, .force 3 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 3 1 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_400000000000000a : Winning 30 0x200005 0x400000000000000a :=
  nodePacked 26 4 false
    [(0x3bdefbde7bde7750, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x200020000008a0, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 15 5 (.force 34 18 (.force 48 37 (.fork 51 17 49)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))]
    [15, 42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_10002a00000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_1000010000a00000,
     True.intro⟩

public theorem win_200005_4000000000000012 : Winning 30 0x200005 0x4000000000000012 :=
  nodePacked 34 3 false
    [(0x46100a980800008, .force 50 18 (.force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))),
    (0x8000040000008020, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x3b90fb5273507fc0, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58)))))))),
    (0x2000000030000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.force 25 51 (.fork 28 19 44)))))))))))),
    (0x80000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.force 13 15 (.force 28 44 (.force 16 24 (.force 25 51 (.force 17 29 (.force 32 48 (.fork 37 47 49))))))))))))))))),
    (0xc000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 29 25 (.force 63 42 (.force 23 43 (.force 12 46 (.force 24 36 (.fork 20 22 28))))))))))),
    (0x8000000000000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.force 13 15 (.force 28 44 (.force 16 24 (.force 25 19 (.force 17 29 (.force 32 48 (.fork 37 47 49)))))))))))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200405_4000000000010042,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200405_4000000000014002,
     True.intro⟩

public theorem win_200005_4000000000000022 : Winning 30 0x200005 0x4000000000000022 :=
  nodePacked 38 3 false
    [(0x3f77bbbfddddccc8, .force 4 55 (.force 12 8 (.force 63 42 (.force 25 51 (.fork 29 17 46))))),
    (0x80000000000010, .force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 51 17 (.fork 12 9 25))))))))))),
    (0x400000000100, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x1000, .force 55 4 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))),
    (0x2020000, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.fork 3 9 41))))))))))),
    (0x8000000020000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))),
    (0x8000000000000, .force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.force 13 15 (.fork 4 8 55))))))))))))]
    [9, 13, 42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_80010000800080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_18000800080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_1000010000800080,
     True.intro⟩

public theorem win_200005_4000000000000042 : Winning 30 0x200005 0x4000000000000042 :=
  nodePacked 34 3 false
    [(0x777bbbb9dddaea8, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x3880404062005110, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58)))))))),
    (0x20000, .force 50 18 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.force 14 26 (.force 15 13 (.force 5 10 (.force 37 53 (.force 39 36 (.fork 51 25 27))))))))))),
    (0x8000040000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200405_4000000000048002,
     True.intro⟩

public theorem win_200005_4000000000000082 : Winning 30 0x200005 0x4000000000000082 :=
  nodePacked 34 3 false
    [(0xf75bbb9bdddae68, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8000040000000010, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x3080404242005100, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))),
    (0xa000000020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000000000102 : Winning 30 0x200005 0x4000000000000102 :=
  nodePacked 10 3 false
    [(0xbbafbde7bde58d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000002220, .force 14 6 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))),
    (0x8000, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x4000004010000, .force 5 15 (.force 6 14 (.force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))))),
    (0x8001000180000000, .force 5 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 54 38 (.force 60 40 (.force 3 41 (.force 51 57 (.force 17 34 (.force 25 29 (.fork 19 28 35))))))))))))),
    (0x40000000000, .force 5 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 54 38 (.force 60 40 (.force 41 3 (.force 33 45 (.force 51 57 (.force 34 17 (.force 32 35 (.force 48 16 (.fork 50 18 49))))))))))))))),
    (0x3440000000000000, .force 14 6 (.force 15 5 (.force 13 12 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 25 49 (.force 17 29 (.force 34 51 (.fork 50 18 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000000000202 : Winning 30 0x200005 0x4000000000000202 :=
  nodePacked 38 3 false
    [(0x3f77bbbfddddc0c8, .force 4 55 (.force 12 8 (.force 63 42 (.force 25 51 (.fork 29 17 46))))),
    (0x80000000000110, .force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 51 17 (.force 10 6 (.force 12 25 (.fork 15 5 13)))))))),
    (0x20001c00, .force 55 4 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49)))))))),
    (0x2020000, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))),
    (0x8000400000000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))),
    (0x8000000000000, .force 55 4 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 10 6 (.force 5 15 (.force 37 53 (.force 39 36 (.force 23 7 (.force 47 32 (.force 43 35 (.force 40 41 (.fork 20 22 60))))))))))))))]
    [5, 13, 42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_80010000800080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_80018000800000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_1080010000800000,
     True.intro⟩

public theorem win_200005_4000000000000402 : Winning 30 0x200005 0x4000000000000402 :=
  nodePacked 17 3 false
    [(0x3777bbbbddddebe8, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880404022001010, .force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))),
    (0x8000040000000000, .force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))))]
    [34, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200025_4000000400000402,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200025_4000000400008002,
     True.intro⟩

public theorem win_200005_4000000000000802 : Winning 30 0x200005 0x4000000000000802 :=
  nodePacked 26 3 false
    [(0x200020000000a8, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))),
    (0x3bdefbde7bde7750, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x8000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 15 5 (.force 48 37 (.fork 51 17 49)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_1000010020800000,
     True.intro⟩

public theorem win_200005_4000000000001002 : Winning 30 0x200005 0x4000000000001002 :=
  nodePacked 26 3 false
    [(0x3fde7bde7bde6bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x20002000000020, .force 16 31 (.force 48 32 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18)))))))),
    (0x800000000400, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x8000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 15 5 (.force 48 37 (.fork 51 17 49)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))]
    [42, 48] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_1000010004800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_14004800000,
     True.intro⟩

public theorem win_200005_4000000000002002 : Winning 30 0x200005 0x4000000000002002 :=
  nodePacked 38 3 false
    [(0x3f77bbbfddddccc8, .force 4 55 (.force 12 8 (.force 63 42 (.force 25 51 (.fork 29 17 46))))),
    (0x80000000000110, .force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 51 17 (.fork 12 9 25))))))))))),
    (0x400000001000, .force 55 4 (.force 63 42 (.force 51 59 (.force 34 17 (.force 50 18 (.force 14 26 (.force 10 6 (.force 5 15 (.force 53 37 (.fork 48 49 58)))))))))),
    (0x8000002020000, .force 55 4 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 10 6 (.force 5 15 (.force 37 53 (.force 39 36 (.force 23 7 (.force 47 32 (.force 43 35 (.force 40 41 (.fork 20 22 60)))))))))))))),
    (0x8000000020000000, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))]
    [5, 9, 42] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_18000800080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_80018000800000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_501008_1000018000800000,
     True.intro⟩

public theorem win_200005_4000000000004002 : Winning 30 0x200005 0x4000000000004002 :=
  nodePacked 48 3 false
    [(0x3bdebbde3bde0fd8, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x400000080003000, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000000, .force 16 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58)))))]
    [5, 15, 16, 26, 30, 32, 37, 42, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900000000100010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_1900000000000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900000000000012,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900020000000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_b00000000000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900000000000014,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900000000400010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_900040000000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_d00000000000010,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200109_8900000000000010,
     True.intro⟩

public theorem win_200005_4000000000008002 : Winning 30 0x200005 0x4000000000008002 :=
  nodePacked 34 3 false
    [(0x7773bbb1ddd2ee8, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x3880404022005110, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 63 42 (.force 23 43 (.fork 22 20 30))))))))),
    (0x8000000020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55))))))))))),
    (0x40000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 25 29 (.force 31 26 (.force 63 42 (.force 23 43 (.force 20 22 (.force 24 28 (.force 36 12 (.force 52 4 (.fork 60 40 56)))))))))))))),
    (0x80000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 29 25 (.force 63 42 (.force 23 43 (.force 12 46 (.force 24 36 (.fork 20 22 28))))))))))),
    (0x40000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x8000800000000000, .force 17 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.force 52 56 (.force 4 36 (.force 37 7 (.force 49 13 (.force 55 38 (.fork 53 5 54)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000000100002 : Winning 30 0x200005 0x4000000000100002 :=
  nodePacked 10 3 false
    [(0xbbafbde7bce59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2020, .force 42 63 (.force 26 58 (.force 16 31 (.force 14 6 (.force 50 38 (.force 34 18 (.force 48 32 (.fork 51 17 49)))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000040000000000, .force 6 14 (.force 5 15 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 53 37 (.force 60 41 (.force 28 44 (.fork 25 19 51)))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_4000000000108002,
     True.intro⟩

public theorem win_200005_4000000000400002 : Winning 30 0x200005 0x4000000000400002 :=
  nodePacked 5 3 false
    [(0x3fde7bdf7b9e7bd8, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x21800084010000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x40000000000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 50 34 (.force 46 29 (.fork 51 49 59))))))))))))))),
    (0x8000000000000000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [10, 15, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000000000400402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000000000408002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000002000400002,
     True.intro⟩

public theorem win_200005_4000000000800002 : Winning 30 0x200005 0x4000000000800002 :=
  nodePacked 10 3 false
    [(0x3001080000000008, .force 14 6 (.force 15 5 (.force 63 42 (.force 31 47 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0xbbaf3de7b5e59d0, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000002220, .force 42 63 (.force 26 58 (.force 16 31 (.force 14 6 (.force 50 38 (.force 34 18 (.force 48 32 (.fork 51 17 49)))))))),
    (0x180010000, .force 14 6 (.force 15 5 (.force 13 12 (.force 42 63 (.force 26 58 (.force 48 37 (.force 50 38 (.force 34 18 (.fork 51 17 49))))))))),
    (0x8404000004000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 25 (.force 17 34 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))))))))),
    (0x40000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 53 37 (.force 55 38 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 50 34 (.force 46 29 (.fork 51 49 59))))))))))))))),
    (0x40000000000000, .force 5 15 (.force 63 42 (.force 6 14 (.force 4 7 (.force 55 38 (.force 51 59 (.force 34 17 (.force 50 18 (.force 53 37 (.fork 48 49 58))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_4000000000808002,
     True.intro⟩

public theorem win_200005_4000000001000002 : Winning 30 0x200005 0x4000000001000002 :=
  nodePacked 10 3 false
    [(0xbbafbde7ade59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xa020, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000040000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000002000002 : Winning 30 0x200005 0x4000000002000002 :=
  nodePacked 10 3 false
    [(0xbb8fbde79de59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xa020, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x4000000000200, .force 5 15 (.force 6 14 (.force 4 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 42 63 (.force 46 34 (.force 47 32 (.force 35 43 (.fork 44 41 45))))))))))),
    (0x3003002184010000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))),
    (0x400040000000000, .force 5 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 54 38 (.force 60 40 (.force 41 3 (.force 33 45 (.force 51 57 (.force 34 17 (.force 32 35 (.force 48 16 (.fork 50 18 49))))))))))))))),
    (0x40000000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 37 53 (.force 55 38 (.force 63 42 (.force 59 51 (.force 23 43 (.force 20 22 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44))))))))))))))),
    (0x8000000000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 53 37 (.force 55 38 (.force 52 54 (.force 36 20 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000004000002 : Winning 30 0x200005 0x4000000004000002 :=
  nodePacked 12 3 false
    [(0x3b77bbbfd9ddeae8, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x10, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 24 36 (.force 23 43 (.fork 20 22 28))))))))))),
    (0x480400000000400, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x20000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46)))))]
    [8, 17, 25, 38, 42, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800000004000014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800000004100010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800000004400010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800020004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800040004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_1800000004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_8800000004000010,
     True.intro⟩

public theorem win_200005_4000000008000002 : Winning 30 0x200005 0x4000000008000002 :=
  nodePacked 10 3 false
    [(0xbbafbde73de59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xa220, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x3445002180010000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))))),
    (0x8000040004000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000010000002 : Winning 30 0x200005 0x4000000010000002 :=
  nodePacked 10 3 false
    [(0xbbafbde6bde59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xa020, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x8000040000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000020000002 : Winning 30 0x200005 0x4000000020000002 :=
  nodePacked 10 3 false
    [(0xbbabbde5bde49d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xa020, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))))),
    (0x1000, .force 14 6 (.force 15 5 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 38 50 (.force 4 55 (.force 36 39 (.force 20 52 (.force 60 40 (.force 30 45 (.fork 22 18 23))))))))))))),
    (0x8000040000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))),
    (0x400000000000, .force 14 6 (.force 15 5 (.force 63 42 (.force 31 47 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000040000002 : Winning 30 0x200005 0x4000000040000002 :=
  nodePacked 26 3 false
    [(0x2bde9bde0bde3fd8, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x2000008020, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 17 51 (.force 25 29 (.force 27 24 (.force 23 19 (.force 59 8 (.force 43 11 (.force 40 41 (.fork 20 22 60)))))))))))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 15 5 (.force 48 37 (.fork 51 17 49)))))))),
    (0x1021200030000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8400000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))]
    [14, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_10001800100,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_1000010000800100,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_100010000800100,
     True.intro⟩

public theorem win_200005_4000000080000002 : Winning 30 0x200005 0x4000000080000002 :=
  nodePacked 34 3 false
    [(0xf753bb93ddd2ee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x8080000000001110, .force 17 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.force 30 26 (.force 20 23 (.force 60 40 (.force 3 41 (.force 15 45 (.force 5 10 (.force 37 53 (.fork 7 11 52))))))))))))),
    (0x400000c000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 57 9 (.force 58 53 (.force 56 59 (.fork 26 11 30)))))))))))))),
    (0x2000202020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))),
    (0x3000c00040000000, .force 50 18 (.force 51 17 (.force 49 48 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 37 13 (.force 5 53 (.force 10 15 (.fork 14 6 26))))))))))),
    (0x40000000000, .force 17 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.force 30 26 (.force 20 23 (.force 60 40 (.force 41 3 (.force 9 57 (.force 15 45 (.force 10 5 (.force 8 11 (.force 12 4 (.fork 14 6 13))))))))))))))),
    (0x8000000000000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000000084000000 : Winning 30 0x200005 0x4000000084000000 :=
  nodePacked 12 1 false
    [(0x3777bbbf59ddeeea, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 1 3 (.force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 5 9 (.fork 15 10 14))))))),
    (0x8888444022020000, .force 4 8 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000010000000002 : Winning 30 0x200005 0x4000010000000002 :=
  nodePacked 10 3 false
    [(0xbbafade7bde59d8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2020, .force 14 6 (.force 42 63 (.force 26 58 (.force 50 38 (.force 34 18 (.force 51 17 (.force 16 31 (.fork 48 32 49)))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x40000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))))),
    (0x8000000000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 37 53 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60)))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_4000010000008002,
     True.intro⟩

public theorem win_200005_4000020000000002 : Winning 30 0x200005 0x4000020000000002 :=
  nodePacked 12 3 false
    [(0x3f77b0bfddddeee8, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x80000000000010, .force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 16 19 (.force 26 31 (.force 48 32 (.force 37 15 (.fork 53 5 58)))))))))),
    (0x90022020000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))),
    (0x8000400000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 14 26 (.force 10 6 (.fork 15 5 13))))))))]
    [8, 38, 42, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800004000000014,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800024000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_800044000000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200109_1800004000000010,
     True.intro⟩

public theorem win_200005_4000040000000002 : Winning 30 0x200005 0x4000040000000002 :=
  nodePacked 5 3 false
    [(0xc80008002000b00, .force 10 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 54 38 (.force 20 23 (.force 60 40 (.force 41 3 (.force 33 45 (.force 51 57 (.force 34 17 (.force 32 35 (.force 48 16 (.fork 50 18 49))))))))))))))),
    (0xa10bb03fbd0f0000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))))),
    (0x10090000100000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 53 37 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))))),
    (0x1200000000c00000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 63 58 (.force 50 34 (.force 46 29 (.fork 51 49 59))))))))))))))),
    (0x20000000000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))))))]
    [3, 4, 6, 7, 10, 12, 13, 14, 15, 30, 38, 46, 50, 53, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_400004000000000a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000000082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000001002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000002002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000040040000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000044000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4000440000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4004040000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4020040000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_4040040000000002,
     True.intro⟩

public theorem win_200005_4000080000000002 : Winning 30 0x200005 0x4000080000000002 :=
  nodePacked 10 3 false
    [(0x800008, .force 14 6 (.force 15 5 (.force 63 42 (.force 31 47 (.force 26 16 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0xbbaf3de7b5e59d0, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2020, .force 42 63 (.force 26 58 (.force 16 31 (.force 14 6 (.force 50 38 (.force 34 18 (.force 48 32 (.fork 51 17 49)))))))),
    (0x3445002184010200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x40000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))))),
    (0x8000000000000000, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_4000080000008002,
     True.intro⟩

public theorem win_200005_4000100000000002 : Winning 30 0x200005 0x4000100000000002 :=
  nodePacked 34 3 false
    [(0xf750bb9bdddaee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x3080604242005110, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))),
    (0xa000000020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55))))))))))),
    (0x8000840000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000200000000002 : Winning 30 0x200005 0x4000200000000002 :=
  nodePacked 34 3 false
    [(0x7770bbb9dddaee8, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0xd04062005110, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 42 63 (.force 15 37 (.fork 10 5 58)))))))),
    (0x8000000020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55))))))))))),
    (0x40000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 22 30 (.force 23 20 (.force 37 15 (.force 60 41 (.fork 52 7 56))))))))))),
    (0x3880000000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 26 31 (.force 63 42 (.force 23 43 (.fork 22 20 30))))))))),
    (0x8000000000000000, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 3 33 (.force 29 25 (.force 31 26 (.force 28 30 (.force 24 20 (.force 12 36 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_4000400000000002 : Winning 30 0x200005 0x4000400000000002 :=
  nodePacked 26 3 false
    [(0x3bde3bde3bde1dd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x2000002220, .force 16 31 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 34 18 (.force 48 32 (.fork 51 17 49)))))))),
    (0x8000, .force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 18 34 (.force 22 30 (.force 20 23 (.force 60 40 (.force 3 41 (.force 48 33 (.fork 16 31 32))))))))))),
    (0x800180010000, .force 42 63 (.force 10 58 (.force 14 6 (.force 15 5 (.force 50 38 (.force 48 37 (.force 34 18 (.fork 51 17 49)))))))),
    (0x1000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))),
    (0x8420000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 51 49 (.fork 34 17 18))))))))]
    [14, 30, 42] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_100010001800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_100010000800100,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_501008_1100010000800000,
     True.intro⟩

public theorem win_200005_4000800000000002 : Winning 30 0x200005 0x4000800000000002 :=
  nodePacked 34 3 false
    [(0xf750bb93ddd2ee8, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x3080704242005110, .force 17 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58)))))))),
    (0x8000, .force 17 51 (.force 18 50 (.force 16 19 (.force 26 31 (.force 63 42 (.force 22 30 (.force 23 20 (.force 3 43 (.fork 48 32 33))))))))),
    (0xa000000020000, .force 50 18 (.force 42 63 (.force 38 46 (.force 14 26 (.force 6 10 (.force 22 54 (.force 20 23 (.force 60 40 (.force 3 41 (.force 12 9 (.fork 4 8 55))))))))))),
    (0x80000000, .force 50 18 (.force 51 17 (.force 49 48 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 37 13 (.force 5 53 (.force 10 15 (.fork 14 6 26))))))))))),
    (0x40000000000, .force 17 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 30 26 (.force 60 40 (.force 41 3 (.force 9 57 (.force 15 45 (.force 10 5 (.force 8 11 (.force 12 4 (.fork 14 6 13))))))))))))))),
    (0x8000000000000000, .force 17 51 (.force 18 50 (.force 19 16 (.force 25 29 (.force 22 28 (.force 20 23 (.force 30 26 (.force 60 40 (.force 3 41 (.force 15 45 (.force 5 10 (.force 37 53 (.fork 7 11 52)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200005_6000000000000002 : Winning 30 0x200005 0x6000000000000002 :=
  nodePacked 5 3 false
    [(0x1bde7bde7bde7bd8, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x421802184010000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))))),
    (0x40000000000, .force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))))]
    [10, 15, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_6000000000000402,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_200404c000_1204240000000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200025_e000000000000002,
     True.intro⟩

public theorem win_200005_8000000084000000 : Winning 30 0x200005 0x8000000084000000 :=
  nodePacked 17 1 false
    [(0x20000000a, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 42 59 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))))),
    (0x77727fb87bd03ff0, .force 3 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x88d0045000d4000, .force 25 29 (.force 1 3 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200025_8088004000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200025_8880004000000000,
     True.intro⟩

public theorem win_200005_c000000000000002 : Winning 30 0x200005 0xc000000000000002 :=
  nodePacked 60 3 false
    []
    [3, 4, 16, 5, 17, 6, 18, 7, 19, 8, 32, 9, 33, 10, 34, 11, 35, 12, 48, 13, 49, 14, 50, 15, 51, 20, 22, 23, 24, 36, 25, 37, 26, 38, 27, 39, 28, 52, 29, 53, 30, 54, 31, 55, 40, 41, 42, 43, 44, 56, 45, 57, 46, 58, 47, 59, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8001800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010002,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000030000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000030000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800200010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800200010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8002800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8002800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010004,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000050000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000050000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800400010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800400010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8004800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8004800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010008,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010008,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000090000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000090000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800800010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800800010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8008800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8008800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000802000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8020800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010040,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010040,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000410000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000410000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000804000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000804000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8040800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8040800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010080,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000810000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000810000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000808000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000808000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8080800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8080800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010400,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800004010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000840000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8400800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010800,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800000010800,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800008010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000800008010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000880000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8000880000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8800800000010000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_100208001_8800800000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100208001_8000800080010000,
     True.intro⟩

public theorem win_20000a_8081 : Winning 30 0x20000a 0x8081 :=
  nodePacked 5 2 false
    [(0xdfddddddfddd5d54, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x200, .force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 49 17 (.force 51 50 (.force 19 35 (.force 60 22 (.force 56 52 (.force 26 11 (.force 31 16 (.force 27 23 (.fork 25 13 24))))))))))))),
    (0x2000, .force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 51 50 (.force 19 35 (.force 63 58 (.force 23 43 (.force 22 20 (.force 25 28 (.force 27 31 (.force 24 26 (.fork 12 36 38)))))))))))))),
    (0x22000200020000, .force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x2000000, .force 9 13 (.force 12 6 (.force 61 41 (.force 53 37 (.force 49 57 (.force 33 17 (.force 48 18 (.force 24 36 (.force 63 58 (.force 23 43 (.force 60 62 (.force 28 44 (.fork 20 16 22))))))))))))),
    (0x2000000000, .force 9 13 (.force 12 6 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))))]
    [41, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_20000008081,
     moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 37 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2090e8_2000c00a14))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_2000000000008081,
     True.intro⟩

public theorem win_20000a_8084 : Winning 30 0x20000a 0x8084 :=
  nodePacked 25 0 false
    [(0xdddddddddddd5f51, .force 61 41 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13))))),
    (0x22200220022020, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x2000000000, .force 41 61 (.force 9 57 (.force 12 6 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))),
    (0x2200020000000000, .force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 0 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8804 : Winning 30 0x20000a 0x8804 :=
  nodePacked 25 0 false
    [(0xddfddddddddd55d1, .force 17 29 (.force 41 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202220022020, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x2200020000000200, .force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 0 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_108080 : Winning 30 0x20000a 0x108080 :=
  nodePacked 51 0 false
    [(0x7000600070005, .force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.force 6 9 (.fork 22 54 60)))))),
    (0xfff0fff1ffc07f70, .force 0 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 0 2 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_108800 : Winning 30 0x20000a 0x108800 :=
  nodePacked 51 0 false
    [(0x7000600070005, .force 41 61 (.force 60 22 (.force 57 54 (.force 35 19 (.force 38 44 (.fork 25 9 12)))))),
    (0xfff0fff1ffc077f0, .force 0 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 0 2 (.force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.fork 12 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_408080 : Winning 30 0x20000a 0x408080 :=
  nodePacked 37 0 false
    [(0xdfdddddfdd9d5d55, .force 61 41 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x22000022022220, .force 0 2 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46)))))))),
    (0x2000220000000000, .force 5 53 (.force 9 13 (.force 12 6 (.force 0 2 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_408800 : Winning 30 0x20000a 0x408800 :=
  nodePacked 25 0 false
    [(0xddfddddddd9d55d5, .force 17 29 (.force 41 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38)))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_2020001 : Winning 30 0x20000a 0x2020001 :=
  nodePacked 15 2 false
    [(0xcee4fdd9b9995774, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x80, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 5 53 (.force 13 9 (.force 14 12 (.force 26 48 (.force 11 56 (.force 38 50 (.force 44 35 (.force 47 46 (.fork 31 16 63))))))))))))),
    (0x800, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 5 53 (.force 9 13 (.force 6 12 (.force 4 7 (.force 26 48 (.force 38 55 (.force 44 35 (.force 47 46 (.fork 31 16 63))))))))))))),
    (0x12002240002000, .force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.fork 22 20 60))))))),
    (0x101000004040000, .force 7 11 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55)))))))),
    (0x400000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 42 40 (.force 58 10 (.fork 48 37 53))))))))),
    (0x1000000000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 48 37 (.force 18 33 (.force 22 30 (.force 63 47 (.fork 23 20 43)))))))))]
    [34, 41, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_402020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_20002020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_8000002020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_2000000002020001,
     True.intro⟩

public theorem win_20000a_2420000 : Winning 30 0x20000a 0x2420000 :=
  nodePacked 16 0 false
    [(0x40000000005, .force 26 31 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.force 5 53 (.force 13 9 (.force 14 12 (.force 38 50 (.force 44 35 (.force 45 33 (.force 46 47 (.fork 30 60 62))))))))))))),
    (0x7bfe7bde69947bd0, .force 0 2 (.force 42 63 (.force 48 32 (.force 26 31 (.force 10 58 (.fork 15 5 37)))))),
    (0x8400800000000420, .force 41 61 (.force 0 2 (.force 48 32 (.force 26 31 (.force 11 56 (.fork 15 7 37)))))),
    (0x80008000, .force 0 2 (.force 48 32 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))),
    (0x4000000, .force 0 2 (.force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 35 34 (.force 40 43 (.fork 44 36 38))))))))),
    (0x1000100000000, .force 0 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 42 63 (.force 15 7 (.fork 10 5 58))))))),
    (0x2000000000, .force 0 2 (.force 26 31 (.force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.fork 15 5 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20001a_20004000a0,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20001a_10002000400020,
     True.intro⟩

public theorem win_20000a_22000001 : Winning 30 0x20000a 0x22000001 :=
  nodePacked 15 2 false
    [(0xceecdddd999b5774, .force 41 61 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 5 53 (.force 13 9 (.force 14 12 (.force 26 48 (.force 38 50 (.force 36 39 (.force 44 35 (.force 32 40 (.fork 47 42 46))))))))))))),
    (0x12002240040000, .force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.fork 22 20 60))))))),
    (0x400000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 42 40 (.force 58 10 (.fork 48 37 53))))))))),
    (0x101000004000000, .force 7 11 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 37 (.force 4 36 (.force 6 5 (.fork 38 54 55)))))))),
    (0x1000000000000000, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 63 47 (.force 23 43 (.force 48 37 (.force 18 33 (.fork 22 20 30)))))))))]
    [13, 41, 45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_22002001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_20022000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_200022000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_2000000022000001,
     True.intro⟩

public theorem win_20000a_22000004 : Winning 30 0x20000a 0x22000004 :=
  nodePacked 37 0 false
    [(0x8efed9dd09977771, .force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 26 48 (.fork 11 7 56)))))),
    (0x1000400d4088880, .force 41 61 (.force 53 5 (.force 22 60 (.force 23 20 (.force 63 43 (.force 48 58 (.fork 33 18 45))))))),
    (0x5000020200400000, .force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 0 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x1200000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 0 42 (.force 15 10 (.fork 7 11 52)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208028_20000000005400,
     True.intro⟩

public theorem win_20000a_22100000 : Winning 30 0x20000a 0x22100000 :=
  nodePacked 15 0 false
    [(0x10001000001775, .force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0x2880, .force 0 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0xffefffefddcf4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_22400000 : Winning 30 0x20000a 0x22400000 :=
  nodePacked 26 0 false
    [(0x1, .force 31 16 (.force 41 61 (.force 11 56 (.force 15 7 (.force 63 47 (.force 43 23 (.force 42 40 (.force 58 10 (.fork 48 37 53))))))))),
    (0x21000000000024, .force 31 16 (.force 41 61 (.force 11 56 (.force 15 7 (.force 63 47 (.force 43 23 (.fork 42 0 40))))))),
    (0x3bde7bde09967fd0, .force 16 31 (.force 0 2 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))),
    (0x8000, .force 16 31 (.force 0 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63)))))))),
    (0x84008001c0010000, .force 41 61 (.force 11 56 (.force 0 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x2000000000, .force 0 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 41 61 (.fork 11 7 56)))))),
    (0x4000040000000000, .force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.force 5 53 (.fork 0 2 10))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_508001_1148,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_508001_1308,
     True.intro⟩

public theorem win_20000a_2000008001 : Winning 30 0x20000a 0x2000008001 :=
  nodePacked 25 2 false
    [(0xcda6ed97f9976914, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x2580048000002c0, .force 17 29 (.force 41 61 (.force 22 60 (.force 19 28 (.force 18 16 (.fork 33 48 49)))))),
    (0x100000001000, .force 41 61 (.force 29 17 (.force 22 60 (.force 28 19 (.force 20 23 (.force 16 24 (.fork 31 26 30))))))),
    (0x480000, .force 41 61 (.force 9 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 43 23 (.force 42 40 (.force 59 8 (.fork 51 38 55))))))))),
    (0x1000000000000000, .force 41 61 (.force 9 57 (.force 17 29 (.force 12 6 (.force 51 38 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [5, 10, 26, 41, 48, 61] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_2002003000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_2002002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8002002001000,
     moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 33 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2080b8_2002001841)),
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_6002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_2002001400,
     True.intro⟩

end TicTacToe.Qubic
