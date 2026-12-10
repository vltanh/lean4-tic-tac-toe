module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_40008002000 : Winning 30 0x200003 0x40008002000 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0f790dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0xa000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 11 56 (.force 3 2 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008008000 : Winning 30 0x200003 0x40008008000 :=
  nodePacked 51 2 false
    [(0x40050008004d000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff0bbb1f7907ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2400600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x4000000000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 25 28 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008040000 : Winning 30 0x200003 0x40008040000 :=
  nodePacked 37 2 false
    [(0xddddf0ddd5d9dfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20080000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2202030222022000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008080000 : Winning 30 0x200003 0x40008080000 :=
  nodePacked 25 2 false
    [(0xddfdd9dd5555dddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 3 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x220020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2000000000000, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000e00000000,
     True.intro⟩

public theorem win_200003_40008800000 : Winning 30 0x200003 0x40008800000 :=
  nodePacked 25 2 false
    [(0xddddd9dd5555dfdc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [19, 31] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000b00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000d00000000,
     True.intro⟩

public theorem win_200003_4000a000000 : Winning 30 0x200003 0x4000a000000 :=
  nodePacked 26 2 false
    [(0x8004, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 41 (.force 57 49 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0x7fed9fc319a7ef0, .force 3 2 (.force 41 61 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 16 31 32)))))),
    (0x90002003c0050000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x4000000000400000, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 33 45 (.fork 3 2 18)))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 23 20 (.force 37 15 (.force 53 5 (.fork 63 43 58))))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 15 47 (.fork 11 7 56))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000000000800808,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8000080000000808,
     True.intro⟩

public theorem win_200003_40020000008 : Winning 30 0x200003 0x40020000008 :=
  nodePacked 37 2 false
    [(0xd7ddd9ddddddcc94, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2003340, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x800220200020000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55))))))),
    (0x2000000000000, .force 61 41 (.force 5 53 (.force 15 10 (.force 26 48 (.force 13 9 (.force 12 14 (.force 31 16 (.force 63 47 (.force 60 62 (.force 44 28 (.force 8 4 (.force 40 20 (.force 24 56 (.force 25 27 (.force 36 32 (.fork 38 39 51)))))))))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000002000000102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000002000000104,
     True.intro⟩

public theorem win_200003_40020000040 : Winning 30 0x200003 0x40020000040 :=
  nodePacked 48 2 false
    [(0x40000c, .force 61 41 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0df90bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x400a000e000e4400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000080 : Winning 30 0x200003 0x40020000080 :=
  nodePacked 5 2 false
    [(0xddddd9dddddddd5c, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x222022202020000, .force 3 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x2000200000000000, .force 3 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000100 : Winning 30 0x200003 0x40020000100 :=
  nodePacked 48 2 false
    [(0x4008000c004c000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xb7f4fbf0dd90fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000300030000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 37 5 (.force 7 52 (.fork 15 11 26)))))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20840100000000,
     True.intro⟩

public theorem win_200003_40020000200 : Winning 30 0x200003 0x40020000200 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.force 17 33 (.fork 51 34 50))))))))),
    (0xbff0fbf0df98fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0xe000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 11 56 (.force 3 2 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020000800 : Winning 30 0x200003 0x40020000800 :=
  nodePacked 37 2 false
    [(0xddddd9ddddddd0dc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20, .force 3 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 9 6 (.force 25 57 (.fork 38 51 55)))))))))),
    (0x2300, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))))),
    (0x222000202020400, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))))),
    (0x20000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 15 10 26))))))))),
    (0x2000200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020001000 : Winning 30 0x200003 0x40020001000 :=
  nodePacked 37 2 false
    [(0x5ddd99ddddddcd94, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x222000002020260, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.force 63 47 (.force 3 2 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8800000002000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000040002000100,
     True.intro⟩

public theorem win_200003_40020002000 : Winning 30 0x200003 0x40020002000 :=
  nodePacked 37 2 false
    [(0xc9ddd8dd0b0f5bd4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x1400200050d00408, .force 61 41 (.force 53 5 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x20000004008020, .force 41 61 (.force 45 33 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55)))))))))),
    (0x202030280000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000000000700,
     True.intro⟩

public theorem win_200003_40020008000 : Winning 30 0x200003 0x40020008000 :=
  nodePacked 37 2 false
    [(0xd7ddd9dddddd5cdc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000200000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x802000002022300, .force 53 5 (.force 3 2 (.force 41 61 (.force 45 33 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))))),
    (0x20000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 33 18 (.force 17 49 (.fork 51 25 34))))))))))),
    (0x200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020040000 : Winning 30 0x200003 0x40020040000 :=
  nodePacked 5 2 false
    [(0xddddd9ddddd9dddc, .force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.fork 41 56 61)))))),
    (0x2222222202020000, .force 15 10 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020080000 : Winning 30 0x200003 0x40020080000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xbff0fbf0df90fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020100000 : Winning 30 0x200003 0x40020100000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xbff0fbf0df88fff0, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020400000 : Winning 30 0x200003 0x40020400000 :=
  nodePacked 37 2 false
    [(0x9dddd9dddd9dddd8, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x2200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))),
    (0x202020202020000, .force 5 53 (.force 10 15 (.force 9 13 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x6000200000000000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))))]
    [2, 5, 53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8021000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8001000000000102,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8001000000000104,
     True.intro⟩

public theorem win_200003_40020800000 : Winning 30 0x200003 0x40020800000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))))),
    (0xbff0fbf0df18fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40021000000 : Winning 30 0x200003 0x40021000000 :=
  nodePacked 37 2 false
    [(0xddddd9dddcdddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000000020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220202002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40022000000 : Winning 30 0x200003 0x40022000000 :=
  nodePacked 48 2 false
    [(0x400a000e000e0004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xb7f4fbf0dd90fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400000, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 5 53 (.force 33 45 (.force 13 9 (.fork 3 2 18))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20042100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20842000000000,
     True.intro⟩

public theorem win_200003_40024000000 : Winning 30 0x200003 0x40024000000 :=
  nodePacked 37 2 false
    [(0xd9ddd9ddd9ddd9dc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000000000020, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2200, .force 3 2 (.force 41 61 (.force 45 33 (.force 22 60 (.force 7 52 (.force 15 11 (.fork 5 10 53))))))),
    (0x202020202020000, .force 3 2 (.force 5 53 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))),
    (0x200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d000000000000100,
     True.intro⟩

public theorem win_200003_40028000000 : Winning 30 0x200003 0x40028000000 :=
  nodePacked 37 2 false
    [(0xddddd9ddd5dddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000000020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220202002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000040 : Winning 30 0x200003 0x40080000040 :=
  nodePacked 37 2 false
    [(0xdfddd9dd5ddddd9c, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000022022220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200000000, .force 5 53 (.force 13 9 (.force 3 2 (.force 15 10 (.force 14 12 (.force 26 48 (.force 38 50 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 11 22)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000080 : Winning 30 0x200003 0x40080000080 :=
  nodePacked 12 2 false
    [(0x400000000040024c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 39 36 (.force 53 5 (.fork 61 41 57))))))))),
    (0xed30, .force 41 61 (.force 3 2 (.force 6 9 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xbffffbff7f9f0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000100 : Winning 30 0x200003 0x40080000100 :=
  nodePacked 25 2 false
    [(0xdfddd0df5ddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22292000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 35 19 (.fork 41 44 61)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 51 38 (.force 22 60 (.fork 19 28 35))))))),
    (0x20000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x2000000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000200 : Winning 30 0x200003 0x40080000200 :=
  nodePacked 51 2 false
    [(0x400000000048000c, .force 17 34 (.force 25 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0xbff4bbb17f90fdf0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x3400600070000, .force 3 2 (.force 41 61 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x800000000, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 25 29 (.force 41 61 (.fork 22 28 60)))))))),
    (0x4000000000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080000800 : Winning 30 0x200003 0x40080000800 :=
  nodePacked 37 2 false
    [(0xdfddd9dd5dddd5dc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x2022000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x2002220220000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.fork 15 10 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080001000 : Winning 30 0x200003 0x40080001000 :=
  nodePacked 37 2 false
    [(0xdfddd9dd5dddcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000022022220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080002000 : Winning 30 0x200003 0x40080002000 :=
  nodePacked 51 2 false
    [(0x400000000040000c, .force 61 41 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 49 33 (.force 53 57 (.fork 48 50 58))))))))),
    (0xbff4bbb07f90dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404300050000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0xc000a0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080040000 : Winning 30 0x200003 0x40080040000 :=
  nodePacked 37 2 false
    [(0xddddf0dd5dd9dfdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000002020, .force 3 2 (.force 41 61 (.force 22 60 (.force 52 7 (.force 20 23 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x22020b0222020000, .force 5 53 (.force 9 13 (.force 15 10 (.force 3 2 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080080000 : Winning 30 0x200003 0x40080080000 :=
  nodePacked 25 2 false
    [(0xddddf9dd0555dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 17 29 (.force 3 2 (.force 34 51 (.force 33 49 (.force 48 18 (.fork 32 16 35)))))),
    (0x270020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2000000000000, .force 41 61 (.force 57 9 (.force 17 29 (.force 51 34 (.force 60 54 (.fork 3 2 22))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000e00000000,
     True.intro⟩

public theorem win_200003_40080800000 : Winning 30 0x200003 0x40080800000 :=
  nodePacked 25 2 false
    [(0xdfddd0df5555dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b2000002220, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2000000000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 3 2 (.force 41 61 (.fork 35 19 44))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000700000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000d00000000,
     True.intro⟩

public theorem win_200003_40081000000 : Winning 30 0x200003 0x40081000000 :=
  nodePacked 37 2 false
    [(0xddddd9df5cdddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 33 45 (.fork 48 18 26))))))),
    (0x2000220020002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40082000000 : Winning 30 0x200003 0x40082000000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x4000000000407250, .force 5 53 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))),
    (0x20000000008c20, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0xb7dffbdf7d9f0080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000010020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000410000001000,
     True.intro⟩

public theorem win_200003_40088000000 : Winning 30 0x200003 0x40088000000 :=
  nodePacked 25 2 false
    [(0xdfddd0df5555dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x292020022020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2022020000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 30 26 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 23 20 43)))))))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000e00000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000d00000000,
     True.intro⟩

public theorem win_200003_400a0000000 : Winning 30 0x200003 0x400a0000000 :=
  nodePacked 37 2 false
    [(0xddddd9dd0ddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000010001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8100010000000100,
     True.intro⟩

public theorem win_200003_40100000100 : Winning 30 0x200003 0x40100000100 :=
  nodePacked 25 2 false
    [(0xdfdd50dedddddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20202b0000002220, .force 17 29 (.force 51 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [37, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000020801000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000400020800000,
     True.intro⟩

public theorem win_200003_40100000200 : Winning 30 0x200003 0x40100000200 :=
  nodePacked 37 2 false
    [(0xddddf0dcdddddddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x202090222022000, .force 3 2 (.force 5 53 (.force 15 10 (.force 11 7 (.force 26 48 (.fork 41 56 61)))))),
    (0x2000020000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 49 13 33))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100000800 : Winning 30 0x200003 0x40100000800 :=
  nodePacked 37 2 false
    [(0xdfddd9dcddddd5dc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x2000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))))),
    (0x22000200022000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.force 6 5 (.fork 12 8 9))))))))),
    (0x2000200020000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 3 2 (.force 48 18 (.fork 15 10 26))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100001000 : Winning 30 0x200003 0x40100001000 :=
  nodePacked 37 2 false
    [(0xdfddd9dcddddcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000022022220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100002000 : Winning 30 0x200003 0x40100002000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 7 22)))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0xaeed9dcdb9b5370, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x80, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 22)))))))),
    (0x501000204048c00, .force 53 5 (.force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))),
    (0x4010000000400000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))),
    (0xb000220020000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100008000 : Winning 30 0x200003 0x40100008000 :=
  nodePacked 37 2 false
    [(0xddddd9dedddd5ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))))),
    (0x222000020022000, .force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x2000220000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 33 18 (.force 49 17 (.fork 51 25 50)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40101000000 : Winning 30 0x200003 0x40101000000 :=
  nodePacked 37 2 false
    [(0xdfddd9dcdcdddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x22000002020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 33 45 (.fork 48 18 26))))))),
    (0x2000220220002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40102000000 : Winning 30 0x200003 0x40102000000 :=
  nodePacked 37 2 false
    [(0x4000000000002004, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 5 53 (.force 13 9 (.force 15 10 (.force 12 14 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45))))))))),
    (0x9e70, .force 3 2 (.force 41 61 (.force 33 45 (.force 17 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))),
    (0xb7dffbdefd9f4080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x20000000000000, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 26 15 (.force 56 11 (.fork 60 22 52)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000020801000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000400000801000,
     True.intro⟩

public theorem win_200003_40104000000 : Winning 30 0x200003 0x40104000000 :=
  nodePacked 37 2 false
    [(0xdbddd9dcd9ddd9dc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 41 61 (.force 45 33 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.force 63 43 (.force 51 59 (.force 35 19 (.fork 38 4 44))))))))))),
    (0x2002220222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b000000000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d000000000800000,
     True.intro⟩

public theorem win_200003_40108000000 : Winning 30 0x200003 0x40108000000 :=
  nodePacked 5 2 false
    [(0xddddd9ded5dddddc, .force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 37 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.fork 41 56 61)))))),
    (0x2222220022020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_42108000000,
     True.intro⟩

public theorem win_200003_40120000000 : Winning 30 0x200003 0x40120000000 :=
  nodePacked 37 2 false
    [(0xddddd9dcdddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40180000000 : Winning 30 0x200003 0x40180000000 :=
  nodePacked 37 2 false
    [(0xddddd9de5ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40200002000 : Winning 30 0x200003 0x40200002000 :=
  nodePacked 38 2 false
    [(0x8000000000004, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x9ff3c9b1dd91cff0, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))),
    (0x2001000, .force 4 55 (.force 41 61 (.force 44 35 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 36 (.force 6 54 (.fork 7 5 37))))))))),
    (0x4004100c004e0000, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.fork 3 2 6)))))),
    (0x2000220020000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40202000000 : Winning 30 0x200003 0x40202000000 :=
  nodePacked 26 2 false
    [(0x402000000000c4e4, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x96def9ddf99f3210, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x100000000000800, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))))),
    (0x400000, .force 16 31 (.force 2 3 (.force 48 32 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 41 (.force 60 62 (.force 57 49 (.force 52 56 (.fork 54 51 55))))))))))),
    (0x2000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 19 (.force 11 56 (.fork 43 59 63)))))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 5 53 (.force 9 13 (.force 12 6 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 63 43 (.force 15 47 (.fork 11 7 56)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8002000000800008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_8002080000000008,
     True.intro⟩

public theorem win_200003_40208000000 : Winning 30 0x200003 0x40208000000 :=
  nodePacked 5 2 false
    [(0xddddd9ddd5dddddc, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2222222022020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40220000000 : Winning 30 0x200003 0x40220000000 :=
  nodePacked 12 2 false
    [(0x4000000000000644, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x400008, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.force 13 5 (.force 14 15 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 24 27 36))))))))))),
    (0x110, .force 41 61 (.force 3 2 (.force 22 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))),
    (0xa8a0, .force 4 8 (.force 3 2 (.force 9 6 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))),
    (0xbffffbfddf9f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40280000000 : Winning 30 0x200003 0x40280000000 :=
  nodePacked 5 2 false
    [(0xddddd9dd5ddddddc, .force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x2200, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2222222022020000, .force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40800002000 : Winning 30 0x200003 0x40800002000 :=
  nodePacked 48 2 false
    [(0x500020006044000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))))),
    (0xffed9f01b9a5ff0, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))),
    (0x8000020000008000, .force 16 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 26 31 (.force 24 27 (.force 12 36 (.fork 51 34 38))))))))),
    (0x780010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 37 5 (.force 7 52 (.fork 15 11 26))))))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.fork 25 19 29))))))))),
    (0x2000000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.fork 18 30 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40802000000 : Winning 30 0x200003 0x40802000000 :=
  nodePacked 48 2 false
    [(0x400004, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xc6ee79d0799ef6f0, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x110802000000800, .force 41 61 (.force 3 2 (.force 22 60 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))),
    (0x780010000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 53 58 (.force 37 5 (.force 7 52 (.fork 15 11 26))))))))),
    (0x4000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x3000020000000000, .force 16 32 (.force 3 2 (.force 33 18 (.force 26 31 (.force 37 15 (.force 5 53 (.force 9 13 (.force 12 6 (.force 36 24 (.force 38 39 (.fork 4 8 55)))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_42100004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_842000004000,
     True.intro⟩

public theorem win_200003_40808000000 : Winning 30 0x200003 0x40808000000 :=
  nodePacked 37 2 false
    [(0xddddd9d7d5dddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40820000000 : Winning 30 0x200003 0x40820000000 :=
  nodePacked 37 2 false
    [(0xddddd9d5dddddddc, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x222000002020220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2000220200002000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40880000000 : Winning 30 0x200003 0x40880000000 :=
  nodePacked 37 2 false
    [(0xddddd9d75ddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2202220022020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41000002000 : Winning 30 0x200003 0x41000002000 :=
  nodePacked 48 2 false
    [(0x400000000040000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbe0ff90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0xa000e000e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 11 56 (.force 3 2 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41000008000 : Winning 30 0x200003 0x41000008000 :=
  nodePacked 25 2 false
    [(0xddddf9cddddd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41002000000 : Winning 30 0x200003 0x41002000000 :=
  nodePacked 48 2 false
    [(0x4000000400400004, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 17 49 (.fork 18 3 19))))))),
    (0x200040008, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 57 49 (.force 63 58 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))))),
    (0xb7f4fbe0fd90fef0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_42100040000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_842000040000,
     True.intro⟩

public theorem win_200003_41008000000 : Winning 30 0x200003 0x41008000000 :=
  nodePacked 37 2 false
    [(0xdfddd9cdd5dddddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x2002220222020000, .force 3 2 (.force 5 53 (.force 15 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
