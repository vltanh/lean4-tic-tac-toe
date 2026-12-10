module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000000080004000 : Winning 30 0x200003 0x8000000080004000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x29b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fff7fff7fdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800080000800,
     True.intro⟩

public theorem win_200003_8000000080010000 : Winning 30 0x200003 0x8000000080010000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffffff7fde0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000080020000 : Winning 30 0x200003 0x8000000080020000 :=
  nodePacked 15 2 false
    [(0x7ad4, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x420, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7fffffff7fdd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000090000000 : Winning 30 0x200003 0x8000000090000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60))))))))))),
    (0x29b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fff7fff0fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [15, 29, 30, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080088000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080880000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800080080000,
     True.intro⟩

public theorem win_200003_80000000c0000000 : Winning 30 0x200003 0x80000000c0000000 :=
  nodePacked 12 2 false
    [(0x464c, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 20 52 (.fork 40 32 60))))))))))),
    (0x2930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fff7fff0fdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [15, 28, 29, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000088800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800088000000,
     True.intro⟩

public theorem win_200003_8000000100000400 : Winning 30 0x200003 0x8000000100000400 :=
  nodePacked 17 2 false
    [(0xd000c000d404c, .force 41 61 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37))))),
    (0x7ff0fff0ffd0bbb0, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 25 29 (.force 51 34 (.force 35 19 (.fork 38 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000100004000 : Winning 30 0x200003 0x8000000100004000 :=
  nodePacked 5 2 false
    [(0x800080009d5c, .force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))),
    (0x7fff7ffe7fdf0080, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))),
    (0x2200, .force 41 61 (.force 15 10 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000110000000 : Winning 30 0x200003 0x8000000110000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x7ffffffeefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000140000000 : Winning 30 0x200003 0x8000000140000000 :=
  nodePacked 25 2 false
    [(0x4fddddde9ddd5ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302022200000a220, .force 17 29 (.force 51 34 (.force 3 2 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000200000400 : Winning 30 0x200003 0x8000000200000400 :=
  nodePacked 37 2 false
    [(0x5bdcddddddddd0dc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x420000020002220, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 48 16 (.force 56 52 (.fork 26 11 15))))))))),
    (0x2002200002020900, .force 3 2 (.force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 15 14 (.force 27 39 (.fork 26 24 48))))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 44 36 (.force 12 28 (.force 4 8 (.fork 38 35 55))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000200004000 : Winning 30 0x200003 0x8000000200004000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffdffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000210000000 : Winning 30 0x200003 0x8000000210000000 :=
  nodePacked 25 2 false
    [(0x5fddddddcddddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x202020022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x22000000000200, .force 3 2 (.force 17 29 (.force 51 34 (.force 35 19 (.force 41 61 (.fork 38 12 44)))))),
    (0x2000020000000000, .force 17 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000240000000 : Winning 30 0x200003 0x8000000240000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7ffffffdbfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000400002000 : Winning 30 0x200003 0x8000000400002000 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0xeee5df05b9e57f0, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x4010800, .force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 38 55 (.force 44 35 (.fork 12 8 28))))))))),
    (0x800b80008000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 52 (.force 8 24 (.force 11 26 (.force 9 10 (.fork 12 4 6))))))))),
    (0x7110220020400000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.force 12 8 (.force 24 36 (.fork 25 27 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000402000000 : Winning 30 0x200003 0x8000000402000000 :=
  nodePacked 48 2 false
    [(0x4, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0xeee7df0799e77f0, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x800284008800, .force 32 16 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x900010000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 37 15 (.fork 33 18 45))))))),
    (0x7110020000400000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000410000000 : Winning 30 0x200003 0x8000000410000000 :=
  nodePacked 37 2 false
    [(0x5dddfdd9cddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000420000000 : Winning 30 0x200003 0x8000000420000000 :=
  nodePacked 12 2 false
    [(0x4000000040604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 38 51 (.force 60 22 (.fork 44 28 35))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7ffbfffbdfdb4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000800004000 : Winning 30 0x200003 0x8000000800004000 :=
  nodePacked 37 2 false
    [(0xfddddd5dddd9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x7002220222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000810000000 : Winning 30 0x200003 0x8000000810000000 :=
  nodePacked 37 2 false
    [(0x5ddded95cddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202124222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001000004000 : Winning 30 0x200003 0x8000001000004000 :=
  nodePacked 25 2 false
    [(0x5fddddcfdddd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001010000000 : Winning 30 0x200003 0x8000001010000000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0ffe1efd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000001040000000 : Winning 30 0x200003 0x8000001040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffffefbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002000004000 : Winning 30 0x200003 0x8000002000004000 :=
  nodePacked 12 2 false
    [(0x684, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa930, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffdfffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002010000000 : Winning 30 0x200003 0x8000002010000000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 38 55 (.force 51 25 (.force 41 61 (.force 34 17 (.force 42 46 (.force 35 44 (.force 40 43 (.force 60 20 (.fork 3 19 22)))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x640, .force 4 8 (.force 38 55 (.force 51 25 (.force 41 61 (.force 34 17 (.force 42 46 (.force 35 44 (.force 40 43 (.force 60 20 (.fork 3 2 19)))))))))),
    (0x7fffffdfefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000002040000000 : Winning 30 0x200003 0x8000002040000000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffdfbfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000004010000000 : Winning 30 0x200003 0x8000004010000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffffbfefdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008000004000 : Winning 30 0x200003 0x8000008000004000 :=
  nodePacked 25 2 false
    [(0x5fdddd5fdddd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008010000000 : Winning 30 0x200003 0x8000008010000000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7bd4ff71efd0fff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x423000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000008040000000 : Winning 30 0x200003 0x8000008040000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffff7fbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000000010 : Winning 30 0x200003 0x8000010000000010 :=
  nodePacked 25 2 false
    [(0x5fddd0dfddddddcc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22282020022020, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))),
    (0x2000060000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000000020 : Winning 30 0x200003 0x8000010000000020 :=
  nodePacked 51 2 false
    [(0x900000004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 12 38 (.force 60 54 (.force 22 3 (.fork 28 19 44))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x7ff4fef0ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000000400 : Winning 30 0x200003 0x8000010000000400 :=
  nodePacked 25 2 false
    [(0x5fddd0dfddddd9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202e2000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010000004000 : Winning 30 0x200003 0x8000010000004000 :=
  nodePacked 25 2 false
    [(0x5fddd0dfdddd9ddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202e2000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010010000000 : Winning 30 0x200003 0x8000010010000000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fef1efd0fff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000010040000000 : Winning 30 0x200003 0x8000010040000000 :=
  nodePacked 15 2 false
    [(0x19dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x7ffffeffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020000000010 : Winning 30 0x200003 0x8000020000000010 :=
  nodePacked 17 2 false
    [(0x90005000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x7ff0fdf0ffd8ffe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 42 59 (.force 26 58 (.force 31 16 (.force 27 24 (.fork 19 23 35))))))))))))),
    (0x400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 51 50 (.force 39 27 (.fork 38 12 36))))))))),
    (0x1000000000000, .force 25 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37))))))),
    (0x4000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 51 34 (.force 39 27 (.fork 38 12 36))))))))),
    (0x8000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 16 32 (.force 19 18 (.force 22 28 (.fork 7 11 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020000000020 : Winning 30 0x200003 0x8000020000000020 :=
  nodePacked 17 2 false
    [(0x40004, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x10008, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.fork 26 15 27)))))))),
    (0x7ff0fdf0ffd8ffd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x7000300000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 2 3 (.force 42 59 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12))))))))))),
    (0x8000800000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020000000400 : Winning 30 0x200003 0x8000020000000400 :=
  nodePacked 17 2 false
    [(0x4404c, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x7ff0fdf0ffd8bbb0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x3000000010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12))))))))),
    (0x4000300000000, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 2 3 (.force 42 59 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 51 35 (.force 22 28 (.force 20 23 (.force 60 40 (.force 54 57 (.fork 38 6 12))))))))))),
    (0x8000800000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020000004000 : Winning 30 0x200003 0x8000020000004000 :=
  nodePacked 17 2 false
    [(0x4044c, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x7774fdf0ffd8bbb0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x883000300010000, .force 25 29 (.force 3 2 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))),
    (0x400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.force 12 4 (.fork 51 38 50))))))))))),
    (0x800000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))))),
    (0x8000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 16 32 (.force 19 18 (.force 22 28 (.force 7 52 (.fork 3 2 11)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020010000000 : Winning 30 0x200003 0x8000020010000000 :=
  nodePacked 17 2 false
    [(0x8000d000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x7bd4fdf1efd0fff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x423000200000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000020040000000 : Winning 30 0x200003 0x8000020040000000 :=
  nodePacked 17 2 false
    [(0xd000c, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x7bd4fdf1bfd0fff0, .force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))),
    (0x423000200000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))),
    (0x8000c00000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000040000000010 : Winning 30 0x200003 0x8000040000000010 :=
  nodePacked 25 2 false
    [(0x5fddd0dfddddddcc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022020000000220, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))),
    (0x292020022000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 51 38 (.force 19 35 (.fork 22 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000040000000020 : Winning 30 0x200003 0x8000040000000020 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x3ff0fbf0ff98ffd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000080000000010 : Winning 30 0x200003 0x8000080000000010 :=
  nodePacked 5 2 false
    [(0x59dcd5dfdd5dddc4, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x622200022822200, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x1002000000000, .force 3 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x2000020000000000, .force 13 9 (.force 3 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_842000020000,
     True.intro⟩

public theorem win_200003_8000080000000020 : Winning 30 0x200003 0x8000080000000020 :=
  nodePacked 51 2 false
    [(0x800080004, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x7bd0f7f1ffd0ffd0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x427000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000080000020008,
     True.intro⟩

public theorem win_200003_8000080010000000 : Winning 30 0x200003 0x8000080010000000 :=
  nodePacked 25 2 false
    [(0x5fddd0dfcd5dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020272000802220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_842000040000,
     True.intro⟩

public theorem win_200003_8000100000000010 : Winning 30 0x200003 0x8000100000000010 :=
  nodePacked 48 2 false
    [(0x400060004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 15 37 (.force 10 5 (.force 42 58 (.fork 40 20 43))))))))),
    (0x7ff0eff0ffd8ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100000000020 : Winning 30 0x200003 0x8000100000000020 :=
  nodePacked 51 2 false
    [(0xc, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))),
    (0x7bd4eff1ffd0ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x423000e000f0000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100000004000 : Winning 30 0x200003 0x8000100000004000 :=
  nodePacked 37 2 false
    [(0x5ddded95dddd9ddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202024a22020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100000010000 : Winning 30 0x200003 0x8000100000010000 :=
  nodePacked 25 2 false
    [(0xdddeddddddcdddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2220022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x6222000000000200, .force 3 2 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000020000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100000020000 : Winning 30 0x200003 0x8000100000020000 :=
  nodePacked 15 2 false
    [(0x884, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffefffffdd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100010000000 : Winning 30 0x200003 0x8000100010000000 :=
  nodePacked 12 2 false
    [(0x464c, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.force 48 24 (.force 16 32 (.fork 26 15 31))))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x7fffefffefdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000100040000000 : Winning 30 0x200003 0x8000100040000000 :=
  nodePacked 15 2 false
    [(0x88c, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7fffefffbfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200000000010 : Winning 30 0x200003 0x8000200000000010 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x7ff0dff0ffd8ffe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200000000020 : Winning 30 0x200003 0x8000200000000020 :=
  nodePacked 51 2 false
    [(0x4, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 61 41 (.force 26 15 (.fork 16 31 32)))))))),
    (0x7ff4dff0ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000f00070000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200000010000 : Winning 30 0x200003 0x8000200000010000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))),
    (0x7fffdfffffde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200000020000 : Winning 30 0x200003 0x8000200000020000 :=
  nodePacked 15 2 false
    [(0x8c, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 48 26 (.force 32 16 (.force 42 47 (.force 8 59 (.fork 12 4 14))))))))),
    (0x1770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2800, .force 2 3 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))))),
    (0x7fffdfffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200010000000 : Winning 30 0x200003 0x8000200010000000 :=
  nodePacked 12 2 false
    [(0x64c, .force 4 8 (.force 41 61 (.force 38 55 (.force 35 44 (.force 51 25 (.force 34 17 (.force 32 33 (.force 42 46 (.force 47 37 (.fork 43 39 40)))))))))),
    (0x89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x2000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x7fffdfffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200040000000 : Winning 30 0x200003 0x8000200040000000 :=
  nodePacked 15 2 false
    [(0x8c, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))),
    (0x1770, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2800, .force 2 3 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))))),
    (0x7fffdfffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000200400000000 : Winning 30 0x200003 0x8000200400000000 :=
  nodePacked 37 2 false
    [(0x5dddddd9dddddfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 48 16 (.force 56 52 (.fork 26 11 15))))))))),
    (0x2000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.fork 41 60 61)))))),
    (0x2202020222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400000000010 : Winning 30 0x200003 0x8000400000000010 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x7ff0bff0dfd8efe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x1000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4000040000100004,
     True.intro⟩

public theorem win_200003_8000400000000020 : Winning 30 0x200003 0x8000400000000020 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x70000000000d10, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x3000020000400040, .force 4 8 (.force 2 3 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 18 (.force 26 14 (.force 16 31 (.fork 48 32 49))))))))),
    (0x4707bdbfff9fe080, .force 3 2 (.force 4 8 (.force 38 55 (.force 6 9 (.force 22 54 (.fork 41 60 61)))))),
    (0x888004000000200, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000400000004000 : Winning 30 0x200003 0x8000400000004000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x3fffbfffbfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8800080000000800,
     True.intro⟩

public theorem win_200003_8000400000010000 : Winning 30 0x200003 0x8000400000010000 :=
  nodePacked 12 2 false
    [(0x2604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x89b0, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffbfffffde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
