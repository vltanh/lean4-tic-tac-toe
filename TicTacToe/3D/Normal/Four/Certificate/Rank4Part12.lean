module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1049_428200 : Winning 29 0x1049 0x428200 :=
  nodePacked 42 1 false
    [(0x7777bbbbdd0d6ca6, .force 8 4 (.force 25 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x888000000000110, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 46 34 (.force 47 45 (.fork 32 36 37)))))))))),
    (0x22900000, .force 4 8 (.force 2 1 (.force 21 63 (.force 38 55 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x8000404400200000, .force 8 4 (.force 2 1 (.force 10 14 (.force 26 58 (.force 25 59 (.force 24 27 (.force 48 36 (.force 33 18 (.force 16 32 (.force 20 28 (.fork 40 56 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_448200 : Winning 29 0x1049 0x448200 :=
  nodePacked 42 1 false
    [(0x77f77bbb19996ca6, .force 8 4 (.force 25 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))),
    (0x800000020000110, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x8004002020000, .force 8 4 (.force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x8000800480200000, .force 8 4 (.force 2 1 (.force 10 14 (.force 26 58 (.force 25 59 (.force 24 27 (.force 48 36 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))))))]
    [26, 30] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_7000008200,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_d000008200,
     True.intro⟩

public theorem win_1049_488200 : Winning 29 0x1049 0x488200 :=
  nodePacked 25 1 false
    [(0x7777fbbbdd956ca6, .force 51 38 (.force 8 4 (.force 17 34 (.force 42 59 (.fork 21 29 63))))),
    (0x8880000000000110, .force 1 2 (.force 51 38 (.force 17 34 (.force 21 29 (.force 61 41 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x20220000, .force 8 4 (.force 2 1 (.force 14 10 (.force 42 59 (.force 38 51 (.force 34 46 (.fork 50 18 26))))))),
    (0x40400000000, .force 4 8 (.force 5 7 (.force 38 51 (.force 21 55 (.force 17 29 (.force 37 53 (.force 49 13 (.fork 1 2 33)))))))),
    (0x4000000000, .force 8 4 (.force 2 1 (.force 10 14 (.force 42 59 (.force 26 58 (.force 24 27 (.force 21 63 (.force 48 36 (.fork 16 31 32))))))))),
    (0x8000000000000, .force 8 4 (.force 2 1 (.force 10 14 (.force 42 59 (.force 58 26 (.force 63 21 (.force 29 46 (.force 48 53 (.force 24 36 (.force 40 56 (.fork 43 23 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_500220 : Winning 29 0x1049 0x500220 :=
  nodePacked 21 1 false
    [(0x77e7fbabdd8dcc84, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 1 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.force 13 45 (.force 15 14 (.force 25 17 (.force 37 49 (.force 26 48 (.fork 31 16 47))))))))))),
    (0x8810001420022000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x2000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19)))))))),
    (0x8004000000000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 56 24 (.force 26 11 (.force 58 10 (.fork 59 25 57)))))))))]
    [1, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201049_500222,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20104d_40000500222),
     True.intro⟩

public theorem win_1049_508200 : Winning 29 0x1049 0x508200 :=
  nodePacked 21 1 false
    [(0x77e77bab5d8d6ca6, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10, .force 2 1 (.force 10 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x100, .force 1 2 (.force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.force 25 17 (.force 38 51 (.force 4 55 (.force 5 7 (.force 37 53 (.fork 13 45 49))))))))))),
    (0x88108014a0020000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x8004002000000, .force 1 2 (.force 4 8 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))))),
    (0x40000000000, .force 4 8 (.force 5 7 (.force 37 53 (.force 38 55 (.force 25 51 (.force 13 49 (.force 29 17 (.force 61 45 (.fork 1 2 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_c08200 : Winning 29 0x1049 0xc08200 :=
  nodePacked 21 1 false
    [(0x77f77bbb5d1d6ca6, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x88008004a0020000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x8004002000000, .force 1 2 (.force 4 8 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))))),
    (0x40000000000, .force 4 8 (.force 5 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 17 29 (.force 49 13 (.fork 1 2 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_200c200 : Winning 29 0x1049 0x200c200 :=
  nodePacked 41 1 false
    [(0xe0000c0000200006, .force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xffff0ffed872db0, .force 60 22 (.force 1 2 (.force 40 20 (.force 21 61 (.fork 42 43 63))))),
    (0x1000010010580000, .force 1 2 (.force 4 8 (.force 7 5 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_4408200 : Winning 29 0x1049 0x4408200 :=
  nodePacked 48 1 false
    [(0xeeeefceeaaaa64a6, .force 8 4 (.force 24 36 (.force 40 56 (.force 16 32 (.fork 20 28 60))))),
    (0x1110031041100910, .force 18 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 32 (.fork 17 19 51))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51)))))))))]
    [16, 18] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2002602080_12004020009000),
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2002600080_1000400000b000,
     True.intro⟩

public theorem win_1049_a008200 : Winning 29 0x1049 0xa008200 :=
  nodePacked 24 1 false
    [(0xece6fc6ee4ee6ca6, .force 48 36 (.force 8 4 (.force 16 32 (.force 40 56 (.fork 20 28 60))))),
    (0x1110010010100110, .force 1 2 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))),
    (0x1000100010000, .force 8 4 (.force 1 2 (.force 40 56 (.force 60 20 (.force 41 22 (.force 21 61 (.fork 42 43 63))))))),
    (0x1000000000, .force 8 4 (.force 2 1 (.force 40 56 (.force 20 60 (.force 16 28 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))))))]
    [39, 41, 51, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28409_400020201020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28409_2020201020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28409_8000000020201020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28409_20000020201020,
     True.intro⟩

public theorem win_1049_10408200 : Winning 29 0x1049 0x10408200 :=
  nodePacked 25 1 false
    [(0x7777fbbbcd9d6ca6, .force 51 38 (.force 8 4 (.force 17 34 (.force 42 59 (.fork 21 29 63))))),
    (0x8880040020200110, .force 2 1 (.force 51 38 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))),
    (0x4400020000, .force 2 1 (.force 8 4 (.force 10 14 (.force 42 59 (.force 26 58 (.force 24 27 (.force 48 36 (.force 16 32 (.fork 21 31 63))))))))),
    (0x8000000000000, .force 8 4 (.force 2 1 (.force 10 14 (.force 42 59 (.force 58 26 (.force 63 21 (.force 29 46 (.force 48 53 (.force 24 36 (.force 40 56 (.fork 43 23 41)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_80408200 : Winning 29 0x1049 0x80408200 :=
  nodePacked 63 1 false
    [(0x3f77bbbb5d9d60a2, .force 29 46 (.force 21 42 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x4000400422020004, .force 23 43 (.force 4 8 (.force 7 5 (.force 55 39 (.fork 21 38 42))))),
    (0x80000000000c10, .force 23 43 (.force 29 46 (.force 21 42 (.force 17 25 (.force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x100, .force 23 43 (.force 2 1 (.force 42 21 (.force 46 29 (.force 34 38 (.force 18 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))))),
    (0x4000200000, .force 23 43 (.force 29 46 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))))))))),
    (0x40000000000, .force 23 43 (.force 29 46 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x8000000000000, .force 23 43 (.force 21 42 (.force 4 8 (.force 7 5 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_200408200 : Winning 29 0x1049 0x200408200 :=
  nodePacked 42 1 false
    [(0x77f77bb95d9d6ca6, .force 8 4 (.force 25 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x808000400020000, .force 21 63 (.force 1 2 (.force 4 8 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 38 35 55)))))))),
    (0x8000a0200000, .force 8 4 (.force 2 1 (.force 14 10 (.force 25 59 (.force 38 51 (.force 34 46 (.fork 50 18 26))))))),
    (0x2000000, .force 4 8 (.force 2 1 (.force 21 63 (.force 38 55 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x4000000000, .force 8 4 (.force 2 1 (.force 10 14 (.force 26 58 (.force 25 59 (.force 24 27 (.force 21 63 (.force 48 36 (.fork 16 31 32))))))))),
    (0x8000000000000000, .force 8 4 (.force 2 1 (.force 10 14 (.force 26 58 (.force 25 59 (.force 24 27 (.force 48 36 (.force 32 16 (.force 51 38 (.force 49 50 (.fork 37 13 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_400408200 : Winning 29 0x1049 0x400408200 :=
  nodePacked 42 1 false
    [(0x7004020000040006, .force 4 8 (.force 5 7 (.force 21 63 (.force 37 53 (.force 47 32 (.force 38 55 (.force 39 36 (.force 35 43 (.fork 51 19 25))))))))),
    (0x110, .force 2 1 (.force 10 14 (.force 58 26 (.force 63 21 (.force 48 53 (.force 46 29 (.force 16 32 (.force 24 36 (.force 43 23 (.force 20 28 (.fork 40 41 60))))))))))),
    (0x77369b37d9360a0, .force 4 8 (.force 1 2 (.force 21 63 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))),
    (0x888104002080c00, .force 8 4 (.force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 24 56 (.force 48 36 (.force 16 32 (.fork 20 28 60))))))))),
    (0x8000800880200000, .force 8 4 (.force 2 1 (.force 10 14 (.force 26 58 (.force 25 59 (.force 24 27 (.force 48 36 (.force 33 18 (.force 16 32 (.force 20 28 (.fork 40 56 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_4000408200 : Winning 29 0x1049 0x4000408200 :=
  nodePacked 48 1 false
    [(0x8aee0006eeae20a6, .force 4 8 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x7510ffb001104d10, .force 2 1 (.force 18 33 (.force 16 32 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 17 19 51))))))))),
    (0x10000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x800000000, .force 4 8 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_4002004200 : Winning 29 0x1049 0x4002004200 :=
  nodePacked 41 1 false
    [(0xe0000c0000200006, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xffbf0bff98fadb0, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x1000010000500000, .force 1 2 (.force 4 8 (.force 5 7 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_6004004020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_4002004004020,
     True.intro⟩

public theorem win_1049_1000000008280 : Winning 29 0x1049 0x1000000008280 :=
  nodePacked 22 1 false
    [(0xedb6ed9fe9b76d36, .force 60 41 (.force 28 44 (.force 38 54 (.fork 25 19 51)))),
    (0x248104012080000, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x1000020000000000, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_8000002001410,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208029_8004000001410,
     True.intro⟩

public theorem win_1049_1000000040280 : Winning 29 0x1049 0x1000000040280 :=
  nodePacked 22 1 false
    [(0xedb6edbfedb3ed36, .force 60 41 (.force 28 44 (.force 38 54 (.fork 25 19 51)))),
    (0x248104012080000, .force 1 2 (.force 41 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x1000020000000000, .force 8 4 (.force 2 1 (.force 42 62 (.force 25 59 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_1000000100204 : Winning 29 0x1049 0x1000000100204 :=
  nodePacked 38 1 false
    [(0xedb6edbfeda7edb2, .force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51)))),
    (0x1240120010480000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x8000002000000, .force 4 8 (.force 7 5 (.force 22 54 (.force 55 21 (.force 39 23 (.fork 37 36 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_1000000200204 : Winning 29 0x1049 0x1000000200204 :=
  nodePacked 22 1 false
    [(0xeea6edb7dd95edb2, .force 38 54 (.force 41 60 (.force 51 25 (.fork 35 19 44)))),
    (0x481048200a0000, .force 4 8 (.force 7 5 (.force 60 41 (.force 20 40 (.fork 52 36 37))))),
    (0x2000000, .force 54 38 (.force 4 8 (.force 60 41 (.force 57 51 (.force 20 40 (.force 52 36 (.fork 7 5 37))))))),
    (0x20000000000, .force 4 8 (.force 7 5 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 52 36 37)))))))),
    (0x110000000000000, .force 4 8 (.force 7 5 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))))),
    (0x1000000000000000, .force 4 8 (.force 7 5 (.force 38 54 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.force 26 30 (.force 14 50 (.fork 15 11 13))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_1000001004200 : Winning 29 0x1049 0x1000001004200 :=
  nodePacked 38 1 false
    [(0xedb6edbfecb7adb6, .force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51)))),
    (0x1240120010480000, .force 8 4 (.force 25 51 (.force 42 59 (.force 63 21 (.fork 46 29 34))))),
    (0x8000002000000, .force 2 1 (.force 22 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_1000004004200 : Winning 29 0x1049 0x1000004004200 :=
  nodePacked 38 1 false
    [(0xeca6ed97f9b72db6, .force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25)))),
    (0x1350120800480000, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8000002000000, .force 1 2 (.force 4 8 (.force 22 54 (.force 21 55 (.fork 41 60 61)))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_8004000001410,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_8004002000410,
     True.intro⟩

public theorem win_1049_2000000408200 : Winning 29 0x1049 0x2000000408200 :=
  nodePacked 63 1 false
    [(0x3775bbbfdd9d60a2, .force 4 8 (.force 29 46 (.force 21 42 (.force 38 55 (.fork 25 17 51))))),
    (0x4800400022020004, .force 23 43 (.force 4 8 (.force 7 5 (.force 55 39 (.fork 21 38 42))))),
    (0x80000000000c10, .force 23 43 (.force 29 46 (.force 21 42 (.force 17 25 (.force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x100, .force 23 43 (.force 2 1 (.force 42 21 (.force 46 29 (.force 34 38 (.force 18 50 (.force 17 51 (.force 48 33 (.fork 16 19 32))))))))),
    (0x4000200000, .force 23 43 (.force 29 46 (.force 4 8 (.force 7 5 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.fork 2 1 50))))))))))),
    (0x40000000000, .force 23 43 (.force 29 46 (.force 4 8 (.force 7 5 (.force 55 39 (.force 38 21 (.fork 51 25 59))))))),
    (0x8000000000000, .force 23 43 (.force 21 42 (.force 4 8 (.force 7 5 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_8000000000284 : Winning 29 0x1049 0x8000000000284 :=
  nodePacked 60 1 false
    [(0xeef6eeeeeeeeec22, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))),
    (0x101101111010000, .force 22 41 (.force 38 54 (.force 20 40 (.force 21 23 (.fork 4 8 55))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_8000000408200 : Winning 29 0x1049 0x8000000408200 :=
  nodePacked 63 1 false
    [(0x2002, .force 23 43 (.force 21 42 (.force 4 8 (.force 55 38 (.fork 7 5 39))))),
    (0x4880000000000990, .force 23 43 (.force 2 1 (.force 10 14 (.force 42 21 (.force 58 26 (.force 48 53 (.force 18 33 (.force 46 29 (.fork 34 38 50))))))))),
    (0x400, .force 2 1 (.force 42 21 (.force 46 29 (.force 34 38 (.force 18 50 (.force 48 33 (.force 32 16 (.force 47 37 (.force 36 24 (.fork 44 40 45)))))))))),
    (0x3777b33bf51f4000, .force 4 8 (.force 7 5 (.force 21 42 (.force 55 38 (.fork 23 39 43))))),
    (0x80000800000, .force 29 46 (.force 21 42 (.force 25 17 (.force 4 8 (.force 5 7 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 41))))))))),
    (0x44002000000, .force 23 43 (.force 2 1 (.force 14 10 (.force 8 4 (.force 46 29 (.force 62 30 (.force 60 61 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))))),
    (0x400400000000, .force 23 43 (.force 21 42 (.force 4 8 (.force 7 5 (.fork 55 38 39)))))]
    [2, 5, 21, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_4010240008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_4090200008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_4010208008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2006480000_4010200018,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006480000_8020010200002,
     True.intro⟩

public theorem win_1049_8004000000600 : Winning 29 0x1049 0x8004000000600 :=
  nodePacked 60 1 false
    [(0xe0000e0000600006, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0xff7f0bfff8fe0b0, .force 41 22 (.force 1 2 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000100800, .force 8 4 (.force 2 1 (.force 22 41 (.force 42 62 (.force 25 59 (.fork 28 19 44))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10020000100018,
     True.intro⟩

public theorem win_1049_8004000004200 : Winning 29 0x1049 0x8004000004200 :=
  nodePacked 60 1 false
    [(0xe0000e0000600006, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0xff3f0bffb8fadb0, .force 41 22 (.force 1 2 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000100000, .force 2 1 (.force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.fork 28 19 44))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10020000001048,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10020000000248,
     True.intro⟩

public theorem win_1049_8004000008200 : Winning 29 0x1049 0x8004000008200 :=
  nodePacked 41 1 false
    [(0xe0000c0000200006, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0xff7f03ff78f6db0, .force 60 22 (.force 1 2 (.force 40 20 (.force 21 61 (.fork 42 43 63))))),
    (0x10000500000, .force 4 8 (.force 5 7 (.force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))))),
    (0x1000000000000000, .force 1 2 (.force 4 8 (.force 5 7 (.force 21 61 (.force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 33 18 (.force 17 49 (.fork 29 25 46)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_1001004001020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_1000005001020,
     True.intro⟩

public theorem win_1049_8400000000210 : Winning 29 0x1049 0x8400000000210 :=
  nodePacked 38 1 false
    [(0x4000000000002026, .force 22 54 (.force 60 41 (.force 44 28 (.force 40 20 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))),
    (0x2db7b0bffd0fcd80, .force 22 54 (.force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))),
    (0x80000f0002b00000, .force 2 1 (.force 14 10 (.force 26 50 (.force 22 54 (.force 18 30 (.force 48 33 (.fork 15 13 37))))))),
    (0x240000000000000, .force 2 1 (.force 14 10 (.force 13 15 (.force 50 26 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.force 44 40 (.force 41 35 (.fork 60 22 28))))))))))),
    (0x1000000000000000, .force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.force 48 33 (.force 36 24 (.force 32 16 (.force 44 40 (.force 37 39 (.force 42 47 (.fork 22 54 62)))))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_8000002000100402,
     True.intro⟩

public theorem win_1049_20002000000210 : Winning 29 0x1049 0x20002000000210 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))),
    (0x4fcf70ceff0feda0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8d1100900000, .force 1 2 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))),
    (0x1010000000400000, .force 2 1 (.force 10 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x8000000000000000, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 56 11 (.fork 48 32 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_20002000004200 : Winning 29 0x1049 0x20002000004200 :=
  nodePacked 21 1 false
    [(0x7356fb9bddddaca6, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0xc89004422020110, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000000284 : Winning 29 0x1049 0x40000000000284 :=
  nodePacked 60 1 false
    [(0xefaeeeeeeeeeec22, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x11000001010110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 17 29 (.fork 51 34 38))))))),
    (0x11100100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62))))))),
    (0x100010000000, .force 22 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000008280 : Winning 29 0x1049 0x40000000008280 :=
  nodePacked 60 1 false
    [(0xeebeeeeeeeee6c26, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x101101111010110, .force 41 22 (.force 1 2 (.force 21 61 (.force 40 20 (.fork 42 43 63))))),
    (0x10000100000, .force 8 4 (.force 28 44 (.force 2 1 (.force 22 41 (.force 25 19 (.fork 42 59 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000010204 : Winning 29 0x1049 0x40000000010204 :=
  nodePacked 60 1 false
    [(0xeeaeeeeeeeeeeca2, .force 40 20 (.force 8 4 (.force 44 28 (.force 24 56 (.fork 36 32 48))))),
    (0x10000000000110, .force 22 41 (.force 20 40 (.force 21 23 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x11000100000, .force 22 41 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))),
    (0x101100111000000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000010210 : Winning 29 0x1049 0x40000000010210 :=
  nodePacked 51 1 false
    [(0x404000000042026, .force 17 34 (.force 19 35 (.force 25 38 (.force 21 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0xbbb0fff0fff0cd80, .force 2 1 (.force 35 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))),
    (0x400020000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.force 59 8 (.fork 63 21 55))))))),
    (0x4003000b00080000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000020210 : Winning 29 0x1049 0x40000000020210 :=
  nodePacked 63 1 false
    [(0x2, .force 42 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 2 62 (.force 10 14 (.force 58 26 (.force 48 53 (.force 33 18 (.force 37 45 (.fork 32 16 47))))))))))),
    (0x4, .force 23 43 (.force 29 46 (.force 21 42 (.force 22 20 (.force 41 60 (.force 61 1 (.force 13 45 (.force 15 14 (.force 11 7 (.force 26 56 (.fork 31 16 47))))))))))),
    (0xfbff1ffff0deda0, .force 1 2 (.force 23 43 (.force 21 42 (.force 41 61 (.fork 22 20 60))))),
    (0x30000a0000900000, .force 46 29 (.force 2 1 (.force 14 10 (.force 62 30 (.fork 42 21 22))))),
    (0x40000200000, .force 23 43 (.force 29 46 (.force 2 1 (.force 14 10 (.force 13 15 (.force 61 45 (.force 60 62 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.force 41 22 (.force 38 35 (.force 25 51 (.fork 26 27 50))))))))))))))),
    (0x400000, .force 29 46 (.force 2 1 (.force 10 14 (.force 42 21 (.force 58 26 (.force 48 53 (.force 24 36 (.force 16 32 (.force 20 28 (.force 43 23 (.fork 40 41 60))))))))))),
    (0x4000000000000000, .force 42 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 2 1 (.force 10 14 (.force 58 26 (.force 48 53 (.force 33 18 (.force 37 45 (.fork 32 16 47)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000080210 : Winning 29 0x1049 0x40000000080210 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))),
    (0xfbff0ffff87eda0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000500000, .force 2 1 (.force 10 14 (.force 26 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x200000, .force 2 1 (.force 14 10 (.force 13 15 (.force 62 22 (.force 46 30 (.force 38 34 (.force 25 51 (.force 37 49 (.force 32 47 (.force 48 16 (.fork 36 24 39))))))))))),
    (0x8000000000000000, .force 2 1 (.force 10 14 (.force 22 62 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.force 21 23 (.fork 26 31 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000800204 : Winning 29 0x1049 0x40000000800204 :=
  nodePacked 60 1 false
    [(0xefaeeeeeee6eeca2, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.force 22 41 (.force 25 19 (.force 38 51 (.force 37 39 (.force 7 52 (.force 15 11 (.fork 13 14 49))))))))))),
    (0x100, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.force 22 41 (.force 25 19 (.force 38 51 (.fork 37 7 39))))))))),
    (0x1100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x11000100000, .force 4 8 (.force 22 41 (.force 28 44 (.force 7 5 (.force 37 52 (.force 25 19 (.force 13 49 (.fork 15 11 14)))))))),
    (0x10000000000000, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000000800210 : Winning 29 0x1049 0x40000000800210 :=
  nodePacked 51 1 false
    [(0x4000000000006, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xffb0fff1ff70eda0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x3000a00090000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18))))),
    (0x400060000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.force 59 8 (.fork 63 21 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000004000204 : Winning 29 0x1049 0x40000004000204 :=
  nodePacked 60 1 false
    [(0xeebeeeeeeaeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 41 22 (.force 40 20 (.force 42 43 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0x1100110010000, .force 22 41 (.force 4 8 (.force 20 40 (.force 7 5 (.fork 52 36 37))))),
    (0x100011001100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000004000210 : Winning 29 0x1049 0x40000004000210 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 19 35 (.force 25 38 (.force 21 29 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0xffb0fff1fbf0eda0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x3000600070000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.force 59 8 (.fork 63 21 55))))))),
    (0x4000800080000, .force 38 25 (.force 1 2 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000008000204 : Winning 29 0x1049 0x40000008000204 :=
  nodePacked 60 1 false
    [(0xeeaeeeeee6efeca2, .force 8 4 (.force 40 20 (.force 44 28 (.force 24 56 (.fork 36 32 48))))),
    (0x10001000000110, .force 40 20 (.force 44 28 (.force 41 22 (.force 42 43 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62))))))),
    (0x101100111000000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000010000204 : Winning 29 0x1049 0x40000010000204 :=
  nodePacked 42 1 false
    [(0x77b7fbbbcdddeca2, .force 8 4 (.force 25 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 35 44 (.fork 51 19 25))))))),
    (0x808004422020000, .force 4 8 (.force 5 7 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x200000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 40 41 (.force 24 56 (.force 36 48 (.force 32 44 (.fork 37 39 47))))))))))),
    (0x8000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 34 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 49 13 (.fork 48 16 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000010000210 : Winning 29 0x1049 0x40000010000210 :=
  nodePacked 42 1 false
    [(0x4000000000000006, .force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 41 40 (.force 35 44 (.fork 51 19 25))))))),
    (0xfbff0ffef8feda0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000500000, .force 2 1 (.force 10 14 (.force 26 58 (.force 21 63 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x200000, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25))))))))),
    (0x8000000000000000, .force 2 1 (.force 14 10 (.force 62 22 (.force 46 30 (.force 34 38 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000020000204 : Winning 29 0x1049 0x40000020000204 :=
  nodePacked 60 1 false
    [(0xefaeeeeeceeeeca2, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x10001000000110, .force 40 20 (.force 44 28 (.force 41 22 (.force 42 43 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))),
    (0x1100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x10000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000020000210 : Winning 29 0x1049 0x40000020000210 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 25 38 (.force 22 28 (.force 41 60 (.force 37 45 (.force 13 49 (.force 15 14 (.fork 7 11 52))))))))))),
    (0xffb4fff0dff0eda0, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x3000b00090000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18))))),
    (0x400060000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.force 59 8 (.fork 63 21 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_40000040000210 : Winning 29 0x1049 0x40000040000210 :=
  nodePacked 51 1 false
    [(0x6, .force 34 17 (.force 35 19 (.force 38 25 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xffb4fff0bff0eda0, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x3000b00090000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18))))),
    (0x400060000, .force 19 35 (.force 2 1 (.force 25 38 (.force 22 28 (.force 42 62 (.force 59 8 (.fork 63 21 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_41000000000204 : Winning 29 0x1049 0x41000000000204 :=
  nodePacked 63 1 false
    [(0x7736bbbbdddfeca2, .force 8 4 (.force 42 21 (.force 25 59 (.force 46 29 (.fork 38 34 51))))),
    (0x80000000000110, .force 23 43 (.force 29 46 (.force 21 42 (.force 22 20 (.force 25 17 (.force 19 28 (.fork 51 35 38))))))),
    (0x200000, .force 4 8 (.force 7 5 (.force 11 15 (.force 43 23 (.force 59 27 (.force 51 55 (.force 19 35 (.force 25 38 (.force 22 28 (.force 17 34 (.force 18 16 (.force 26 30 (.fork 41 56 60))))))))))))),
    (0x808400422000000, .force 23 43 (.force 4 8 (.force 7 5 (.force 55 39 (.fork 21 38 42))))),
    (0x4000000000, .force 46 29 (.force 43 23 (.force 42 21 (.force 40 41 (.force 4 8 (.force 7 5 (.force 20 60 (.force 52 36 (.force 37 22 (.force 47 32 (.fork 15 11 31))))))))))),
    (0x40000000000, .force 23 43 (.force 4 8 (.force 7 5 (.force 11 15 (.force 55 39 (.force 38 21 (.fork 51 25 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_42000000000210 : Winning 29 0x1049 0x42000000000210 :=
  nodePacked 51 1 false
    [(0x4000000040006, .force 17 34 (.force 25 38 (.force 21 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0xffb0fff0fff0eda0, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x1000900090000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18))))),
    (0x600020000, .force 38 25 (.force 1 2 (.force 35 19 (.force 41 44 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_44000000000210 : Winning 29 0x1049 0x44000000000210 :=
  nodePacked 51 1 false
    [(0x3000300000006, .force 38 25 (.force 35 19 (.force 34 17 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))),
    (0xbbb0fff0fff0eda0, .force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x30000, .force 35 19 (.force 1 2 (.force 38 25 (.force 41 44 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000c0000, .force 38 25 (.force 1 2 (.force 34 17 (.force 42 46 (.force 21 63 (.force 41 61 (.force 60 22 (.force 28 44 (.fork 40 20 43))))))))),
    (0x400000000, .force 38 25 (.force 2 1 (.force 35 19 (.force 14 10 (.force 41 44 (.force 22 60 (.force 62 42 (.force 30 46 (.force 26 18 (.force 11 56 (.fork 15 7 13)))))))))))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600080_810000008000820,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600080_10080008000820,
     True.intro⟩

public theorem win_1049_48000000000204 : Winning 29 0x1049 0x48000000000204 :=
  nodePacked 60 1 false
    [(0xeeb6eeeeeeeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 29 17 (.fork 63 42 46))))))),
    (0x101100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x11000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_60000000000204 : Winning 29 0x1049 0x60000000000204 :=
  nodePacked 60 1 false
    [(0xee0eeeeeeeefeca2, .force 8 4 (.force 40 20 (.force 44 28 (.force 24 56 (.fork 36 32 48))))),
    (0x100000001000110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 17 29 (.fork 51 34 38))))))),
    (0x11000100000, .force 22 41 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))))),
    (0x1100110000000, .force 22 41 (.force 4 8 (.force 20 40 (.force 7 5 (.fork 52 36 37)))))]
    [52, 55] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810000008000820,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810080000000820,
     True.intro⟩

public theorem win_1049_80000000400204 : Winning 29 0x1049 0x80000000400204 :=
  nodePacked 42 1 false
    [(0x7777fbbbdd9deca2, .force 8 4 (.force 25 59 (.force 21 63 (.force 51 38 (.fork 17 29 34))))),
    (0x4422020000, .force 4 8 (.force 5 7 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0x808000000000000, .force 4 8 (.force 5 7 (.force 10 15 (.force 58 26 (.force 63 21 (.force 48 53 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 43 23 41)))))))))))]
    [4, 8, 21, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_4000004000000214,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_4000004000000212,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_4000044000000210,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201049_c000004000000210,
     True.intro⟩

public theorem win_1049_80000000400210 : Winning 29 0x1049 0x80000000400210 :=
  nodePacked 51 1 false
    [(0x2, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 24 27 (.fork 48 32 36)))))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 25 38 (.force 21 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))))))))))),
    (0xff74ffb0ff90eda0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x3000b00210000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.fork 34 17 18))))),
    (0x20000, .force 38 25 (.force 2 1 (.force 14 10 (.force 50 26 (.force 18 34 (.fork 48 33 49)))))),
    (0xc0000, .force 17 34 (.force 25 38 (.force 21 29 (.force 42 63 (.force 2 1 (.force 10 14 (.force 26 58 (.force 27 24 (.fork 15 5 39)))))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600080_10000080000428,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004600080_10000000008428,
     True.intro⟩

public theorem win_1049_80004000008200 : Winning 29 0x1049 0x80004000008200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 4 8 (.force 5 7 (.force 53 37 (.force 63 42 (.force 23 43 (.force 48 58 (.force 36 24 (.fork 20 22 52)))))))),
    (0xf7ff0bfff8f6db0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x500000, .force 1 2 (.force 4 8 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47))))))))),
    (0xd0000000000, .force 1 2 (.force 4 8 (.force 7 5 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 36 37))))))),
    (0x20000000000, .force 2 1 (.force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 36 (.fork 7 5 37))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_90000000000204 : Winning 29 0x1049 0x90000000000204 :=
  nodePacked 60 1 false
    [(0xef07edb7edb7edb2, .force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54)))),
    (0x8024802480000, .force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x100010000000, .force 22 41 (.force 8 4 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.force 51 38 (.force 35 19 (.fork 17 29 34)))))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810080008000020,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10080008000820,
     True.intro⟩

public theorem win_1049_a0000000000204 : Winning 29 0x1049 0xa0000000000204 :=
  nodePacked 60 1 false
    [(0xef07edb7edb7edb2, .force 28 44 (.force 22 41 (.force 25 19 (.fork 38 51 54)))),
    (0x8024802480000, .force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))),
    (0x100010000000, .force 22 41 (.force 4 8 (.force 20 40 (.force 7 5 (.fork 52 36 37)))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810080008000020,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810080000000820,
     True.intro⟩

public theorem win_1049_a0000000000210 : Winning 29 0x1049 0xa0000000000210 :=
  nodePacked 38 1 false
    [(0xed07edb7edb7eda6, .force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60)))),
    (0x1000100810480000, .force 2 1 (.force 14 10 (.force 51 25 (.force 34 17 (.fork 50 18 26))))),
    (0x208020002000000, .force 2 1 (.force 14 10 (.force 13 15 (.force 50 26 (.force 34 18 (.force 42 46 (.fork 22 54 62))))))),
    (0x10000000000000, .force 54 22 (.force 2 1 (.force 14 10 (.force 51 25 (.force 34 17 (.fork 50 18 26))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208029_2220000000000402,
     True.intro⟩

public theorem win_1049_c0000000000204 : Winning 29 0x1049 0xc0000000000204 :=
  nodePacked 60 1 false
    [(0xef0eeeeeeeeeeca2, .force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 17 29 (.fork 51 34 38))))))),
    (0x1100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x11000100000, .force 22 41 (.force 8 4 (.force 28 44 (.force 25 19 (.force 42 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))))))]
    [52, 53] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_10080008000820,
     transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_2004600080_810080000000820,
     True.intro⟩

public theorem win_1049_200000002000220 : Winning 29 0x1049 0x200000002000220 :=
  nodePacked 41 1 false
    [(0xe0220c0000200004, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xdddf0fffd8fed90, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x10000500000, .force 1 2 (.force 21 61 (.force 42 63 (.force 4 8 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 35 19 44)))))))),
    (0x1000000000000000, .force 1 2 (.force 4 8 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208409_20002000000222,
     True.intro⟩

public theorem win_1049_200000002004200 : Winning 29 0x1049 0x200000002004200 :=
  nodePacked 41 1 false
    [(0xa0000c0000a80006, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0x4dfff0ffed07adb0, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))),
    (0x1000010010500000, .force 1 2 (.force 4 8 (.force 7 5 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_200000002008200 : Winning 29 0x1049 0x200000002008200 :=
  nodePacked 41 1 false
    [(0xe0000c0000a80006, .force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.force 36 48 (.fork 4 8 52)))))),
    (0xdfff0ffed076db0, .force 60 22 (.force 1 2 (.force 40 20 (.force 42 43 (.fork 21 61 63))))),
    (0x1000010010500000, .force 1 2 (.force 4 8 (.force 7 5 (.force 21 61 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_201000000000204 : Winning 29 0x1049 0x201000000000204 :=
  nodePacked 25 1 false
    [(0xedb0edbfedb7edb2, .force 38 51 (.force 22 54 (.force 60 41 (.fork 28 19 44)))),
    (0x1046120010480000, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 22 54 (.force 60 41 (.fork 28 19 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_204000000000210 : Winning 29 0x1049 0x204000000000210 :=
  nodePacked 41 1 false
    [(0xa9b3edb7fdb7eda6, .force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44)))),
    (0x4448104802080000, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61))))),
    (0x400000, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 34 46 (.fork 51 17 25))))))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1049_840000000000204 : Winning 29 0x1049 0x840000000000204 :=
  nodePacked 60 1 false
    [(0xe6beeeeeeeeeeca2, .force 40 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 22 41 (.force 28 44 (.force 20 40 (.force 25 19 (.force 21 23 (.force 17 29 (.fork 51 34 38))))))),
    (0x101100111010000, .force 22 41 (.force 4 8 (.force 7 5 (.force 52 37 (.fork 20 36 40))))),
    (0x11000100000, .force 44 28 (.force 4 8 (.force 41 22 (.force 38 35 (.force 21 55 (.force 61 1 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
