module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000001004 : Winning 30 0x200003 0x2000001004 :=
  nodePacked 3 4 false
    [(0xfeff0dfff8fef70, .force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))),
    (0x4010010000000080, .force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))]
    [20, 22, 41, 42, 43, 60, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000101004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000401004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_22000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_42000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_82000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_1000002000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_2000002000001004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20000b_8000002000001004,
     True.intro⟩

public theorem win_200003_2000002004 : Winning 30 0x200003 0x2000002004 :=
  nodePacked 38 3 false
    [(0x7775bb9bfdddcee8, .force 4 55 (.force 12 8 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x80000000001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 51 19 (.fork 34 17 46)))))))),
    (0x8808440400020000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [25, 49] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_1000220000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_220040008,
     True.intro⟩

public theorem win_200003_2000004008 : Winning 30 0x200003 0x2000004008 :=
  nodePacked 12 2 false
    [(0x7775bb9bfddd8ee4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a000002020110, .force 61 41 (.force 63 42 (.force 60 62 (.force 28 44 (.force 29 46 (.force 30 31 (.fork 45 13 15))))))),
    (0x40000002000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x404400000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000008004 : Winning 30 0x200003 0x2000008004 :=
  nodePacked 25 3 false
    [(0x77767b9b59dd6ee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8880844080001110, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8000420020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 43 40 (.fork 11 26 27)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_28004000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20004002001000,
     True.intro⟩

public theorem win_200003_2000104000 : Winning 30 0x200003 0x2000104000 :=
  nodePacked 12 2 false
    [(0x7777bb9fddcdaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000404000 : Winning 30 0x200003 0x2000404000 :=
  nodePacked 25 2 false
    [(0x77e7bb9bdd9dae6c, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x404420021010, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x8808000000000100, .force 3 2 (.force 41 61 (.force 9 57 (.force 6 12 (.force 5 13 (.force 15 10 (.fork 7 4 11))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 41 61 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_41001000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_41000001001000,
     True.intro⟩

public theorem win_200003_2004000004 : Winning 30 0x200003 0x2004000004 :=
  nodePacked 25 3 false
    [(0x7776fb9bd9dd6ee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x4420021010, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x8880040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8000000000000, .force 41 61 (.force 9 57 (.force 5 13 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.fork 8 4 59)))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_28004000001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_28000002001000,
     True.intro⟩

public theorem win_200003_2010000004 : Winning 30 0x200003 0x2010000004 :=
  nodePacked 25 3 false
    [(0x7777fb9b0dddeee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x880044e0021010, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x8800040000000100, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010000008 : Winning 30 0x200003 0x2010000008 :=
  nodePacked 25 2 false
    [(0x77773b9a0dddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0xc045e0021010, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x88000000000000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 42 63 (.fork 8 11 59)))))),
    (0x8800000000000000, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010100000 : Winning 30 0x200003 0x2010100000 :=
  nodePacked 25 2 false
    [(0x7f773b9ecccceeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x1110, .force 17 29 (.force 49 33 (.force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.fork 51 34 54))))))),
    (0x8088c44120020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_71000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d1000,
     True.intro⟩

public theorem win_200003_2010400000 : Winning 30 0x200003 0x2010400000 :=
  nodePacked 25 2 false
    [(0x77e7bb9b0d9dee6c, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8004000000010, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))),
    (0x40000001100, .force 17 29 (.force 61 41 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x88004004e0020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1001000041000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000001041000,
     True.intro⟩

public theorem win_200003_2040000008 : Winning 30 0x200003 0x2040000008 :=
  nodePacked 25 2 false
    [(0x77773b9a0dddefe4, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0xc045b0021010, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15)))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x88000000000000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 42 63 (.fork 8 11 59)))))),
    (0x8800000000000000, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040100000 : Winning 30 0x200003 0x2040100000 :=
  nodePacked 12 2 false
    [(0x7777bb9f9dcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080000004 : Winning 30 0x200003 0x2080000004 :=
  nodePacked 38 3 false
    [(0x7777bb9f5dddeee8, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000020001110, .force 41 61 (.force 35 44 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 51 19 (.fork 34 17 46)))))))),
    (0x8808440002020000, .force 4 55 (.force 41 61 (.force 44 35 (.force 12 8 (.force 60 28 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000002004 : Winning 30 0x200003 0x4000002004 :=
  nodePacked 26 3 false
    [(0x7bdefb9e7bde5bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x8420042000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000180010000, .force 42 63 (.force 58 10 (.force 41 61 (.force 40 43 (.force 56 11 (.force 8 24 (.fork 59 25 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4010000004 : Winning 30 0x200003 0x4010000004 :=
  nodePacked 37 3 false
    [(0xdfdddd9dcdddddd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4010000008 : Winning 30 0x200003 0x4010000008 :=
  nodePacked 37 2 false
    [(0xdfdddd9dcdddddd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4010100000 : Winning 30 0x200003 0x4010100000 :=
  nodePacked 16 2 false
    [(0x7bde7b9e0bce7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8020e4008020, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4010400000 : Winning 30 0x200003 0x4010400000 :=
  nodePacked 25 2 false
    [(0xddbddd9d0d9ddd9c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x22022e0022020, .force 3 2 (.force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57)))))),
    (0x2200020000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1011000000040000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1101000000040000,
     True.intro⟩

public theorem win_200003_4020000004 : Winning 30 0x200003 0x4020000004 :=
  nodePacked 37 3 false
    [(0xdddddd9dddddddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2202220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002004 : Winning 30 0x200003 0x8000002004 :=
  nodePacked 37 3 false
    [(0x7fde7b5efbde1b98, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x2000000000c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 40 43 (.force 60 20 (.force 47 32 (.force 44 46 (.force 12 28 (.force 4 8 (.fork 38 35 55)))))))))),
    (0x8001840104010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000004004 : Winning 30 0x200003 0x8000004004 :=
  nodePacked 10 3 false
    [(0x7bfefb0e7bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))),
    (0x8401045184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000004008 : Winning 30 0x200003 0x8000004008 :=
  nodePacked 25 2 false
    [(0x7777bb3bddddafe4, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000104000 : Winning 30 0x200003 0x8000104000 :=
  nodePacked 37 2 false
    [(0xdfdddd5dfdcd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000404000 : Winning 30 0x200003 0x8000404000 :=
  nodePacked 37 2 false
    [(0xdddddd5dfd9d9ddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010000004 : Winning 30 0x200003 0x8010000004 :=
  nodePacked 25 3 false
    [(0xdfdddd5fcdddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010000008 : Winning 30 0x200003 0x8010000008 :=
  nodePacked 25 2 false
    [(0x7f77bb3bcdddeee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010100000 : Winning 30 0x200003 0x8010100000 :=
  nodePacked 16 2 false
    [(0x7bde7b5e6bce7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x802084008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010400000 : Winning 30 0x200003 0x8010400000 :=
  nodePacked 25 2 false
    [(0xcfdddd5fcd9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020000004 : Winning 30 0x200003 0x8020000004 :=
  nodePacked 37 3 false
    [(0xdfdddd5dddddddd8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040000004 : Winning 30 0x200003 0x8040000004 :=
  nodePacked 25 3 false
    [(0xddddfd5d0ddddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022290002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040000008 : Winning 30 0x200003 0x8040000008 :=
  nodePacked 25 2 false
    [(0x7777bb3b0dddefe4, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888440490001010, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x4020020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040100000 : Winning 30 0x200003 0x8040100000 :=
  nodePacked 37 2 false
    [(0x7fde7b5f3bce7bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040400000 : Winning 30 0x200003 0x8040400000 :=
  nodePacked 26 2 false
    [(0x7bdefb5e0b9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000014 : Winning 30 0x200003 0x10000000014 :=
  nodePacked 37 3 false
    [(0xdfdddcddfdddddc8, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220202022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000018 : Winning 30 0x200003 0x10000000018 :=
  nodePacked 37 2 false
    [(0xdfdddcddddddddc4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000024 : Winning 30 0x200003 0x10000000024 :=
  nodePacked 25 3 false
    [(0x77f3fabbddd9eec8, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x800004000001110, .force 17 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 51 34 (.force 60 54 (.fork 63 42 62))))))),
    (0x4000420060000, .force 41 61 (.force 57 9 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.force 22 3 (.fork 28 19 44))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 38 12 (.force 39 36 (.force 15 27 (.fork 48 26 50)))))))),
    (0x8000000000000, .force 29 17 (.force 41 61 (.force 9 57 (.force 63 42 (.force 12 46 (.force 4 8 (.force 3 6 (.force 23 43 (.fork 22 20 60))))))))),
    (0x8000000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000028 : Winning 30 0x200003 0x10000000028 :=
  nodePacked 25 2 false
    [(0x77f7f2bbdd5deec4, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x88000c4000800110, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 37 13 (.force 48 50 (.fork 32 16 47))))))))),
    (0x8000000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 12 14 (.fork 8 4 59))))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2080000012,
     True.intro⟩

public theorem win_200003_10000000104 : Winning 30 0x200003 0x10000000104 :=
  nodePacked 37 3 false
    [(0xdedddcdddcdddcd8, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [24, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200000b0000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_200000e0000000,
     True.intro⟩

public theorem win_200003_10000000404 : Winning 30 0x200003 0x10000000404 :=
  nodePacked 25 3 false
    [(0xddfdfcdddddd9998, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 41 61 (.force 57 9 (.force 60 54 (.force 28 44 (.fork 22 3 19)))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000080000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000080000000,
     True.intro⟩

public theorem win_200003_10000000408 : Winning 30 0x200003 0x10000000408 :=
  nodePacked 37 2 false
    [(0xdfdddcddddddd9d4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002200222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000000440 : Winning 30 0x200003 0x10000000440 :=
  nodePacked 25 2 false
    [(0xddfdfcdddddd9998, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x4000, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 60 54 (.force 22 3 (.fork 28 19 44)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000080000000,
     True.intro⟩

public theorem win_200003_10000002004 : Winning 30 0x200003 0x10000002004 :=
  nodePacked 37 3 false
    [(0x7fde7ade7bde5bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 60 30 (.force 22 3 (.fork 52 7 56))))))))),
    (0x1000004008400, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x8000840180010000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000004004 : Winning 30 0x200003 0x10000004004 :=
  nodePacked 10 3 false
    [(0x7bfefade7bde3bd8, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 31 16 (.force 59 25 (.force 27 43 (.force 23 19 (.force 22 20 (.force 60 3 (.force 28 44 (.fork 30 18 29)))))))))))))),
    (0x8401040184010000, .force 5 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000004008 : Winning 30 0x200003 0x10000004008 :=
  nodePacked 37 2 false
    [(0xdfdddcdddddd9dd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000004040 : Winning 30 0x200003 0x10000004040 :=
  nodePacked 15 2 false
    [(0x7bfefade7bde3b0c, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8000040000000090, .force 2 3 (.force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x420, .force 2 3 (.force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 27 39 (.fork 25 24 29))))))))))),
    (0x401002184010000, .force 3 2 (.force 10 5 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000004400 : Winning 30 0x200003 0x10000004400 :=
  nodePacked 25 2 false
    [(0x77f7babbddddaaa8, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8808444400001150, .force 2 3 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 9 57 (.fork 3 2 6))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0000080000000,
     True.intro⟩

public theorem win_200003_10000100010 : Winning 30 0x200003 0x10000100010 :=
  nodePacked 37 2 false
    [(0x7fce7acefbce7bcc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8001840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_800b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_80070000,
     True.intro⟩

public theorem win_200003_10000100020 : Winning 30 0x200003 0x10000100020 :=
  nodePacked 51 2 false
    [(0x77f7fabbddcdeecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0x8800044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000100400 : Winning 30 0x200003 0x10000100400 :=
  nodePacked 25 2 false
    [(0xddfdfcddddcdd9dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000104000 : Winning 30 0x200003 0x10000104000 :=
  nodePacked 25 2 false
    [(0xddfdfcddddcd9ddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000400010 : Winning 30 0x200003 0x10000400010 :=
  nodePacked 37 2 false
    [(0x7fde7ade7b9e7bcc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000400020 : Winning 30 0x200003 0x10000400020 :=
  nodePacked 51 2 false
    [(0x77f7babbdd9deecc, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.fork 12 4 38))))),
    (0x8800404022001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x40000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 38 12 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000400400 : Winning 30 0x200003 0x10000400400 :=
  nodePacked 25 2 false
    [(0xdddddcdddd9ddbdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222222200002020, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000404000 : Winning 30 0x200003 0x10000404000 :=
  nodePacked 37 2 false
    [(0x7fde7ade7b9e3bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800010 : Winning 30 0x200003 0x10000800010 :=
  nodePacked 37 2 false
    [(0xdfdddcddfd5dddcc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800020 : Winning 30 0x200003 0x10000800020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xfff4fef0ff50ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000800400 : Winning 30 0x200003 0x10000800400 :=
  nodePacked 25 2 false
    [(0xddfdfcdddd5dd9dc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10000804000 : Winning 30 0x200003 0x10000804000 :=
  nodePacked 37 2 false
    [(0xdfdddcddfd5d9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10002000004 : Winning 30 0x200003 0x10002000004 :=
  nodePacked 37 3 false
    [(0x7fde7ade79de7bd8, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000004010420, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x80008000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 42 47 63)))))),
    (0x8000840100000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 22 3 (.force 52 7 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10010000004 : Winning 30 0x200003 0x10010000004 :=
  nodePacked 25 3 false
    [(0xddddfcddcdddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10010000008 : Winning 30 0x200003 0x10010000008 :=
  nodePacked 25 2 false
    [(0xddddfcddcdddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10010100000 : Winning 30 0x200003 0x10010100000 :=
  nodePacked 16 2 false
    [(0x7bde7ade0bce7bdc, .force 42 63 (.force 26 31 (.force 10 58 (.force 15 5 (.fork 48 32 37))))),
    (0x8020e4008420, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x8400040100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x21000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10010400000 : Winning 30 0x200003 0x10010400000 :=
  nodePacked 25 2 false
    [(0x7737fabbcd9deeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x88c8044400001150, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
