module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_20200000100000 : Winning 30 0x200003 0x20200000100000 :=
  nodePacked 12 2 false
    [(0x7f079bbfddcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x10000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 41 61 (.force 3 2 (.fork 9 6 57)))))),
    (0x80c8444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20200000400000 : Winning 30 0x200003 0x20200000400000 :=
  nodePacked 25 2 false
    [(0xddcddddddd9ddd5c, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x22120222000022a0, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20220000000000 : Winning 30 0x200003 0x20220000000000 :=
  nodePacked 12 2 false
    [(0x10000000400aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xfedfddddfbdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [33, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2000d000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2000e000000000,
     True.intro⟩

public theorem win_200003_20240000000000 : Winning 30 0x200003 0x20240000000000 :=
  nodePacked 12 2 false
    [(0x40000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57)))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000000000008ee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.fork 3 2 22)))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0xbfdfdbffff9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20280000000000 : Winning 30 0x200003 0x20280000000000 :=
  nodePacked 12 2 false
    [(0x800aeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x800000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xf7dfd7fff7df4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400000000008 : Winning 30 0x200003 0x20400000000008 :=
  nodePacked 25 2 false
    [(0x73d6b3bbdd5deee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0xc08080000801110, .force 41 61 (.force 17 29 (.force 63 42 (.force 9 57 (.force 49 33 (.fork 13 5 37)))))),
    (0x4400020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8001040000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000002000000104,
     True.intro⟩

public theorem win_200003_20400000100000 : Winning 30 0x200003 0x20400000100000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 44))))))),
    (0xffdfbfffffcf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20400000400000 : Winning 30 0x200003 0x20400000400000 :=
  nodePacked 25 2 false
    [(0x7356bbbbdd9deeec, .force 42 63 (.force 8 59 (.force 17 29 (.force 12 4 (.fork 51 34 38))))),
    (0xc89000000001110, .force 41 61 (.force 17 29 (.force 63 42 (.force 9 57 (.force 49 33 (.fork 13 5 37)))))),
    (0x4400020000, .force 41 61 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 9 6 57)))))),
    (0x8000040000000000, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4001000000000104,
     True.intro⟩

public theorem win_200003_20420000000000 : Winning 30 0x200003 0x20420000000000 :=
  nodePacked 15 2 false
    [(0x100000000002bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x4001420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xfedfbdfffbdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20440000000000 : Winning 30 0x200003 0x20440000000000 :=
  nodePacked 38 2 false
    [(0x220010080040000c, .force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x18d0000010000110, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0xc50da9b7ed9feee0, .force 41 61 (.force 4 55 (.force 44 35 (.force 12 8 (.force 60 28 (.fork 3 2 22)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x2020000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 52 37 (.fork 20 23 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20480000000000 : Winning 30 0x200003 0x20480000000000 :=
  nodePacked 48 2 false
    [(0x7bde33de7bde7bdc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 15 37 (.fork 11 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800000000008 : Winning 30 0x200003 0x20800000000008 :=
  nodePacked 25 2 false
    [(0x77d73bbbddddeee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800000100000 : Winning 30 0x200003 0x20800000100000 :=
  nodePacked 12 2 false
    [(0x1000100000aeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xffcf7fefffcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20800000400000 : Winning 30 0x200003 0x20800000400000 :=
  nodePacked 25 2 false
    [(0x77573bbbdd9defec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20820000000000 : Winning 30 0x200003 0x20820000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xffdf7dffffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20840000000000 : Winning 30 0x200003 0x20840000000000 :=
  nodePacked 25 2 false
    [(0xdddd59dcdddddddc, .force 17 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x202200200002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 35 19 (.force 38 12 (.fork 41 44 61)))))),
    (0x20020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x2000020000000000, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [32, 37] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400020000100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400000001100,
     True.intro⟩

public theorem win_200003_20880000000000 : Winning 30 0x200003 0x20880000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xffdf7777ffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_20d00000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_20e00000000000,
     True.intro⟩

public theorem win_200003_80000080000004 : Winning 30 0x200003 0x80000080000004 :=
  nodePacked 5 3 false
    [(0xdf0ddddf5dddddd8, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022022200, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x70002000000000, .force 10 15 (.force 9 13 (.force 11 8 (.force 41 61 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000080000008 : Winning 30 0x200003 0x80000080000008 :=
  nodePacked 5 2 false
    [(0x7b0e7bde7bde7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8451840104018400, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000080100000 : Winning 30 0x200003 0x80000080100000 :=
  nodePacked 12 2 false
    [(0x2eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10001000008110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xff6fffef7fcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80000080400000 : Winning 30 0x200003 0x80000080400000 :=
  nodePacked 25 2 false
    [(0xcf5ddddf5d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80020080000000 : Winning 30 0x200003 0x80020080000000 :=
  nodePacked 12 2 false
    [(0x6e6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0xff7ffdff7fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80040080000000 : Winning 30 0x200003 0x80040080000000 :=
  nodePacked 15 2 false
    [(0x40000000004018dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 22 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))),
    (0xbb7ffbff7b9f4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11))))),
    (0x400000004002200, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 37 52 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80080080000000 : Winning 30 0x200003 0x80080080000000 :=
  nodePacked 25 2 false
    [(0xdd5df5dd5ddddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000000004 : Winning 30 0x200003 0x80100000000004 :=
  nodePacked 25 3 false
    [(0xdd7dedddddddddd8, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000000008 : Winning 30 0x200003 0x80100000000008 :=
  nodePacked 25 2 false
    [(0xdd5dedddddddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000100000 : Winning 30 0x200003 0x80100000100000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0xff7fefffffcf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80100000400000 : Winning 30 0x200003 0x80100000400000 :=
  nodePacked 25 2 false
    [(0x7777abbbdd9deeec, .force 17 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8808444400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80120000000000 : Winning 30 0x200003 0x80120000000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38)))))))),
    (0x70000000003f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xff0fed97ffdf4080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8408008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000408008000,
     True.intro⟩

public theorem win_200003_80140000000000 : Winning 30 0x200003 0x80140000000000 :=
  nodePacked 48 2 false
    [(0x400400060044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 29 17 (.fork 61 41 45))))))))),
    (0xbf70ebf0ff98fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80180000000000 : Winning 30 0x200003 0x80180000000000 :=
  nodePacked 25 2 false
    [(0xdd7de5dddddddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022200002220, .force 17 29 (.force 51 34 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80220000000000 : Winning 30 0x200003 0x80220000000000 :=
  nodePacked 37 2 false
    [(0x800c, .force 42 63 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38)))))))),
    (0x2070000020007f70, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xdf0fdddfdfdf0080, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80280000000000 : Winning 30 0x200003 0x80280000000000 :=
  nodePacked 15 2 false
    [(0x7b0e53defbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8471842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400000000004 : Winning 30 0x200003 0x80400000000004 :=
  nodePacked 37 3 false
    [(0xdd5dbddddddddfd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400000000008 : Winning 30 0x200003 0x80400000000008 :=
  nodePacked 37 2 false
    [(0xcd5dbddddd9ddfd4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 32 47 (.force 45 33 (.force 48 16 (.force 15 26 (.force 60 30 (.fork 40 20 43)))))))),
    (0x3202020222422000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400000100000 : Winning 30 0x200003 0x80400000100000 :=
  nodePacked 25 2 false
    [(0x7777bbbbddcdeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8808044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80400000400000 : Winning 30 0x200003 0x80400000400000 :=
  nodePacked 25 2 false
    [(0x7737bbbbdd9deeac, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x8848044400001150, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80420000000000 : Winning 30 0x200003 0x80420000000000 :=
  nodePacked 15 2 false
    [(0x7b0e39df7bde7bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000420, .force 3 2 (.force 63 42 (.force 43 23 (.force 47 31 (.force 11 7 (.force 39 35 (.fork 27 51 59))))))),
    (0x8471842080010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80440000000000 : Winning 30 0x200003 0x80440000000000 :=
  nodePacked 17 2 false
    [(0xc80900090045000c, .force 61 41 (.force 49 33 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x3774bbf0ff98fff0, .force 34 51 (.force 3 2 (.force 33 49 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 3 2 (.force 25 29 (.force 41 61 (.force 22 60 (.force 19 28 (.fork 51 34 35))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_400040080000400,
     True.intro⟩

public theorem win_200003_80480000000000 : Winning 30 0x200003 0x80480000000000 :=
  nodePacked 48 2 false
    [(0x7b5e33de7bde7fdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800000000004 : Winning 30 0x200003 0x80800000000004 :=
  nodePacked 25 3 false
    [(0xdd5d7ddddddddfd8, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800000000008 : Winning 30 0x200003 0x80800000000008 :=
  nodePacked 25 2 false
    [(0xdd5d7dddddddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800000100000 : Winning 30 0x200003 0x80800000100000 :=
  nodePacked 25 2 false
    [(0xdd5d7dddddcddfdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002020, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80800000400000 : Winning 30 0x200003 0x80800000400000 :=
  nodePacked 25 2 false
    [(0xdd7d5ddddd9ddddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80820000000000 : Winning 30 0x200003 0x80820000000000 :=
  nodePacked 12 2 false
    [(0x6e6c, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xff7f7dffffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80840000000000 : Winning 30 0x200003 0x80840000000000 :=
  nodePacked 37 2 false
    [(0xdd5d70dddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.fork 60 22 30)))))),
    (0x22020b0222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80880000000000 : Winning 30 0x200003 0x80880000000000 :=
  nodePacked 37 2 false
    [(0xdd5d7055dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 26 48 (.fork 11 7 56))))))),
    (0x2202070222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_888400000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_880c00000000,
     True.intro⟩

public theorem win_200003_1000000000000108 : Winning 30 0x200003 0x1000000000000108 :=
  nodePacked 17 2 false
    [(0x6777b9bbdd9deee4, .force 25 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x22400000, .force 41 61 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2004808000,
     True.intro⟩

public theorem win_200003_1000000000000140 : Winning 30 0x200003 0x1000000000000140 :=
  nodePacked 37 2 false
    [(0x63defbde79de7a0c, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x200000020000b0, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8c01040184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000180 : Winning 30 0x200003 0x1000000000000180 :=
  nodePacked 51 2 false
    [(0x6777bbbbddddee6c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000300 : Winning 30 0x200003 0x1000000000000300 :=
  nodePacked 11 2 false
    [(0xaee78de7ade70dc, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))),
    (0x2511032105010420, .force 3 2 (.force 15 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x40000008000, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.force 17 49 (.force 25 29 (.force 24 27 (.force 12 36 (.fork 51 34 38))))))))))),
    (0xc000800080000000, .force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000000900 : Winning 30 0x200003 0x1000000000000900 :=
  nodePacked 9 2 false
    [(0x6ace7bdf7bde50dc, .force 5 13 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x51184208401a020, .force 3 2 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x8020000000000400, .force 13 5 (.force 3 2 (.force 61 41 (.force 29 45 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000001100 : Winning 30 0x200003 0x1000000000001100 :=
  nodePacked 37 2 false
    [(0x63deebde69de6adc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000002000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8c01040184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_27000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2e000000,
     True.intro⟩

public theorem win_200003_1000000000002008 : Winning 30 0x200003 0x1000000000002008 :=
  nodePacked 17 2 false
    [(0x6777b9bbdd9dcee4, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880000022001110, .force 49 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 61 41 57)))))),
    (0x400000, .force 41 61 (.force 49 33 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))))),
    (0x8404400000000, .force 29 25 (.force 41 61 (.force 33 49 (.force 37 45 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))),
    (0x40000000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_2004008040,
     True.intro⟩

public theorem win_200003_1000000000002040 : Winning 30 0x200003 0x1000000000002040 :=
  nodePacked 51 2 false
    [(0x6777fbbbddddce0c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800440220011b0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002080 : Winning 30 0x200003 0x1000000000002080 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xeff4fff0ffd0df70, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002100 : Winning 30 0x200003 0x1000000000002100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xeff4fff0ffd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002200 : Winning 30 0x200003 0x1000000000002200 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xeff4fff0ffd0ddf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000002800 : Winning 30 0x200003 0x1000000000002800 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0xeff4fff0ffd0d7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000003000 : Winning 30 0x200003 0x1000000000003000 :=
  nodePacked 15 2 false
    [(0x6bde6bdeebde4bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000000010003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1000100000003000,
     True.intro⟩

public theorem win_200003_1000000000008040 : Winning 30 0x200003 0x1000000000008040 :=
  nodePacked 25 2 false
    [(0x67779bbb9ddd6fac, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400000010, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x20021000, .force 41 61 (.force 9 57 (.force 2 3 (.force 42 63 (.force 62 22 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_14004004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_10004004004000,
     True.intro⟩

public theorem win_200003_1000000000008100 : Winning 30 0x200003 0x1000000000008100 :=
  nodePacked 25 2 false
    [(0x67779bbb9ddd6eec, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8888444400001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004804000,
     True.intro⟩

public theorem win_200003_1000000000040100 : Winning 30 0x200003 0x1000000000040100 :=
  nodePacked 25 2 false
    [(0xcddcfddddd99ded4, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2223022200402028, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 51 38 (.force 19 35 (.force 63 42 (.force 23 43 (.fork 22 20 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000000000042000 : Winning 30 0x200003 0x1000000000042000 :=
  nodePacked 15 2 false
    [(0x6bde7bdf7bda5bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
