module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000100080000000 : Winning 30 0x200003 0x8000100080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 60 22 (.force 37 48 (.fork 45 30 33))))))),
    (0x7fffefff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100100000000 : Winning 30 0x200003 0x8000100100000000 :=
  nodePacked 25 2 false
    [(0x5fdd0c86dddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22e02800002020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x2000024000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40070000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400e0000000,
     True.intro⟩

public theorem win_200003_8000108000000000 : Winning 30 0x200003 0x8000108000000000 :=
  nodePacked 37 2 false
    [(0x5ddded15dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202024a22020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200000000100 : Winning 30 0x200003 0x8000200000000100 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x7ff0dff0ffd8fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xe000f00070000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 52 (.force 26 11 (.force 10 58 (.fork 15 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200002000000 : Winning 30 0x200003 0x8000200002000000 :=
  nodePacked 48 2 false
    [(0x8000e000e000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4dff0fdd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000100010000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 52 (.force 26 11 (.force 42 43 (.force 10 58 (.fork 15 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200020000000 : Winning 30 0x200003 0x8000200020000000 :=
  nodePacked 12 2 false
    [(0x208, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))),
    (0x24e0, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 3 2 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x8900, .force 3 2 (.force 9 6 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.force 17 33 (.fork 51 34 38)))))))),
    (0x5fffdfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [2, 4, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008000800100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000008000800002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8080008000800000,
     True.intro⟩

public theorem win_200003_8000200080000000 : Winning 30 0x200003 0x8000200080000000 :=
  nodePacked 15 2 false
    [(0x8c, .force 5 10 (.force 37 53 (.force 48 26 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))),
    (0x1770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x2800, .force 3 2 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x7fffdfff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200100000000 : Winning 30 0x200003 0x8000200100000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffdffeffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000208000000000 : Winning 30 0x200003 0x8000208000000000 :=
  nodePacked 37 2 false
    [(0x5ddddd5ddddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x2000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 41 60 61)))))),
    (0x2202020222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40800000802,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40800000804,
     True.intro⟩

public theorem win_200003_8000400000000100 : Winning 30 0x200003 0x8000400000000100 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x7ff0bff0dfd8eef0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x1000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 25 12 29))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4000040000800004,
     True.intro⟩

public theorem win_200003_8000400000002000 : Winning 30 0x200003 0x8000400000002000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x880900800080110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7770db7ddd7cee0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0x7000220022000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x8004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400000008000 : Winning 30 0x200003 0x8000400000008000 :=
  nodePacked 12 2 false
    [(0x6772cb76e0f6ee4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x7000020000000008, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 36 24 (.force 37 39 (.force 5 53 (.force 7 6 (.fork 52 20 22))))))))))),
    (0x988114811d00110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 13 5 37)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000080080008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000880000008000,
     True.intro⟩

public theorem win_200003_8000400008000000 : Winning 30 0x200003 0x8000400008000000 :=
  nodePacked 12 2 false
    [(0x6604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x8930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbffff7df0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400020000000 : Winning 30 0x200003 0x8000400020000000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x8db0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffbfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400100000000 : Winning 30 0x200003 0x8000400100000000 :=
  nodePacked 12 2 false
    [(0x2604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbffeffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000402000000000 : Winning 30 0x200003 0x8000402000000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbfdfffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000408000000000 : Winning 30 0x200003 0x8000408000000000 :=
  nodePacked 12 2 false
    [(0x6604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x8930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbf7fffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800000000100 : Winning 30 0x200003 0x8000800000000100 :=
  nodePacked 15 2 false
    [(0xc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7ad0, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff7fffffdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800000002000 : Winning 30 0x200003 0x8000800000002000 :=
  nodePacked 15 2 false
    [(0x4, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23))))))))),
    (0xefe5dde5bde5770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x101000180010880, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x7000220024000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x2000000000, .force 3 2 (.force 10 5 (.force 11 7 (.force 8 9 (.force 4 12 (.force 41 61 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800002000000 : Winning 30 0x200003 0x8000800002000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff7ffffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800008000000 : Winning 30 0x200003 0x8000800008000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x400020003670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff3fffd7df4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800020000000 : Winning 30 0x200003 0x8000800020000000 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xdb0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fff7fff5fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000808000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800080800000,
     True.intro⟩

public theorem win_200003_8000800080000000 : Winning 30 0x200003 0x8000800080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fff7fff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000800100000000 : Winning 30 0x200003 0x8000800100000000 :=
  nodePacked 37 2 false
    [(0x5ddd7ddc5ddd5fdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e0000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d0000800000,
     True.intro⟩

public theorem win_200003_8000808000000000 : Winning 30 0x200003 0x8000808000000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fff7777ffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000808800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8000888000000000,
     True.intro⟩

public theorem win_200003_8001000000002000 : Winning 30 0x200003 0x8001000000002000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x80000000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x954ddbfdddf88a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.fork 38 51 55)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7202220022004000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x8004000000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 28 (.force 32 36 (.force 42 43 (.force 37 47 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8021000000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8401000000000080,
     True.intro⟩

public theorem win_200003_8001000020000000 : Winning 30 0x200003 0x8001000020000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7bdeffffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8021000000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8401000000800000,
     True.intro⟩

public theorem win_200003_8001000080000000 : Winning 30 0x200003 0x8001000080000000 :=
  nodePacked 15 2 false
    [(0xc, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x7ad0, .force 41 61 (.force 3 2 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53)))))),
    (0x420, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 30 (.force 33 37 (.force 17 49 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))))),
    (0x7bdeffff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8021000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8401000080000000,
     True.intro⟩

public theorem win_200003_8002000000002000 : Winning 30 0x200003 0x8002000000002000 :=
  nodePacked 12 2 false
    [(0x40024c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0x550c997cd97cdb0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x7205360830080000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x888004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x20000000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 41 60 61)))))))))]
    [25, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8010000000400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8010002000000080,
     True.intro⟩

public theorem win_200003_8002000000008000 : Winning 30 0x200003 0x8002000000008000 :=
  nodePacked 12 2 false
    [(0xc, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0xdd569b76d9729b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 9 6 (.force 38 35 (.fork 25 51 57))))))),
    (0x8004000000640, .force 4 8 (.force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x7200160812084000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x20000000400000, .force 4 8 (.force 3 2 (.force 9 6 (.force 13 5 (.force 38 55 (.force 61 41 (.force 29 45 (.fork 25 17 51))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8010000080008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8010800000008000,
     True.intro⟩

public theorem win_200003_8002000020000000 : Winning 30 0x200003 0x8002000020000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0x910, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0xa0a0, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x7ffdffffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002000080000000 : Winning 30 0x200003 0x8002000080000000 :=
  nodePacked 15 2 false
    [(0x804, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))),
    (0x3770, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 60 22 (.force 45 30 (.fork 37 33 48))))))),
    (0x7ffdffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002100000000000 : Winning 30 0x200003 0x8002100000000000 :=
  nodePacked 15 2 false
    [(0x804, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 48 26 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffdefffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002200000000000 : Winning 30 0x200003 0x8002200000000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0x910, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0xa0a0, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x7ffddfffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002400000000000 : Winning 30 0x200003 0x8002400000000000 :=
  nodePacked 12 2 false
    [(0x24c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53))))))))))),
    (0xadb0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x7ffdbfffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8002800000000000 : Winning 30 0x200003 0x8002800000000000 :=
  nodePacked 15 2 false
    [(0x804, .force 5 10 (.force 9 13 (.force 37 53 (.force 41 61 (.force 57 25 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))))),
    (0x88, .force 5 10 (.force 13 9 (.force 12 14 (.force 61 41 (.force 29 45 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffd7fffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8008200000000000 : Winning 30 0x200003 0x8008200000000000 :=
  nodePacked 17 2 false
    [(0x55559dddddddcfdc, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x402002001020, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.force 56 11 (.fork 60 22 52)))))))),
    (0x2000, .force 25 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 9 6 (.force 8 4 (.force 40 56 (.fork 20 28 60))))))))))))),
    (0x2220020020000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))))]
    [33, 49, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_60000006000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_60000004200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_70000004000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_e0000004000,
     True.intro⟩

public theorem win_200003_8008800000000000 : Winning 30 0x200003 0x8008800000000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x77777fffffdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8088800000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8808800000000000,
     True.intro⟩

public theorem win_200003_8020000020000000 : Winning 30 0x200003 0x8020000020000000 :=
  nodePacked 12 2 false
    [(0x24c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46))))))))),
    (0x8db0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7bdeffffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8021000000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8420000000800000,
     True.intro⟩

public theorem win_200003_8020000080000000 : Winning 30 0x200003 0x8020000080000000 :=
  nodePacked 15 2 false
    [(0x8c, .force 5 10 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 37 49 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.fork 12 4 14))))))))))),
    (0x3770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x800, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))))),
    (0x7bdeffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8021000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8420000080000000,
     True.intro⟩

public theorem win_200003_8020100000000000 : Winning 30 0x200003 0x8020100000000000 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x5dd0eff0ffd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x8000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x2206000000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 19 17 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020200000000000 : Winning 30 0x200003 0x8020200000000000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.force 42 58 (.force 41 61 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x7fd4dff0ffd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x300010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 56 52 (.force 26 11 (.force 42 43 (.force 10 58 (.fork 15 5 37))))))))),
    (0xa000c000e0000, .force 16 32 (.force 26 31 (.force 15 37 (.force 3 2 (.force 11 7 (.fork 41 56 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8020400000000000 : Winning 30 0x200003 0x8020400000000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 32 36 (.force 51 25 (.force 17 34 (.force 49 33 (.fork 48 16 50))))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x7bdebfffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8021080000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8420080000000000,
     True.intro⟩

public theorem win_200003_8080000080000000 : Winning 30 0x200003 0x8080000080000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7777ffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [51, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8088000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_8880000080000000,
     True.intro⟩

public theorem win_200003_8080100000000000 : Winning 30 0x200003 0x8080100000000000 :=
  nodePacked 51 2 false
    [(0x4210000000d000c, .force 17 34 (.force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))),
    (0x7b54eff1ffd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x2000e00020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8080400000000000 : Winning 30 0x200003 0x8080400000000000 :=
  nodePacked 51 2 false
    [(0x50000000d000c, .force 61 41 (.force 17 34 (.force 49 33 (.force 53 57 (.force 37 5 (.fork 25 13 29)))))),
    (0x7f70bbb1dfd0eff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x40400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.force 6 9 (.fork 22 54 60))))))),
    (0x2000a00000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))),
    (0x4000000000, .force 3 2 (.force 19 35 (.force 41 61 (.force 60 22 (.force 40 20 (.force 17 34 (.force 42 43 (.force 18 16 (.fork 33 48 49)))))))))]
    [12, 29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8401000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8420000080000000,
     True.intro⟩

public theorem win_200003_8080800000000000 : Winning 30 0x200003 0x8080800000000000 :=
  nodePacked 51 2 false
    [(0x4010008000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7b547ff17fd07ff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x22000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 25 12 (.force 57 9 (.fork 60 22 54)))))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8808000080000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8880000080000000,
     True.intro⟩

public theorem win_200003_9000000000000100 : Winning 30 0x200003 0x9000000000000100 :=
  nodePacked 17 2 false
    [(0x400d000c000d0004, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x8, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0xff0fff1ffd0fef0, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004800400,
     True.intro⟩

public theorem win_200003_a000000000100000 : Winning 30 0x200003 0xa000000000100000 :=
  nodePacked 5 2 false
    [(0x2000200050dc, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0xfffdfffdfcf0100, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x2a00, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x400, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))))),
    (0x8000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40004010400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_200003_a000000008000000 : Winning 30 0x200003 0xa000000008000000 :=
  nodePacked 17 2 false
    [(0x50000000d000c, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0xff0fff0f7d0fff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x2000b00000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.force 8 4 (.force 10 11 (.fork 5 13 15)))))))),
    (0x400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 12 6 (.force 4 8 (.force 60 22 (.force 44 28 (.fork 38 35 51))))))))))),
    (0x8000000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 12 6 (.force 4 8 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40804000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040800000400,
     True.intro⟩

public theorem win_200003_a000000080000000 : Winning 30 0x200003 0xa000000080000000 :=
  nodePacked 15 2 false
    [(0x50dc, .force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))),
    (0x2b00, .force 3 2 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0xfffffff7fdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [5, 10, 60, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_a000000080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_a000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_b000000080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_e000000080000000,
     True.intro⟩

public theorem win_200003_c000000000000080 : Winning 30 0x200003 0xc000000000000080 :=
  nodePacked 5 2 false
    [(0x1ddddddddddddd5c, .force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x2200, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x222222222020000, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040200000400,
     True.intro⟩

public theorem win_200003_c000000000000100 : Winning 30 0x200003 0xc000000000000100 :=
  nodePacked 17 2 false
    [(0x1dddbdddddddcedc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220422022003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000800400,
     True.intro⟩

public theorem win_200003_c000000000000200 : Winning 30 0x200003 0xc000000000000200 :=
  nodePacked 17 2 false
    [(0x1dddbdddddddcddc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220422022003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 8 4 (.force 41 61 (.force 60 22 (.force 42 59 (.fork 40 20 43)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000000480,
     True.intro⟩

public theorem win_200003_c000000000000800 : Winning 30 0x200003 0xc000000000000800 :=
  nodePacked 17 2 false
    [(0x1cddbdddd9ddc7dc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x320422026003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400048000000400,
     True.intro⟩

public theorem win_200003_c000000000100000 : Winning 30 0x200003 0xc000000000100000 :=
  nodePacked 5 2 false
    [(0x1bdcdddfddcddddc, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x423222022020000, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_200003_c000000001000000 : Winning 30 0x200003 0xc000000001000000 :=
  nodePacked 17 2 false
    [(0x1dddbddddcddcfdc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220422022003020, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000080400,
     True.intro⟩

public theorem win_200003_c000000002000000 : Winning 30 0x200003 0xc000000002000000 :=
  nodePacked 5 2 false
    [(0x4c, .force 53 37 (.force 13 9 (.force 61 41 (.force 57 49 (.force 45 29 (.force 15 10 (.force 60 30 (.force 54 51 (.force 55 52 (.force 4 38 (.fork 12 8 14))))))))))),
    (0x3b90, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x400, .force 37 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 22 52 (.fork 41 60 61))))))),
    (0x1000000000004000, .force 61 41 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x8000, .force 37 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 52 20 (.force 48 24 (.force 33 18 (.fork 41 45 61))))))))))),
    (0xffffbfffd9f0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))),
    (0x40000400000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000001400,
     True.intro⟩

public theorem win_200003_c000000008000000 : Winning 30 0x200003 0xc000000008000000 :=
  nodePacked 17 2 false
    [(0x1dddbdddd5ddcfdc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220422022003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040800000400,
     True.intro⟩

public theorem win_200003_c000000020000000 : Winning 30 0x200003 0xc000000020000000 :=
  nodePacked 12 2 false
    [(0x1000000000400004, .force 61 41 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 14 26 (.force 15 13 (.force 5 10 (.fork 53 37 57))))))))))),
    (0x8, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.force 16 32 (.force 24 36 (.force 26 31 (.force 25 27 (.fork 51 38 50))))))))))))),
    (0xaee0, .force 4 8 (.force 3 2 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0xffffbffdf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [42, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800040000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880000000800000,
     True.intro⟩

public theorem win_200003_c000000080000000 : Winning 30 0x200003 0xc000000080000000 :=
  nodePacked 15 2 false
    [(0x10000400004050dc, .force 61 41 (.force 5 10 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))),
    (0xffffbff7f9f0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2a00, .force 5 10 (.force 37 53 (.force 48 26 (.force 3 2 (.force 33 18 (.fork 41 45 61))))))]
    [5, 10, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_c000000080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_c000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_e000000080000000,
     True.intro⟩

public theorem win_200003_c000010000000000 : Winning 30 0x200003 0xc000010000000000 :=
  nodePacked 5 2 false
    [(0x1bdcd0dfdddddddc, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x4232e2022020000, .force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040080000400,
     True.intro⟩

public theorem win_200003_c000080000000000 : Winning 30 0x200003 0xc000080000000000 :=
  nodePacked 5 2 false
    [(0x4000040dd54, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0xffff3ffff9f0080, .force 3 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x1000000000002200, .force 61 41 (.force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))))]
    [3, 61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400842000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400840000000400,
     True.intro⟩

public theorem win_200003_c000100000000000 : Winning 30 0x200003 0xc000100000000000 :=
  nodePacked 17 2 false
    [(0x1dddad95ddddcfdc, .force 61 41 (.force 25 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x220426022003020, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))),
    (0x800000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040040000400,
     True.intro⟩

end TicTacToe.Qubic
