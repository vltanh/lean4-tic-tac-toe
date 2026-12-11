module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_100008400000 : Winning 30 0x200003 0x100008400000 :=
  nodePacked 37 2 false
    [(0xddddcddfd59ddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2202220022022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100020000008 : Winning 30 0x200003 0x100020000008 :=
  nodePacked 37 2 false
    [(0x7bde6bdedbde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100020100000 : Winning 30 0x200003 0x100020100000 :=
  nodePacked 37 2 false
    [(0xdfddcdddddcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100020400000 : Winning 30 0x200003 0x100020400000 :=
  nodePacked 37 2 false
    [(0xc001840084018404, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x3fde6bdf5b9e7bd8, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100080000004 : Winning 30 0x200003 0x100080000004 :=
  nodePacked 25 3 false
    [(0xddddeddd5dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100080000008 : Winning 30 0x200003 0x100080000008 :=
  nodePacked 25 2 false
    [(0xddddeddd5dddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100080100000 : Winning 30 0x200003 0x100080100000 :=
  nodePacked 12 2 false
    [(0x7f77abbf5dcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100080400000 : Winning 30 0x200003 0x100080400000 :=
  nodePacked 25 2 false
    [(0xddddcddd0d9ddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222022250002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x200020020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100100000008 : Winning 30 0x200003 0x100100000008 :=
  nodePacked 25 2 false
    [(0xddddecccddddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2070000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20e0000000,
     True.intro⟩

public theorem win_200003_100100100000 : Winning 30 0x200003 0x100100100000 :=
  nodePacked 4 2 false
    [(0x7f77aaaafdcdeeec, .force 12 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x400402021100, .force 2 3 (.force 38 55 (.force 42 63 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15))))))),
    (0x88004000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x8000040000000000, .force 12 8 (.force 3 2 (.force 9 6 (.force 5 13 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200013_b00020000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200013_d00020000,
     True.intro⟩

public theorem win_200003_100100400000 : Winning 30 0x200003 0x100100400000 :=
  nodePacked 25 2 false
    [(0xddddecccdd9ddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000070000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10000e0000000,
     True.intro⟩

public theorem win_200003_101100000000 : Winning 30 0x200003 0x101100000000 :=
  nodePacked 40 2 false
    [(0x5fffe0eeffdffffc, .force 41 61 (.fork 42 43 63)),
    (0x2000020000000000, .force 63 42 (.force 3 2 (.force 23 43 (.fork 20 22 60)))),
    (0x80000c0000000000, .force 3 2 (.force 41 61 (.fork 60 20 22)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102000100000 : Winning 30 0x200003 0x102000100000 :=
  nodePacked 12 2 false
    [(0x7777ab9fddcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108000000004 : Winning 30 0x200003 0x108000000004 :=
  nodePacked 25 3 false
    [(0x7777eb3bddddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108000000008 : Winning 30 0x200003 0x108000000008 :=
  nodePacked 25 2 false
    [(0x7777ab3bddddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108000100000 : Winning 30 0x200003 0x108000100000 :=
  nodePacked 37 2 false
    [(0xdfddcd5dfdcddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108000400000 : Winning 30 0x200003 0x108000400000 :=
  nodePacked 25 2 false
    [(0xddddcd5ddd9ddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_110100000000 : Winning 30 0x200003 0x110100000000 :=
  nodePacked 36 2 false
    [(0xfff60ceff0ffff0, .force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x802000000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x4000000000000000, .force 41 61 (.force 3 2 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [2, 3, 20, 22, 23, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_100004404,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_1000000004404,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_2000004404,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_20000000004404,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_4004404,
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000))))),
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_80004404,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_210041_8000000000004404,
     True.intro⟩

public theorem win_200003_120000000100 : Winning 30 0x200003 0x120000000100 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x1020000010003ef0, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xefdfed97efdf4000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8028008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000028008000,
     True.intro⟩

public theorem win_200003_120000002000 : Winning 30 0x200003 0x120000002000 :=
  nodePacked 38 2 false
    [(0x7777a9bfddddceec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000100000 : Winning 30 0x200003 0x120000100000 :=
  nodePacked 38 2 false
    [(0x7777a9bfddcdeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 9 6 (.force 5 13 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000800000 : Winning 30 0x200003 0x120000800000 :=
  nodePacked 38 2 false
    [(0x7777a93fdd5dee6c, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8002000190, .force 3 2 (.force 42 63 (.force 34 46 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))))),
    (0x400020001000, .force 55 4 (.force 3 2 (.force 63 42 (.force 51 59 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))),
    (0x8000000000020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 51 25 (.force 9 6 (.force 5 13 (.force 37 53 (.force 39 36 (.fork 15 10 27))))))))),
    (0x40000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 9 6 (.fork 13 5 37)))))))),
    (0x8000000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 63 42 (.force 29 46 (.force 9 6 (.force 5 13 (.force 53 37 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))))),
    (0x880000000000000, .force 3 2 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120008000000 : Winning 30 0x200003 0x120008000000 :=
  nodePacked 38 2 false
    [(0x7777a93fd5dd6eec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888008020029110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x2000000, .force 3 2 (.force 42 63 (.force 34 46 (.force 17 51 (.force 33 49 (.force 48 18 (.fork 32 16 35))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120020000000 : Winning 30 0x200003 0x120020000000 :=
  nodePacked 38 2 false
    [(0x7d77a9bbddddecec, .force 4 55 (.force 12 8 (.force 51 25 (.force 42 63 (.fork 34 17 46))))),
    (0x288000002020310, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x1000, .force 4 55 (.force 2 3 (.force 42 63 (.force 46 34 (.force 22 62 (.force 6 54 (.force 5 7 (.fork 10 14 15)))))))),
    (0x8000440400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120080000000 : Winning 30 0x200003 0x120080000000 :=
  nodePacked 38 2 false
    [(0x7777a9bf5dddeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120100000000 : Winning 30 0x200003 0x120100000000 :=
  nodePacked 38 2 false
    [(0x7777a8aeddddeeec, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x8000440000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8008000800080,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_88008000800000,
     True.intro⟩

public theorem win_200003_128000000000 : Winning 30 0x200003 0x128000000000 :=
  nodePacked 38 2 false
    [(0x7777e03bddddeeec, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x888010022021110, .force 2 3 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0x80000c0400000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000000100 : Winning 30 0x200003 0x140000000100 :=
  nodePacked 25 2 false
    [(0xddfdc9dddddddcdc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2002200000020, .force 17 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 51 34 (.fork 60 22 54)))))),
    (0x2200220000002200, .force 17 29 (.force 3 2 (.force 51 34 (.force 38 12 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 9 57 (.force 12 6 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140000002000 : Winning 30 0x200003 0x140000002000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff0ebd0fd98dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e00060000, .force 16 32 (.force 26 31 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x4002002000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140002000000 : Winning 30 0x200003 0x140002000000 :=
  nodePacked 48 2 false
    [(0x4000000400400004, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x200040008, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 41 (.force 57 49 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0xb7f4e9b0fd90fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x24000080000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_4842000000000,
     True.intro⟩

public theorem win_200003_140008000000 : Winning 30 0x200003 0x140008000000 :=
  nodePacked 37 2 false
    [(0xddddc9dfd5dddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140020000000 : Winning 30 0x200003 0x140020000000 :=
  nodePacked 37 2 false
    [(0xd7ddc9dddddddcdc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x822000002020320, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140080000000 : Winning 30 0x200003 0x140080000000 :=
  nodePacked 37 2 false
    [(0xddddc9df5ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140100000000 : Winning 30 0x200003 0x140100000000 :=
  nodePacked 37 2 false
    [(0xddddc8cedddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000008880000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000088800000,
     True.intro⟩

public theorem win_200003_148000000000 : Winning 30 0x200003 0x148000000000 :=
  nodePacked 37 2 false
    [(0xddddc95fdddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000000100 : Winning 30 0x200003 0x180000000100 :=
  nodePacked 37 2 false
    [(0x7bde63df7bde70dc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20040000000e20, .force 41 61 (.force 3 2 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 16 31 32)))))),
    (0x8401800084018000, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000002000 : Winning 30 0x200003 0x180000002000 :=
  nodePacked 48 2 false
    [(0x7bde62ce7bde0fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842005308400d020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180002000000 : Winning 30 0x200003 0x180002000000 :=
  nodePacked 48 2 false
    [(0x7bde62ce79de7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420053084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x800100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180008000000 : Winning 30 0x200003 0x180008000000 :=
  nodePacked 11 2 false
    [(0xc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x7bde63df73de3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))),
    (0x42084200000c4e0, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8001000084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180020000000 : Winning 30 0x200003 0x180020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xfff0e7f0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180080000000 : Winning 30 0x200003 0x180080000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xffffe7ff7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180100000000 : Winning 30 0x200003 0x180100000000 :=
  nodePacked 25 2 false
    [(0xdddde4ccdddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_800070000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000e0000000,
     True.intro⟩

public theorem win_200003_188000000000 : Winning 30 0x200003 0x188000000000 :=
  nodePacked 37 2 false
    [(0xdfdd4555fddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 42 63 (.fork 32 16 47)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [35, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_808808000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_880808000000,
     True.intro⟩

public theorem win_200003_200000000108 : Winning 30 0x200003 0x200000000108 :=
  nodePacked 51 2 false
    [(0x57779bbbddddcee4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001010, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422022000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56))))))),
    (0x2000000000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.fork 25 13 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000002008 : Winning 30 0x200003 0x200000002008 :=
  nodePacked 12 2 false
    [(0x5f779bb7ddd5cee4, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 60 62 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 5 53 (.force 15 10 (.fork 48 24 26))))))))))))),
    (0x88404002020000, .force 63 42 (.force 61 41 (.force 60 62 (.force 40 20 (.force 44 28 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))))),
    (0x820080000, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 41 (.force 63 46 (.force 60 62 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 53 5 (.fork 48 24 58))))))))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000001080,
     True.intro⟩

public theorem win_200003_200000100100 : Winning 30 0x200003 0x200000100100 :=
  nodePacked 15 2 false
    [(0x7bdedbde7bce7adc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000102000 : Winning 30 0x200003 0x200000102000 :=
  nodePacked 29 2 false
    [(0x7f770bbfddcdceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x88904000000110, .force 41 61 (.force 3 2 (.force 25 17 (.force 63 42 (.force 9 57 (.fork 12 6 46)))))),
    (0x8000440000001000, .force 17 25 (.force 41 61 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))),
    (0x2020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 63 42 (.force 23 43 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000400100 : Winning 30 0x200003 0x200000400100 :=
  nodePacked 37 2 false
    [(0xcddddddddd9dded4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3202020222022008, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000402000 : Winning 30 0x200003 0x200000402000 :=
  nodePacked 25 2 false
    [(0x8104000000004, .force 42 63 (.force 29 17 (.force 41 61 (.force 59 8 (.force 43 40 (.force 57 9 (.force 56 58 (.fork 11 26 27)))))))),
    (0x3f770bbfdd9dcee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080c40000001110, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x20020000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000800004 : Winning 30 0x200003 0x200000800004 :=
  nodePacked 25 3 false
    [(0xddfddddddd5dddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000802000 : Winning 30 0x200003 0x200000802000 :=
  nodePacked 29 2 false
    [(0x30000b000050000c, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x4fffd0ffdf0fdff0, .force 41 61 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43))))),
    (0x8000040000000000, .force 17 25 (.force 51 34 (.force 3 2 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000900000 : Winning 30 0x200003 0x200000900000 :=
  nodePacked 25 2 false
    [(0xdddddddddd4ddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000c00000 : Winning 30 0x200003 0x200000c00000 :=
  nodePacked 25 2 false
    [(0xdddddddddd1ddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002000008 : Winning 30 0x200003 0x200002000008 :=
  nodePacked 48 2 false
    [(0x73dedbde79de7ad4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x180018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0xc20002000000500, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 42 63 (.fork 40 20 43))))))),
    (0x4000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 57 49 (.force 63 58 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002100000 : Winning 30 0x200003 0x200002100000 :=
  nodePacked 15 2 false
    [(0x7bdedbde79ce7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002400000 : Winning 30 0x200003 0x200002400000 :=
  nodePacked 37 2 false
    [(0x7bde5bdf69967bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 48 58 (.force 60 62 (.force 2 3 (.force 52 56 (.fork 54 51 55))))))))),
    (0x8401800084010000, .force 61 41 (.force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001800,
     True.intro⟩

public theorem win_200003_200020000008 : Winning 30 0x200003 0x200020000008 :=
  nodePacked 15 2 false
    [(0x4bde59dd5b9a7bd4, .force 61 41 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 12 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))))))))),
    (0x9400860284450000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x2000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 27 11 (.force 51 39 (.force 34 17 (.force 38 46 (.force 44 35 (.force 60 28 (.force 57 54 (.force 56 58 (.force 48 52 (.force 16 32 (.force 31 26 (.force 50 49 (.force 2 18 (.force 23 19 (.fork 22 20 62))))))))))))))))))))))),
    (0x1000000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 25 49 (.fork 42 59 63))))))),
    (0x20000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 10 (.force 13 9 (.force 12 14 (.force 25 49 (.force 27 24 (.fork 51 38 39))))))))))]
    [5, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_200020000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000200020000008,
     True.intro⟩

public theorem win_200003_200020400000 : Winning 30 0x200003 0x200020400000 :=
  nodePacked 48 2 false
    [(0x4000040000000004, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x1bdedbde5b9e5bd8, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420002080008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100012000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x4000000, .force 32 16 (.force 2 3 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000002000000,
     True.intro⟩

public theorem win_200003_200020800000 : Winning 30 0x200003 0x200020800000 :=
  nodePacked 13 2 false
    [(0x70000b000050000c, .force 5 9 (.force 37 53 (.force 15 10 (.force 26 48 (.force 63 42 (.fork 31 16 47)))))),
    (0xfffd0ffdf0fdff0, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 5 9 (.force 37 53 (.force 15 10 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200080000004 : Winning 30 0x200003 0x200080000004 :=
  nodePacked 25 3 false
    [(0xdddddddd5dddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200080000008 : Winning 30 0x200003 0x200080000008 :=
  nodePacked 51 2 false
    [(0x7777dbbb5dddeee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 53 49 (.force 59 55 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200080100000 : Winning 30 0x200003 0x200080100000 :=
  nodePacked 25 2 false
    [(0xdddddddd5dcddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200080400000 : Winning 30 0x200003 0x200080400000 :=
  nodePacked 25 2 false
    [(0xdddddddd0d9ddddc, .force 41 61 (.force 9 57 (.force 17 29 (.force 13 5 (.fork 49 33 37))))),
    (0x2222022250002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200100000008 : Winning 30 0x200003 0x200100000008 :=
  nodePacked 12 2 false
    [(0x77779bbafdddeee4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x10, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.force 16 31 (.force 24 27 (.force 48 36 (.fork 53 37 58))))))))))))),
    (0x100, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.force 5 13 (.force 15 10 (.force 38 51 (.force 4 55 (.force 35 44 (.force 47 31 (.force 39 43 (.fork 37 36 53))))))))))))),
    (0x800400002020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x88004400000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
