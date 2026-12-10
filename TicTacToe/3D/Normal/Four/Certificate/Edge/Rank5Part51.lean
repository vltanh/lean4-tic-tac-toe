module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006400002_2064400000000 : Winning 28 0x2006400002 0x2064400000000 :=
  nodePacked 46 0 false
    [(0xfffda0932000fffd, .force 18 30 (.force 27 24 (.force 19 28 (.force 31 23 (.fork 16 17 21))))),
    (0xc0b70000, .force 15 48 (.force 7 52 (.force 3 11 (.force 27 24 (.force 51 39 (.fork 19 28 35)))))),
    (0x19080000, .force 15 48 (.force 7 52 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200080_808e2000000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200080_800e2200000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200080_802e2000000000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006200080_800e2100000000,
     True.intro⟩

public theorem win_2006400002_2064800000000 : Winning 28 0x2006400002 0x2064800000000 :=
  nodePacked 44 0 false
    [(0xfffda0932000fffd, .force 18 30 (.force 27 24 (.force 19 28 (.force 31 23 (.fork 16 17 21))))),
    (0xd9bf0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400010_10174000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400010_10164400000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400010_10564000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2806400010_101e4000000000,
     True.intro⟩

public theorem win_2006400002_2070000000020 : Winning 28 0x2006400002 0x2070000000020 :=
  nodePacked 43 0 false
    [(0xf6ecf0dff0bf7655, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_2070000000200 : Winning 28 0x2006400002 0x2070000000200 :=
  nodePacked 43 0 false
    [(0xf6ecf0dff0bf7475, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_2070000001000 : Winning 28 0x2006400002 0x2070000001000 :=
  nodePacked 43 0 false
    [(0xf6ecf0cff0bf6675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911001000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_2070000002000 : Winning 28 0x2006400002 0x2070000002000 :=
  nodePacked 43 0 false
    [(0xf6ecf0dff0bf5675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_2070000004000 : Winning 28 0x2006400002 0x2070000004000 :=
  nodePacked 43 0 false
    [(0xf6ecf0dff0bf3675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_2070000008000 : Winning 28 0x2006400002 0x2070000008000 :=
  nodePacked 43 0 false
    [(0x260001, .force 19 28 (.force 27 24 (.force 59 11 (.force 23 31 (.force 63 3 (.force 7 52 (.fork 55 39 51))))))),
    (0x7ffdf0df00807ffc, .force 30 18 (.force 28 19 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x1100000, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.force 23 27 (.force 3 63 (.force 0 2 (.fork 48 32 33)))))))),
    (0x8000000060000000, .force 52 7 (.force 24 27 (.force 28 19 (.force 20 16 (.force 36 4 (.force 12 48 (.fork 38 39 51)))))))]
    [16, 19, 27, 28, 31] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_210020002018000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018010,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018020,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_280020002018000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018080,
     True.intro⟩

public theorem win_2006400002_2070001000000 : Winning 28 0x2006400002 0x2070001000000 :=
  nodePacked 43 0 false
    [(0x8430000000b00ee5, .force 15 48 (.force 30 18 (.force 60 45 (.force 28 19 (.force 12 44 (.force 14 13 (.fork 38 50 51))))))),
    (0x8000000000008, .force 19 28 (.force 7 52 (.force 18 30 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 47 35 (.fork 15 48 63))))))))),
    (0x6ac0f0cff80f2010, .force 7 52 (.force 15 48 (.force 3 11 (.force 23 63 (.force 0 2 (.force 5 10 (.fork 21 20 53))))))),
    (0x100500100000d000, .force 19 28 (.force 7 52 (.force 18 30 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 35 47 (.fork 3 51 63)))))))))]
    [8, 56] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_2220020002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_222020002010000,
     True.intro⟩

public theorem win_2006400002_2070008000000 : Winning 28 0x2006400002 0x2070008000000 :=
  nodePacked 43 0 false
    [(0x1000000000000005, .force 15 48 (.force 30 18 (.force 28 19 (.force 31 29 (.force 63 47 (.force 3 23 (.fork 7 11 52))))))),
    (0x8, .force 30 18 (.force 48 15 (.force 28 19 (.force 31 29 (.force 16 21 (.force 24 20 (.force 0 32 (.force 12 36 (.force 44 60 (.force 7 52 (.force 4 8 (.force 6 5 (.fork 38 51 54))))))))))))),
    (0xeff4d05c01b07ff0, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32)))))),
    (0x2083f00f0000, .force 15 48 (.force 7 52 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12))))))),
    (0x8000000000000, .force 30 18 (.force 52 7 (.force 28 19 (.force 31 29 (.force 16 21 (.force 20 24 (.force 36 4 (.force 38 39 (.force 15 48 (.force 50 14 (.force 6 54 (.force 60 45 (.force 12 44 (.force 3 9 (.fork 63 23 47)))))))))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200020002018020,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010020,
     True.intro⟩

public theorem win_2006400002_2070400000000 : Winning 28 0x2006400002 0x2070400000000 :=
  nodePacked 43 0 false
    [(0xf6ecb09bf0bf7675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200070002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_2000b0002010000,
     True.intro⟩

public theorem win_2006400002_2070800000000 : Winning 28 0x2006400002 0x2070800000000 :=
  nodePacked 43 0 false
    [(0xf6ece097f0bf7675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200060002010100,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_a00020002010100,
     True.intro⟩

public theorem win_2006400002_2071000000000 : Winning 28 0x2006400002 0x2071000000000 :=
  nodePacked 43 0 false
    [(0xf6ece0cef0af6665, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000109998, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_700020002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_e00020002010000,
     True.intro⟩

public theorem win_2006400002_2074000000000 : Winning 28 0x2006400002 0x2074000000000 :=
  nodePacked 43 0 false
    [(0xfffda0930080fffd, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0xf93f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200070002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_200060002010100,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_a00060002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_2000e0002010000,
     True.intro⟩

public theorem win_2006400002_2078000000000 : Winning 28 0x2006400002 0x2078000000000 :=
  nodePacked 43 0 false
    [(0xf6ecf05ff0bf7675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 63 23 (.force 31 47 (.force 30 18 (.fork 28 19 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000000020 : Winning 28 0x2006400002 0x20e0000000020 :=
  nodePacked 40 0 false
    [(0xe6ecf0dff0bf760d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x19110000000089d0, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 18 30 (.force 19 28 (.force 16 17 (.force 48 15 (.force 0 32 (.fork 3 2 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000000200 : Winning 28 0x2006400002 0x20e0000000200 :=
  nodePacked 40 0 false
    [(0xe6ecf0dff0bf707d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008d80, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000001000 : Winning 28 0x2006400002 0x20e0000001000 :=
  nodePacked 40 0 false
    [(0xe6e4f05ff0bf0675, .force 24 27 (.force 48 15 (.force 52 7 (.fork 56 8 60)))),
    (0x191900800000e988, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x9000000, .force 48 15 (.force 18 30 (.force 3 33 (.force 0 2 (.force 16 32 (.fork 19 17 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000002000 : Winning 28 0x2006400002 0x20e0000002000 :=
  nodePacked 40 0 false
    [(0xe6ecf0dff0bf567d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000004000 : Winning 28 0x2006400002 0x20e0000004000 :=
  nodePacked 40 0 false
    [(0xe6ecf0dff0bf367d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x9000000, .force 7 52 (.force 30 18 (.force 15 48 (.force 60 45 (.force 0 20 (.fork 3 2 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0000008000 : Winning 28 0x2006400002 0x20e0000008000 :=
  nodePacked 40 0 false
    [(0x8000000000100001, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x7ffdf0df00807ffc, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x210000, .force 24 27 (.force 28 19 (.force 18 30 (.force 52 7 (.force 56 8 (.force 60 48 (.force 0 20 (.force 12 44 (.force 3 2 (.force 6 9 (.fork 38 51 54))))))))))),
    (0x600e0000, .force 24 27 (.force 52 7 (.force 56 8 (.force 60 48 (.force 20 0 (.force 16 28 (.fork 21 23 31))))))),
    (0x1000000, .force 7 52 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 38 36 (.force 12 51 (.force 50 14 (.force 2 34 (.force 0 3 (.force 4 8 (.fork 6 5 54)))))))))))))),
    (0x8000000, .force 30 18 (.force 52 7 (.force 28 19 (.force 31 29 (.force 16 21 (.force 20 24 (.force 0 60 (.force 32 48 (.fork 36 4 44))))))))),
    (0x10000000, .force 24 27 (.force 52 7 (.force 56 8 (.force 60 48 (.force 20 0 (.force 4 36 (.force 21 23 (.force 55 38 (.fork 53 5 54))))))))),
    (0x80000000, .force 24 27 (.force 18 30 (.force 52 7 (.force 56 8 (.force 60 48 (.force 20 0 (.fork 28 16 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0001000000 : Winning 28 0x2006400002 0x20e0001000000 :=
  nodePacked 40 0 false
    [(0x110000000000081, .force 15 48 (.force 28 19 (.force 30 18 (.force 60 45 (.force 12 44 (.force 14 13 (.fork 38 50 51))))))),
    (0xeeecd0de08a07f7c, .force 18 30 (.force 19 28 (.force 16 17 (.force 48 15 (.force 0 32 (.force 60 20 (.fork 52 7 56))))))),
    (0x1001000000008000, .force 7 52 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 38 36 (.force 12 51 (.force 50 14 (.force 2 34 (.force 0 3 (.force 4 8 (.fork 6 5 54)))))))))))))),
    (0x2001f01f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e0008000000 : Winning 28 0x2006400002 0x20e0008000000 :=
  nodePacked 40 0 false
    [(0x200240040005, .force 28 19 (.force 52 7 (.force 48 15 (.force 60 56 (.force 12 44 (.force 36 24 (.fork 38 39 51))))))),
    (0x9008000008008, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.force 20 24 (.force 52 7 (.force 36 4 (.force 44 32 (.fork 60 0 12))))))))),
    (0xe6e4d05db1ab7770, .force 48 15 (.force 18 30 (.force 3 33 (.force 0 2 (.force 52 7 (.fork 60 20 56)))))),
    (0x110000000100080, .force 18 30 (.force 19 28 (.force 16 17 (.force 48 15 (.force 0 32 (.fork 3 2 33)))))),
    (0x1000000000000000, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.force 20 24 (.force 52 7 (.force 36 4 (.force 32 44 (.fork 48 0 15)))))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10444040004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_4010444040000000,
     True.intro⟩

public theorem win_2006400002_20e0400000000 : Winning 28 0x2006400002 0x20e0400000000 :=
  nodePacked 40 0 false
    [(0xe6ecb09bf0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 52 7 (.force 48 15 (.force 60 56 (.force 0 20 (.force 3 2 (.fork 18 30 33))))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10474000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_104d4000000000,
     True.intro⟩

public theorem win_2006400002_20e0800000000 : Winning 28 0x2006400002 0x20e0800000000 :=
  nodePacked 40 0 false
    [(0xe6ec6017f0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [38, 39, 44, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10564000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10744000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10544800000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10d44000000000,
     True.intro⟩

public theorem win_2006400002_20e1000000000 : Winning 28 0x2006400002 0x20e1000000000 :=
  nodePacked 40 0 false
    [(0xe6ecf0cff0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 52 7 (.force 18 30 (.force 48 15 (.force 3 33 (.force 60 56 (.fork 0 2 20))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20e4000000000 : Winning 28 0x2006400002 0x20e4000000000 :=
  nodePacked 40 0 false
    [(0xe6eca093f0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [34, 35, 44, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10474000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10564000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10464800000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_104e4000000000,
     True.intro⟩

public theorem win_2006400002_20e8000000000 : Winning 28 0x2006400002 0x20e8000000000 :=
  nodePacked 40 0 false
    [(0xe6647057f03f767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1999000000808980, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10744000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10e44000000000,
     True.intro⟩

public theorem win_2006400002_2160800000000 : Winning 28 0x2006400002 0x2160800000000 :=
  nodePacked 38 0 false
    [(0xfff4e007f0bf6ffd, .force 27 24 (.force 15 48 (.fork 51 12 39))),
    (0x9000009009000, .force 7 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0x9000000000, .force 7 52 (.force 6 54 (.force 15 48 (.force 3 11 (.fork 12 9 51)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_48e0100000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_4870100000000,
     True.intro⟩

public theorem win_2006400002_2164000000000 : Winning 28 0x2006400002 0x2164000000000 :=
  nodePacked 35 0 false
    [(0xfffda0930080fffd, .force 30 18 (.force 24 27 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0xf93f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [34, 40, 43, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400002_2164400000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400002_2174000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400002_21e4000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806400002_2564000000000,
     True.intro⟩

public theorem win_2006400002_2170000000000 : Winning 28 0x2006400002 0x2170000000000 :=
  nodePacked 43 0 false
    [(0xfffde0860080fffd, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0xf93f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [32, 35, 36, 38] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_b00020002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_a00020002010100,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_e00020002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_a00060002010000,
     True.intro⟩

public theorem win_2006400002_21e0000000000 : Winning 28 0x2006400002 0x21e0000000000 :=
  nodePacked 40 0 false
    [(0xe6ece097f0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.fork 24 20 27))))),
    (0x9000000, .force 18 30 (.force 19 28 (.force 16 17 (.force 48 15 (.force 0 32 (.fork 3 2 33))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10544800000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_10464800000000,
     True.intro⟩

public theorem win_2006400002_2460400000000 : Winning 28 0x2006400002 0x2460400000000 :=
  nodePacked 38 0 false
    [(0xff0db00bf91fff0d, .force 7 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0xf0009000a000f0, .force 15 48 (.force 30 18 (.force 28 19 (.force 60 45 (.fork 12 44 51)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_42e0200000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_4270200000000,
     True.intro⟩

public theorem win_2006400002_2464000000000 : Winning 28 0x2006400002 0x2464000000000 :=
  nodePacked 34 0 false
    [(0xfffda0930002fffd, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0xf9bd0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [35, 40, 43, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400002_2464800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400002_2474000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400002_24e4000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400002_2564000000000,
     True.intro⟩

public theorem win_2006400002_2470000000000 : Winning 28 0x2006400002 0x2470000000000 :=
  nodePacked 43 0 false
    [(0xf6ecb09bf0bf7675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 19 28 (.force 18 30 (.force 48 15 (.force 3 33 (.force 16 17 (.fork 0 2 32))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_2000b0002010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_2000e0002010000,
     True.intro⟩

public theorem win_2006400002_24e0000000000 : Winning 28 0x2006400002 0x24e0000000000 :=
  nodePacked 40 0 false
    [(0xe6ecb09bf0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 0 20 (.force 3 2 (.fork 7 11 52))))))]
    [34, 38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_104d4000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_104e4000000000,
     True.intro⟩

public theorem win_2006400002_3060000010000 : Winning 28 0x2006400002 0x3060000010000 :=
  nodePacked 0 2 false
    [(0x7670, .force 3 2 (.force 7 52 (.force 15 11 (.force 19 28 (.force 51 35 (.fork 27 24 39)))))),
    (0x1110000000000080, .force 2 3 (.force 18 30 (.force 27 24 (.force 34 50 (.force 51 17 (.force 12 38 (.force 15 39 (.force 5 10 (.fork 13 9 14))))))))),
    (0xeee0f0dff9be0100, .force 3 2 (.force 7 52 (.force 15 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))),
    (0x8800, .force 2 3 (.force 7 52 (.force 18 30 (.force 50 34 (.force 38 14 (.force 6 54 (.force 4 5 (.fork 12 8 51))))))))]
    [2, 3, 40, 43, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400003_3060000010004,
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440003_3060040010008),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400003_3070000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400003_30e0000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400003_7060000010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400003_b060000010000,
     True.intro⟩

public theorem win_2006400002_3060000080000 : Winning 28 0x2006400002 0x3060000080000 :=
  nodePacked 38 0 false
    [(0xee00f08ff9a7cd05, .force 7 52 (.force 6 54 (.force 5 4 (.force 9 13 (.fork 12 3 51))))),
    (0x4000000000208, .force 51 12 (.force 36 39 (.force 52 7 (.force 4 20 (.force 55 21 (.fork 54 6 53)))))),
    (0x11b00010001020b0, .force 18 30 (.force 50 14 (.force 2 34 (.force 3 0 (.force 6 54 (.fork 12 9 51)))))),
    (0x40000000000040, .force 18 30 (.force 51 12 (.force 50 14 (.force 2 34 (.force 3 0 (.force 7 52 (.force 15 11 (.fork 39 27 36)))))))),
    (0x8000000001000, .force 50 14 (.force 7 52 (.force 24 27 (.force 39 36 (.force 6 54 (.force 4 5 (.fork 55 21 23)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_e000000c010,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_7000000c010,
     True.intro⟩

public theorem win_2006400002_3060008000000 : Winning 28 0x2006400002 0x3060008000000 :=
  nodePacked 38 0 false
    [(0x8000000000001, .force 50 14 (.force 19 28 (.force 7 52 (.force 6 54 (.force 4 5 (.force 39 36 (.fork 55 21 23))))))),
    (0x6e00f00ff11fff0c, .force 7 52 (.force 6 54 (.force 4 5 (.force 55 21 (.fork 39 23 36))))),
    (0x81f4008000a000f0, .force 51 12 (.force 19 28 (.force 3 35 (.force 0 2 (.force 18 30 (.fork 17 16 34)))))),
    (0x1000001000000000, .force 19 28 (.force 18 30 (.force 17 16 (.force 50 14 (.force 34 2 (.fork 51 0 12))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_e100000c000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6006200004_7100000c000,
     True.intro⟩

public theorem win_2006400002_3060010000000 : Winning 28 0x2006400002 0x3060010000000 :=
  nodePacked 38 0 false
    [(0xff00f00fe80eff2d, .force 36 39 (.force 54 6 (.force 52 7 (.force 4 20 (.fork 55 21 53))))),
    (0x1001000010, .force 7 52 (.force 6 54 (.force 12 51 (.force 50 14 (.force 3 9 (.force 2 0 (.fork 18 30 34))))))),
    (0x40, .force 7 52 (.force 12 51 (.force 50 14 (.force 27 24 (.force 39 36 (.force 23 55 (.force 31 19 (.fork 21 16 20)))))))),
    (0xf0008000900080, .force 18 30 (.force 51 12 (.force 50 14 (.force 34 2 (.force 17 0 (.force 16 19 (.fork 21 29 31))))))),
    (0x4000000010000, .force 51 12 (.force 7 52 (.force 6 54 (.force 4 5 (.force 18 30 (.force 55 21 (.fork 39 23 36))))))),
    (0x8000000200000, .force 50 14 (.force 7 52 (.force 6 54 (.force 5 4 (.force 9 13 (.force 3 12 (.force 15 11 (.fork 0 2 10))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_c0e0080000000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006200004_c070080000000,
     True.intro⟩

public theorem win_2006400002_3060080000000 : Winning 28 0x2006400002 0x3060080000000 :=
  nodePacked 51 0 false
    [(0x7ff4700f70bf6ffd, .force 27 24 (.force 39 15 (.fork 38 12 36))),
    (0x8000809009009000, .force 19 28 (.force 3 35 (.force 0 2 (.force 17 34 (.fork 18 16 30))))),
    (0x4000000000, .force 7 52 (.force 27 24 (.force 15 39 (.force 3 11 (.fork 19 28 35)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408002_80070000003000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408002_800e0000003000,
     True.intro⟩

public theorem win_2006400002_3070000000000 : Winning 28 0x2006400002 0x3070000000000 :=
  nodePacked 43 0 false
    [(0x8000000000800001, .force 30 18 (.force 24 27 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x7ff0f0df0010fffc, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x60070000, .force 27 24 (.force 11 59 (.force 7 52 (.force 3 15 (.force 23 63 (.fork 19 28 31)))))),
    (0x80000, .force 27 24 (.force 11 59 (.force 7 52 (.force 3 15 (.force 23 63 (.force 55 39 (.force 21 20 (.force 4 38 (.fork 5 6 53))))))))),
    (0x80200000, .force 19 28 (.force 27 24 (.force 11 59 (.force 7 52 (.force 3 15 (.force 51 35 (.force 0 2 (.force 17 34 (.fork 18 16 30))))))))),
    (0x1000000, .force 19 28 (.force 7 52 (.force 18 30 (.force 16 17 (.force 31 21 (.force 23 27 (.force 63 3 (.force 39 55 (.fork 47 15 35))))))))),
    (0x10000000, .force 27 24 (.force 11 59 (.force 7 52 (.force 3 15 (.force 23 63 (.force 31 19 (.fork 21 16 20)))))))]
    [27, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010020,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_201020102010000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010001,
     True.intro⟩

public theorem win_2006400002_30e0000000000 : Winning 28 0x2006400002 0x30e0000000000 :=
  nodePacked 40 0 false
    [(0x60001, .force 7 52 (.force 19 28 (.force 27 24 (.force 23 31 (.force 39 55 (.force 51 15 (.fork 38 12 36))))))),
    (0x7ff0f0df0010fffc, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x8000000060200000, .force 24 27 (.force 8 56 (.force 28 19 (.force 20 16 (.force 0 60 (.force 52 7 (.fork 4 12 36))))))),
    (0x8800000, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.force 20 24 (.force 52 7 (.force 36 4 (.force 44 32 (.fork 60 0 12))))))))),
    (0x1000000, .force 7 52 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.force 23 27 (.force 39 55 (.force 38 36 (.force 12 51 (.force 50 14 (.force 2 34 (.force 0 3 (.force 4 8 (.fork 6 5 54))))))))))))))]
    [16, 19, 28, 31, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_11444000010000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_11444010000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_11444000080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_11444080000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_111444000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_1011444000000000,
     True.intro⟩

public theorem win_2006400002_7060000000000 : Winning 28 0x2006400002 0x7060000000000 :=
  nodePacked 51 0 false
    [(0xfff0f00ff0bf6ffd, .force 27 24 (.force 39 15 (.fork 38 12 36))),
    (0x9009009000, .force 18 30 (.force 19 28 (.force 3 35 (.force 0 2 (.fork 17 16 34))))),
    (0x4000000000, .force 24 27 (.force 28 19 (.force 16 20 (.force 31 21 (.fork 30 18 29)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408002_70000007000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002408002_e0000007000,
     True.intro⟩

public theorem win_2006400002_8070000002000 : Winning 28 0x2006400002 0x8070000002000 :=
  nodePacked 43 0 false
    [(0xe6e0f0cff0bf4675, .force 27 24 (.force 7 52 (.force 15 48 (.fork 11 3 59)))),
    (0x1917001000009988, .force 19 28 (.force 18 30 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x9000000, .force 19 28 (.force 7 52 (.force 15 48 (.force 3 11 (.force 63 23 (.force 31 47 (.force 18 30 (.fork 16 17 21))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_80e0000002000 : Winning 28 0x2006400002 0x80e0000002000 :=
  nodePacked 40 0 false
    [(0x408a00001, .force 18 30 (.force 19 28 (.force 17 16 (.force 33 49 (.fork 48 3 15))))),
    (0xfff7f0db0010dffc, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0xf10f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 21 53 (.fork 20 23 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_a070000000000 : Winning 28 0x2006400002 0xa070000000000 :=
  nodePacked 43 0 false
    [(0x7660f0dff0bf7675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x990000000008988, .force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24))))),
    (0x8004000001000000, .force 48 15 (.force 19 28 (.force 18 30 (.force 16 17 (.force 0 32 (.fork 3 2 33)))))),
    (0x8000000, .force 30 18 (.force 52 7 (.force 28 19 (.force 31 29 (.force 16 21 (.force 20 24 (.force 36 4 (.force 38 39 (.force 15 48 (.force 50 14 (.force 6 54 (.force 60 45 (.force 12 44 (.force 3 9 (.fork 63 23 47)))))))))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_6014200200_201020002010001,
     True.intro⟩

public theorem win_2006400002_a0e0000000000 : Winning 28 0x2006400002 0xa0e0000000000 :=
  nodePacked 40 0 false
    [(0xe6e0f05ff0bf767d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1910008000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x4000001000000, .force 48 15 (.force 18 30 (.force 3 33 (.force 0 2 (.force 52 7 (.fork 60 20 56)))))),
    (0x8000000, .force 28 19 (.force 30 18 (.force 31 29 (.force 16 21 (.force 20 24 (.force 0 60 (.fork 48 15 32)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400010_1011444000000000,
     True.intro⟩

public theorem win_2006400002_b060000000000 : Winning 28 0x2006400002 0xb060000000000 :=
  nodePacked 50 0 false
    [(0xfff0f0cf2000effd, .force 19 28 (.force 27 24 (.force 18 30 (.force 31 23 (.fork 16 17 21))))),
    (0x1000801000, .force 24 27 (.force 30 18 (.force 28 19 (.force 31 29 (.fork 16 20 21))))),
    (0x40270000, .force 38 14 (.force 19 28 (.force 7 52 (.force 39 36 (.force 23 55 (.fork 27 24 31)))))),
    (0x99180000, .force 18 30 (.force 7 52 (.force 38 14 (.force 6 54 (.force 4 5 (.force 55 21 (.fork 39 23 36)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404002_7000000b000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404002_e000000b000,
     True.intro⟩

public theorem win_2006400002_2008070000000000 : Winning 28 0x2006400002 0x2008070000000000 :=
  nodePacked 43 0 false
    [(0xdff5d0dd89b0dffd, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0x22002700f2000, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_20080e0000000000 : Winning 28 0x2006400002 0x20080e0000000000 :=
  nodePacked 40 0 false
    [(0xdff5d0dd89b0dffd, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0x22002700f2000, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_4000070000002000 : Winning 28 0x2006400002 0x4000070000002000 :=
  nodePacked 43 0 false
    [(0xb6eef0dff0bf5675, .force 27 24 (.force 11 59 (.force 7 52 (.fork 15 3 48)))),
    (0x911000000008988, .force 30 18 (.force 28 19 (.force 31 29 (.force 24 27 (.fork 16 20 21))))),
    (0x9000000, .force 48 15 (.force 18 30 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400002_40000e0000002000 : Winning 28 0x2006400002 0x40000e0000002000 :=
  nodePacked 40 0 false
    [(0xa6eef0dff0bf567d, .force 24 27 (.force 52 7 (.force 56 8 (.fork 48 15 60)))),
    (0x1911000000008980, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))),
    (0x9000000, .force 18 30 (.force 48 15 (.force 33 3 (.force 17 49 (.fork 19 16 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400004_2000240000042000 : Winning 28 0x2006400004 0x2000240000042000 :=
  nodePacked 29 0 false
    [(0xdfffdbdf4000dffb, .force 24 27 (.force 28 19 (.force 16 20 (.fork 21 17 31)))),
    (0x99990000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 1 (.force 5 10 (.fork 21 17 53)))))),
    (0x220000, .force 7 52 (.force 15 48 (.force 3 11 (.force 19 28 (.force 51 35 (.fork 27 24 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_400100000b : Winning 28 0x2006400040 0x400100000b :=
  nodePacked 2 4 false
    [(0xbbfffb9ff8bfbbb0, .force 10 14 (.fork 42 58 62)),
    (0x4400, .force 18 30 (.force 49 13 (.force 50 34 (.fork 48 15 51)))),
    (0x4400040000000000, .force 13 49 (.force 14 10 (.fork 15 12 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_400100000d : Winning 28 0x2006400040 0x400100000d :=
  nodePacked 1 4 false
    [(0x100000000002b0, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28)))),
    (0xffedff9ff8bfdd00, .force 7 52 (.force 13 49 (.fork 5 4 9))),
    (0x2000000002000, .force 7 52 (.force 5 4 (.force 18 30 (.force 19 28 (.force 21 53 (.fork 16 17 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_400800000b : Winning 28 0x2006400040 0x400800000b :=
  nodePacked 2 4 false
    [(0xbbfffb9ff1bfbbb0, .force 10 14 (.fork 42 58 62)),
    (0x4400, .force 18 30 (.force 49 13 (.force 50 34 (.fork 48 15 51)))),
    (0x4400040000000000, .force 13 49 (.force 14 10 (.fork 15 12 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_400800000d : Winning 28 0x2006400040 0x400800000d :=
  nodePacked 1 4 false
    [(0x100000000002b0, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28)))),
    (0xffedff9ff1bfdd00, .force 7 52 (.force 13 49 (.fork 5 4 9))),
    (0x2000000002000, .force 7 52 (.force 5 4 (.force 18 30 (.force 19 28 (.force 21 53 (.fork 16 17 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_404000000b : Winning 28 0x2006400040 0x404000000b :=
  nodePacked 2 4 false
    [(0xbbffbb9fb9bfbbb0, .force 10 14 (.fork 42 58 62)),
    (0x4400440000004400, .force 7 52 (.force 5 4 (.force 19 28 (.force 21 53 (.force 27 24 (.fork 23 20 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_404000000d : Winning 28 0x2006400040 0x404000000d :=
  nodePacked 1 4 false
    [(0x100000000022b0, .force 15 48 (.force 19 28 (.force 27 24 (.force 31 23 (.force 39 51 (.force 47 63 (.force 43 35 (.force 59 11 (.fork 42 8 32))))))))),
    (0xffedff9fb9bfdd00, .force 7 52 (.force 13 49 (.fork 5 4 9))),
    (0x2000000000000, .force 7 52 (.force 5 4 (.force 9 13 (.force 41 57 (.fork 21 53 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4040008018 : Winning 28 0x2006400040 0x4040008018 :=
  nodePacked 41 0 false
    [(0x647fd09fb01f70a7, .force 11 56 (.force 27 24 (.force 59 43 (.force 9 57 (.fork 8 10 42))))),
    (0x99000d0009800500, .force 45 33 (.force 13 49 (.force 61 29 (.force 9 57 (.fork 1 5 21))))),
    (0x200000000000a00, .force 7 52 (.force 45 33 (.force 13 49 (.force 28 19 (.force 61 29 (.force 24 27 (.force 20 16 (.fork 21 1 23))))))))]
    [21, 45, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200400_40001409004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200400_41001009004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200400_4000040001009004,
     True.intro⟩

public theorem win_2006400040_4040008088 : Winning 28 0x2006400040 0x4040008088 :=
  nodePacked 11 0 false
    [(0x22ffd29fb03f3233, .force 27 24 (.force 59 43 (.force 42 8 (.force 10 58 (.fork 2 14 62))))),
    (0xcc000d0009800504, .force 49 13 (.force 41 56 (.force 57 9 (.force 61 53 (.force 1 21 (.fork 33 17 45)))))),
    (0x100000000004000, .force 13 49 (.force 19 28 (.force 27 24 (.force 59 43 (.force 8 42 (.force 9 10 (.force 5 1 (.force 21 53 (.fork 23 20 31)))))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400840_204040008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400840_1000004040008088,
     True.intro⟩

public theorem win_2006400040_4040040088 : Winning 28 0x2006400040 0x4040040088 :=
  nodePacked 41 0 false
    [(0xf0fef19db0bbf037, .force 11 56 (.force 9 57 (.force 8 10 (.force 27 24 (.fork 59 42 43))))),
    (0xd010c0009000500, .force 33 45 (.force 57 9 (.force 49 13 (.force 1 17 (.fork 61 21 53))))),
    (0x200000000000200, .force 28 19 (.force 24 27 (.force 16 20 (.force 33 45 (.force 49 13 (.force 1 17 (.fork 21 31 61))))))),
    (0x800, .force 15 48 (.force 33 45 (.force 24 27 (.force 57 9 (.force 49 13 (.force 61 53 (.fork 1 17 21))))))),
    (0x200000000, .force 48 15 (.force 11 56 (.force 13 49 (.force 9 57 (.force 8 10 (.force 27 24 (.fork 59 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400040_4040108008 : Winning 28 0x2006400040 0x4040108008 :=
  nodePacked 41 0 false
    [(0xcdcddd8fb9af5d05, .force 7 52 (.force 13 49 (.force 9 57 (.fork 5 1 4)))),
    (0x20320010000020b2, .force 11 56 (.force 27 24 (.force 59 43 (.force 8 42 (.fork 9 10 57))))),
    (0x200, .force 7 52 (.force 28 19 (.force 24 27 (.force 56 11 (.force 8 40 (.force 49 13 (.force 59 42 (.force 57 58 (.force 53 61 (.fork 5 4 21)))))))))),
    (0x200000000000000, .force 13 49 (.force 11 56 (.force 7 52 (.force 45 33 (.force 61 29 (.force 1 21 (.fork 5 4 9))))))),
    (0x1000000000000000, .force 45 33 (.force 13 49 (.force 7 52 (.force 9 57 (.fork 5 1 4)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_6006200400_41001049000,
     True.intro⟩

end TicTacToe.Qubic
