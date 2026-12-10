module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_80010100000 : Winning 30 0x200003 0x80010100000 :=
  nodePacked 16 2 false
    [(0x7bde73de0bce7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8020e4008020, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010400000 : Winning 30 0x200003 0x80010400000 :=
  nodePacked 25 2 false
    [(0xddcdf5ddcd9ddd5c, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x22320222000022a0, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80010800000 : Winning 30 0x200003 0x80010800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xfffff7ffef5f0080, .force 3 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80011000000 : Winning 30 0x200003 0x80011000000 :=
  nodePacked 16 2 false
    [(0x7bfe73de0ade7bdc, .force 26 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8020e4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 42 63 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80012000000 : Winning 30 0x200003 0x80012000000 :=
  nodePacked 22 2 false
    [(0x4, .force 20 23 (.force 60 40 (.fork 41 3 61))),
    (0xcffff5ffed9ffff0, .force 3 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 2 3 (.fork 42 62 63))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_221001_800000002000048,
     True.intro⟩

public theorem win_200003_80014000000 : Winning 30 0x200003 0x80014000000 :=
  nodePacked 25 2 false
    [(0xddfdd5dd09dddddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x22022222c0002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80018000000 : Winning 30 0x200003 0x80018000000 :=
  nodePacked 11 2 false
    [(0x12022002404040cc, .force 41 61 (.force 63 42 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0xcdddd5dda79f3310, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x20002000008420, .force 3 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x2000020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000004 : Winning 30 0x200003 0x80020000004 :=
  nodePacked 37 3 false
    [(0xdfddd5ddddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000010 : Winning 30 0x200003 0x80020000010 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xfff0f7f0dfd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 3 2 (.force 33 18 (.fork 37 5 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000020 : Winning 30 0x200003 0x80020000020 :=
  nodePacked 38 2 false
    [(0x7777b3bbddddeecc, .force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000001110, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))),
    (0x8808440402020000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020000400 : Winning 30 0x200003 0x80020000400 :=
  nodePacked 48 2 false
    [(0xe000e0006404c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0f7f0dfd8bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020004000 : Winning 30 0x200003 0x80020004000 :=
  nodePacked 15 2 false
    [(0x800000008003bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0xf7fff7ffd7df0000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020010000 : Winning 30 0x200003 0x80020010000 :=
  nodePacked 12 2 false
    [(0x7777b3bbddd0eeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800000000000110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0x80884444020e0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020020000 : Winning 30 0x200003 0x80020020000 :=
  nodePacked 15 2 false
    [(0x7fde70df5bdc7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8021872084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80030000000 : Winning 30 0x200003 0x80030000000 :=
  nodePacked 31 2 false
    [(0x7fde70574ace7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x2101a800000420, .force 41 61 (.force 26 16 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000840000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 23 27 (.force 22 20 (.fork 41 60 61)))))))),
    (0x5110000, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.force 15 47 (.force 7 11 (.force 37 52 (.fork 5 10 53)))))))),
    (0x20000000000, .force 26 16 (.force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000010 : Winning 30 0x200003 0x80040000010 :=
  nodePacked 37 2 false
    [(0xdfddd5ddbdddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000020 : Winning 30 0x200003 0x80040000020 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4f7f1bfd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000040 : Winning 30 0x200003 0x80040000040 :=
  nodePacked 37 2 false
    [(0xdfddd5ddbdddcd94, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2002220202023208, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000080 : Winning 30 0x200003 0x80040000080 :=
  nodePacked 37 2 false
    [(0xdfddd5ddbddddd5c, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000100 : Winning 30 0x200003 0x80040000100 :=
  nodePacked 37 2 false
    [(0xddddf0dd9ddddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20040000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202030222022000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000200 : Winning 30 0x200003 0x80040000200 :=
  nodePacked 37 2 false
    [(0xddddf0dd9ddddddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20040000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202030222022000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040000400 : Winning 30 0x200003 0x80040000400 :=
  nodePacked 25 2 false
    [(0xddddf5dd9dddd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040001000 : Winning 30 0x200003 0x80040001000 :=
  nodePacked 37 2 false
    [(0xddddf0dd9dddcddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20040000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202030222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040002000 : Winning 30 0x200003 0x80040002000 :=
  nodePacked 51 2 false
    [(0x3002a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xfff4f7d1bdd0dff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040004000 : Winning 30 0x200003 0x80040004000 :=
  nodePacked 25 2 false
    [(0x9dddb5dd9ddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044800000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444800000000000,
     True.intro⟩

public theorem win_200003_80040008000 : Winning 30 0x200003 0x80040008000 :=
  nodePacked 60 2 false
    [(0x40000c, .force 61 41 (.fork 63 42 62)),
    (0xcffff5ffbf9f7ff0, .force 41 61 (.fork 3 2 22)),
    (0x2000000000000000, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_408008004000000,
     True.intro⟩

public theorem win_200003_80040010000 : Winning 30 0x200003 0x80040010000 :=
  nodePacked 25 2 false
    [(0xddddf5dd9ddcdddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040020000 : Winning 30 0x200003 0x80040020000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xfffff7ffbfdd4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040040000 : Winning 30 0x200003 0x80040040000 :=
  nodePacked 26 2 false
    [(0x7bfe73de0bda7bdc, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400040000008420, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.fork 60 22 52)))))),
    (0x18021b0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 42 63 (.fork 10 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040080000 : Winning 30 0x200003 0x80040080000 :=
  nodePacked 25 2 false
    [(0xddddf5dd9dd5dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80041000000 : Winning 30 0x200003 0x80041000000 :=
  nodePacked 37 2 false
    [(0xdfddd5ddb0dddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x200222020a022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80042000000 : Winning 30 0x200003 0x80042000000 :=
  nodePacked 15 2 false
    [(0x7bde73df39de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80048000000 : Winning 30 0x200003 0x80048000000 :=
  nodePacked 11 2 false
    [(0x8c, .force 41 61 (.force 63 42 (.force 26 56 (.force 31 16 (.force 15 47 (.force 5 10 (.fork 37 48 53))))))),
    (0x5eff71ff33de7770, .force 3 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.force 63 42 (.force 53 58 (.fork 37 5 45))))))))),
    (0x8000840084010000, .force 3 2 (.force 15 7 (.force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))),
    (0x2100020000000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80050000000 : Winning 30 0x200003 0x80050000000 :=
  nodePacked 29 2 false
    [(0x3f77b0bf8dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080474000005110, .force 17 25 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 13 5 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80060000000 : Winning 30 0x200003 0x80060000000 :=
  nodePacked 31 2 false
    [(0x7fde70571bde7bdc, .force 26 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x2101a800000420, .force 41 61 (.force 26 16 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000840000008000, .force 16 26 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 23 27 (.force 22 20 (.fork 41 60 61)))))))),
    (0x4010000, .force 63 42 (.force 15 47 (.force 41 61 (.force 3 2 (.force 7 11 (.force 22 60 (.force 37 52 (.fork 5 10 53)))))))),
    (0x20000000000, .force 26 16 (.force 3 2 (.force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000010 : Winning 30 0x200003 0x80080000010 :=
  nodePacked 37 2 false
    [(0xdfddd5dd7dddddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080000020 : Winning 30 0x200003 0x80080000020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff0f7f17fd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080004000 : Winning 30 0x200003 0x80080004000 :=
  nodePacked 25 2 false
    [(0xddddf5dd5ddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080010000 : Winning 30 0x200003 0x80080010000 :=
  nodePacked 25 2 false
    [(0xddddf5dd5ddcdddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080020000 : Winning 30 0x200003 0x80080020000 :=
  nodePacked 15 2 false
    [(0x3adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0xfffff7ff7fdd4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80090000000 : Winning 30 0x200003 0x80090000000 :=
  nodePacked 29 2 false
    [(0x7f77b0bf4dddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080474000001110, .force 17 25 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x8000002020000, .force 61 41 (.force 13 45 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800c0000000 : Winning 30 0x200003 0x800c0000000 :=
  nodePacked 29 2 false
    [(0x3f77b0bf1dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080474000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x8000002020000, .force 3 2 (.force 61 41 (.force 13 45 (.force 9 5 (.force 12 6 (.fork 63 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000400 : Winning 30 0x200003 0x80100000400 :=
  nodePacked 25 2 false
    [(0xddddf5dcddddd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100004000 : Winning 30 0x200003 0x80100004000 :=
  nodePacked 12 2 false
    [(0x7777b3bafdddaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x800000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8088444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80110000000 : Winning 30 0x200003 0x80110000000 :=
  nodePacked 25 2 false
    [(0xdfddd0decddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80140000000 : Winning 30 0x200003 0x80140000000 :=
  nodePacked 25 2 false
    [(0xdddd71dc9ddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222822200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80200000400 : Winning 30 0x200003 0x80200000400 :=
  nodePacked 25 2 false
    [(0xdfddd0ddddddd9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022232000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80200004000 : Winning 30 0x200003 0x80200004000 :=
  nodePacked 12 2 false
    [(0x7777b3bdddddaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80210000000 : Winning 30 0x200003 0x80210000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xfffff7fdefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80240000000 : Winning 30 0x200003 0x80240000000 :=
  nodePacked 25 2 false
    [(0xcfddd0dd9ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302223200000a220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x40020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400002000 : Winning 30 0x200003 0x80400002000 :=
  nodePacked 37 2 false
    [(0x7bde73dafbde5bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8420800000010420, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x1040104008000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80402000000 : Winning 30 0x200003 0x80402000000 :=
  nodePacked 15 2 false
    [(0x7bde73db79de7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80410000000 : Winning 30 0x200003 0x80410000000 :=
  nodePacked 37 2 false
    [(0xdfddd5d9cddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80420000000 : Winning 30 0x200003 0x80420000000 :=
  nodePacked 37 2 false
    [(0xdfddd5d9dddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800004000 : Winning 30 0x200003 0x80800004000 :=
  nodePacked 25 2 false
    [(0xdddd7555dddd9ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40b00000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40e00000000000,
     True.intro⟩

public theorem win_200003_80810000000 : Winning 30 0x200003 0x80810000000 :=
  nodePacked 25 2 false
    [(0xdddd7555cddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [39, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b00000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e00000040000,
     True.intro⟩

public theorem win_200003_81000004000 : Winning 30 0x200003 0x81000004000 :=
  nodePacked 25 2 false
    [(0xddfdd5cddddd9ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81010000000 : Winning 30 0x200003 0x81010000000 :=
  nodePacked 25 2 false
    [(0xdfddd0cfcddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022230000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x42020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_81040000000 : Winning 30 0x200003 0x81040000000 :=
  nodePacked 25 2 false
    [(0xddddd5cd0ddddfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222220200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20b0020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82000004000 : Winning 30 0x200003 0x82000004000 :=
  nodePacked 12 2 false
    [(0x7777b39fddddaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82010000000 : Winning 30 0x200003 0x82010000000 :=
  nodePacked 12 2 false
    [(0x7777b39fcdddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82040000000 : Winning 30 0x200003 0x82040000000 :=
  nodePacked 12 2 false
    [(0x7777b39f9dddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_84010000000 : Winning 30 0x200003 0x84010000000 :=
  nodePacked 37 2 false
    [(0xdfddd59dcddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_88000004000 : Winning 30 0x200003 0x88000004000 :=
  nodePacked 35 2 false
    [(0x5777e133d5dda6ec, .force 41 61 (.force 63 42 (.force 38 44 (.force 55 4 (.force 51 59 (.force 17 34 (.fork 25 12 29))))))),
    (0x8880144008001910, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000422020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 12 8 (.fork 6 9 54))))))),
    (0x2000020000000000, .force 42 63 (.force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
