module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000400000020000 : Winning 30 0x200003 0x8000400000020000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbfffffdd4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400010000000 : Winning 30 0x200003 0x8000400010000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60))))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fffbfffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400040000000 : Winning 30 0x200003 0x8000400040000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x3fffbfffbfdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800080008000000,
     True.intro⟩

public theorem win_200003_8000400400000000 : Winning 30 0x200003 0x8000400400000000 :=
  nodePacked 12 2 false
    [(0x4000000044604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffbbbbbffdb0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [38, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000b0000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000d0000000000,
     True.intro⟩

public theorem win_200003_8000800000000010 : Winning 30 0x200003 0x8000800000000010 :=
  nodePacked 15 2 false
    [(0x5bdc5ddfdddd50cc, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.fork 11 7 56))))))),
    (0x422200022022700, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x1000000000800, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x2000000000, .force 3 2 (.force 10 5 (.force 41 61 (.force 60 22 (.force 30 45 (.force 40 20 (.force 42 43 (.force 26 58 (.fork 11 7 56))))))))),
    (0x2000020000000000, .force 3 2 (.force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800000000020 : Winning 30 0x200003 0x8000800000000020 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.fork 26 15 27))))))))),
    (0x7ff07ff07fd87fd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_444000000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440400000010,
     True.intro⟩

public theorem win_200003_8000800000004000 : Winning 30 0x200003 0x8000800000004000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x29b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fff7fff7fdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800080000800,
     True.intro⟩

public theorem win_200003_8000800000010000 : Winning 30 0x200003 0x8000800000010000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0x7fff7fffffde4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800000020000 : Winning 30 0x200003 0x8000800000020000 :=
  nodePacked 15 2 false
    [(0x884, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff7fffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800010000000 : Winning 30 0x200003 0x8000800010000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff7fffefdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8001000000004000 : Winning 30 0x200003 0x8001000000004000 :=
  nodePacked 25 2 false
    [(0x5bdcdddddddd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x2202220022020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))),
    (0x2000020000000200, .force 17 29 (.force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40040002000100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_840040002000000,
     True.intro⟩

public theorem win_200003_8001000010000000 : Winning 30 0x200003 0x8001000010000000 :=
  nodePacked 5 2 false
    [(0x59dcddddcddddddc, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2200, .force 41 61 (.force 3 2 (.force 60 22 (.force 15 10 (.force 45 30 (.fork 37 33 53)))))),
    (0x2202222222020000, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x400000000000000, .force 53 37 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40001400004,
     True.intro⟩

public theorem win_200003_8001000040000000 : Winning 30 0x200003 0x8001000040000000 :=
  nodePacked 5 2 false
    [(0x5cdc, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x7bdeffffbfdf0100, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x200, .force 53 37 (.force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 10 15 (.force 26 58 (.force 56 11 (.force 24 8 (.force 31 16 (.force 27 25 (.force 19 23 (.force 51 35 (.force 54 57 (.force 34 17 (.force 38 46 (.fork 55 4 52)))))))))))))))))),
    (0x2000, .force 53 37 (.force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 10 15 (.force 26 58 (.force 56 11 (.force 8 24 (.force 12 4 (.force 9 6 (.fork 25 57 59))))))))))))),
    (0x8000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x400000000000000, .force 53 37 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100040000400004,
     True.intro⟩

public theorem win_200003_8002000000004000 : Winning 30 0x200003 0x8002000000004000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0xa9b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x7ffdffffffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002000010000000 : Winning 30 0x200003 0x8002000010000000 :=
  nodePacked 15 2 false
    [(0x804, .force 41 61 (.force 5 10 (.force 9 13 (.force 37 53 (.force 57 25 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffdffffefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002000040000000 : Winning 30 0x200003 0x8002000040000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x7ffdffffbfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004000000004000 : Winning 30 0x200003 0x8004000000004000 :=
  nodePacked 26 2 false
    [(0x400000444, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x5eea79da7b9a3330, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))),
    (0x2110022000000880, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25)))))))),
    (0x1000000008000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 40 20 (.force 8 24 (.force 42 43 (.force 59 25 (.fork 58 10 57))))))))),
    (0x840180410000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x40000, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004000000008000 : Winning 30 0x200003 0x8004000000008000 :=
  nodePacked 25 2 false
    [(0x4fd95ddd1ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x3000220040002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x22002220020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200044400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200444000000000,
     True.intro⟩

public theorem win_200003_8004000010000000 : Winning 30 0x200003 0x8004000010000000 :=
  nodePacked 15 2 false
    [(0x4000458dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffbfffbefdb0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004000020000000 : Winning 30 0x200003 0x8004000020000000 :=
  nodePacked 12 2 false
    [(0x400040604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7ffbfffbdfdb4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004000040000000 : Winning 30 0x200003 0x8004000040000000 :=
  nodePacked 25 2 false
    [(0x4fd9dddd9ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 5 9 (.fork 37 49 53))))),
    (0x302022200000a220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004000080000000 : Winning 30 0x200003 0x8004000080000000 :=
  nodePacked 15 2 false
    [(0x4000458dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x7ffbfffb7fdb0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004100000000000 : Winning 30 0x200003 0x8004100000000000 :=
  nodePacked 15 2 false
    [(0x4000458dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffbeffbffdb0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004400000000000 : Winning 30 0x200003 0x8004400000000000 :=
  nodePacked 12 2 false
    [(0x400042604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffbbffbffdb4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8004800000000000 : Winning 30 0x200003 0x8004800000000000 :=
  nodePacked 15 2 false
    [(0x4000419dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffb7ffbffdb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008000010000000 : Winning 30 0x200003 0x8008000010000000 :=
  nodePacked 37 2 false
    [(0x4515fdddcddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x3242020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_44401000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_444001000000,
     True.intro⟩

public theorem win_200003_8010000010000000 : Winning 30 0x200003 0x8010000010000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fefffffefdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010000020000000 : Winning 30 0x200003 0x8010000020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x10001089b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fefffefdfcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010000040000000 : Winning 30 0x200003 0x8010000040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fefffffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010000080000000 : Winning 30 0x200003 0x8010000080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33))))))),
    (0x7fefffff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010100000000000 : Winning 30 0x200003 0x8010100000000000 :=
  nodePacked 37 2 false
    [(0x5dcded95dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202024a22020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010400000000000 : Winning 30 0x200003 0x8010400000000000 :=
  nodePacked 12 2 false
    [(0x6604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x800080008930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fef3fff7fdf0080, .force 3 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8010800000000000 : Winning 30 0x200003 0x8010800000000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fef7fffffdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020000040000000 : Winning 30 0x200003 0x8020000040000000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7fd4fff0bb90fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 37 15 (.fork 33 18 45))))))),
    (0x8000e004e0000, .force 41 61 (.force 16 32 (.force 3 2 (.force 26 31 (.force 11 56 (.fork 15 7 37)))))),
    (0x2000004000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 17 19 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 22 (.fork 51 34 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040000040000000 : Winning 30 0x200003 0x8040000040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fbfffffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040000080000000 : Winning 30 0x200003 0x8040000080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x7fbfffff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040100000000000 : Winning 30 0x200003 0x8040100000000000 :=
  nodePacked 37 2 false
    [(0x4d95ed95dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x320a024a22020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040200000000000 : Winning 30 0x200003 0x8040200000000000 :=
  nodePacked 37 2 false
    [(0x4d95dddddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 44 36 (.force 48 16 (.force 33 18 (.fork 35 34 38)))))))))),
    (0x2000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x320a020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040400000000000 : Winning 30 0x200003 0x8040400000000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.fork 36 39 52))))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x7fbfbfbfff9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x4000404000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8040800000000000 : Winning 30 0x200003 0x8040800000000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fbf7fffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_9000000000000010 : Winning 30 0x200003 0x9000000000000010 :=
  nodePacked 17 2 false
    [(0x400d000c000d0004, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x8, .force 25 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0xff0fff1ffd0ffe0, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004100400,
     True.intro⟩

public theorem win_200003_9000000000000020 : Winning 30 0x200003 0x9000000000000020 :=
  nodePacked 17 2 false
    [(0x4000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0xac4fff1ffd0ffd0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x533000a00090000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 11 7 (.fork 41 56 61))))))))),
    (0x4000000000000000, .force 61 41 (.force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004000410,
     True.intro⟩

public theorem win_200003_a000000000000010 : Winning 30 0x200003 0xa000000000000010 :=
  nodePacked 17 2 false
    [(0x50000000d000c, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0xff0fff0ffd0ffe0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0xd00000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x2000000000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 11 7 (.force 41 56 (.force 5 10 (.force 25 29 (.fork 9 13 57)))))))))))]
    [33, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000102400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004100400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000100400,
     True.intro⟩

public theorem win_200003_a000000000000020 : Winning 30 0x200003 0xa000000000000020 :=
  nodePacked 17 2 false
    [(0x8, .force 25 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 37 13 15)))))))),
    (0x554fff0ffd8ffd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0xaa3000000010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x40000, .force 25 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.force 2 3 (.force 24 36 (.force 26 27 (.fork 37 13 15))))))))),
    (0xd00000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [2, 33, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_20040000000410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000002410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004000410,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000000410,
     True.intro⟩

public theorem win_200003_a000000000000400 : Winning 30 0x200003 0xa000000000000400 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 14 15 (.force 42 59 (.force 40 43 (.force 60 20 (.fork 3 6 22))))))))))))),
    (0x80008, .force 25 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 4 8 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 37 13 15))))))))),
    (0x550fff0ffd0fbf0, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0xaa3000000010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000040000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 14 15 (.force 42 59 (.force 40 43 (.force 60 20 (.fork 3 2 6))))))))))))),
    (0xd00000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40))))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [33, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80040000002400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80040004000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_480040000000400,
     True.intro⟩

public theorem win_200003_a000000000004000 : Winning 30 0x200003 0xa000000000004000 :=
  nodePacked 17 2 false
    [(0x4, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 12 38 (.force 8 4 (.force 42 59 (.force 40 43 (.force 60 20 (.fork 3 6 22)))))))))))),
    (0x40008, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 50)))))))))),
    (0x9d4fff1ffd0bbb0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x400000000000440, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x223000a00090000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40040004000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440040000000400,
     True.intro⟩

public theorem win_200003_a000000010000000 : Winning 30 0x200003 0xa000000010000000 :=
  nodePacked 60 2 false
    [(0x4ffffcffef0ffff0, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [2, 3, 20, 22, 23, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000000180000080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8001000080000080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_80000000800000a0,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000002080000080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8020000080000080,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000000080000480,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000000084000080,
     True.intro⟩

public theorem win_200003_a000000040000000 : Winning 30 0x200003 0xa000000040000000 :=
  nodePacked 60 2 false
    [(0x4ffffcffbf0ffff0, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [2, 3, 20, 22, 23, 40, 41] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000008180000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8001008080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000008080000020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800000a080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8020008080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000008080000400,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_8000008084000000,
     True.intro⟩

public theorem win_200003_c000000000000010 : Winning 30 0x200003 0xc000000000000010 :=
  nodePacked 17 2 false
    [(0x1dddbdddddddcfcc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220422022003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000100400,
     True.intro⟩

public theorem win_200003_c000000000000020 : Winning 30 0x200003 0xc000000000000020 :=
  nodePacked 17 2 false
    [(0x4000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x770fff0ffd0ffd0, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x883000b00090000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 22 28 (.fork 41 60 61))))))),
    (0x1004000000000000, .force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x8000000000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000000410,
     True.intro⟩

public theorem win_200003_c000000000004000 : Winning 30 0x200003 0xc000000000004000 :=
  nodePacked 17 2 false
    [(0x1ddd9ddd9ddd8fdc, .force 61 41 (.force 25 29 (.force 49 33 (.force 53 57 (.fork 37 5 13))))),
    (0x220222022003020, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x2000200000000, .force 61 41 (.force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [30, 46, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_444040000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4440040000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_440040000000400,
     True.intro⟩

public theorem win_200003_c000000010000000 : Winning 30 0x200003 0xc000000010000000 :=
  nodePacked 17 2 false
    [(0x1dddbddd0dddcfdc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2204220e2003020, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000040400,
     True.intro⟩

public theorem win_200003_c000000040000000 : Winning 30 0x200003 0xc000000040000000 :=
  nodePacked 12 2 false
    [(0x4, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 5 10 (.fork 53 37 57))))))))))),
    (0x1000000000400008, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 37 39 (.fork 53 5 57))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 24 36 (.force 26 31 (.force 25 27 (.fork 51 38 50))))))))))))),
    (0xae60, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0xfffbbffbf9f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [14, 42, 46, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800000008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800040008000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800080008000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880000008000000,
     True.intro⟩

public theorem win_200028_4001001 : Winning 30 0x200028 0x4001001 :=
  nodePacked 41 1 false
    [(0x2202200200022202, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddddddddf9ddccc4, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000, .force 22 60 (.force 37 53 (.force 7 52 (.force 1 61 (.force 15 11 (.force 33 45 (.force 49 17 (.force 48 18 (.force 51 50 (.force 27 39 (.force 19 35 (.fork 23 20 31))))))))))))]
    [4, 8, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_100000e000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1000007000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1000006000000008,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208081_1000006000000800,
     True.intro⟩

public theorem win_200028_4001002 : Winning 30 0x200028 0x4001002 :=
  nodePacked 22 0 false
    [(0xff0fff1ffb0fef05, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 23 20 (.force 63 43 (.force 60 41 (.force 62 61 (.fork 42 0 2))))),
    (0x900000, .force 37 53 (.force 7 52 (.force 15 11 (.force 0 10 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001004 : Winning 30 0x200028 0x4001004 :=
  nodePacked 41 0 false
    [(0xdfddddddd9ddcdd1, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 22 60 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x22202222022200, .force 61 1 (.force 60 22 (.force 63 62 (.force 42 0 (.fork 43 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001010 : Winning 30 0x200028 0x4001010 :=
  nodePacked 0 1 false
    [(0x2000020020000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 15 10 (.force 58 48 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfffb0ffdb8fefc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0004d0000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001040 : Winning 30 0x200028 0x4001040 :=
  nodePacked 41 0 false
    [(0xdfddddddd9ddcd95, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 22 60 (.force 23 20 (.force 63 43 (.force 0 42 (.force 37 53 (.force 7 52 (.fork 15 10 11))))))),
    (0x22202222022200, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001080 : Winning 30 0x200028 0x4001080 :=
  nodePacked 0 1 false
    [(0x2000000000000406, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xbfff1fffb0feb50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd4000c0000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001100 : Winning 30 0x200028 0x4001100 :=
  nodePacked 0 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfffe1ffeb0feed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0001c0010d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001200 : Winning 30 0x200028 0x4001200 :=
  nodePacked 22 0 false
    [(0xff0fff1ffb0fed07, .force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000e0000000d0, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 0 2 (.force 37 53 (.force 7 52 (.fork 15 10 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4001400 : Winning 30 0x200028 0x4001400 :=
  nodePacked 63 0 false
    [(0x3000130010000007, .force 23 43 (.force 37 53 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x4bffe0ffeb0febd0, .force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x400080000900000, .force 42 0 (.force 37 53 (.force 47 32 (.force 15 31 (.force 7 11 (.force 22 52 (.force 62 2 (.fork 60 41 61)))))))),
    (0x400000, .force 37 53 (.force 42 0 (.force 47 32 (.force 15 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_501008_1070000000000,
     True.intro⟩

public theorem win_200028_4001800 : Winning 30 0x200028 0x4001800 :=
  nodePacked 41 0 false
    [(0xdfddddddd9ddc5d5, .force 37 53 (.force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x2000000000000002, .force 37 53 (.force 22 60 (.force 7 52 (.force 23 20 (.force 4 6 (.fork 55 38 39)))))),
    (0x22202222022200, .force 61 1 (.force 60 22 (.force 63 62 (.force 43 23 (.fork 42 0 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_4003000 : Winning 30 0x200028 0x4003000 :=
  nodePacked 15 0 false
    [(0xfe0ffd1ffb0f4707, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))),
    (0x1f000e0000008d0, .force 0 10 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000900000, .force 0 10 (.force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 0 10 (.force 1 2 (.force 7 11 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
