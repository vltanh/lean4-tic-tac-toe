module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000200000002000 : Winning 30 0x200003 0x2000200000002000 :=
  nodePacked 29 2 false
    [(0x5f770bbfddddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000100000 : Winning 30 0x200003 0x2000200000100000 :=
  nodePacked 29 2 false
    [(0x5f770bbfddcdeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000800000 : Winning 30 0x200003 0x2000200000800000 :=
  nodePacked 29 2 false
    [(0x5f770bbfdd5deeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200002000000 : Winning 30 0x200003 0x2000200002000000 :=
  nodePacked 37 2 false
    [(0x53dedbde59de5adc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000520, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8c01040184010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1e00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1d00,
     True.intro⟩

public theorem win_200003_2000200008000000 : Winning 30 0x200003 0x2000200008000000 :=
  nodePacked 29 2 false
    [(0x5f770b3fd5dd6eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d4c000009110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200020000000 : Winning 30 0x200003 0x2000200020000000 :=
  nodePacked 13 2 false
    [(0x5ddc5bdf5bde50dc, .force 5 9 (.force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47)))))),
    (0x8000840000000d00, .force 3 2 (.force 5 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))),
    (0x223002084018000, .force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 34 17 (.fork 42 46 63)))))))))]
    [5, 9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_4414,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200061_4484,
     True.intro⟩

public theorem win_200003_2000200080000000 : Winning 30 0x200003 0x2000200080000000 :=
  nodePacked 29 2 false
    [(0x5f770bbf5dddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 63 42 (.force 12 46 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200100000000 : Winning 30 0x200003 0x2000200100000000 :=
  nodePacked 29 2 false
    [(0x5f770b9eddddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 63 42 (.force 12 46 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x2000000000, .force 3 2 (.force 42 63 (.force 25 17 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000208000000000 : Winning 30 0x200003 0x2000208000000000 :=
  nodePacked 29 2 false
    [(0x5f770b3fd5dd6eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44008009110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000000100 : Winning 30 0x200003 0x2000400000000100 :=
  nodePacked 15 2 false
    [(0x20007adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x200000000420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdfff9fffdfdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000002000 : Winning 30 0x200003 0x2000400000002000 :=
  nodePacked 12 2 false
    [(0x7f79bbbddddceec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xc808040402020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1000000000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80080000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80088000000080,
     True.intro⟩

public theorem win_200003_2000400000008000 : Winning 30 0x200003 0x2000400000008000 :=
  nodePacked 12 2 false
    [(0x7f73bbb5ddd6eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x1000000000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0xc8088404a2020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000100000 : Winning 30 0x200003 0x2000400000100000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 42 63 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x10001000000110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdfefbfefffcf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000800000 : Winning 30 0x200003 0x2000400000800000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.force 60 41 (.fork 30 18 45))))))))),
    (0xdfffbfffff5f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400008000000 : Winning 30 0x200003 0x2000400008000000 :=
  nodePacked 15 2 false
    [(0x800080000003bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xd7ffb7fff7df4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400020000000 : Winning 30 0x200003 0x2000400020000000 :=
  nodePacked 12 2 false
    [(0x4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x8ee8, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xdfff9fffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80080000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80088000800000,
     True.intro⟩

public theorem win_200003_2000400080000000 : Winning 30 0x200003 0x2000400080000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4bff07fd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 58 (.force 37 5 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400100000000 : Winning 30 0x200003 0x2000400100000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdfffbffeffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000402000000000 : Winning 30 0x200003 0x2000402000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfffbfdfffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000408000000000 : Winning 30 0x200003 0x2000408000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 42 63 (.force 8 4 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdfffbf7fffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000000100 : Winning 30 0x200003 0x2000800000000100 :=
  nodePacked 51 2 false
    [(0x57771bbbddddceec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880644022003010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000002000 : Winning 30 0x200003 0x2000800000002000 :=
  nodePacked 29 2 false
    [(0x5f770b9eddddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080744000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))),
    (0x2100000000, .force 25 17 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000100000 : Winning 30 0x200003 0x2000800000100000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xddd07ff1ffc0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000800000 : Winning 30 0x200003 0x2000800000800000 :=
  nodePacked 48 2 false
    [(0x5bde7bde7b5e7bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800002000000 : Winning 30 0x200003 0x2000800002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))))),
    (0xdfff7ffffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800008000000 : Winning 30 0x200003 0x2000800008000000 :=
  nodePacked 48 2 false
    [(0x5bde7bde73de7bdc, .force 63 42 (.force 53 58 (.force 16 32 (.force 37 5 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 42 63 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800020000000 : Winning 30 0x200003 0x2000800020000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfff5fffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80800000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80808000800000,
     True.intro⟩

public theorem win_200003_2000800080000000 : Winning 30 0x200003 0x2000800080000000 :=
  nodePacked 15 2 false
    [(0x10dc, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x2620, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))),
    (0x900, .force 3 2 (.force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))),
    (0xdfff7fff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800100000000 : Winning 30 0x200003 0x2000800100000000 :=
  nodePacked 37 2 false
    [(0x2000200010dc, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x20000000000420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.force 7 52 (.fork 15 11 26))))))))),
    (0xdddd5fdedfdf4100, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))),
    (0x202000000002200, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.fork 5 10 53))))))),
    (0x8800, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 41 45 (.force 23 43 (.fork 22 20 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000808000000000 : Winning 30 0x200003 0x2000808000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0xdfff7777ffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [35, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80b00000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80e00000000000,
     True.intro⟩

public theorem win_200003_2001000000002000 : Winning 30 0x200003 0x2001000000002000 :=
  nodePacked 12 2 false
    [(0x57769bbfddddceec, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.fork 29 17 46)))))))),
    (0x8808440002020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_81000000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_81008000000080,
     True.intro⟩

public theorem win_200003_2001000000008000 : Winning 30 0x200003 0x2001000000008000 :=
  nodePacked 25 2 false
    [(0x5f76bb9bd9dd6eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444000001110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x420020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8000000000000, .force 17 29 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004002000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4002001400,
     True.intro⟩

public theorem win_200003_2001000020000000 : Winning 30 0x200003 0x2001000020000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdffedfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_81000000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_81008000800000,
     True.intro⟩

public theorem win_200003_2001000080000000 : Winning 30 0x200003 0x2001000080000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))),
    (0xdffeffff7fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002000000002000 : Winning 30 0x200003 0x2002000000002000 :=
  nodePacked 12 2 false
    [(0x5d559b9bddddceec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x80000000000110, .force 63 42 (.force 3 2 (.force 6 9 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0x8008440400020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))))]
    [25, 29, 37, 45, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90000000400080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90000000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90002000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90008000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0000000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d0000000000080,
     True.intro⟩

public theorem win_200003_2002000000008000 : Winning 30 0x200003 0x2002000000008000 :=
  nodePacked 12 2 false
    [(0x5d55bbbbdddd6eec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x80004000000110, .force 3 2 (.force 9 6 (.force 5 13 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 53 37 (.fork 29 17 46)))))))))),
    (0x8008440422020000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d0000000008000,
     True.intro⟩

public theorem win_200003_2002000020000000 : Winning 30 0x200003 0x2002000020000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdddddfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90000000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90008000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0000000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d0000000800000,
     True.intro⟩

public theorem win_200003_2002000080000000 : Winning 30 0x200003 0x2002000080000000 :=
  nodePacked 5 2 false
    [(0x4, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 3 6 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))))),
    (0x200000000000088, .force 53 37 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))),
    (0x3210, .force 3 2 (.force 15 10 (.force 63 42 (.force 23 43 (.force 11 7 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 37 48 53))))))))),
    (0x40, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))))),
    (0x4100, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x400, .force 9 13 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x8800, .force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 63 42 (.force 29 46 (.force 53 37 (.force 25 17 (.fork 38 51 55))))))))),
    (0xddddffff7fdf0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_10000000444,
     True.intro⟩

public theorem win_200003_2002100000000000 : Winning 30 0x200003 0x2002100000000000 :=
  nodePacked 53 2 false
    [(0x5bdcebde7bde7fdc, .force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x2000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401040184010000, .force 5 37 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002200000000000 : Winning 30 0x200003 0x2002200000000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))),
    (0xdddddfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 29, 53, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90008000000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_90008000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0008000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d0008000000000,
     True.intro⟩

public theorem win_200003_2002400000000000 : Winning 30 0x200003 0x2002400000000000 :=
  nodePacked 53 2 false
    [(0x5bdcbb9a7bde7fdc, .force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x2000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401044584010000, .force 5 37 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002800000000000 : Winning 30 0x200003 0x2002800000000000 :=
  nodePacked 5 2 false
    [(0x4, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 3 6 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))))),
    (0x200000000000008, .force 53 37 (.force 13 9 (.force 42 63 (.force 15 10 (.force 12 14 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))),
    (0x3210, .force 3 2 (.force 15 10 (.force 63 42 (.force 23 43 (.force 11 7 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 37 48 53))))))))),
    (0x40, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 3 2 (.force 23 43 (.force 22 20 (.fork 41 57 60))))))))))),
    (0x8880, .force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))),
    (0x4100, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x400, .force 9 13 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0xdddd7fffffdf0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_80000000444,
     True.intro⟩

public theorem win_200003_2008000000008000 : Winning 30 0x200003 0x2008000000008000 :=
  nodePacked 25 2 false
    [(0x4, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.fork 8 4 59))))))))))),
    (0x1ff3d07b01005ff0, .force 17 29 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x42300d40d2000, .force 29 17 (.force 3 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.fork 23 20 43))))))))),
    (0x40000c0000900000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))))))),
    (0x400000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 12 6 (.fork 8 4 59))))))))))),
    (0x8000000400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 12 6 (.force 4 8 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))))))]
    [3, 17, 27, 29, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_26000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_24000000402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_24800000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_24000000404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_124000000400,
     True.intro⟩

public theorem win_200003_2008000020000000 : Winning 30 0x200003 0x2008000020000000 :=
  nodePacked 48 2 false
    [(0x5bd6dbde5bde5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042000008420, .force 3 2 (.force 18 33 (.force 16 32 (.force 19 17 (.force 26 31 (.force 22 30 (.force 28 25 (.fork 20 23 24)))))))),
    (0x180010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 18 33 (.force 22 20 (.fork 26 15 30)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.fork 49 17 25)))))))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000008000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000008000,
     True.intro⟩

public theorem win_200003_2008000080000000 : Winning 30 0x200003 0x2008000080000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33))))))))),
    (0xdff7ffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008100000000000 : Winning 30 0x200003 0x2008100000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xdff7efffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008200000000000 : Winning 30 0x200003 0x2008200000000000 :=
  nodePacked 48 2 false
    [(0x5bd65bde5bde5fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420840000000020, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180018000, .force 3 2 (.force 33 18 (.force 17 49 (.force 29 25 (.force 63 42 (.force 53 58 (.force 12 46 (.force 9 6 (.fork 5 13 37))))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.fork 49 17 25))))))))),
    (0x2000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 42 63 (.force 10 58 (.force 14 6 (.force 50 38 (.force 18 34 (.fork 22 30 62)))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000008000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000008000,
     True.intro⟩

public theorem win_200003_2008400000000000 : Winning 30 0x200003 0x2008400000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.fork 41 56 60)))))))),
    (0xdff7bfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008800000000000 : Winning 30 0x200003 0x2008800000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))))),
    (0xdff77fffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020000020000000 : Winning 30 0x200003 0x2020000020000000 :=
  nodePacked 12 2 false
    [(0x8eec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xdddddfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 45, 49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_a0000000800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_a0008000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0000000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e0000000800000,
     True.intro⟩

public theorem win_200003_2020000080000000 : Winning 30 0x200003 0x2020000080000000 :=
  nodePacked 17 2 false
    [(0x5000b000d000c, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0xddd0fff07fd0fff0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 3 2 (.force 15 10 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))))),
    (0x208000000000000, .force 49 33 (.force 29 25 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400000700,
     True.intro⟩

public theorem win_200003_2020100000000000 : Winning 30 0x200003 0x2020100000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 9 6 57)))))))),
    (0xddddefffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0000800000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e0000800000000,
     True.intro⟩

public theorem win_200003_2020200000000000 : Winning 30 0x200003 0x2020200000000000 :=
  nodePacked 48 2 false
    [(0x8000e000e000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xddd4dff0dfd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 18 33 (.force 26 30 (.force 15 37 (.force 47 31 (.fork 11 7 56))))))))))]
    [13, 29, 49, 57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000800000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000800000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_c0000000800080,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_c0008000800000,
     True.intro⟩

public theorem win_200003_2020400000000000 : Winning 30 0x200003 0x2020400000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 3 2 (.force 6 9 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0xddddbfffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0080000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e0080000000000,
     True.intro⟩

public theorem win_200003_2020800000000000 : Winning 30 0x200003 0x2020800000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 9 6 57)))))))),
    (0xdddd7fffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b0800000000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_e0800000000000,
     True.intro⟩

public theorem win_200003_2080000080000000 : Winning 30 0x200003 0x2080000080000000 :=
  nodePacked 12 2 false
    [(0x2eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))),
    (0xdf7fffff7fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080100000000000 : Winning 30 0x200003 0x2080100000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdf7fefffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080200000000000 : Winning 30 0x200003 0x2080200000000000 :=
  nodePacked 29 2 false
    [(0x4, .force 17 25 (.force 33 49 (.force 63 42 (.force 12 46 (.force 34 51 (.force 32 35 (.force 48 16 (.force 53 58 (.force 5 37 (.force 13 9 (.fork 15 10 14))))))))))),
    (0x8, .force 17 25 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))))))),
    (0xdf70dff0ddd0fff0, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0xf000b020f0000, .force 63 42 (.force 12 46 (.force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x400000000, .force 17 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080400000000000 : Winning 30 0x200003 0x2080400000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xdf7fbfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2080800000000000 : Winning 30 0x200003 0x2080800000000000 :=
  nodePacked 12 2 false
    [(0x2eec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x8110, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 29 46 (.force 25 17 (.fork 9 6 57)))))))),
    (0xdf7f7fffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_3000000000000100 : Winning 30 0x200003 0x3000000000000100 :=
  nodePacked 17 2 false
    [(0x47779bbbddddceec, .force 63 42 (.force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x880644022003010, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8000400000000, .force 63 42 (.force 25 29 (.force 33 49 (.force 3 2 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 18 16 48))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004800400,
     True.intro⟩

public theorem win_200003_3000000000100000 : Winning 30 0x200003 0x3000000000100000 :=
  nodePacked 5 2 false
    [(0x49dc7bdf7bce7bdc, .force 63 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x623842084010000, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40004010400,
     True.intro⟩

public theorem win_200003_3000000008000000 : Winning 30 0x200003 0x3000000008000000 :=
  nodePacked 17 2 false
    [(0x4777b3bbd5dde6ec, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8804c4022001910, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x8000000000000, .force 29 25 (.force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40804000400,
     True.intro⟩

public theorem win_200003_3000000080000000 : Winning 30 0x200003 0x3000000080000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 37 (.force 55 39 (.force 38 4 (.fork 54 6 53))))))))),
    (0xfffffff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x4000000000000000, .force 63 42 (.force 2 3 (.force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_b000000080000000,
     True.intro⟩

end TicTacToe.Qubic
