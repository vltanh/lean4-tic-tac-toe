module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_8020000000800002 : Winning 29 0x200029 0x8020000000800002 :=
  nodePacked 48 2 false
    [(0x7fdeffde7b5e7bd4, .force 16 32 (.force 15 10 (.fork 26 31 37))),
    (0x8400, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 29 25 (.force 31 26 (.force 28 30 (.force 24 20 (.force 12 36 (.force 4 8 (.fork 6 7 9))))))))))),
    (0x180010000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56)))))),
    (0x2004000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 51 12 34)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8020400000001000 : Winning 29 0x200029 0x8020400000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26))))))),
    (0x5bde9dffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1048010000000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1240010000000001,
     True.intro⟩

public theorem win_200029_8021000000000100 : Winning 29 0x200029 0x8021000000000100 :=
  nodePacked 58 1 false
    [(0x7ad0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 10 15 26)))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))),
    (0x7bdeffffffdf0000, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_842041000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_842001040000,
     True.intro⟩

public theorem win_200029_8021000000800000 : Winning 29 0x200029 0x8021000000800000 :=
  nodePacked 58 1 false
    [(0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 20 40 (.force 57 25 (.force 51 54 (.force 17 34 (.force 45 30 (.fork 33 37 49))))))))))))),
    (0x7ad0, .force 10 15 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 26 43)))))),
    (0x7bdeffffff5f0100, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x8400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 9 13 (.force 57 25 (.force 56 59 (.force 8 24 (.fork 12 4 6)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_184408000_842040000080,
     True.intro⟩

public theorem win_200029_8040000020001000 : Winning 29 0x200029 0x8040000020001000 :=
  nodePacked 46 1 false
    [(0x220000000002, .force 37 53 (.force 15 10 (.force 7 11 (.force 52 22 (.force 4 6 (.force 38 55 (.fork 36 20 39))))))),
    (0x4000000004, .force 37 53 (.force 15 10 (.force 7 11 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))),
    (0x59049d9dddddcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x26bb002202022200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8040400000001000 : Winning 29 0x200029 0x8040400000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25))))))),
    (0x5fbf9dffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8080000000800080 : Winning 29 0x200029 0x8080000000800080 :=
  nodePacked 39 1 false
    [(0x6b56, .force 37 53 (.force 38 36 (.force 15 10 (.force 51 27 (.force 17 34 (.fork 25 12 29)))))),
    (0x9400, .force 37 53 (.force 1 2 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))),
    (0x7777ff7fff5f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_20002000222,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_200020000000222,
     True.intro⟩

public theorem win_200029_8080000020001000 : Winning 29 0x200029 0x8080000020001000 :=
  nodePacked 46 1 false
    [(0x220000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 34 38 (.fork 33 18 35))))))),
    (0x51049d9dddddcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x2673006202022200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 60 41 (.fork 20 23 40)))))))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_842000200020,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_20842000000020,
     True.intro⟩

public theorem win_200029_8080008000800000 : Winning 29 0x200029 0x8080008000800000 :=
  nodePacked 7 1 false
    [(0x7777ff7fff5f7356, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 6 4 (.fork 9 12 13)))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_8088008000800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000a9_8880008000800000,
     True.intro⟩

public theorem win_200029_8080400000001000 : Winning 29 0x200029 0x8080400000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25))))))),
    (0x57779dffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_d000010000000001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_7000010000000001,
     True.intro⟩

public theorem win_200029_8088000000000010 : Winning 29 0x200029 0x8088000000000010 :=
  nodePacked 59 1 false
    [(0x2002206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x5300dddfddddddc0, .force 37 53 (.force 1 2 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0x477202020020000, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 25 42 (.fork 41 57 61)))))),
    (0x2000020000000000, .force 1 2 (.force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8088000000001000 : Winning 29 0x200029 0x8088000000001000 :=
  nodePacked 59 1 false
    [(0x2000000000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 7 11 (.force 41 45 (.fork 22 52 60))))))),
    (0x55559d9dddddcdd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x222202200022200, .force 15 10 (.force 11 7 (.force 43 27 (.force 1 2 (.force 41 61 (.force 40 42 (.fork 60 20 22))))))),
    (0x20000000000, .force 1 2 (.force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25)))))))]
    [25, 29, 38, 46] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_8001040000010001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_8401000000010001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_8001000000210001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_8021000000010001,
     True.intro⟩

public theorem win_200029_8088000000800000 : Winning 29 0x200029 0x8088000000800000 :=
  nodePacked 59 1 false
    [(0x2206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xdc50, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0x7777ff7fff5f0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_10000000d0001,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_10c008008_1000000070001,
     True.intro⟩

public theorem win_200029_8100000001000100 : Winning 29 0x200029 0x8100000001000100 :=
  nodePacked 40 1 false
    [(0x6, .force 60 20 (.force 41 22 (.force 37 53 (.force 45 33 (.fork 15 10 30))))),
    (0x4efffcfffe8ffed0, .force 1 2 (.force 41 61 (.fork 60 20 22))),
    (0x3000020000500000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8100010000000100 : Winning 29 0x200029 0x8100010000000100 :=
  nodePacked 24 1 false
    [(0x400020003056, .force 37 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 20 28 (.force 22 23 (.fork 7 11 52))))))),
    (0x8e80, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 12 36 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))),
    (0x7effbeffdedf4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000000000100 : Winning 29 0x200029 0x8420000000000100 :=
  nodePacked 48 1 false
    [(0x7bdeffde7bde7ad6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000000000200 : Winning 29 0x200029 0x8420000000000200 :=
  nodePacked 48 1 false
    [(0x7bdeffde7bde79d6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2084008400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 15 10 (.force 1 2 (.force 11 7 (.force 26 37 (.fork 41 56 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000000001000 : Winning 29 0x200029 0x8420000000001000 :=
  nodePacked 48 1 false
    [(0x7bdebfde5bde6bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 13 9 (.force 61 41 (.fork 29 25 45)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8021400020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8401400020000000,
     True.intro⟩

public theorem win_200029_8420000000040000 : Winning 29 0x200029 0x8420000000040000 :=
  nodePacked 48 1 false
    [(0x7bdeffde7bda7bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x8400, .force 1 2 (.force 16 32 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))),
    (0x2184010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000000800000 : Winning 29 0x200029 0x8420000000800000 :=
  nodePacked 48 1 false
    [(0x7bdeffde7b5e7bd6, .force 16 32 (.force 15 10 (.fork 26 31 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8424000000000000 : Winning 29 0x200029 0x8424000000000000 :=
  nodePacked 48 1 false
    [(0x3b9affde7bde7bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2084008400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8000400060004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_c000400020004000,
     True.intro⟩

public theorem win_200029_8808000000000010 : Winning 29 0x200029 0x8808000000000010 :=
  nodePacked 55 1 false
    [(0x7747f74ff70f7046, .force 15 10 (.force 7 11 (.force 23 39 (.force 22 20 (.fork 37 52 53))))),
    (0x10089008d08d80, .force 1 2 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x200, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x20002000000000, .force 1 2 (.force 15 10 (.force 41 61 (.force 7 11 (.force 23 39 (.fork 22 20 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8880000000001000 : Winning 29 0x200029 0x8880000000001000 :=
  nodePacked 51 1 false
    [(0x6000600060006, .force 37 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 22 52 (.force 54 38 (.fork 60 41 57))))))),
    (0x7770bff1dfd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x1000800090000, .force 53 37 (.force 1 2 (.force 61 41 (.force 17 34 (.fork 49 33 57)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8021800080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8401800080000000,
     True.intro⟩

public theorem win_200029_8880000000800000 : Winning 29 0x200029 0x8880000000800000 :=
  nodePacked 51 1 false
    [(0x7777bb3bdd5dec06, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 7 9))))),
    (0x444022001350, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000800080880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000800088800000,
     True.intro⟩

public theorem win_200029_b000000000800000 : Winning 29 0x200029 0xb000000000800000 :=
  nodePacked 62 1 false
    [(0x3312, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 2 (.fork 7 11 52))))))),
    (0x4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0xcc0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0xfffffffff5f4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13))))),
    (0x8000, .force 37 53 (.force 2 1 (.force 22 42 (.force 7 52 (.force 6 4 (.force 14 10 (.force 30 46 (.force 26 18 (.fork 38 50 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000000800000 : Winning 29 0x200029 0xe000000000800000 :=
  nodePacked 60 1 false
    [(0x9ccfddfff1f7356, .force 15 10 (.force 37 53 (.force 22 41 (.fork 7 11 52)))),
    (0x8480, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 22 45)))))),
    (0x633022000400800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8000008108000 : Winning 29 0x20002a 0x8000008108000 :=
  nodePacked 39 0 false
    [(0xdfd0dd5fd5cd5dd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x5200022022200, .force 41 61 (.force 37 53 (.force 38 36 (.force 4 55 (.force 7 6 (.fork 22 52 60)))))),
    (0x2022022000000000, .force 9 13 (.force 12 6 (.force 0 2 (.force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8000008408000 : Winning 29 0x20002a 0x8000008408000 :=
  nodePacked 39 0 false
    [(0xdfd0dd5fd59d5dd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2007220022022200, .force 0 2 (.force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.fork 63 42 43)))))),
    (0x20002000000000, .force 41 61 (.force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.force 42 63 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8008000108000 : Winning 29 0x20002a 0x8008000108000 :=
  nodePacked 27 0 false
    [(0xdfd5dd1df5cd4dd5, .force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x3200, .force 0 2 (.force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58))))))),
    (0x2022226202020000, .force 9 13 (.force 0 2 (.force 63 42 (.force 43 23 (.force 12 6 (.force 11 59 (.fork 8 4 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8008000408000 : Winning 29 0x20002a 0x8008000408000 :=
  nodePacked 27 0 false
    [(0xdfd0dd5fd59d5dd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2000200, .force 41 61 (.force 37 53 (.force 33 45 (.force 0 2 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x2000, .force 61 41 (.force 53 37 (.force 49 57 (.force 33 17 (.force 0 2 (.force 48 18 (.fork 63 42 58))))))),
    (0x27202020020000, .force 41 61 (.force 0 2 (.force 42 63 (.force 43 40 (.force 59 11 (.force 25 8 (.fork 9 13 57))))))),
    (0x2000020000000000, .force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20002a_8080008008000 : Winning 29 0x20002a 0x8080008008000 :=
  nodePacked 39 0 false
    [(0x404d55fb70f7755, .force 41 61 (.force 37 53 (.force 22 60 (.force 7 52 (.fork 23 20 55))))),
    (0xf353220040d00080, .force 9 13 (.force 0 2 (.force 12 6 (.force 4 8 (.force 37 53 (.fork 38 36 55)))))),
    (0xa0002000000000, .force 41 61 (.force 0 2 (.force 63 42 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_12510000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_13410000,
     True.intro⟩

public theorem win_20002a_8088000008000 : Winning 29 0x20002a 0x8088000008000 :=
  nodePacked 27 0 false
    [(0xdfd55515f5dd4dd5, .force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x4002001200, .force 41 61 (.force 37 53 (.force 33 45 (.force 0 2 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x2000, .force 41 61 (.force 0 2 (.force 63 42 (.force 22 60 (.force 23 20 (.force 19 31 (.force 25 28 (.force 29 17 (.force 24 26 (.force 12 46 (.fork 9 6 57))))))))))),
    (0x2002222200020000, .force 0 2 (.force 42 63 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 26 58 (.fork 25 24 59)))))))),
    (0x20000000000000, .force 41 61 (.force 0 2 (.force 63 42 (.force 22 60 (.force 23 20 (.force 19 31 (.force 25 28 (.force 29 17 (.force 24 26 (.force 12 46 (.fork 9 6 13)))))))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_12510000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_13410000,
     True.intro⟩

public theorem win_20002a_8800008008000 : Winning 29 0x20002a 0x8800008008000 :=
  nodePacked 39 0 false
    [(0x70000f0000500005, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 9 12 13))))),
    (0xff7707f778f7fd0, .force 41 61 (.force 0 2 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_52440000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_16440000,
     True.intro⟩

public theorem win_20002a_8800080008000 : Winning 29 0x20002a 0x8800080008000 :=
  nodePacked 63 0 false
    [(0x40000000005, .force 23 43 (.force 41 61 (.fork 22 20 60))),
    (0x7ff77b7f77df7fd0, .fork 0 2 42)]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20a1008_8511,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20a1008_8131,
     True.intro⟩

public theorem win_20002a_8808000008000 : Winning 29 0x20002a 0x8808000008000 :=
  nodePacked 27 0 false
    [(0x5000050000500005, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0xff77077778f7fd0, .force 41 61 (.force 0 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x2000020000000000, .force 9 13 (.force 12 6 (.force 0 2 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [31, 35, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_1b400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_13500000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_13410000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_17400000,
     True.intro⟩

public theorem win_20002a_8008000008008000 : Winning 29 0x20002a 0x8008000008008000 :=
  nodePacked 39 0 false
    [(0x53505d5f55dd5dd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 41 61 (.force 37 53 (.force 45 33 (.force 38 36 (.force 55 4 (.force 7 23 (.fork 22 52 60))))))),
    (0x2006220022020000, .force 37 53 (.force 9 13 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 36 55)))))),
    (0x421002000000000, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59)))))))))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_56400000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_16440000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_1e400000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2880a0_17400000,
     True.intro⟩

public theorem win_20002a_8008000080008000 : Winning 29 0x20002a 0x8008000080008000 :=
  nodePacked 47 0 false
    [(0x53505d5f55dd5dd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x6200022002200, .force 2 0 (.force 37 53 (.force 42 32 (.force 22 62 (.fork 41 60 61))))),
    (0x421002000020000, .force 0 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59))))))))),
    (0x2000020000000000, .force 0 2 (.force 37 53 (.force 32 42 (.force 13 9 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2480a0_56400000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2480a0_46480000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2480a0_4e400000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2480a0_47400000,
     True.intro⟩

public theorem win_20002a_8008008000008000 : Winning 29 0x20002a 0x8008008000008000 :=
  nodePacked 27 0 false
    [(0x53505d5f55dd5dd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2002200, .force 41 61 (.force 37 53 (.force 2 0 (.force 22 60 (.force 62 42 (.force 7 52 (.force 6 4 (.force 14 10 (.force 30 46 (.force 26 18 (.fork 38 50 54))))))))))),
    (0x427002000020000, .force 41 61 (.force 9 13 (.force 0 2 (.force 12 6 (.force 60 22 (.force 44 28 (.force 4 8 (.fork 38 35 55)))))))),
    (0x2000000020000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 0 2 (.force 48 18 (.force 16 32 (.force 31 26 (.force 23 19 (.force 22 20 (.fork 41 45 60))))))))))),
    (0x220000000000, .force 13 9 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.force 19 23 (.force 28 22 (.fork 29 17 30))))))))]
    [31, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_1e400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_17400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_56400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_28a020_16440000,
     True.intro⟩

public theorem win_20002a_8008020000008000 : Winning 29 0x20002a 0x8008020000008000 :=
  nodePacked 23 0 false
    [(0x73067d1f770f7f05, .force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x400040000000d0, .force 22 20 (.force 0 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))),
    (0x431002000000000, .force 22 20 (.force 2 0 (.force 9 13 (.force 6 12 (.force 14 10 (.force 4 7 (.fork 38 54 55)))))))]
    [20, 22, 27, 31, 39, 47, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000044004000002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000044004000008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1004044004000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000044404000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000044004004000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000444004000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1000044004000400,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500015_1400044004000000,
     True.intro⟩

public theorem win_20002a_8008800000008000 : Winning 29 0x20002a 0x8008800000008000 :=
  nodePacked 31 0 false
    [(0x53505d5f55dd5dd5, .force 37 53 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x402000022022200, .force 16 26 (.force 0 2 (.force 48 32 (.force 37 53 (.force 33 18 (.fork 41 45 61)))))),
    (0x25002000000000, .force 26 16 (.force 0 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))),
    (0x2000220000000000, .force 16 26 (.force 0 2 (.force 13 9 (.force 48 32 (.force 37 53 (.force 33 18 (.fork 49 17 25)))))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_510401_400044004004000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_510401_404044004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_510401_400044404000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_510401_400444004000000,
     True.intro⟩

public theorem win_20002a_8088000000008000 : Winning 29 0x20002a 0x8088000000008000 :=
  nodePacked 59 0 false
    [(0x53005d5f55dd5dd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x55202020022200, .force 41 61 (.force 0 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 25 (.force 56 24 (.force 58 57 (.fork 26 10 11))))))))),
    (0x422000002000000, .force 41 61 (.force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.force 60 22 (.force 40 20 (.force 56 24 (.fork 11 10 26))))))))),
    (0x20000000000, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.force 25 42 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 11 10 43))))))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 0 2 (.force 48 18 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 32 16 47)))))))))))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_24a020_46480000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_24a020_4e400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_24a020_56400000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_24a020_47400000,
     True.intro⟩

public theorem win_20002a_8808000000008000 : Winning 29 0x20002a 0x8808000000008000 :=
  nodePacked 55 0 false
    [(0x77777f3f75df4d05, .force 4 38 (.force 6 7 (.fork 9 12 13))),
    (0x40000010d0, .force 37 53 (.force 61 41 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2002200, .force 53 37 (.force 38 4 (.force 54 52 (.force 22 6 (.fork 41 60 61)))))]
    [27, 31, 39, 47] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500411_404044004000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500411_400044404000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500411_400044004004000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_500411_400444004000000,
     True.intro⟩

public theorem win_200038_40000000181 : Winning 29 0x200038 0x40000000181 :=
  nodePacked 25 1 false
    [(0x22002000022202, .force 38 55 (.force 51 12 (.force 19 35 (.force 22 28 (.force 54 6 (.fork 60 41 57)))))),
    (0xddddd0dfddddd044, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x22002b0020000c00, .force 38 55 (.force 12 51 (.force 9 6 (.force 13 1 (.fork 37 49 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_40000002081 : Winning 29 0x200038 0x40000002081 :=
  nodePacked 22 1 false
    [(0xff0ffb0fff0fdf46, .force 37 53 (.force 20 23 (.force 36 52 (.fork 38 39 55)))),
    (0x900000, .force 37 53 (.force 60 41 (.force 38 55 (.force 39 36 (.force 54 6 (.force 51 57 (.force 19 35 (.fork 25 12 28)))))))),
    (0x3000b000000000, .force 23 20 (.force 38 55 (.force 54 6 (.force 60 41 (.force 51 57 (.force 19 35 (.fork 25 12 28))))))),
    (0xc0004000000000, .force 53 37 (.force 41 60 (.force 61 1 (.force 57 49 (.force 25 9 (.force 19 28 (.force 17 29 (.force 18 16 (.force 48 33 (.force 63 58 (.fork 23 20 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_40002000101 : Winning 29 0x200038 0x40002000101 :=
  nodePacked 59 1 false
    [(0x7737b30bfd1fee06, .force 55 38 (.force 7 6 (.force 23 39 (.fork 63 43 51)))),
    (0x40403400401000, .force 7 6 (.force 11 15 (.force 43 27 (.force 23 63 (.fork 55 38 39))))),
    (0x808808c000800000, .force 7 6 (.force 37 53 (.force 15 11 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_18c000008_842000808000,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_18c000008_842000088000,
     True.intro⟩

public theorem win_200038_2040000000081 : Winning 29 0x200038 0x2040000000081 :=
  nodePacked 22 1 false
    [(0xdd0dfb0fff0fff46, .force 37 53 (.force 20 23 (.force 36 52 (.fork 38 39 55)))),
    (0x2200003000100000, .force 60 41 (.force 38 55 (.force 6 54 (.force 12 9 (.force 25 51 (.fork 28 19 44)))))),
    (0x90008000800000, .force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 53 37 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))))),
    (0x60004000000000, .force 20 23 (.force 52 36 (.force 60 41 (.force 48 56 (.force 18 33 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_200040000000081 : Winning 29 0x200038 0x200040000000081 :=
  nodePacked 41 1 false
    [(0x2802200202022302, .force 53 37 (.force 22 60 (.force 20 23 (.force 52 36 (.fork 55 38 54))))),
    (0xd5ddd9ddfddddc44, .force 1 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45))))),
    (0x20002000000000, .force 61 1 (.force 38 55 (.force 35 44 (.force 51 19 (.force 12 25 (.force 6 9 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_800040000000081 : Winning 29 0x200038 0x800040000000081 :=
  nodePacked 25 1 false
    [(0x2022292020022202, .force 38 55 (.force 51 12 (.force 19 35 (.force 22 28 (.force 54 6 (.fork 60 41 57)))))),
    (0xd5ddd0dfdddddd44, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x200020000000000, .force 17 29 (.force 37 53 (.force 49 13 (.force 33 1 (.force 48 18 (.force 51 50 (.fork 38 12 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_800040000000101 : Winning 29 0x200038 0x800040000000101 :=
  nodePacked 25 1 false
    [(0xf737fb37ed17ee06, .force 6 7 (.force 38 55 (.force 51 12 (.force 19 35 (.fork 22 28 54))))),
    (0xc800c810c810c0, .force 37 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200038_800040002000001 : Winning 29 0x200038 0x800040002000001 :=
  nodePacked 8 1 false
    [(0x7707fb0ffd8ffe06, .force 7 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x40, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 15 11 (.force 48 26 (.force 24 12 (.fork 56 40 60))))))))),
    (0x30001000100000, .force 6 7 (.force 9 12 (.force 1 13 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x400000, .force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 7 6 (.force 15 11 (.force 48 26 (.force 24 12 (.fork 56 40 60))))))))),
    (0x2000000000, .force 6 7 (.force 9 12 (.force 10 11 (.force 38 55 (.force 22 54 (.force 41 60 (.fork 1 13 61))))))),
    (0x80c800c000000000, .force 7 6 (.force 11 15 (.force 9 10 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200138_800040002000081,
     True.intro⟩

public theorem win_200038_1008000000008040 : Winning 29 0x200038 0x1008000000008040 :=
  nodePacked 23 0 false
    [(0xed06df0fb30f7f87, .force 20 22 (.force 52 36 (.force 53 37 (.fork 55 38 54)))),
    (0xb1003004100000, .force 63 43 (.force 0 42 (.force 1 2 (.force 12 8 (.force 29 46 (.force 13 9 (.fork 61 41 45))))))),
    (0x400000, .force 37 53 (.force 63 43 (.force 0 42 (.force 12 8 (.force 29 46 (.force 25 17 (.force 13 49 (.fork 1 2 9)))))))),
    (0x4000000000, .force 53 37 (.force 63 43 (.force 0 42 (.force 48 58 (.force 12 8 (.force 36 24 (.fork 20 22 52)))))))]
    [27, 30, 39, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_2042002000010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_42102000010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_42002002010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_842002000010,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_42002000110,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2000ca_800042002000010,
     True.intro⟩

public theorem win_200038_1008000000008080 : Winning 29 0x200038 0x1008000000008080 :=
  nodePacked 63 0 false
    [(0x800040002003347, .force 37 53 (.force 23 43 (.force 20 22 (.force 38 55 (.fork 36 39 52))))),
    (0x65b7db7fb5df4c00, .force 0 42 (.force 12 8 (.force 9 6 (.fork 1 2 13))))]
    [27, 30, 39, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_4084220000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_80004004220000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_4004230000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_4004220010,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_4004004220000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_20240000a_4004224000,
     True.intro⟩

public theorem win_200038_1008000008008000 : Winning 29 0x200038 0x1008000008008000 :=
  nodePacked 39 0 false
    [(0xed37df3fb75f7f07, .force 7 6 (.fork 55 23 38)),
    (0x8000c0, .force 37 53 (.fork 38 36 55)),
    (0x80004000000000, .force 6 7 (.force 53 37 (.force 12 9 (.force 0 8 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52)))))))))]
    [30, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020c8_2042102000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020c8_2842002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020c8_2042002000100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2020c8_802042002000000,
     True.intro⟩

public theorem win_200038_1008000040008000 : Winning 29 0x200038 0x1008000040008000 :=
  nodePacked 45 0 false
    [(0xc1, .force 37 53 (.force 38 55 (.force 41 33 (.force 44 35 (.force 47 46 (.force 32 42 (.fork 36 39 40))))))),
    (0xed07de0fb38b7f06, .force 37 53 (.force 7 6 (.force 52 22 (.force 36 20 (.fork 38 39 55))))),
    (0xb0017004540000, .force 6 7 (.force 12 9 (.force 0 8 (.force 1 2 (.force 61 41 (.force 29 13 (.fork 63 42 46)))))))]
    [27, 39, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10400004c_800842002000000,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10400004c_842002000100,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10400004c_842002002000,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10400004c_2842002000000,
     True.intro⟩

public theorem win_200038_1008008000008000 : Winning 29 0x200038 0x1008008000008000 :=
  nodePacked 27 0 false
    [(0x80008f0800000401, .force 6 7 (.force 9 12 (.force 13 1 (.force 37 53 (.force 25 49 (.force 26 24 (.force 31 16 (.force 19 23 (.force 55 38 (.force 28 22 (.fork 29 17 30))))))))))),
    (0x65375037b50f6006, .force 6 7 (.force 12 9 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55))))))),
    (0x800000000001900, .force 7 6 (.force 37 53 (.force 22 52 (.force 23 20 (.force 19 31 (.force 63 43 (.force 0 42 (.force 1 2 (.force 13 9 (.fork 25 28 49)))))))))),
    (0x200, .force 7 6 (.force 37 53 (.force 22 52 (.force 55 38 (.force 23 20 (.force 19 31 (.force 63 43 (.force 0 42 (.force 12 8 (.force 25 28 (.fork 29 17 46))))))))))),
    (0x4000500000, .force 6 7 (.force 12 9 (.force 0 8 (.force 63 42 (.force 23 43 (.force 31 19 (.force 16 26 (.force 48 32 (.fork 53 37 58))))))))),
    (0x800000, .force 6 7 (.force 55 38 (.force 12 9 (.force 0 8 (.force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 31 16 (.force 24 25 (.force 53 37 (.force 36 48 (.fork 52 20 54))))))))))))),
    (0x2000000, .force 6 7 (.force 12 9 (.force 0 8 (.force 2 1 (.force 10 14 (.force 55 38 (.force 42 63 (.force 26 58 (.force 31 16 (.force 23 19 (.fork 22 20 62)))))))))))]
    [6, 7, 30, 45, 54, 55, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2042002010000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2042002020000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2042002000100,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_802042002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2042102000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2042202000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c2008_2842002000000,
     True.intro⟩

public theorem win_200038_1008200000008000 : Winning 29 0x200038 0x1008200000008000 :=
  nodePacked 30 0 false
    [(0x6507df0fb78f7f07, .force 7 6 (.force 38 55 (.force 37 53 (.force 52 22 (.fork 36 20 39))))),
    (0xb0007000500000, .force 6 7 (.force 12 9 (.force 0 8 (.force 2 1 (.force 63 42 (.force 46 29 (.fork 14 10 62))))))),
    (0x8800000000000000, .force 37 53 (.force 7 6 (.force 52 22 (.force 36 20 (.fork 38 39 55)))))]
    [6, 7, 27, 39, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_800042002010000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_800042002020000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_800042002002000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_802042002000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_800042102000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2c0108_800842002000000,
     True.intro⟩

public theorem win_200038_1048000000008000 : Winning 29 0x200038 0x1048000000008000 :=
  nodePacked 57 0 false
    [(0x6507df0fb78f7f07, .force 7 6 (.force 37 53 (.force 52 22 (.force 38 55 (.fork 36 20 39))))),
    (0x900040000000c0, .force 53 37 (.force 61 49 (.force 1 41 (.force 13 9 (.force 0 2 (.force 12 8 (.force 63 42 (.fork 29 45 46)))))))),
    (0x2000500000, .force 6 7 (.force 9 12 (.force 41 25 (.force 38 55 (.fork 1 13 61))))),
    (0x8800001000000000, .force 7 6 (.force 37 53 (.force 22 52 (.force 55 38 (.fork 23 20 39)))))]
    [27, 30, 39, 45, 53] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104880008_842002000100,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104880008_842002002000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104880008_800842002000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104880008_2842002000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104880008_842802000000,
     True.intro⟩

public theorem win_200038_1208000000008000 : Winning 29 0x200038 0x1208000000008000 :=
  nodePacked 54 0 false
    [(0xed37df3fb79f7f07, .force 6 7 (.fork 38 22 55)),
    (0x4000c0, .force 53 37 (.fork 55 38 52)),
    (0x80004000000000, .force 6 7 (.force 53 37 (.force 12 9 (.force 0 8 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52)))))))))]
    [27, 30, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2001c8_802042002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2001c8_800042102000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2001c8_800042002002000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2001c8_800842002000000,
     True.intro⟩

public theorem win_200038_2000040000000081 : Winning 29 0x200038 0x2000040000000081 :=
  nodePacked 22 1 false
    [(0xdf0f7b0eff0fff46, .force 20 23 (.force 52 36 (.force 53 37 (.fork 55 38 54)))),
    (0x100000, .force 38 55 (.force 6 54 (.force 12 9 (.force 51 25 (.force 35 19 (.fork 41 44 60)))))),
    (0x800000, .force 41 60 (.force 37 53 (.force 38 55 (.force 39 36 (.force 35 44 (.force 51 19 (.force 12 25 (.fork 6 9 54)))))))),
    (0x30803100000000, .force 38 55 (.force 41 60 (.force 35 44 (.force 51 19 (.force 12 25 (.fork 6 9 54)))))),
    (0x40004000000000, .force 60 41 (.force 20 23 (.force 52 36 (.force 48 56 (.force 18 33 (.force 26 30 (.fork 37 15 53))))))),
    (0x8000000000, .force 60 41 (.force 23 20 (.force 38 55 (.force 6 54 (.force 12 9 (.force 28 44 (.fork 25 19 51))))))),
    (0x80000000000000, .force 23 20 (.force 53 37 (.force 63 43 (.force 48 58 (.force 18 33 (.force 26 30 (.force 31 16 (.force 19 27 (.force 51 35 (.force 50 49 (.force 38 14 (.fork 25 12 28))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200043_b8 : Winning 29 0x200043 0xb8 :=
  nodePacked 51 2 false
    [(0x4db79dbbdd9d4504, .force 41 61 (.force 17 34 (.force 25 29 (.force 38 12 (.force 57 9 (.fork 54 22 60)))))),
    (0x3240624000401200, .force 42 63 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 37 47 (.fork 25 13 29))))))),
    (0x422022000, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x8000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 12 38 (.force 24 36 (.fork 26 15 27))))))))]
    [11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248003_8000b0008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248003_80000000b0008,
     True.intro⟩

public theorem win_200049_22000102 : Winning 29 0x200049 0x22000102 :=
  nodePacked 4 2 false
    [(0x770ff3bfdd0ffea4, .force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))),
    (0x8d0004000d00000, .force 42 63 (.force 5 7 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))),
    (0x8020080000000000, .force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_40022000102,
     True.intro⟩

public theorem win_200049_2000500080 : Winning 29 0x200049 0x2000500080 :=
  nodePacked 52 1 false
    [(0x7767fb9bdd8dec26, .force 42 63 (.force 12 9 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x80004002001310, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0x8800000420020000, .force 1 2 (.force 41 61 (.force 12 9 (.force 4 8 (.force 38 55 (.force 35 44 (.fork 51 19 25))))))),
    (0x8000000000000, .force 2 1 (.force 9 12 (.force 10 14 (.force 11 8 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 56 41 60)))))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_700418_1000000000808025),
     True.intro⟩

public theorem win_200049_2000c00080 : Winning 29 0x200049 0x2000c00080 :=
  nodePacked 52 1 false
    [(0x7767fb1bdd1dec26, .force 42 63 (.force 12 9 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x1310, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))))),
    (0x808004422020000, .force 1 2 (.force 12 9 (.force 4 8 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 20 36 60))))))),
    (0x8000040000000000, .force 2 1 (.force 12 9 (.force 4 8 (.force 36 20 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600281_504c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600281_144c,
     True.intro⟩

public theorem win_200049_2002002020 : Winning 29 0x200049 0x2002002020 :=
  nodePacked 49 1 false
    [(0x7000200020000004, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xffdd1dfdd0fdf90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x80000c0000900000, .force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.fork 22 54 60))))))),
    (0x20000400000, .force 1 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 50 51 (.force 26 31 (.force 38 14 (.force 4 55 (.fork 12 8 9)))))))))]
    [1] (by decide +kernel)
    ⟨moveForcesPacked 9 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200242009_3002002020002),
     True.intro⟩

end TicTacToe.Qubic
