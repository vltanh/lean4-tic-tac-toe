module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000010004000 : Winning 30 0x200003 0x2000000010004000 :=
  nodePacked 51 2 false
    [(0x5777fbbbcdddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010008000 : Winning 30 0x200003 0x2000000010008000 :=
  nodePacked 51 2 false
    [(0x5777fbbbcddd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 59 (.force 38 4 (.fork 41 44 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010010000 : Winning 30 0x200003 0x2000000010010000 :=
  nodePacked 25 2 false
    [(0x5f77bbbfccc0eeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080040000000010, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x8000000001100, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))),
    (0x4040200e0000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_70400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0400,
     True.intro⟩

public theorem win_200003_2000000010020000 : Winning 30 0x200003 0x2000000010020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffffefdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010040000 : Winning 30 0x200003 0x2000000010040000 :=
  nodePacked 12 2 false
    [(0x5f77bbbfcdd9eeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010080000 : Winning 30 0x200003 0x2000000010080000 :=
  nodePacked 25 2 false
    [(0x777fbbbcdd5eeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0xd880044000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010100000 : Winning 30 0x200003 0x2000000010100000 :=
  nodePacked 16 2 false
    [(0x5bdefbde0bce7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x21002160008020, .force 3 2 (.force 31 26 (.force 63 42 (.force 23 43 (.force 19 27 (.force 51 35 (.fork 17 18 34))))))),
    (0x4000000, .force 48 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))),
    (0x80000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 29 25 (.force 63 42 (.force 53 58 (.force 12 46 (.force 9 6 (.fork 5 13 37))))))))))),
    (0x400040000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 26 31 (.force 37 15 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 48 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010400000 : Winning 30 0x200003 0x2000000010400000 :=
  nodePacked 25 2 false
    [(0x737fbbbcd9deeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x98c0004000001150, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x4000040000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000010800000 : Winning 30 0x200003 0x2000000010800000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdfffffffef5f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000011000000 : Winning 30 0x200003 0x2000000011000000 :=
  nodePacked 25 2 false
    [(0x5f77bbbfcccceeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e0400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d0400,
     True.intro⟩

public theorem win_200003_2000000012000000 : Winning 30 0x200003 0x2000000012000000 :=
  nodePacked 37 2 false
    [(0x53defbde69967edc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8c01040184010100, .force 5 53 (.force 9 13 (.force 15 10 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 6 4 12))))))))]
    [19, 22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001001400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001400,
     True.intro⟩

public theorem win_200003_2000000014000000 : Winning 30 0x200003 0x2000000014000000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xddd0fff1ebd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000018000000 : Winning 30 0x200003 0x2000000018000000 :=
  nodePacked 12 2 false
    [(0x5777bbbfc5ddeeec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x800000000000110, .force 63 42 (.force 3 2 (.force 9 6 (.force 29 46 (.force 25 17 (.force 41 57 (.force 22 60 (.fork 23 20 43)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000020000004 : Winning 30 0x200003 0x2000000020000004 :=
  nodePacked 37 3 false
    [(0x1bdedbde5b9e5fd8, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0x8400040080010000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x4000000100400000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4000000, .force 42 63 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 32 47 (.force 48 16 (.fork 51 34 50)))))))),
    (0x1000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.force 39 27 (.force 63 42 (.force 31 47 (.force 38 36 (.fork 55 4 59))))))))))),
    (0x20000000000000, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 5 10 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))))]
    [5, 13, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000502,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000000000d00,
     True.intro⟩

public theorem win_200003_2000000020000010 : Winning 30 0x200003 0x2000000020000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xdff4dff0dfd0dfe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 23 43 (.force 18 33 (.fork 22 20 30))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000010000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000010000,
     True.intro⟩

public theorem win_200003_2000000020000020 : Winning 30 0x200003 0x2000000020000020 :=
  nodePacked 17 2 false
    [(0x4, .force 49 33 (.force 51 34 (.force 63 42 (.force 55 59 (.force 50 48 (.force 38 4 (.force 25 12 (.force 26 14 (.force 31 16 (.force 15 47 (.fork 27 24 39))))))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.force 39 27 (.force 38 36 (.fork 25 12 13)))))))))),
    (0xddd4dff0dfd8dfd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x223000300010000, .force 51 34 (.force 63 42 (.force 59 55 (.force 3 2 (.force 35 19 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))),
    (0x40000, .force 3 2 (.force 63 42 (.force 49 33 (.force 43 23 (.force 51 34 (.force 50 48 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))))),
    (0xc00000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 63 42 (.force 53 58 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 31 (.fork 37 15 45)))))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_454,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4414,
     True.intro⟩

public theorem win_200003_2000000020000400 : Winning 30 0x200003 0x2000000020000400 :=
  nodePacked 48 2 false
    [(0x5bdedbde0bde5bdc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x84200420d4008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 26 30 (.fork 37 5 15))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0010000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0010000000000,
     True.intro⟩

public theorem win_200003_2000000020004000 : Winning 30 0x200003 0x2000000020004000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfffdfffdfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000800880,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000800800,
     True.intro⟩

public theorem win_200003_2000000020010000 : Winning 30 0x200003 0x2000000020010000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfffdfffdfde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000810080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000810000,
     True.intro⟩

public theorem win_200003_2000000020020000 : Winning 30 0x200003 0x2000000020020000 :=
  nodePacked 48 2 false
    [(0x5bdedbde5bdc5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x420002000008420, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))),
    (0x180010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 37 5 (.fork 26 15 30)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x40000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.fork 22 20 30))))))))),
    (0x8000000000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 15 37 (.force 11 7 (.force 41 56 (.fork 22 30 60))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000000020,
     True.intro⟩

public theorem win_200003_2000000030000000 : Winning 30 0x200003 0x2000000030000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfffdfff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 30, 31, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000880080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000008880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000080880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000880000,
     True.intro⟩

public theorem win_200003_2000000040000004 : Winning 30 0x200003 0x2000000040000004 :=
  nodePacked 5 3 false
    [(0x9dc7bde3bde7bd8, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 34 51 (.force 42 63 (.force 47 32 (.force 38 46 (.force 55 4 (.force 39 36 (.force 23 7 (.force 20 22 (.force 43 35 (.fork 40 41 60)))))))))))))),
    (0xd400840080010000, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x223002104000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000008 : Winning 30 0x200003 0x2000000040000008 :=
  nodePacked 5 2 false
    [(0x5bde7bde3bde7bd4, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x4008400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x21002100000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000010 : Winning 30 0x200003 0x2000000040000010 :=
  nodePacked 15 2 false
    [(0x5fde7bde3bde7bcc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 5 10 (.force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000020 : Winning 30 0x200003 0x2000000040000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff4fff0bfd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000040 : Winning 30 0x200003 0x2000000040000040 :=
  nodePacked 48 2 false
    [(0x5bde7bde0bde7f9c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x84208420b0008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 11 26)))))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000080 : Winning 30 0x200003 0x2000000040000080 :=
  nodePacked 12 2 false
    [(0x20002000ee6c, .force 4 8 (.force 38 55 (.force 42 63 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))))),
    (0xdfffdfff9fdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000100 : Winning 30 0x200003 0x2000000040000100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0bfd0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000200 : Winning 30 0x200003 0x2000000040000200 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0bfd0fdf0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000400 : Winning 30 0x200003 0x2000000040000400 :=
  nodePacked 51 2 false
    [(0x5377fbbb99ddeaec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x8c80044026001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 55 59 (.force 3 2 (.force 19 35 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040000800 : Winning 30 0x200003 0x2000000040000800 :=
  nodePacked 48 2 false
    [(0x5bdefbde3bde73dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042080008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x104010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 33 18 (.force 22 20 (.force 17 49 (.force 29 25 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040001000 : Winning 30 0x200003 0x2000000040001000 :=
  nodePacked 15 2 false
    [(0x5fde7bde3bde6bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002104010420, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040002000 : Winning 30 0x200003 0x2000000040002000 :=
  nodePacked 29 2 false
    [(0x1f77bbbf9ddd8eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080444000005110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040004000 : Winning 30 0x200003 0x2000000040004000 :=
  nodePacked 12 2 false
    [(0x1f77bbbf9dddaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.fork 29 17 46)))))))),
    (0x8088044022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000008000800,
     True.intro⟩

public theorem win_200003_2000000040010000 : Winning 30 0x200003 0x2000000040010000 :=
  nodePacked 25 2 false
    [(0x777fbbb9ddceeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0xd880040000000110, .force 3 2 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 51 34 (.fork 12 6 38))))))),
    (0x8000000001000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x4420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040020000 : Winning 30 0x200003 0x2000000040020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffffbfdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040040000 : Winning 30 0x200003 0x2000000040040000 :=
  nodePacked 25 2 false
    [(0x1f77bbbf9990aeec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8000000001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))),
    (0xc080440000090100, .force 3 2 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 12 6 (.fork 51 34 38))))))),
    (0x4020024000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [22, 26] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000000400,
     True.intro⟩

public theorem win_200003_2000000040080000 : Winning 30 0x200003 0x2000000040080000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.fork 29 17 46)))))))),
    (0xdfffffffbfd74000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040100000 : Winning 30 0x200003 0x2000000040100000 :=
  nodePacked 15 2 false
    [(0x5ddc7bdf3bce7bdc, .force 5 10 (.force 37 53 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8223842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040400000 : Winning 30 0x200003 0x2000000040400000 :=
  nodePacked 26 2 false
    [(0x5bee7bde0b9e7b5c, .force 16 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x108021a00180a0, .force 2 3 (.force 42 63 (.force 10 58 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 51 25 (.fork 34 17 46))))))))),
    (0x40000000400, .force 16 31 (.force 2 3 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))))),
    (0x1000010000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))),
    (0x8400000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000040800000 : Winning 30 0x200003 0x2000000040800000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdfffffffbf5f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000041000000 : Winning 30 0x200003 0x2000000041000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffffbedf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000042000000 : Winning 30 0x200003 0x2000000042000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffffffbddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000044000000 : Winning 30 0x200003 0x2000000044000000 :=
  nodePacked 25 2 false
    [(0x1b77bbbf9999aaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc480444000005510, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x8000020020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 19 28 (.force 31 27 (.force 15 47 (.force 11 7 (.force 10 5 (.fork 9 8 57)))))))))))]
    [18, 22] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000000000400,
     True.intro⟩

public theorem win_200003_2000000048000000 : Winning 30 0x200003 0x2000000048000000 :=
  nodePacked 15 2 false
    [(0x5fde7bde33de7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x8021842184010000, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000050000000 : Winning 30 0x200003 0x2000000050000000 :=
  nodePacked 29 2 false
    [(0x1f77bbbf8dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080444000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000060000000 : Winning 30 0x200003 0x2000000060000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xdfffdfff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 28, 31, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000008800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000008880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000088800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008008800000,
     True.intro⟩

public theorem win_200003_2000000080000010 : Winning 30 0x200003 0x2000000080000010 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4fff07fd0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000020 : Winning 30 0x200003 0x2000000080000020 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff4fff07fd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080000400 : Winning 30 0x200003 0x2000000080000400 :=
  nodePacked 51 2 false
    [(0x3000b000d404c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff4fff07fd0bbb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080004000 : Winning 30 0x200003 0x2000000080004000 :=
  nodePacked 51 2 false
    [(0x5777fbbb5dddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080010000 : Winning 30 0x200003 0x2000000080010000 :=
  nodePacked 51 2 false
    [(0x5777fbbb5ddceeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x4422021110, .force 3 2 (.force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))),
    (0x8880040000000000, .force 3 2 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.force 9 5 (.fork 12 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000080020000 : Winning 30 0x200003 0x2000000080020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0x420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))),
    (0xdfffffff7fdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000090000000 : Winning 30 0x200003 0x2000000090000000 :=
  nodePacked 29 2 false
    [(0x5f77bbbf4dddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 63 42 (.force 12 46 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_20000000c0000000 : Winning 30 0x200003 0x20000000c0000000 :=
  nodePacked 29 2 false
    [(0x1f77bbbf1dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080444000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100000400 : Winning 30 0x200003 0x2000000100000400 :=
  nodePacked 25 2 false
    [(0x5b773b9ed9ddeaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480c46004001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000100004000 : Winning 30 0x200003 0x2000000100004000 :=
  nodePacked 51 2 false
    [(0xf77bbbabdddaeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444042001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000110000000 : Winning 30 0x200003 0x2000000110000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xdffffffeefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000140000000 : Winning 30 0x200003 0x2000000140000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffffebfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000200000400 : Winning 30 0x200003 0x2000000200000400 :=
  nodePacked 37 2 false
    [(0x5bdefbdc7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44)))))))))),
    (0x8401040184010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000200004000 : Winning 30 0x200003 0x2000000200004000 :=
  nodePacked 12 2 false
    [(0x5f77bbbdddddaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51)))))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000210000000 : Winning 30 0x200003 0x2000000210000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffffdefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000240000000 : Winning 30 0x200003 0x2000000240000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffffffdbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000400000400 : Winning 30 0x200003 0x2000000400000400 :=
  nodePacked 25 2 false
    [(0x5b77bbbbd9ddeaec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444004001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8000020020000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 57 9 (.force 19 28 (.force 31 27 (.force 15 47 (.force 11 7 (.fork 26 16 56)))))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
