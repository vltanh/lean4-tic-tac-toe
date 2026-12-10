module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1108 : Winning 30 0x200003 0x1108 :=
  nodePacked 37 2 false
    [(0xdfddddddddddcc94, .force 41 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022000, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2002022000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_2022002000,
     True.intro⟩

public theorem win_200003_2048 : Winning 30 0x200003 0x2048 :=
  nodePacked 12 2 false
    [(0x7775bb9bfdddcea4, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x802002000000110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x88404400020000, .force 8 4 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58)))))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2088 : Winning 30 0x200003 0x2088 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bde5b54, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20000000000420, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x400800084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x2000000000, .force 41 61 (.force 10 5 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 61 41 (.force 63 47 (.force 60 62 (.force 30 45 (.force 29 28 (.force 17 25 (.force 22 18 (.force 33 49 (.fork 20 23 40))))))))))))),
    (0x1000000000000, .force 61 41 (.force 63 42 (.force 60 62 (.force 30 45 (.force 31 47 (.force 28 29 (.force 16 26 (.fork 20 24 40)))))))),
    (0x8000000000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.force 48 26 (.force 32 16 (.fork 42 43 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2108 : Winning 30 0x200003 0x2108 :=
  nodePacked 37 2 false
    [(0x73de7bdf79de50d4, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xc21000086018e20, .force 41 61 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000840000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2208 : Winning 30 0x200003 0x2208 :=
  nodePacked 12 2 false
    [(0x77f7f3bbdd5dcce4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x800000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x8004400020000, .force 8 4 (.force 61 41 (.force 63 42 (.force 46 29 (.force 60 62 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))))))),
    (0x80020800000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000040002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2808 : Winning 30 0x200003 0x2808 :=
  nodePacked 15 2 false
    [(0x7fde7bdc7bda53d4, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x2000000420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.force 29 12 (.force 17 25 (.force 49 33 (.force 51 34 (.fork 57 53 54))))))))))),
    (0x184010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x20800200040000, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x1000000000000, .force 5 10 (.force 53 37 (.force 61 41 (.force 49 57 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 46 44 (.force 29 12 (.fork 17 25 33))))))))))),
    (0x8000000000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_3008 : Winning 30 0x200003 0x3008 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bde4994, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20000000000420, .force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))),
    (0x400800084010000, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))),
    (0x2000000000, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 11 56 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x1000000000000, .force 61 41 (.force 63 42 (.force 60 62 (.force 30 45 (.force 31 47 (.force 28 29 (.force 16 26 (.fork 20 24 40)))))))),
    (0x8000000000000000, .force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_3048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_3208,
     True.intro⟩

public theorem win_200003_8044 : Winning 30 0x200003 0x8044 :=
  nodePacked 12 3 false
    [(0x7777bbbbfddd2aa8, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x80000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))))),
    (0x8808440402020000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x4000000000, .force 8 4 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 17 29 (.force 49 33 (.fork 13 5 37))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8b00,
     True.intro⟩

public theorem win_200003_8048 : Winning 30 0x200003 0x8048 :=
  nodePacked 12 2 false
    [(0x7777bbbfdddd6624, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x88000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))))),
    (0x800400022020000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x4000000000, .force 61 41 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.force 51 25 (.force 34 17 (.fork 42 43 46)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d200,
     True.intro⟩

public theorem win_200003_8108 : Winning 30 0x200003 0x8108 :=
  nodePacked 37 2 false
    [(0xcfdddddd9ddd5454, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000062022220, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x1000220200000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12)))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_22220000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_222020000000,
     True.intro⟩

public theorem win_200003_a008 : Winning 30 0x200003 0xa008 :=
  nodePacked 12 2 false
    [(0x7f77bbbbdddd4664, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))),
    (0x88404422020000, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 44 28 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d080,
     True.intro⟩

public theorem win_200003_b000 : Winning 30 0x200003 0xb000 :=
  nodePacked 14 2 false
    [(0xffff0ffff0f0ff0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x30000100000, .force 2 3 (.force 6 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46))))))),
    (0x4000000000800000, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000000000, .force 2 3 (.force 6 10 (.force 42 63 (.force 22 62 (.force 61 41 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))),
    (0x2000000000000000, .force 2 3 (.force 42 63 (.force 62 22 (.force 46 30 (.force 38 34 (.force 26 50 (.fork 10 6 58)))))))]
    [2, 3, 22, 42, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_8188,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_9088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_2008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_40000008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200811_400000008088,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201811_8000000000008188),
     True.intro⟩

public theorem win_200003_40108 : Winning 30 0x200003 0x40108 :=
  nodePacked 48 2 false
    [(0x7bfe7bde7bda7ad4, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x802180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x400000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.force 5 13 (.fork 37 15 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42008 : Winning 30 0x200003 0x42008 :=
  nodePacked 48 2 false
    [(0x7bdefbde7bda5bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x8000040000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_80108 : Winning 30 0x200003 0x80108 :=
  nodePacked 51 2 false
    [(0x7777bbbbddd5eee4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001010, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_82008 : Winning 30 0x200003 0x82008 :=
  nodePacked 51 2 false
    [(0x7777fbbbddd5cee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x8880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100108 : Winning 30 0x200003 0x100108 :=
  nodePacked 37 2 false
    [(0xdfddddddddcddcd4, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100140 : Winning 30 0x200003 0x100140 :=
  nodePacked 37 2 false
    [(0xdfddddddddcddc9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100180 : Winning 30 0x200003 0x100180 :=
  nodePacked 37 2 false
    [(0xdfddddddddcddc5c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100300 : Winning 30 0x200003 0x100300 :=
  nodePacked 10 2 false
    [(0x7bfefbde7bce78dc, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x2180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 26 58 (.force 18 30 (.force 50 34 (.fork 14 6 38))))))),
    (0x1000004000000, .force 2 3 (.force 5 15 (.force 6 14 (.force 7 4 (.force 42 63 (.force 22 62 (.fork 37 52 53))))))),
    (0x8400040000000000, .force 3 2 (.force 15 5 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100900 : Winning 30 0x200003 0x100900 :=
  nodePacked 9 2 false
    [(0xddfdfdddddcdd4dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 3 2 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x2202020222020000, .force 5 13 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_101100 : Winning 30 0x200003 0x101100 :=
  nodePacked 37 2 false
    [(0xdfddddddddcdccdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000002000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220220022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102008 : Winning 30 0x200003 0x102008 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bce5fd4, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x802180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000000, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 37 (.force 10 5 (.force 8 9 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102040 : Winning 30 0x200003 0x102040 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bce5f9c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102080 : Winning 30 0x200003 0x102080 :=
  nodePacked 48 2 false
    [(0x7bfe7bde7bce5b5c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102100 : Winning 30 0x200003 0x102100 :=
  nodePacked 48 2 false
    [(0x7bfe7bde7bce5adc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102200 : Winning 30 0x200003 0x102200 :=
  nodePacked 48 2 false
    [(0x7bde7bde7bce5ddc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102800 : Winning 30 0x200003 0x102800 :=
  nodePacked 48 2 false
    [(0x7bdefbde7bce53dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_103000 : Winning 30 0x200003 0x103000 :=
  nodePacked 15 2 false
    [(0x7bde7bdf7bce4bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x20002000000420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8401840084010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108040 : Winning 30 0x200003 0x108040 :=
  nodePacked 51 2 false
    [(0x7777bbbbddcd6fac, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880444022001010, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108100 : Winning 30 0x200003 0x108100 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xfff0fff1ffc07ef0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_10a000 : Winning 30 0x200003 0x10a000 :=
  nodePacked 12 2 false
    [(0x7777bbbfddcd4eec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x888004000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000440022020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_140100 : Winning 30 0x200003 0x140100 :=
  nodePacked 37 2 false
    [(0xddddfdddddc9dedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_142000 : Winning 30 0x200003 0x142000 :=
  nodePacked 48 2 false
    [(0x7bfe7bde7bca5bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400842000008420, .force 16 32 (.force 3 2 (.force 41 61 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))),
    (0x180010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))),
    (0x4000000, .force 32 16 (.force 2 3 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_182000 : Winning 30 0x200003 0x182000 :=
  nodePacked 48 2 false
    [(0x7bdefbde7bc65bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x8420040084008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x2100010000, .force 3 2 (.force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.fork 33 17 18))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400108 : Winning 30 0x200003 0x400108 :=
  nodePacked 17 2 false
    [(0xdddddddddd9ddcd4, .force 41 61 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37))))),
    (0x2222202200002220, .force 51 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x22000000, .force 41 61 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_20100400008,
     True.intro⟩

public theorem win_200003_400140 : Winning 30 0x200003 0x400140 :=
  nodePacked 37 2 false
    [(0x7f9e7b9e7b9e7a9c, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840184018400, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000020000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_7000020000000,
     True.intro⟩

public theorem win_200003_400180 : Winning 30 0x200003 0x400180 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9ddc5c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400300 : Winning 30 0x200003 0x400300 :=
  nodePacked 11 2 false
    [(0x8c, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))),
    (0x9efef8de7a9e7470, .force 41 61 (.force 26 56 (.force 3 2 (.force 16 31 (.force 48 32 (.fork 15 7 37)))))),
    (0x8000, .force 3 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 33 18 (.force 37 45 (.force 53 5 (.fork 63 42 58))))))))),
    (0x1000180010000, .force 42 63 (.force 3 2 (.force 15 7 (.force 41 61 (.force 26 56 (.fork 10 5 58)))))),
    (0x6100030001000000, .force 42 63 (.force 3 2 (.force 15 7 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))),
    (0x4000000, .force 41 61 (.force 3 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 7 (.force 5 10 (.force 37 53 (.fork 45 30 33))))))))),
    (0x2000000000, .force 41 61 (.force 42 63 (.force 3 2 (.force 26 56 (.force 10 58 (.fork 15 5 7)))))),
    (0x40000000000, .force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400900 : Winning 30 0x200003 0x400900 :=
  nodePacked 9 2 false
    [(0xddedfddddd9dd45c, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x100022000020a0, .force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.force 12 46 (.fork 3 2 6)))))),
    (0x2202020022020000, .force 5 13 (.force 3 2 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_401100 : Winning 30 0x200003 0x401100 :=
  nodePacked 37 2 false
    [(0xdfdddddddd9dccdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000002000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220220022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402008 : Winning 30 0x200003 0x402008 :=
  nodePacked 25 2 false
    [(0x88404400021014, .force 42 63 (.force 41 61 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x2f77b9bbdd9dcee0, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0xc000000000000100, .force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 24 36 (.force 40 56 (.fork 41 43 61)))))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x1000000000000000, .force 41 61 (.force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1002000008040,
     True.intro⟩

public theorem win_200003_402040 : Winning 30 0x200003 0x402040 :=
  nodePacked 38 2 false
    [(0x7777bbbbfd9dceac, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x880000002000110, .force 3 2 (.force 42 63 (.force 41 61 (.force 34 46 (.force 51 17 (.fork 35 19 44)))))),
    (0x400400021000, .force 55 4 (.force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.fork 63 42 59)))))),
    (0x8008040000000000, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.fork 5 10 53)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402080 : Winning 30 0x200003 0x402080 :=
  nodePacked 37 2 false
    [(0x7bde7bdf7b9e5b5c, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000840000000000, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 25 29 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402100 : Winning 30 0x200003 0x402100 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e5adc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402200 : Winning 30 0x200003 0x402200 :=
  nodePacked 37 2 false
    [(0x7fde7bde7b9e59dc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x21000084018420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8000800100000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56))))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_402800 : Winning 30 0x200003 0x402800 :=
  nodePacked 48 2 false
    [(0x7bfe7bde7b9e53dc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400802080008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_403000 : Winning 30 0x200003 0x403000 :=
  nodePacked 15 2 false
    [(0x7bde7bdebb9a4bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8420800040040420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x2100010000, .force 3 2 (.force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.fork 11 7 56)))))),
    (0x4000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.fork 60 20 30))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 61 (.force 11 56 (.fork 3 2 7))))))),
    (0x1000000000000, .force 63 42 (.force 41 61 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408040 : Winning 30 0x200003 0x408040 :=
  nodePacked 38 2 false
    [(0x8000000000004, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x3777bbbfdd9d6ea8, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x880000020001110, .force 41 61 (.force 35 44 (.force 3 2 (.force 51 19 (.force 34 17 (.fork 42 46 63)))))),
    (0xc000400000020000, .force 4 55 (.force 41 61 (.force 35 44 (.force 12 8 (.force 51 25 (.fork 3 2 19)))))),
    (0x2000000, .force 42 63 (.force 3 2 (.force 34 46 (.force 51 17 (.force 41 61 (.fork 35 19 44)))))),
    (0x40000000000, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_408100 : Winning 30 0x200003 0x408100 :=
  nodePacked 51 2 false
    [(0x40050408000d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff0fbf1ff907ef0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 41 61 (.force 3 2 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40a000 : Winning 30 0x200003 0x40a000 :=
  nodePacked 12 2 false
    [(0x77773bbb7d9d4eec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888800480000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000400000020000, .force 4 8 (.force 41 61 (.force 3 2 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x2000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 42 63 (.force 25 59 (.fork 9 6 57)))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_440100 : Winning 30 0x200003 0x440100 :=
  nodePacked 26 2 false
    [(0x7bde7bde7b9a7edc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x8000000000008020, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 9 57 (.fork 12 6 36))))))))))),
    (0x21800180010000, .force 3 2 (.force 41 61 (.force 42 63 (.force 11 56 (.force 15 7 (.fork 10 5 58)))))),
    (0x2000000000, .force 3 2 (.force 41 61 (.force 42 63 (.force 10 58 (.force 15 5 (.fork 11 7 56)))))),
    (0x400040000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 29 45 (.fork 25 17 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_442000 : Winning 30 0x200003 0x442000 :=
  nodePacked 26 2 false
    [(0x7bdefbde7b9a5bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000100000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000040000008000, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.fork 17 29 34))))))))))),
    (0x2080010000, .force 42 63 (.force 3 2 (.force 10 58 (.force 41 61 (.force 15 5 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_482000 : Winning 30 0x200003 0x482000 :=
  nodePacked 37 2 false
    [(0x7bde7bdee9965bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8400800100010000, .force 5 53 (.force 15 10 (.force 41 61 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001001000200,
     True.intro⟩

public theorem win_200003_500100 : Winning 30 0x200003 0x500100 :=
  nodePacked 37 2 false
    [(0xdfdddddddd8ddcdc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.force 3 2 (.fork 33 18 45)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_502000 : Winning 30 0x200003 0x502000 :=
  nodePacked 37 2 false
    [(0x7bde7bdefb8e5bdc, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x21000004008420, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0x8400800100010000, .force 5 53 (.force 15 10 (.force 41 61 (.force 3 2 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800044 : Winning 30 0x200003 0x800044 :=
  nodePacked 10 3 false
    [(0x84010c0184010098, .force 41 61 (.force 5 15 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2000008020, .force 41 61 (.force 42 63 (.force 43 40 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25))))))),
    (0x7bfef3de7b5e7b00, .force 15 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800084 : Winning 30 0x200003 0x800084 :=
  nodePacked 37 3 false
    [(0xdf5ddd5fdd5ddd58, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000b00000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20000700000000,
     True.intro⟩

public theorem win_200003_800108 : Winning 30 0x200003 0x800108 :=
  nodePacked 17 2 false
    [(0x7777bbbbdd5deee4, .force 63 42 (.force 51 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x888444400001010, .force 49 33 (.force 25 29 (.force 41 61 (.force 13 37 (.fork 9 5 57))))),
    (0x22000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_42100800000,
     True.intro⟩

public theorem win_200003_800204 : Winning 30 0x200003 0x800204 :=
  nodePacked 37 3 false
    [(0xddddfddddd5dddd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800440 : Winning 30 0x200003 0x800440 :=
  nodePacked 25 2 false
    [(0xdfdddddfdd5d9998, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20024000, .force 2 3 (.force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b0000100000000,
     True.intro⟩

public theorem win_200003_800804 : Winning 30 0x200003 0x800804 :=
  nodePacked 37 3 false
    [(0xdfdddddddd5dd5d8, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220222022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_802008 : Winning 30 0x200003 0x802008 :=
  nodePacked 51 2 false
    [(0x7777fbbbdd5dcee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x4422021110, .force 63 42 (.force 59 55 (.force 61 41 (.force 60 62 (.force 57 54 (.force 58 56 (.fork 53 48 49))))))),
    (0x880040000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000800008,
     True.intro⟩

public theorem win_200003_808004 : Winning 30 0x200003 0x808004 :=
  nodePacked 25 3 false
    [(0xddddfddddd5d5dd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
