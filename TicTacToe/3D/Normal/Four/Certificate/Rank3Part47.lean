module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_40010002000 : Winning 30 0x200003 0x40010002000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ee80dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e011e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010004000 : Winning 30 0x200003 0x40010004000 :=
  nodePacked 37 2 false
    [(0xddddd9dfcddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010008000 : Winning 30 0x200003 0x40010008000 :=
  nodePacked 25 2 false
    [(0xddfdd9dd0ddd5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2022e0022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2200020000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 3 2 (.force 51 34 (.fork 60 22 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010010000 : Winning 30 0x200003 0x40010010000 :=
  nodePacked 17 2 false
    [(0xddddd9dd0cccdfdc, .force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2222022e0002020, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x2000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 41 61 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))),
    (0x20000000000, .force 49 33 (.force 25 29 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x2000000000000000, .force 3 2 (.force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 9 5 (.fork 12 6 38)))))))]
    [20, 24] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10040000100010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_10041000000010,
     True.intro⟩

public theorem win_200003_40010020000 : Winning 30 0x200003 0x40010020000 :=
  nodePacked 15 2 false
    [(0x4000000000003bd4, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0xbbfffbffeb9d4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010040000 : Winning 30 0x200003 0x40010040000 :=
  nodePacked 37 2 false
    [(0xddddd9ddedd9dddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2202220202020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010080000 : Winning 30 0x200003 0x40010080000 :=
  nodePacked 25 2 false
    [(0xddddd9dd0dd5dfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2022e0022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2220020000000000, .force 17 29 (.force 3 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010800000 : Winning 30 0x200003 0x40010800000 :=
  nodePacked 12 2 false
    [(0x400000000040464c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 39 36 (.force 53 5 (.fork 61 41 57))))))))),
    (0xa930, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xbffffbffef1f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40011000000 : Winning 30 0x200003 0x40011000000 :=
  nodePacked 16 2 false
    [(0x4100010000404dcc, .force 48 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0x9edef8df0a9e3210, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53))))))),
    (0x2020000020, .force 32 48 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 26 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 27 19 51))))))))))),
    (0xc4008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 13 9 25))))))))),
    (0x2000020000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 26 31 (.force 37 15 (.force 5 53 (.fork 13 9 25)))))))),
    (0x1000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.force 37 53 (.force 45 33 (.fork 60 22 30))))))))),
    (0x20000000000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 5 10 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40012000000 : Winning 30 0x200003 0x40012000000 :=
  nodePacked 37 2 false
    [(0x4000000000002004, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 53 (.force 61 41 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x20000000001e70, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0xb7dffbdfed974080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x8000, .force 41 61 (.force 33 45 (.force 17 49 (.force 51 34 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))))]
    [8, 19, 22, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000021001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000001001001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8001000001001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000400001001000,
     True.intro⟩

public theorem win_200003_40018000000 : Winning 30 0x200003 0x40018000000 :=
  nodePacked 37 2 false
    [(0xdfddd9ddc5dddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000220220002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000004 : Winning 30 0x200003 0x40020000004 :=
  nodePacked 37 3 false
    [(0x9dddd9dddd9dddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x2200220200000000, .force 5 53 (.force 13 9 (.force 15 10 (.force 14 12 (.force 26 48 (.force 16 31 (.force 38 50 (.force 4 55 (.force 36 39 (.force 52 20 (.fork 7 6 22))))))))))),
    (0x2000000000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 15 10 (.force 14 12 (.force 26 48 (.force 31 16 (.force 63 47 (.force 62 60 (.force 30 46 (.force 22 18 (.force 20 23 (.force 52 7 (.force 36 4 (.fork 38 39 50)))))))))))))))]
    [5, 22, 53, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8020000000000102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8021000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8020000000000104,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420000000000100,
     True.intro⟩

public theorem win_200003_40020000010 : Winning 30 0x200003 0x40020000010 :=
  nodePacked 37 2 false
    [(0xddddd9ddddddddcc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000020 : Winning 30 0x200003 0x40020000020 :=
  nodePacked 48 2 false
    [(0x400a000e000e0004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xbff4fbf0df90ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400000, .force 16 32 (.force 2 3 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 28 24 (.force 44 12 (.force 38 35 (.force 50 14 (.force 34 18 (.fork 51 17 49)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000400 : Winning 30 0x200003 0x40020000400 :=
  nodePacked 26 2 false
    [(0x41102000004068cc, .force 61 41 (.force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))))),
    (0x9eee59de5b9e1330, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 48 37 (.fork 16 31 32)))))),
    (0x1002000008000, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))))),
    (0x800180010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 28 25 (.fork 20 23 24))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020004000 : Winning 30 0x200003 0x40020004000 :=
  nodePacked 5 2 false
    [(0xddddd9dddddd9ddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x222022202020000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x2000200000000000, .force 3 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020010000 : Winning 30 0x200003 0x40020010000 :=
  nodePacked 37 2 false
    [(0xddddd9dddddcdddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020020000 : Winning 30 0x200003 0x40020020000 :=
  nodePacked 15 2 false
    [(0x4000000000003bd4, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 10 (.force 37 53 (.force 13 9 (.force 12 14 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))))))),
    (0xbbfffbffdb9d4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40030000000 : Winning 30 0x200003 0x40030000000 :=
  nodePacked 37 2 false
    [(0xddddd9dd0ddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8100000001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000010001000100,
     True.intro⟩

public theorem win_200003_40040000010 : Winning 30 0x200003 0x40040000010 :=
  nodePacked 37 2 false
    [(0xddddd9df9dddddcc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000200020002000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000020 : Winning 30 0x200003 0x40040000020 :=
  nodePacked 51 2 false
    [(0x4003000a000d0004, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0xbff4bbb1bf90ffd0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x404400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 15 39 (.force 11 7 (.fork 43 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000040 : Winning 30 0x200003 0x40040000040 :=
  nodePacked 25 2 false
    [(0xcfddd0df9ddd5d9c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x30202b200000a220, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 19 28 (.force 31 27 (.force 15 47 (.force 11 7 (.fork 26 16 56))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000080 : Winning 30 0x200003 0x40040000080 :=
  nodePacked 12 2 false
    [(0x400000000040824c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 39 36 (.force 53 5 (.fork 61 41 57))))))))),
    (0x6d30, .force 41 61 (.force 3 2 (.force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xbffffbffbf9f0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000100 : Winning 30 0x200003 0x40040000100 :=
  nodePacked 25 2 false
    [(0xdddd79dc9ddddcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2220822100002220, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.fork 18 16 48)))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 38 51 (.force 44 35 (.fork 60 22 28))))))),
    (0x2000200000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000200 : Winning 30 0x200003 0x40040000200 :=
  nodePacked 37 2 false
    [(0xddddf0dd9ddddddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x202090222022000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.fork 41 56 61)))))),
    (0x2000020000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 49 13 33))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040000400 : Winning 30 0x200003 0x40040000400 :=
  nodePacked 26 2 false
    [(0x10000000040000c, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0xceee79de0b9ef0f0, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x1010800000000300, .force 41 61 (.force 16 31 (.force 3 2 (.force 11 56 (.force 15 7 (.fork 48 32 37)))))),
    (0x1002100000800, .force 16 31 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))))),
    (0xb0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 5 53 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 33 18 (.fork 49 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040001000 : Winning 30 0x200003 0x40040001000 :=
  nodePacked 37 2 false
    [(0xddddf0dd9dddcddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x222090002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000020220002000, .force 3 2 (.force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040002000 : Winning 30 0x200003 0x40040002000 :=
  nodePacked 51 2 false
    [(0x800000004, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x4000000000480008, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0xbff4bbb0bf90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404700070000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 15 39 (.force 11 7 (.fork 43 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040004000 : Winning 30 0x200003 0x40040004000 :=
  nodePacked 38 2 false
    [(0x40044c, .force 41 61 (.force 4 55 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.fork 9 5 57)))))))),
    (0x9ff3a9b39d91abb0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 55 4 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 39 (.force 52 37 (.fork 54 6 53)))))))),
    (0x200c120c200e0000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000b00000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_228001_8000700000000000,
     True.intro⟩

public theorem win_200003_40040008000 : Winning 30 0x200003 0x40040008000 :=
  nodePacked 25 2 false
    [(0xcdfdd9dd0ddd5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x22b0022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2200020000000200, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000000000000, .force 41 61 (.force 57 9 (.force 17 29 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004004000004000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004004004000000,
     True.intro⟩

public theorem win_200003_40040010000 : Winning 30 0x200003 0x40040010000 :=
  nodePacked 37 2 false
    [(0xddddf0dd9ddcdfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x22020b0222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040020000 : Winning 30 0x200003 0x40040020000 :=
  nodePacked 15 2 false
    [(0x400000000040000c, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 26 48 (.force 16 31 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))))),
    (0x1a90, .force 41 61 (.force 3 2 (.force 5 10 (.force 37 53 (.force 33 45 (.fork 48 18 26)))))),
    (0x400000004002460, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))),
    (0xbbfffbffbb9d4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040040000 : Winning 30 0x200003 0x40040040000 :=
  nodePacked 26 2 false
    [(0x210000000040080c, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0xceee79de0b9af7f0, .force 41 61 (.force 16 31 (.force 56 11 (.force 48 32 (.force 60 52 (.fork 3 2 22)))))),
    (0x10108001b0010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x2000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 11 56 (.force 15 7 (.fork 63 43 47)))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 12 36 (.force 4 8 (.fork 38 51 55))))))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 15 47 (.fork 11 7 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040080000 : Winning 30 0x200003 0x40040080000 :=
  nodePacked 37 2 false
    [(0xddddf0dd9dd5dfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x22020b0222020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40041000000 : Winning 30 0x200003 0x40041000000 :=
  nodePacked 37 2 false
    [(0xddddd9df9cdddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000220020002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40042000000 : Winning 30 0x200003 0x40042000000 :=
  nodePacked 48 2 false
    [(0x4, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 56 11 (.force 33 45 (.force 60 52 (.fork 3 18 22)))))))),
    (0x200000008, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 57 49 (.force 63 58 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0xb7f4fbf0b990fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x80009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 56 11 (.force 33 45 (.force 60 52 (.fork 3 2 22)))))))),
    (0x4002000400400000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 56 11 (.force 33 45 (.force 60 52 (.fork 3 2 18)))))))),
    (0x4000000, .force 32 16 (.force 41 61 (.force 3 2 (.force 22 60 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_200042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_200842000000000,
     True.intro⟩

public theorem win_200003_40048000000 : Winning 30 0x200003 0x40048000000 :=
  nodePacked 37 2 false
    [(0xddddd9df95dddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000220020002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40050000000 : Winning 30 0x200003 0x40050000000 :=
  nodePacked 29 2 false
    [(0xcfddd0df8ddd5ddc, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x30202b200000a220, .force 3 2 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000002020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40060000000 : Winning 30 0x200003 0x40060000000 :=
  nodePacked 37 2 false
    [(0xd7ddd9dd0ddddcdc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x822000002020320, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8100000001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8100010000000100,
     True.intro⟩

public theorem win_200003_40080000010 : Winning 30 0x200003 0x40080000010 :=
  nodePacked 37 2 false
    [(0x400002000048000c, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 15 10 (.fork 12 14 38))))))),
    (0x9ff0d9d05f90dfe0, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x200f200f20072000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000020 : Winning 30 0x200003 0x40080000020 :=
  nodePacked 17 2 false
    [(0x4003000b00050004, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 37 13 (.force 38 12 (.force 39 36 (.fork 15 26 27))))))))),
    (0xbff4fbf07f98ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 41 61 (.force 22 60 (.fork 25 28 29))))))),
    (0x8000000000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 25 29 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 28 19 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080004000 : Winning 30 0x200003 0x40080004000 :=
  nodePacked 37 2 false
    [(0xdfddd9dd5ddd9ddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220222020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080010000 : Winning 30 0x200003 0x40080010000 :=
  nodePacked 37 2 false
    [(0xddddd9dd7ddcdddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220202020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080020000 : Winning 30 0x200003 0x40080020000 :=
  nodePacked 15 2 false
    [(0x4000000000003ad4, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x400000004000420, .force 3 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))))))),
    (0xbbfffbff7b9d4100, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40090000000 : Winning 30 0x200003 0x40090000000 :=
  nodePacked 29 2 false
    [(0xdfddd0df4ddddddc, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 3 2 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000002020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_400c0000000 : Winning 30 0x200003 0x400c0000000 :=
  nodePacked 29 2 false
    [(0xcfddd0df1ddd5ddc, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x30202b200000a220, .force 3 2 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x2000002020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100000400 : Winning 30 0x200003 0x40100000400 :=
  nodePacked 37 2 false
    [(0xd9ddf0dcd9dddbdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x222010222022020, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x20000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))))),
    (0x2000080000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e000000000800000,
     True.intro⟩

public theorem win_200003_40100004000 : Winning 30 0x200003 0x40100004000 :=
  nodePacked 37 2 false
    [(0xddddd9dedddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40110000000 : Winning 30 0x200003 0x40110000000 :=
  nodePacked 37 2 false
    [(0xddddd9dceddddddc, .force 41 61 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220202020000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40140000000 : Winning 30 0x200003 0x40140000000 :=
  nodePacked 37 2 false
    [(0xddddd9de9ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200000400 : Winning 30 0x200003 0x40200000400 :=
  nodePacked 26 2 false
    [(0x41000000004040cc, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 29 45 (.fork 25 17 49)))))))),
    (0x9efef9dc7b9e3330, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 48 32 37)))))),
    (0x1002100008800, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))))),
    (0x80010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 7 15 (.force 22 60 (.force 20 23 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 54)))))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))))),
    (0x2000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.force 18 30 (.force 52 7 (.fork 60 41 56)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200004000 : Winning 30 0x200003 0x40200004000 :=
  nodePacked 37 2 false
    [(0xddddd9dddddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40210000000 : Winning 30 0x200003 0x40210000000 :=
  nodePacked 37 2 false
    [(0xddddd9ddcddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40240000000 : Winning 30 0x200003 0x40240000000 :=
  nodePacked 37 2 false
    [(0xddddd9dd9ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400002000 : Winning 30 0x200003 0x40400002000 :=
  nodePacked 38 2 false
    [(0x826a000000000244, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x880000000000110, .force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 35 44 (.force 12 9 (.fork 51 19 25))))))),
    (0x4515d9bbdddfcca0, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.fork 3 2 6)))))),
    (0x2001000, .force 4 55 (.force 41 61 (.force 44 35 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 36 (.force 6 54 (.fork 7 5 37))))))))),
    (0x3000220020000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40402000000 : Winning 30 0x200003 0x40402000000 :=
  nodePacked 37 2 false
    [(0x7ad4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 53 (.force 61 41 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))))),
    (0x20000000000420, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 33 45 (.force 15 11 (.fork 48 18 26))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0xf7dfbb9bfddf0000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [8, 38, 46, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8080000020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8088000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8880000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8080400000001000,
     True.intro⟩

public theorem win_200003_40410000000 : Winning 30 0x200003 0x40410000000 :=
  nodePacked 38 2 false
    [(0x40041000004c000c, .force 4 55 (.force 61 41 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))),
    (0x80000000000110, .force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 35 44 (.force 12 9 (.fork 51 19 25))))))),
    (0x8f73e9b3ed93eee0, .force 41 61 (.force 4 55 (.force 3 2 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x8000002001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 44 35 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54))))))))),
    (0x3000020800000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 17 29 (.fork 49 13 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40420000000 : Winning 30 0x200003 0x40420000000 :=
  nodePacked 38 2 false
    [(0x4004000000440004, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.force 6 3 (.fork 5 7 13))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x80000000000110, .force 3 2 (.force 41 61 (.force 22 60 (.force 6 54 (.force 12 9 (.force 35 44 (.fork 51 19 25))))))),
    (0x9f73c9b3dd93cee0, .force 41 61 (.force 4 55 (.force 3 2 (.force 35 44 (.force 51 19 (.fork 12 8 25)))))),
    (0x2001000, .force 4 55 (.force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0x2008300800082000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 25 51 (.force 13 49 (.fork 15 10 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800004000 : Winning 30 0x200003 0x40800004000 :=
  nodePacked 37 2 false
    [(0xddddd9d7dddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40810000000 : Winning 30 0x200003 0x40810000000 :=
  nodePacked 37 2 false
    [(0xdfddd9d5cddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41000004000 : Winning 30 0x200003 0x41000004000 :=
  nodePacked 37 2 false
    [(0xddddd9cfdddd9ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41010000000 : Winning 30 0x200003 0x41010000000 :=
  nodePacked 37 2 false
    [(0xdfddd9cdcddddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41040000000 : Winning 30 0x200003 0x41040000000 :=
  nodePacked 37 2 false
    [(0xddddd9cf9ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42000004000 : Winning 30 0x200003 0x42000004000 :=
  nodePacked 25 2 false
    [(0x2000000000004, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 61 41 (.force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0xfff07bd0ddd0bff0, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0xd000e000f0000, .force 41 61 (.force 9 57 (.force 5 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))),
    (0x20000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 9 57 (.fork 12 6 38)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8040000020001000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8040400000001000,
     True.intro⟩

end TicTacToe.Qubic
