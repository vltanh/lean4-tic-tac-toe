module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200041_800002000020 : Winning 30 0x200041 0x800002000020 :=
  nodePacked 22 1 false
    [(0x4000040080008006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x2fff70ff7d0f7f90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x1000090000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_820000000002 : Winning 30 0x200041 0x820000000002 :=
  nodePacked 38 2 false
    [(0xff2f7d0fff0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x5000b000d000a0, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_820000000020 : Winning 30 0x200041 0x820000000020 :=
  nodePacked 38 1 false
    [(0x777739bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x440000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_820000001000 : Winning 30 0x200041 0x820000001000 :=
  nodePacked 22 1 false
    [(0xff0f7d8fff0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000002000002 : Winning 30 0x200041 0x1000002000002 :=
  nodePacked 38 2 false
    [(0xff2eff0ffc0fef0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0019000b0, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x40000000401000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000002000020 : Winning 30 0x200041 0x1000002000020 :=
  nodePacked 3 1 false
    [(0x3000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xbdef0fffd8fff90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xc420090000100000, .force 1 2 (.force 12 9 (.force 4 8 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))),
    (0x400000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x20000000000, .force 2 1 (.force 10 14 (.force 42 63 (.force 22 62 (.force 38 54 (.force 4 55 (.fork 12 8 9))))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1020000000002 : Winning 30 0x200041 0x1020000000002 :=
  nodePacked 38 2 false
    [(0x7776f0bbddddeeac, .force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.fork 25 12 29))))),
    (0x80000000001010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x88080d0422020100, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1020000000020 : Winning 30 0x200041 0x1020000000020 :=
  nodePacked 38 1 false
    [(0x7776b0bfddddee8e, .force 4 55 (.force 12 8 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x888090022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))),
    (0x8000400000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1020000001000 : Winning 30 0x200041 0x1020000001000 :=
  nodePacked 38 1 false
    [(0xff0efd8ffe0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x900000009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x60000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63)))))),
    (0x2000000000, .force 42 63 (.force 22 54 (.force 4 55 (.force 5 7 (.force 2 62 (.fork 10 14 15))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1002002002000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002002002000,
     True.intro⟩

public theorem win_200041_2000002000002 : Winning 30 0x200041 0x2000002000002 :=
  nodePacked 22 2 false
    [(0xff2dff0dfd0ddf0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x900090009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [13, 17, 33, 37] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1001001100000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000001110000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000011100000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000001101000,
     True.intro⟩

public theorem win_200041_2000002000020 : Winning 30 0x200041 0x2000002000020 :=
  nodePacked 3 1 false
    [(0x7200000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0xdddf1dffd0fdf90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000080000900000, .force 1 2 (.force 12 9 (.force 4 8 (.force 41 61 (.force 38 55 (.fork 22 54 60)))))),
    (0x400000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.force 42 63 (.force 34 46 (.fork 51 17 19))))))))),
    (0x20020000000000, .force 2 1 (.force 9 12 (.force 14 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 8 55)))))))]
    [13, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2000002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200049_2002002000020,
     True.intro⟩

public theorem win_200041_2020000000002 : Winning 30 0x200041 0x2020000000002 :=
  nodePacked 17 2 false
    [(0x77f5e9b3ddddeeac, .force 25 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x100802000110, .force 34 51 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26))))))),
    (0x1000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 29 (.force 19 28 (.fork 3 35 43))))))))),
    (0x20000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 25 12 (.force 19 28 (.fork 3 35 43))))))))),
    (0x4400000000, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x800040000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))),
    (0x8000000000000, .force 29 25 (.force 63 42 (.force 12 46 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))))),
    (0x8000000000000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 9 3 (.force 8 4 (.force 10 11 (.force 15 5 (.fork 14 2 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2020000000020 : Winning 30 0x200041 0x2020000000020 :=
  nodePacked 38 1 false
    [(0x7775b9bbfdddee8e, .force 42 63 (.force 4 55 (.force 34 46 (.force 12 8 (.fork 51 17 25))))),
    (0x888000002021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x8000400400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_2020000001000 : Winning 30 0x200041 0x2020000001000 :=
  nodePacked 38 1 false
    [(0xff0dfd8fff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000002000002 : Winning 30 0x200041 0x4000002000002 :=
  nodePacked 38 2 false
    [(0xbb2bff0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x800000000000b0, .force 22 54 (.force 20 23 (.force 60 40 (.force 63 42 (.force 62 61 (.force 41 3 (.force 44 35 (.force 12 28 (.force 46 29 (.force 30 14 (.fork 45 15 47))))))))))),
    (0x410003000100000, .force 4 55 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 63 (.fork 22 54 62)))))),
    (0x4040000000400000, .force 4 55 (.force 5 7 (.force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))))),
    (0x800000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.force 20 36 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))))),
    (0x8000000000, .force 22 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4000002000020 : Winning 30 0x200041 0x4000002000020 :=
  nodePacked 22 1 false
    [(0x40000000006, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000020000000008, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))),
    (0x47fbf1fffd0ffe90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x2800080000000100, .force 20 23 (.force 60 40 (.force 3 41 (.force 42 63 (.fork 2 1 62))))),
    (0x1000000000900000, .force 42 63 (.force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4020000000002 : Winning 30 0x200041 0x4020000000002 :=
  nodePacked 12 2 false
    [(0x7773b9bbfdddeeac, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8888444402020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4020000000020 : Winning 30 0x200041 0x4020000000020 :=
  nodePacked 12 1 false
    [(0x7773b9bbfdddee8e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x880000000000110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8000400400020000, .force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x8004002000000, .force 8 4 (.force 9 3 (.force 10 11 (.force 14 2 (.force 15 13 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_4020000001000 : Winning 30 0x200041 0x4020000001000 :=
  nodePacked 5 1 false
    [(0x7eda399edbde239e, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x8c00, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 42 63 (.force 2 62 (.force 3 1 (.force 54 38 (.force 60 40 (.force 51 57 (.force 34 17 (.force 35 19 (.fork 32 33 47))))))))))))),
    (0xc44020004000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x101002104010000, .force 4 7 (.force 10 15 (.force 38 55 (.force 22 54 (.force 42 63 (.fork 2 14 62)))))),
    (0x20000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26))))))))),
    (0x8000000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 37 53 (.force 22 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8000002000002 : Winning 30 0x200041 0x8000002000002 :=
  nodePacked 4 2 false
    [(0x6507ff0ffd0fff0c, .force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))),
    (0x20000000a0, .force 63 42 (.force 38 55 (.force 22 54 (.force 23 20 (.force 3 43 (.fork 12 8 9)))))),
    (0x1ad0009000d00000, .force 5 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x4000000000, .force 12 8 (.force 42 63 (.force 5 7 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))),
    (0x8020000000000000, .force 7 5 (.force 12 8 (.force 55 38 (.force 23 39 (.force 20 22 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 40 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8000002000020 : Winning 30 0x200041 0x8000002000020 :=
  nodePacked 22 1 false
    [(0xb000090110a, .force 38 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x7f7f0bffd0fee94, .force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.fork 41 1 3))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 41 3 (.force 35 44 (.force 33 34 (.fork 37 7 45))))))))))),
    (0xa800000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62))))))))),
    (0x1000000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.force 26 18 (.fork 38 50 54))))))))))),
    (0x4000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 63)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000004008010,
     True.intro⟩

public theorem win_200041_8020000000002 : Winning 30 0x200041 0x8020000000002 :=
  nodePacked 26 2 false
    [(0x7fd670de7bde7b9c, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.fork 37 48 53))))),
    (0x8020, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 23 20 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))))),
    (0xc0000000400, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 12 8 (.force 36 24 (.fork 38 39 55)))))))),
    (0x812180010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11))))))),
    (0x21000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 12 8 (.force 14 13 (.fork 38 50 55)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 12 8 (.force 14 13 (.fork 38 50 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_8020000001000 : Winning 30 0x200041 0x8020000001000 :=
  nodePacked 38 1 false
    [(0x6507fd8fff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x300030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1a40000000400000, .force 63 42 (.force 4 55 (.force 5 7 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))]
    [55, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000002004000400,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000042004000000,
     True.intro⟩

public theorem win_200041_10000002000002 : Winning 30 0x200041 0x10000002000002 :=
  nodePacked 22 2 false
    [(0x700440040d044404, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0xf0bbbbbf09bbbb8, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0xe0004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58)))))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 3 41 (.force 51 57 (.force 9 12 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 30 26 (.force 14 10 (.fork 62 42 46))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10000002000020 : Winning 30 0x200041 0x10000002000020 :=
  nodePacked 22 1 false
    [(0xb000090000a, .force 38 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x5000000000000004, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0x2feff0fffd0fff90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10020000000002 : Winning 30 0x200041 0x10020000000002 :=
  nodePacked 12 2 false
    [(0x7707b9bbfdddeeac, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 3 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))),
    (0x88e8444402020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10020000000020 : Winning 30 0x200041 0x10020000000020 :=
  nodePacked 38 1 false
    [(0x7707b9bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x808000022021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40000000000, .force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 27 31))))))))))),
    (0x8000400000000000, .force 54 22 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 51 25 (.force 57 60 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))),
    (0xe0000000000000, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 3 (.force 8 4 (.force 10 11 (.force 14 2 (.fork 26 50 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_10020000001000 : Winning 30 0x200041 0x10020000001000 :=
  nodePacked 15 1 false
    [(0x7fce70de7bde6b9e, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 4 7 (.force 55 38 (.force 51 59 (.force 27 39 (.force 23 19 (.force 22 20 (.force 18 30 (.force 34 17 (.force 2 50 (.fork 3 1 43))))))))))))))),
    (0x21002104010000, .force 10 5 (.force 63 42 (.force 47 31 (.force 2 14 (.force 3 1 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0x8d0080000000, .force 5 10 (.force 4 7 (.force 37 53 (.force 38 55 (.force 54 22 (.force 39 36 (.force 51 27 (.force 17 34 (.force 25 29 (.force 49 13 (.fork 48 26 50))))))))))),
    (0x8000000000000000, .force 5 10 (.force 4 7 (.force 37 53 (.force 38 55 (.force 54 22 (.force 39 36 (.force 51 27 (.force 17 34 (.force 48 26 (.force 49 50 (.fork 25 13 29)))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208041_10020000001020,
     True.intro⟩

public theorem win_200041_20000002000002 : Winning 30 0x200041 0x20000002000002 :=
  nodePacked 22 2 false
    [(0xff0fff0ffd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0xb0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0xd0004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20000002000020 : Winning 30 0x200041 0x20000002000020 :=
  nodePacked 22 1 false
    [(0x80003000090010a, .force 38 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x7dff8fffd0ffe94, .force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.fork 61 1 62))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 44 35 (.force 12 28 (.fork 4 8 55))))))),
    (0x7000000000000000, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 12 9 (.fork 4 8 55)))))),
    (0x8000000000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.force 60 40 (.force 3 41 (.fork 12 8 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20020000000002 : Winning 30 0x200041 0x20020000000002 :=
  nodePacked 12 2 false
    [(0x7356f9bbddddeeac, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8c89044422020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20020000000020 : Winning 30 0x200041 0x20020000000020 :=
  nodePacked 38 1 false
    [(0x7757f0bbddddef8e, .force 55 4 (.force 63 42 (.force 51 59 (.force 25 12 (.fork 17 29 34))))),
    (0x808090022021010, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x40400000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 7 37 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44))))))))),
    (0x80000000000000, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 3 (.force 8 4 (.force 10 11 (.force 14 2 (.fork 26 50 58))))))))),
    (0x8000000000000000, .force 54 22 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.force 51 25 (.force 57 60 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_20020000001000 : Winning 30 0x200041 0x20020000001000 :=
  nodePacked 22 1 false
    [(0xff0efd0ffe0fef0e, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0xb0019000b0, .force 42 63 (.force 38 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0xd0004000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58)))))))),
    (0x1000000000000, .force 23 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_40000002000002 : Winning 30 0x200041 0x40000002000002 :=
  nodePacked 5 2 false
    [(0x7b0e7bdf79de7b9c, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 4 7 (.force 12 8 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.fork 38 39 55)))))))),
    (0x400000000008000, .force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53))))))))))),
    (0x8000800080010000, .force 4 7 (.force 12 8 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.fork 37 48 53))))))),
    (0x21002004000000, .force 4 7 (.force 10 15 (.force 2 14 (.force 12 8 (.force 3 9 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.fork 22 20 52))))))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_40000002000020 : Winning 30 0x200041 0x40000002000020 :=
  nodePacked 22 1 false
    [(0x2, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 41 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58))))))))))),
    (0x200000000000204, .force 20 23 (.force 60 40 (.force 63 42 (.force 41 3 (.fork 61 1 62))))),
    (0x2dbff8fffd0ffd90, .force 20 23 (.force 60 40 (.force 3 41 (.force 42 63 (.fork 2 1 62))))),
    (0x10000900000, .force 42 63 (.force 2 62 (.force 3 1 (.force 60 41 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58)))))))))),
    (0x20000000000, .force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 3 1 (.force 9 12 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.fork 26 18 58))))))))))),
    (0x1000000000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.force 26 18 (.force 16 31 (.force 48 32 (.force 38 50 (.force 58 53 (.fork 4 8 55))))))))))))))),
    (0x4000000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 2 1 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.force 26 18 (.fork 42 58 63))))))))))),
    (0x8000000000000000, .force 20 23 (.force 60 40 (.force 3 41 (.force 9 12 (.force 2 1 (.force 10 14 (.force 11 8 (.force 15 7 (.force 30 45 (.force 26 18 (.fork 42 58 62)))))))))))]
    [3, 42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1000000400810,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8001000000000810,
     True.intro⟩

public theorem win_200041_40020000000002 : Winning 30 0x200041 0x40020000000002 :=
  nodePacked 5 2 false
    [(0x7b9e70de7bde7b9c, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x421802184018400, .force 63 42 (.force 4 7 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))),
    (0x80000d0000000000, .force 4 7 (.force 12 8 (.force 15 10 (.force 13 14 (.force 37 53 (.force 25 49 (.fork 38 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_40020000000020 : Winning 30 0x200041 0x40020000000020 :=
  nodePacked 12 1 false
    [(0x7737f9bbddddee8e, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x888004422020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 14 2 (.force 15 13 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))))))),
    (0x40000000000, .force 4 8 (.force 3 9 (.force 1 2 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 24 27 36)))))))))))]
    [4, 8, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_200004000000022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_200004000000024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_8200004000000020,
     True.intro⟩

public theorem win_200041_40020000001000 : Winning 30 0x200041 0x40020000001000 :=
  nodePacked 5 1 false
    [(0x7b9e70de7bde6b9e, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8000, .force 4 7 (.force 55 38 (.force 53 37 (.force 63 42 (.force 51 59 (.force 34 17 (.force 48 58 (.force 50 49 (.force 18 2 (.force 32 16 (.fork 33 3 35))))))))))),
    (0x1802100010000, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x4000000, .force 4 7 (.force 10 15 (.force 55 38 (.force 63 42 (.force 51 59 (.force 34 17 (.force 53 37 (.force 48 58 (.force 32 16 (.force 50 49 (.fork 2 14 18))))))))))),
    (0x400090080000000, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x40000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 55 38 (.force 63 47 (.force 51 59 (.force 27 39 (.force 23 19 (.force 20 22 (.force 25 24 (.force 36 52 (.fork 17 29 34)))))))))))))),
    (0x20000000000000, .force 4 7 (.force 15 10 (.force 55 38 (.force 63 42 (.force 31 47 (.force 26 16 (.force 51 59 (.force 27 39 (.force 19 23 (.force 25 24 (.fork 17 29 34))))))))))),
    (0x8000000000000000, .force 15 10 (.force 37 53 (.force 7 4 (.force 3 11 (.force 52 22 (.force 48 26 (.force 56 60 (.force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51))))))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_40020000001400,
     True.intro⟩

public theorem win_200041_80000002000002 : Winning 30 0x200041 0x80000002000002 :=
  nodePacked 26 2 false
    [(0x735efbde79de7e9c, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x2000008120, .force 31 16 (.force 42 63 (.force 10 58 (.force 2 14 (.force 22 62 (.force 20 23 (.force 30 18 (.force 28 29 (.force 60 40 (.force 3 41 (.fork 12 9 44))))))))))),
    (0x180010000, .force 42 63 (.force 10 58 (.force 15 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11))))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 7 4 (.force 22 52 (.force 54 38 (.force 20 23 (.force 18 30 (.force 3 33 (.fork 60 40 41))))))))))),
    (0x421000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 2 (.force 12 13 (.force 9 3 (.fork 8 4 11)))))))),
    (0x8800000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 7 4 (.force 3 11 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_80000002000020 : Winning 30 0x200041 0x80000002000020 :=
  nodePacked 22 1 false
    [(0xa000090010a, .force 38 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x40000000004, .force 20 23 (.force 38 54 (.force 60 40 (.force 41 3 (.force 1 61 (.force 44 35 (.force 28 12 (.force 16 24 (.force 48 32 (.force 26 31 (.fork 56 11 52))))))))))),
    (0x477ff1fffd0ffe90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0xa800000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62))))))))),
    (0x1000000000000000, .force 23 20 (.force 38 54 (.force 63 42 (.force 3 43 (.force 2 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 46 29 (.force 30 62 (.fork 26 18 50)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_80020000000002 : Winning 30 0x200041 0x80020000000002 :=
  nodePacked 12 2 false
    [(0x7777e9b3ddddeeac, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x8808144c22020000, .force 8 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_80020000000020 : Winning 30 0x200041 0x80020000000020 :=
  nodePacked 38 1 false
    [(0x203b9bbfb9bb39a, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x4c04, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 4 8 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))))),
    (0x6070000000040000, .force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 3 (.force 8 4 (.force 10 11 (.force 14 2 (.fork 26 50 58))))))))),
    (0x100400404000000, .force 22 54 (.force 42 63 (.force 2 62 (.force 3 1 (.force 14 10 (.force 12 9 (.force 13 15 (.force 8 4 (.fork 25 51 59))))))))),
    (0x1404000000000000, .force 22 54 (.force 42 63 (.force 34 46 (.force 51 17 (.force 12 25 (.force 9 3 (.force 8 4 (.force 10 11 (.fork 2 14 62)))))))))]
    [22, 42, 51, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000000000000418,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_9000000000000410,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000000004000410,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1400000000000410,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1000040000000410,
     True.intro⟩

public theorem win_200041_80020000001000 : Winning 30 0x200041 0x80020000001000 :=
  nodePacked 5 1 false
    [(0x7b5e70de7bde6b9e, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x4008400, .force 7 4 (.force 37 53 (.force 22 52 (.force 54 38 (.force 20 23 (.force 42 63 (.force 2 62 (.force 3 1 (.force 60 40 (.force 51 57 (.force 34 17 (.force 35 19 (.fork 32 33 47))))))))))))),
    (0x8400800080010000, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 54 38 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x90100000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x21002000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 54 38 (.force 60 40 (.force 51 57 (.force 34 17 (.force 18 50 (.fork 30 26 45))))))))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 54 38 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_100000002000002 : Winning 30 0x200041 0x100000002000002 :=
  nodePacked 22 2 false
    [(0xfe2fff0ffd0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 34 46 (.fork 50 18 26)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_100000002000020 : Winning 30 0x200041 0x100000002000020 :=
  nodePacked 22 1 false
    [(0x3000090220a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x7000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0xefff8fffd0fdd90, .force 42 63 (.force 2 62 (.force 3 1 (.force 20 23 (.fork 60 40 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000000000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_100020000000002 : Winning 30 0x200041 0x100020000000002 :=
  nodePacked 12 2 false
    [(0x7e77b0bfd8dde6ac, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.force 23 20 (.fork 3 9 43))))))),
    (0x88414023020000, .force 8 4 (.force 9 3 (.force 42 63 (.force 10 11 (.force 26 58 (.force 14 2 (.fork 15 5 13))))))),
    (0x80000c0000000000, .force 9 3 (.force 4 8 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36)))))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_4004000004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209_4004004000010,
     True.intro⟩

public theorem win_200041_100020000000020 : Winning 30 0x200041 0x100020000000020 :=
  nodePacked 38 1 false
    [(0xebbb9bb9b9ba39a, .force 22 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x7004400460045404, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x40040000400000, .force 4 55 (.force 12 8 (.force 3 9 (.force 25 51 (.force 17 29 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 27 31))))))))))),
    (0x8000000000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 3 1 9)))))))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1240000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1208000000000010,
     True.intro⟩

public theorem win_200041_100020000001000 : Winning 30 0x200041 0x100020000001000 :=
  nodePacked 38 1 false
    [(0xfe0ffd8ffb0fe70e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x80000000000090, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 2 62 (.force 10 14 (.force 15 5 (.force 30 45 (.fork 26 18 58))))))))),
    (0x20, .force 22 54 (.force 23 20 (.force 55 4 (.force 39 7 (.force 63 42 (.force 51 59 (.force 15 27 (.force 47 31 (.fork 43 3 35))))))))),
    (0x70003000500000, .force 4 55 (.force 42 63 (.force 5 7 (.force 10 15 (.force 14 2 (.fork 26 50 58)))))),
    (0x800000, .force 42 63 (.force 22 54 (.force 2 62 (.force 10 14 (.force 4 55 (.fork 5 7 15))))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1240002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1208002000000000,
     True.intro⟩

public theorem win_200041_200000002000002 : Winning 30 0x200041 0x200000002000002 :=
  nodePacked 5 2 false
    [(0x59dc79df79de799c, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x2403802084018400, .force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.fork 12 8 9))))))),
    (0x40000000000, .force 4 7 (.force 15 10 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))),
    (0x8020000000000000, .force 4 7 (.force 12 8 (.force 9 3 (.force 15 10 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))))]
    [9, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_200000002000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200061_200020002000002,
     True.intro⟩

public theorem win_200041_200000002000020 : Winning 30 0x200041 0x200000002000020 :=
  nodePacked 22 1 false
    [(0x9000090000a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0xc000000000000004, .force 20 23 (.force 38 54 (.force 4 55 (.force 12 8 (.force 60 40 (.fork 3 9 41)))))),
    (0x2dfff0fffd0ffd90, .force 42 63 (.force 20 23 (.force 2 62 (.force 60 40 (.fork 3 1 41))))),
    (0x40000000000, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x1000000000000000, .force 20 23 (.force 54 38 (.force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.force 18 30 (.force 48 32 (.force 3 33 (.force 15 37 (.force 11 7 (.force 12 9 (.force 41 56 (.fork 24 28 36)))))))))))))))]
    [9, 41] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_111000000000010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_1101000000000010,
     True.intro⟩

public theorem win_200041_200020000000002 : Winning 30 0x200041 0x200020000000002 :=
  nodePacked 25 2 false
    [(0x7577b9bbddddefac, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880040000000010, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 19 28 (.fork 3 35 43))))))))),
    (0x404420020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 15 5 (.fork 14 2 13))))))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.force 5 7 (.force 15 10 (.force 13 14 (.fork 37 49 53)))))))),
    (0x8000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 5 7 (.force 15 10 (.force 13 14 (.fork 37 49 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_200020000000020 : Winning 30 0x200041 0x200020000000020 :=
  nodePacked 25 1 false
    [(0x75f7e9b3ddddee8e, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x800040800000110, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x1000, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.force 23 20 (.force 19 28 (.fork 3 35 43))))))))),
    (0x100420020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 3 (.force 10 11 (.force 2 14 (.force 22 62 (.fork 38 51 54)))))))),
    (0x4000000000, .force 17 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 3 9 (.force 1 2 (.force 49 33 (.force 37 13 (.force 32 47 (.force 48 16 (.fork 51 34 50))))))))))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 9 3 (.force 8 4 (.force 10 11 (.force 14 2 (.force 15 13 (.force 31 47 (.force 28 30 (.force 26 16 (.force 24 27 (.fork 48 36 37))))))))))))),
    (0x8000000000000000, .force 17 29 (.force 51 34 (.force 12 38 (.force 3 9 (.force 1 2 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_200020000001000 : Winning 30 0x200041 0x200020000001000 :=
  nodePacked 38 1 false
    [(0xed07fd8ffd0fed0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0xb00030009000b0, .force 42 63 (.force 22 54 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x1048000000400000, .force 4 55 (.force 5 7 (.force 10 15 (.force 14 2 (.force 26 50 (.fork 42 58 63))))))]
    [9, 25] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1110002000000000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1101002000000000,
     True.intro⟩

public theorem win_200041_400000002000002 : Winning 30 0x200041 0x400000002000002 :=
  nodePacked 38 2 false
    [(0xbb2bff0ffd0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x9000b0009000b0, .force 42 63 (.force 34 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x4044000000400000, .force 4 55 (.force 5 7 (.force 12 8 (.force 15 10 (.force 42 63 (.force 34 46 (.force 51 17 (.force 39 27 (.fork 37 36 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_400000002000020 : Winning 30 0x200041 0x400000002000020 :=
  nodePacked 22 1 false
    [(0x8000a000090010a, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x3000000000000004, .force 23 20 (.force 38 54 (.force 4 55 (.force 63 42 (.force 3 43 (.fork 12 8 9)))))),
    (0x43fff1fff90ffa90, .force 23 20 (.force 63 42 (.force 3 43 (.force 41 60 (.fork 1 2 61))))),
    (0x40000000400, .force 20 23 (.force 38 54 (.force 4 55 (.force 60 40 (.force 41 3 (.force 44 35 (.fork 12 8 28))))))),
    (0x8000000004000000, .force 38 54 (.force 4 55 (.force 12 8 (.force 3 9 (.force 1 2 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_400020000000002 : Winning 30 0x200041 0x400020000000002 :=
  nodePacked 38 2 false
    [(0xbb2bfd0fff0fff0c, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x80000000000010, .force 22 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x405400b000d000a0, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_400020000000020 : Winning 30 0x200041 0x400020000000020 :=
  nodePacked 38 1 false
    [(0x7377b9bfddddee8e, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x888000002020110, .force 22 54 (.force 42 63 (.force 34 46 (.force 2 62 (.force 50 18 (.fork 14 10 26)))))),
    (0x1000, .force 22 54 (.force 20 23 (.force 4 55 (.force 52 36 (.force 60 40 (.force 48 56 (.force 32 16 (.force 42 63 (.fork 37 7 47))))))))),
    (0x8000400020000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))),
    (0x40000000000, .force 22 54 (.force 20 23 (.force 4 55 (.force 12 8 (.force 25 51 (.force 28 19 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_400020000001000 : Winning 30 0x200041 0x400020000001000 :=
  nodePacked 38 1 false
    [(0xbb0bfd8fff0fef0e, .force 22 54 (.force 20 23 (.force 4 55 (.force 7 5 (.fork 52 36 37))))),
    (0x10, .force 22 54 (.force 20 23 (.force 60 40 (.force 42 63 (.force 62 2 (.force 46 34 (.force 30 14 (.force 15 45 (.force 5 10 (.force 37 53 (.force 48 26 (.fork 52 7 56)))))))))))),
    (0x300000008000a0, .force 22 54 (.force 55 4 (.force 63 42 (.force 51 59 (.force 17 34 (.force 25 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 50 49 (.fork 26 14 31))))))))))),
    (0x3000100000, .force 42 63 (.force 22 54 (.force 4 55 (.force 5 7 (.force 10 15 (.fork 2 14 62)))))),
    (0x4004000000400000, .force 63 42 (.force 4 55 (.force 5 7 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))))),
    (0x80000000000000, .force 42 63 (.force 46 34 (.force 22 54 (.force 20 23 (.force 60 40 (.force 62 2 (.force 30 14 (.force 15 45 (.force 5 10 (.force 7 4 (.fork 37 52 53)))))))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1800002000000800,
     True.intro⟩

public theorem win_200041_800000002000002 : Winning 30 0x200041 0x800000002000002 :=
  nodePacked 22 2 false
    [(0x7008400000004404, .force 20 23 (.force 38 54 (.force 4 55 (.force 63 42 (.force 8 12 (.force 7 5 (.fork 52 36 37))))))),
    (0x733bbbbf09bbbb8, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x4400440d040000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53)))))),
    (0x8080000000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 3 41 (.force 51 57 (.force 9 12 (.force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.force 2 50 (.force 30 26 (.force 14 10 (.fork 62 42 46))))))))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8401000000100000,
     True.intro⟩

public theorem win_200041_800000002000020 : Winning 30 0x200041 0x800000002000020 :=
  nodePacked 22 1 false
    [(0xb000090230a, .force 42 63 (.force 38 54 (.force 34 46 (.force 2 62 (.force 14 10 (.fork 50 18 26)))))),
    (0x7fff0fffd0fdc94, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x1000000000000000, .force 20 23 (.force 38 54 (.force 42 63 (.force 34 46 (.force 4 55 (.force 51 17 (.force 12 8 (.force 3 9 (.fork 2 1 62))))))))),
    (0xa000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 62))))))))),
    (0x4000000000000000, .force 20 23 (.force 38 54 (.force 60 40 (.force 3 41 (.force 2 1 (.force 14 10 (.force 50 26 (.force 34 18 (.fork 42 46 63)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200089_8401000000000010,
     True.intro⟩

public theorem win_200041_800020000000002 : Winning 30 0x200041 0x800020000000002 :=
  nodePacked 22 2 false
    [(0x7727fd0fff0fff0c, .force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37))))),
    (0x1000b0009000b0, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x40004000000000, .force 42 63 (.force 2 62 (.force 10 14 (.force 5 15 (.force 7 4 (.fork 37 52 53)))))),
    (0x8000000000000, .force 63 42 (.force 20 23 (.force 38 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))))),
    (0x8080000000000000, .force 20 23 (.force 54 38 (.force 60 40 (.force 51 57 (.force 17 34 (.force 25 29 (.force 19 28 (.force 18 16 (.force 30 26 (.force 15 45 (.force 5 10 (.force 7 4 (.fork 37 52 53)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_800020000000020 : Winning 30 0x200041 0x800020000000020 :=
  nodePacked 38 1 false
    [(0x7777b9bbddddee8e, .force 42 63 (.force 34 46 (.force 4 55 (.force 51 17 (.fork 12 8 25))))),
    (0x22021110, .force 22 54 (.force 42 63 (.force 2 62 (.force 14 10 (.force 50 26 (.fork 34 18 46)))))),
    (0x400400000000, .force 22 54 (.force 23 20 (.force 4 55 (.force 12 8 (.force 3 9 (.fork 63 42 43)))))),
    (0x8000000000000, .force 22 54 (.force 55 4 (.force 42 63 (.force 2 62 (.force 14 10 (.force 34 46 (.fork 50 18 26)))))))]
    [42, 55, 63] (by decide +kernel)
    ⟨moveForcesPacked 22 54 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20808b_9400000000000814)),
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1400000000000410,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_208081_1400040000000010,
     True.intro⟩

public theorem win_200041_800020000001000 : Winning 30 0x200041 0x800020000001000 :=
  nodePacked 5 1 false
    [(0x77de70cf78de6a9e, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x21893083010100, .force 4 7 (.force 10 15 (.force 14 2 (.force 38 55 (.force 26 50 (.fork 42 58 63)))))),
    (0x4008400, .force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.force 42 63 (.force 2 62 (.force 3 1 (.force 54 38 (.force 60 40 (.force 51 57 (.force 34 17 (.force 35 19 (.fork 32 33 47))))))))))))),
    (0x40000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 7 4 (.force 15 10 (.force 3 11 (.force 2 1 (.force 37 53 (.force 22 52 (.force 42 62 (.force 32 47 (.fork 48 16 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200041_1000000002000002 : Winning 30 0x200041 0x1000000002000002 :=
  nodePacked 26 2 false
    [(0x63de7bde79de7e9c, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x20, .force 16 31 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 48 32 (.fork 15 13 37))))))))),
    (0x802180010100, .force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.fork 5 7 15)))))),
    (0x8000, .force 31 16 (.force 42 63 (.force 10 58 (.force 14 2 (.force 38 50 (.force 4 55 (.force 12 8 (.force 3 9 (.force 34 46 (.force 51 17 (.force 19 35 (.force 23 27 (.fork 22 20 54))))))))))))),
    (0x800040000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 4 7 (.force 38 55 (.force 50 14 (.force 51 49 (.force 17 34 (.force 18 19 (.fork 22 30 54))))))))))),
    (0x421000000000000, .force 31 16 (.force 63 42 (.force 15 47 (.force 5 10 (.force 4 7 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x8000000000000000, .force 16 31 (.force 48 32 (.force 15 37 (.force 5 10 (.force 4 7 (.force 12 8 (.force 38 55 (.fork 14 13 50))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
