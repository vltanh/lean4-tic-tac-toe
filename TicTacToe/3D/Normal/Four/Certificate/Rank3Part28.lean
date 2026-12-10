module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1009_8088000000000000 : Winning 30 0x1009 0x8088000000000000 :=
  nodePacked 59 1 false
    [(0x6, .force 9 6 (.force 8 4 (.force 42 25 (.force 10 11 (.force 58 26 (.force 56 57 (.force 24 40 (.force 48 36 (.force 33 18 (.force 32 16 (.force 37 47 (.force 41 45 (.fork 60 22 52))))))))))))),
    (0xe4e0, .force 8 4 (.force 42 25 (.force 2 1 (.force 22 62 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 24 48 56))))))))),
    (0x7777ffffffff0800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [4, 8, 9] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_204600000_222040000000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_204600000_222000040000,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_204600000_222000010000,
     True.intro⟩

public theorem win_1009_8880000000000000 : Winning 30 0x1009 0x8880000000000000 :=
  nodePacked 51 1 false
    [(0x1000000070002, .force 35 19 (.force 38 25 (.force 41 44 (.force 6 9 (.fork 22 54 60))))),
    (0x700000004, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x30720000fff0a0f0, .force 35 19 (.force 34 17 (.force 33 32 (.force 2 1 (.fork 18 48 50))))),
    (0x4704fff000004f00, .force 19 35 (.force 17 34 (.force 18 16 (.force 1 2 (.fork 33 48 49))))),
    (0x80000, .force 9 6 (.force 8 4 (.force 1 2 (.force 5 13 (.fork 10 11 15))))),
    (0x800000000, .force 6 9 (.force 4 8 (.force 2 1 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028_40004000001 : Winning 30 0x1028 0x40004000001 :=
  nodePacked 63 1 false
    [(0x7067704670676006, .force 23 43 (.force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xb980b980b980990, .force 29 46 (.force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x2100000000, .force 29 46 (.force 9 6 (.force 13 1 (.force 45 61 (.force 15 14 (.force 30 60 (.fork 31 28 47))))))),
    (0x800000000000, .force 23 43 (.force 6 9 (.force 7 4 (.force 39 55 (.force 29 46 (.force 15 11 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 27 19 51)))))))))))]
    [6, 9, 10, 15, 31, 58] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_9000020000002000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_9000020000002000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_b000020000000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_9000020000200000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_9000020000800000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_d000020000000000,
     True.intro⟩

public theorem win_1028_40004000040 : Winning 30 0x1028 0x40004000040 :=
  nodePacked 10 0 false
    [(0x77f0220f9df0014, .force 15 0 (.force 11 7 (.force 9 8 (.fork 13 1 14)))),
    (0xf880f9df02204080, .force 0 15 (.force 8 4 (.force 9 11 (.fork 1 13 2))))]
    [0, 15, 1, 13, 8, 11, 9] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1428_2000200041,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1428_2000200041,
     moveForcesPacked 0 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1429_2000208140),
     moveForcesPacked 15 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1429_2000208140),
     moveForcesPacked 0 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1429_2000208042),
     moveForcesPacked 15 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1429_2000208042),
     moveForcesPacked 0 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1429_2000208240),
     True.intro⟩

public theorem win_1028_40004000400 : Winning 30 0x1028 0x40004000400 :=
  nodePacked 58 0 false
    []
    [0, 15, 1, 4, 7, 13, 8, 2, 11, 14, 6, 9, 16, 47, 17, 20, 39, 45, 18, 24, 43, 46, 19, 28, 35, 44, 21, 37, 22, 25, 38, 41, 23, 29, 33, 36, 27, 30, 34, 40, 31, 32, 48, 63, 49, 52, 55, 61, 50, 56, 59, 62, 51, 60, 53, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000210001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000210001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000810001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000810001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000810001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000810001,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182d80000_1000018250001))),
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182d80000_1000018250001))),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182d80000_1000018250001))),
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182d80000_1000018250001))),
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000090001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000090001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010401,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010401,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010801,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010801,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010801,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010801,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010005,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010005,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010005,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010005,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010041,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010041,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010041,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010041,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000018001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000018001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010009,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010009,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010009,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010009,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010081,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010081,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010081,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010081,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010003,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1000000010003,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000000010003,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010003,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1000000010021,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000000010021,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1002000010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1002000010001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1008000010001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1008000010001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182400000_1008000010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1008000010001,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182d80000_1010018210001))),
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_182d80000_1010018210001))),
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182d80000_1010018210001))),
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 0 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182d80000_1010018210001))),
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1004000010001,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_182400000_1004000010001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1800000010001,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182400000_1000800010001,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182400000_1000800010001,
     True.intro⟩

public theorem win_1028_1040000000001 : Winning 30 0x1028 0x1040000000001 :=
  nodePacked 63 1 false
    [(0x7466704674666006, .force 23 43 (.force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xb980b980b980990, .force 29 46 (.force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x800000000400, .force 46 29 (.force 9 6 (.force 13 1 (.force 14 15 (.force 62 30 (.force 60 61 (.force 41 22 (.force 25 57 (.force 38 51 (.fork 44 28 35)))))))))),
    (0x2000000000, .force 29 46 (.force 9 6 (.force 13 1 (.force 45 61 (.force 15 14 (.force 30 60 (.fork 31 28 47)))))))]
    [6, 9, 15, 16, 31, 32] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_1000060000002000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_1000060000002000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_1000060000200000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_10000e0000000000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_1000060000800000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_1000070000000000,
     True.intro⟩

public theorem win_1028_1040000000040 : Winning 30 0x1028 0x1040000000040 :=
  nodePacked 0 1 false
    [(0xbffefbffffbf0990, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x4000000000404000, .force 8 4 (.force 10 15 (.force 9 11 (.fork 1 2 13))))]
    [1, 2, 9, 10, 13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1040000000042,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_8000000004004442)),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_8000000004000642)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1040000000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1040000000280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1040000008040,
     True.intro⟩

public theorem win_1028_1040000000400 : Winning 30 0x1028 0x1040000000400 :=
  nodePacked 26 0 false
    [(0x8db02806c0af0991, .force 9 6 (.force 13 1 (.force 14 15 (.force 38 50 (.force 25 51 (.force 49 37 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0x6006419039106006, .force 6 9 (.force 7 4 (.force 11 15 (.force 41 56 (.force 22 60 (.force 52 37 (.force 38 54 (.force 35 44 (.fork 51 25 19))))))))),
    (0x802100000000, .force 6 9 (.force 7 4 (.force 11 15 (.force 41 56 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 27 24 (.force 43 59 (.force 63 23 (.force 29 46 (.force 21 17 (.fork 61 1 62)))))))))))))),
    (0x200000000000000, .force 6 9 (.force 7 4 (.force 11 15 (.force 41 56 (.force 22 60 (.force 52 37 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))))),
    (0x40000000000000, .force 9 6 (.force 13 1 (.force 14 15 (.force 38 50 (.force 25 51 (.force 49 37 (.force 41 57 (.force 60 22 (.fork 44 28 35)))))))))]
    [6, 9, 15, 22, 25, 35, 44, 38, 41, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000002000000060,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000002000000021,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000002000400020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000002000400020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000002800000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000002800000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000006000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000006000000020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8008002000000020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8008002000000020,
     True.intro⟩

public theorem win_1028_1040000008000 : Winning 30 0x1028 0x1040000008000 :=
  nodePacked 37 0 false
    [(0x8d9099918cb50c95, .force 9 6 (.force 13 1 (.force 25 49 (.force 41 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x6006600e61026102, .force 6 9 (.force 7 4 (.force 22 52 (.force 38 54 (.force 60 41 (.force 28 44 (.fork 25 19 51))))))),
    (0x1200020000480000, .force 6 9 (.force 4 7 (.force 0 8 (.force 21 53 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 13 (.fork 1 2 33))))))))),
    (0x48004012000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.fork 4 8 36))))))))),
    (0x20000000000000, .force 6 9 (.force 7 4 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000000004000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000000004000041,
     True.intro⟩

public theorem win_1028_400040004000000 : Winning 30 0x1028 0x400040004000000 :=
  nodePacked 10 0 false
    [(0x1, .force 9 6 (.force 11 8 (.force 13 1 (.fork 15 7 14)))),
    (0x8000, .force 9 6 (.force 8 11 (.force 1 13 (.fork 0 4 2)))),
    (0x6f002088cf0202, .force 15 0 (.force 7 11 (.force 14 13 (.fork 6 2 4)))),
    (0x310000073100050, .force 15 0 (.force 13 14 (.force 11 7 (.fork 9 8 1)))),
    (0x8800a8e00000080, .force 0 15 (.force 1 2 (.force 8 4 (.fork 9 11 13)))),
    (0xf000f15100202000, .force 0 15 (.force 4 8 (.force 2 1 (.fork 6 14 7)))),
    (0x4, .force 15 0 (.force 7 11 (.force 14 13 (.fork 6 4 9)))),
    (0x100, .force 15 0 (.force 13 14 (.force 11 7 (.fork 9 1 6)))),
    (0x800, .force 0 15 (.force 1 2 (.force 8 4 (.fork 9 13 6)))),
    (0x4000, .force 0 15 (.force 4 8 (.force 2 1 (.fork 6 7 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240002 : Winning 30 0x21001 0x240002 :=
  nodePacked 48 2 false
    [(0xceeeeceefec8eeec, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x1000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x1000000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 60 57 (.force 52 56 (.fork 53 55 63)))))))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_204210000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_280210000,
     True.intro⟩

public theorem win_21001_240004 : Winning 30 0x21001 0x240004 :=
  nodePacked 48 1 false
    [(0xeeeaeeeafec8eeea, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 10 58 (.force 9 11 (.force 3 6 (.force 35 19 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0x4000000000000, .force 34 51 (.force 16 32 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_700200000,
     True.intro⟩

public theorem win_21001_240008 : Winning 30 0x21001 0x240008 :=
  nodePacked 48 1 false
    [(0xeeeeeceefe88eee6, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110130100510110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x1000000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 60 57 (.force 52 56 (.fork 53 55 63)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240010 : Winning 30 0x21001 0x240010 :=
  nodePacked 38 1 false
    [(0xfff7ffbbfdd9efee, .fork 51 25 34)]
    [25, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_204008008_22000020800,
     transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_204008008_20000060800,
     transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_204008008_1020000020800,
     True.intro⟩

public theorem win_21001_240020 : Winning 30 0x21001 0x240020 :=
  nodePacked 48 1 false
    [(0xeeceeecefec8eece, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x1000000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 60 57 (.force 52 56 (.fork 53 55 63)))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_200700000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_200b00000,
     True.intro⟩

public theorem win_21001_240040 : Winning 30 0x21001 0x240040 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec8eeae, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 10 58 (.force 11 9 (.force 41 56 (.force 40 43 (.force 35 44 (.force 3 19 (.fork 60 20 22)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240080 : Winning 30 0x21001 0x240080 :=
  nodePacked 48 1 false
    [(0xeefeeeeeeec8ee6e, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 36 24 (.fork 37 15 39)))))),
    (0x1001000000, .force 34 51 (.force 32 16 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240100 : Winning 30 0x21001 0x240100 :=
  nodePacked 3 1 false
    [(0xe7b3e9b3ed91ecb2, .force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0x40, .force 1 2 (.force 49 33 (.force 51 34 (.force 50 48 (.force 25 38 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x200, .force 2 1 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 10 14 (.force 42 62 (.force 43 40 (.force 39 47 (.fork 15 5 27)))))))))))),
    (0x1840160010480000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 51 34 (.force 50 48 (.fork 25 37 38))))))),
    (0x800000000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.force 7 4 (.force 51 34 (.force 38 25 (.force 22 54 (.force 37 52 (.force 36 39 (.force 42 62 (.force 48 24 (.fork 32 16 47))))))))))))),
    (0x4000000000000, .force 2 1 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))))]
    [2, 25, 34, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_240104,
     moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200048009_1000004420800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_400240100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_4000240100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_8000000240100,
     True.intro⟩

public theorem win_21001_240200 : Winning 30 0x21001 0x240200 :=
  nodePacked 48 1 false
    [(0xeefeeeeeeec8ecee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 57 60 (.force 59 56 (.fork 63 53 55)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240400 : Winning 30 0x21001 0x240400 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeec8e0ee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110b10, .force 44 28 (.force 51 34 (.force 38 25 (.force 41 35 (.force 54 57 (.fork 22 3 6)))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240800 : Winning 30 0x21001 0x240800 :=
  nodePacked 48 1 false
    [(0xeefeeeeeeec8e6ee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 36 24 (.fork 37 15 39)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 60 57 (.force 52 56 (.fork 53 55 63)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_242000 : Winning 30 0x21001 0x242000 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeec8ceee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 44 28 (.force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.fork 41 3 35)))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_244000 : Winning 30 0x21001 0x244000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec8aeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x10, .force 32 16 (.force 36 24 (.force 44 40 (.force 28 60 (.force 34 51 (.force 35 33 (.force 38 41 (.force 37 39 (.fork 42 46 47))))))))),
    (0x1110110100110100, .force 51 34 (.force 25 38 (.force 24 36 (.force 26 27 (.force 37 15 (.fork 49 13 50)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_248000 : Winning 30 0x21001 0x248000 :=
  nodePacked 60 1 false
    [(0xeeeeeeefeec86eee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 44 28 (.force 51 34 (.force 38 25 (.force 41 35 (.force 54 57 (.fork 22 3 6)))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_250000 : Winning 30 0x21001 0x250000 :=
  nodePacked 60 1 false
    [(0xee6eeeae6a08eeee, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x190011101900110, .force 51 34 (.force 54 57 (.force 38 25 (.force 22 6 (.force 41 3 (.fork 44 28 35)))))),
    (0x4000400000, .force 4 8 (.force 20 40 (.force 52 36 (.force 56 48 (.force 44 28 (.force 51 34 (.force 57 54 (.force 59 58 (.force 63 55 (.force 46 29 (.force 45 47 (.force 30 15 (.fork 62 14 61))))))))))))),
    (0x10000000, .force 4 8 (.force 51 34 (.force 25 38 (.force 57 54 (.force 9 41 (.force 6 3 (.force 5 7 (.force 15 10 (.fork 13 1 14))))))))),
    (0x1100000000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [26, 31] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_20200200002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_2000000200200002,
     True.intro⟩

public theorem win_21001_2c0000 : Winning 30 0x21001 0x2c0000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeefec0eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x1000000000, .force 32 16 (.force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 42 47 (.force 58 10 (.force 54 62 (.force 60 57 (.force 52 56 (.fork 53 55 63)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_340000 : Winning 30 0x21001 0x340000 :=
  nodePacked 15 1 false
    [(0x6aca, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59))))))),
    (0xffffffffff090004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x530, .force 14 13 (.force 51 34 (.force 38 25 (.force 50 26 (.force 49 48 (.force 1 33 (.force 3 2 (.force 6 9 (.force 22 54 (.force 35 19 (.fork 41 44 60)))))))))))]
    [22, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_740000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_b40000,
     True.intro⟩

public theorem win_21001_640000 : Winning 30 0x21001 0x640000 :=
  nodePacked 15 1 false
    [(0x7fa, .force 51 34 (.force 38 25 (.force 39 27 (.force 14 13 (.force 37 36 (.fork 26 48 50)))))),
    (0x2000020000000004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0xdffffdffbb090800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))),
    (0x6000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [20, 23, 26, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_740000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_e40000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_4640000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_40640000,
     True.intro⟩

public theorem win_21001_a40000 : Winning 30 0x21001 0xa40000 :=
  nodePacked 20 1 false
    [(0xefeeeeeefe48eeee, .force 4 8 (.force 36 52 (.force 48 24 (.force 40 60 (.fork 32 16 44))))),
    (0x11001101010110, .force 51 34 (.force 38 25 (.force 60 40 (.force 54 57 (.force 22 6 (.force 44 28 (.fork 41 3 35))))))),
    (0x1000110000000000, .force 4 8 (.force 36 52 (.force 51 34 (.force 38 25 (.force 39 37 (.force 15 27 (.force 5 10 (.force 13 14 (.force 9 1 (.fork 6 3 7))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_1240000 : Winning 30 0x21001 0x1240000 :=
  nodePacked 3 1 false
    [(0x10001000000cdb2, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 22 54 60)))))),
    (0x4, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 49 33 (.force 51 34 (.force 50 48 (.force 35 19 (.force 38 25 (.force 26 14 (.force 41 44 (.force 42 58 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0x240, .force 2 1 (.force 51 34 (.force 19 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59))))))),
    (0xfefffefffed92000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_2240000 : Winning 30 0x21001 0x2240000 :=
  nodePacked 32 1 false
    [(0xefeeeeee60c8eeee, .force 48 16 (.force 36 24 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x10, .force 48 16 (.force 36 24 (.force 44 40 (.force 34 51 (.force 35 33 (.force 38 41 (.force 42 46 (.fork 37 39 47)))))))),
    (0x101011109d110000, .force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))))]
    [8, 48] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21005_202200100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21005_202200008,
     True.intro⟩

public theorem win_21001_4240000 : Winning 30 0x21001 0x4240000 :=
  nodePacked 60 1 false
    [(0xeeeeeeef2a88eeee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011000100110, .force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.force 44 28 (.fork 41 3 35)))))),
    (0x100011000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [16, 22, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_20200200002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_22200200000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_220200200000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_2000020200200000,
     True.intro⟩

public theorem win_21001_8240000 : Winning 30 0x21001 0x8240000 :=
  nodePacked 48 1 false
    [(0xeefeeeeee6c8eeee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100110110110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.fork 37 15 39)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_10240000 : Winning 30 0x21001 0x10240000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeeeec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x1000000, .force 4 8 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 36 39 (.force 32 16 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x1000000000, .force 8 4 (.force 32 16 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_20240000 : Winning 30 0x21001 0x20240000 :=
  nodePacked 48 1 false
    [(0xeeeeeeeedec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_40240000 : Winning 30 0x21001 0x40240000 :=
  nodePacked 15 1 false
    [(0x4000400000000ffa, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0xbfffbfffbb990004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [22, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_40640000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_44240000,
     True.intro⟩

public theorem win_21001_80240000 : Winning 30 0x21001 0x80240000 :=
  nodePacked 60 1 false
    [(0xeeeeeeef6ac8eeee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001100110, .force 44 28 (.force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.fork 41 3 35)))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [16, 26] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_2000000200200002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29001_2000020200200000,
     True.intro⟩

public theorem win_21001_100240000 : Winning 30 0x21001 0x100240000 :=
  nodePacked 15 1 false
    [(0xff2, .force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.force 26 48 (.fork 14 13 50)))))),
    (0xfffffffeffd90004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6008, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200200008 : Winning 30 0x21001 0x200200008 :=
  nodePacked 48 1 false
    [(0xeeeeececfe8ceee6, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110130000510110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 51 34 (.force 49 50 (.force 25 38 (.force 37 13 (.force 42 47 (.fork 8 4 59)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_1000000240004,
     True.intro⟩

public theorem win_21001_200200040 : Winning 30 0x21001 0x200200040 :=
  nodePacked 48 1 false
    [(0xeeeeeeecfecceeae, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110000110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 51 34 (.force 49 50 (.force 25 38 (.force 37 13 (.force 42 47 (.fork 8 4 59))))))),
    (0x100000000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.force 19 18 (.force 51 34 (.force 35 3 (.force 50 49 (.force 38 25 (.force 41 44 (.force 26 14 (.force 42 43 (.force 10 58 (.fork 15 5 37)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200200080 : Winning 30 0x21001 0x200200080 :=
  nodePacked 3 1 false
    [(0xed36, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))))),
    (0xfffffffdffdd0000, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200200400 : Winning 30 0x21001 0x200200400 :=
  nodePacked 60 1 false
    [(0xeeeeeeedeecce0ee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x11011001110110, .force 44 28 (.force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.fork 41 3 35)))))),
    (0x100000000000a00, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200200800 : Winning 30 0x21001 0x200200800 :=
  nodePacked 15 1 false
    [(0x20000200000007fe, .force 14 13 (.force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0x6000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59))))))),
    (0xdffffdfdffdd0000, .force 4 8 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200204000 : Winning 30 0x21001 0x200204000 :=
  nodePacked 60 1 false
    [(0xeeeeeeedeeccaeee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x111011001110110, .force 44 28 (.force 51 34 (.force 54 57 (.force 38 25 (.force 22 6 (.fork 41 3 35)))))),
    (0x100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200208000 : Winning 30 0x21001 0x200208000 :=
  nodePacked 60 1 false
    [(0xeeeeeeedeecc6eee, .force 4 8 (.force 20 40 (.force 36 52 (.force 28 44 (.fork 24 16 48))))),
    (0x110011001110110, .force 51 34 (.force 38 25 (.force 54 57 (.force 22 6 (.force 41 3 (.fork 44 28 35)))))),
    (0x1100010000000, .force 40 20 (.force 51 34 (.force 25 38 (.force 57 54 (.force 41 9 (.force 42 43 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200240000 : Winning 30 0x21001 0x200240000 :=
  nodePacked 3 1 false
    [(0xcdb2, .force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.fork 6 9 54)))))),
    (0x40, .force 2 1 (.force 4 8 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 42 62 (.force 43 40 (.force 39 47 (.force 15 27 (.force 7 11 (.fork 23 55 63))))))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))))),
    (0xfffffffdffd92000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_200240004,
     True.intro⟩

public theorem win_21001_200280000 : Winning 30 0x21001 0x200280000 :=
  nodePacked 15 1 false
    [(0xffa, .force 14 13 (.force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.fork 26 48 50)))))),
    (0xfffffffdffd50004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_200600000 : Winning 30 0x21001 0x200600000 :=
  nodePacked 15 1 false
    [(0x20000200000007fa, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 26 50 (.fork 37 36 48)))))),
    (0x6004, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59))))))),
    (0xdffffdfdff0d0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_200700000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29001_200e00000,
     True.intro⟩

public theorem win_21001_200a00000 : Winning 30 0x21001 0x200a00000 :=
  nodePacked 3 1 false
    [(0xed36, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0xfffffffdff0d0080, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [20, 22] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_200b00000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_200e00000,
     True.intro⟩

public theorem win_21001_204200000 : Winning 30 0x21001 0x204200000 :=
  nodePacked 3 1 false
    [(0x100200000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0xfffeffdd7bdc2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_204210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_284200000,
     True.intro⟩

public theorem win_21001_208200000 : Winning 30 0x21001 0x208200000 :=
  nodePacked 3 1 false
    [(0x8000000000ed36, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0x4000000240, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))))),
    (0xff7fffbdf7dd0080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_240200000 : Winning 30 0x21001 0x240200000 :=
  nodePacked 3 1 false
    [(0x8000000000ed36, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x4000000240, .force 2 1 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))))),
    (0xff7fffbdbfdd0080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_280200000 : Winning 30 0x21001 0x280200000 :=
  nodePacked 3 1 false
    [(0x800080000000cdb6, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 41 60 (.fork 35 19 44)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0x7fff7ffd7bdc2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [16, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_280210000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21009_284200000,
     True.intro⟩

public theorem win_21001_400240000 : Winning 30 0x21001 0x400240000 :=
  nodePacked 48 1 false
    [(0xeeeaeeeafec8eeea, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x100000000000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x10000000000000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x100000000000000, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))]
    [2, 4, 8, 16, 20, 24, 32, 36, 40, 50, 60] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_700200000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200100,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200020,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200200,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200004,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200040,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600200400,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_e00200000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_600208000,
     True.intro⟩

public theorem win_21001_800240000 : Winning 30 0x21001 0x800240000 :=
  nodePacked 15 1 false
    [(0xffa, .force 51 34 (.force 38 25 (.force 39 27 (.force 37 36 (.force 14 13 (.fork 26 48 50)))))),
    (0xfffffff7ffd90004, .force 4 8 (.force 5 10 (.force 6 7 (.force 13 14 (.fork 9 1 3))))),
    (0x6000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_a00200000 : Winning 30 0x21001 0xa00200000 :=
  nodePacked 48 1 false
    [(0xeeeeeee0fecceeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110000100110, .force 32 16 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39))))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 51 34 (.force 50 49 (.force 38 25 (.force 37 39 (.fork 26 14 15)))))))))),
    (0x1001000000, .force 32 16 (.force 51 34 (.force 49 50 (.force 25 38 (.force 37 13 (.force 42 47 (.fork 8 4 59))))))),
    (0x400000000, .force 32 16 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))]
    [32] (by decide +kernel)
    ⟨moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_200048009_3000000420002),
     True.intro⟩

public theorem win_21001_8000240000 : Winning 30 0x21001 0x8000240000 :=
  nodePacked 48 1 false
    [(0xeeeeee6efec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x10, .force 32 16 (.force 36 24 (.force 44 40 (.force 51 34 (.force 50 49 (.force 38 25 (.force 41 35 (.force 26 14 (.force 56 11 (.fork 60 28 52)))))))))),
    (0x100, .force 16 32 (.force 24 36 (.force 28 20 (.force 44 60 (.force 51 34 (.force 50 49 (.force 38 25 (.force 14 26 (.force 13 15 (.force 35 41 (.force 3 19 (.force 1 2 (.fork 9 5 6))))))))))))),
    (0x10000, .force 8 4 (.force 24 36 (.force 56 40 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 41 11 (.force 44 35 (.fork 60 28 52))))))))))),
    (0x1110111001100000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))),
    (0x100000000, .force 4 8 (.force 36 24 (.force 52 20 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.force 22 7 (.force 54 6 (.fork 60 56 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_8200200000 : Winning 30 0x21001 0x8200200000 :=
  nodePacked 3 1 false
    [(0xa5b6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0xdffffd7dffdd0800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x2000020000004000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_40000240000 : Winning 30 0x21001 0x40000240000 :=
  nodePacked 48 1 false
    [(0xeefe6aceeec8eeee, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x1100910110110010, .force 36 24 (.force 51 34 (.force 38 25 (.force 50 49 (.force 37 39 (.fork 26 14 15)))))),
    (0x3001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_21009_40200200100,
     True.intro⟩

public theorem win_21001_80000240000 : Winning 30 0x21001 0x80000240000 :=
  nodePacked 48 1 false
    [(0xeeeee6eefec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39)))))),
    (0x1001000000, .force 32 16 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_80200200000 : Winning 30 0x21001 0x80200200000 :=
  nodePacked 3 1 false
    [(0xcdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0xfffff7fdffdd2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_400000240000 : Winning 30 0x21001 0x400000240000 :=
  nodePacked 48 1 false
    [(0xeeeeaeeefec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 36 24 (.force 51 34 (.force 38 25 (.force 37 39 (.force 50 49 (.fork 26 14 15)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_800000240000 : Winning 30 0x21001 0x800000240000 :=
  nodePacked 48 1 false
    [(0xeeee6eeefec8eeee, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 51 34 (.force 50 49 (.force 38 25 (.force 36 24 (.force 26 14 (.fork 37 15 39)))))),
    (0x1001000000, .force 32 16 (.force 8 4 (.force 34 51 (.force 33 35 (.force 1 49 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21001_800200200000 : Winning 30 0x21001 0x800200200000 :=
  nodePacked 3 1 false
    [(0x800000008000cdb6, .force 6 9 (.force 51 34 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))),
    (0x240, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0x7fff7ffd7fdd2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
