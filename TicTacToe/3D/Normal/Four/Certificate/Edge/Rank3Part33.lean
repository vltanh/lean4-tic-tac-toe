module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_24000002000 : Winning 30 0x200003 0x24000002000 :=
  nodePacked 37 2 false
    [(0x7bde69977bde5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x1800080010000, .force 3 2 (.force 5 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))),
    (0x40000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8000000000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8008000008200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000008008200,
     True.intro⟩

public theorem win_200003_24000008000 : Winning 30 0x200003 0x24000008000 :=
  nodePacked 25 2 false
    [(0x10005000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.fork 51 34 50))))))),
    (0xfff0edb0ddd87ff0, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20020000, .force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 32 48 (.force 37 47 (.force 13 49 (.fork 5 9 53))))))))))),
    (0x3000200000000, .force 42 63 (.force 17 29 (.force 2 3 (.force 22 62 (.force 19 28 (.force 18 16 (.fork 34 50 51))))))),
    (0xc000400000000, .force 17 29 (.force 33 49 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000204000008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000004040008000,
     True.intro⟩

public theorem win_200003_24008000000 : Winning 30 0x200003 0x24008000000 :=
  nodePacked 37 2 false
    [(0x7bde699773de7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 2 3 (.force 42 63 (.force 8 59 (.force 22 62 (.force 7 52 (.fork 4 6 12))))))))),
    (0x8401840084010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8108000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8100008008000,
     True.intro⟩

public theorem win_200003_24020000000 : Winning 30 0x200003 0x24020000000 :=
  nodePacked 48 2 false
    [(0xe00060006000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0xfff0edb0dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_20004004004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_24004004000000,
     True.intro⟩

public theorem win_200003_24080000000 : Winning 30 0x200003 0x24080000000 :=
  nodePacked 48 2 false
    [(0xa00060006000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0edb07fd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x4000100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2000004004004000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_2004004004000000,
     True.intro⟩

public theorem win_200003_28000001000 : Winning 30 0x200003 0x28000001000 :=
  nodePacked 26 2 false
    [(0x7bde705e7bde6fdc, .force 16 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x21810180018020, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x2000000000, .force 2 3 (.force 42 63 (.force 22 62 (.force 18 30 (.force 50 34 (.force 10 58 (.fork 14 6 38))))))),
    (0x84000c0000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 30 (.force 20 23 (.fork 28 24 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28000002000 : Winning 30 0x200003 0x28000002000 :=
  nodePacked 48 2 false
    [(0x7bfe795e7bde5bdc, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0x8400840084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x2100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28000008000 : Winning 30 0x200003 0x28000008000 :=
  nodePacked 51 2 false
    [(0x7002a040d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xfff0fd51fbd07ff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28008000000 : Winning 30 0x200003 0x28008000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))),
    (0xfffffd7ff7df0100, .force 3 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28020000000 : Winning 30 0x200003 0x28020000000 :=
  nodePacked 48 2 false
    [(0xe000e0006000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xfff0fd70dfd8fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_28080000000 : Winning 30 0x200003 0x28080000000 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xfff0fd717fd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 63 42 (.force 55 59 (.force 19 35 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_30000002000 : Winning 30 0x200003 0x30000002000 :=
  nodePacked 17 2 false
    [(0x57f798bbddddceec, .force 42 63 (.force 25 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xa800600022001110, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8004400000000, .force 42 63 (.force 25 29 (.force 59 8 (.force 2 3 (.force 22 62 (.force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2070000000000,
     True.intro⟩

public theorem win_200003_30000008000 : Winning 30 0x200003 0x30000008000 :=
  nodePacked 25 2 false
    [(0x77f738bb5ddd6eec, .force 42 63 (.force 17 29 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0x8800c04080001110, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 51 35 38))))))))))),
    (0x8000400000000, .force 17 29 (.force 33 49 (.force 2 3 (.force 42 63 (.force 22 62 (.force 23 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000004080008000,
     True.intro⟩

public theorem win_200003_30000100000 : Winning 30 0x200003 0x30000100000 :=
  nodePacked 25 2 false
    [(0x800000000000c, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))))),
    (0xfff4f0f1ddc0fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3080e200f0000, .force 42 63 (.force 3 2 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000080018000,
     True.intro⟩

public theorem win_200003_30000800000 : Winning 30 0x200003 0x30000800000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x80000000110, .force 42 63 (.force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfffff0ffff5f0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_44420000000,
     True.intro⟩

public theorem win_200003_30008000000 : Winning 30 0x200003 0x30008000000 :=
  nodePacked 25 2 false
    [(0x808000000000c, .force 42 63 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xfff4f0f1d5d0fff0, .force 3 2 (.force 17 29 (.force 33 49 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x3000e200f0000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000880008000,
     True.intro⟩

public theorem win_200003_30020000000 : Winning 30 0x200003 0x30020000000 :=
  nodePacked 37 2 false
    [(0x7bde70df5bde7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20080000000420, .force 42 63 (.force 3 2 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 42 63 (.force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))))),
    (0x8401800084010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000080008100,
     True.intro⟩

public theorem win_200003_30080000000 : Winning 30 0x200003 0x30080000000 :=
  nodePacked 5 2 false
    [(0x7bde78de7bde7bdc, .force 42 63 (.force 15 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))),
    (0x8421802104010000, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200023_70080000000,
     True.intro⟩

public theorem win_200003_40000000108 : Winning 30 0x200003 0x40000000108 :=
  nodePacked 25 2 false
    [(0xdddcd9ddddd9ded4, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x22002000000020, .force 17 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x2000, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 61 41 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0x201000200040000, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 38 12 (.force 44 35 (.force 40 36 (.force 60 20 (.force 52 56 (.force 55 4 (.force 53 54 (.fork 63 58 59)))))))))))))))),
    (0x2000220000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 37 5 13)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000002000800002,
     True.intro⟩

public theorem win_200003_40000000140 : Winning 30 0x200003 0x40000000140 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddddc9c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 19 28 (.force 51 35 (.force 63 43 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000000180 : Winning 30 0x200003 0x40000000180 :=
  nodePacked 17 2 false
    [(0xddfdd9dddddddc5c, .force 25 29 (.force 49 33 (.force 41 61 (.force 9 57 (.fork 13 5 37))))),
    (0x2200222020002220, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x2000200000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 12 (.fork 41 44 61))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_42100080000,
     True.intro⟩

public theorem win_200003_40000000300 : Winning 30 0x200003 0x40000000300 :=
  nodePacked 25 2 false
    [(0xddddd9ddddddd0dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 19 28 (.force 51 35 (.force 63 43 (.force 55 59 (.fork 38 4 12)))))))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8080000000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008000800080,
     True.intro⟩

public theorem win_200003_40000000900 : Winning 30 0x200003 0x40000000900 :=
  nodePacked 25 2 false
    [(0xddfdd9ddddddd0dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [9, 10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000008000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8080008000800000,
     True.intro⟩

public theorem win_200003_40000002008 : Winning 30 0x200003 0x40000002008 :=
  nodePacked 17 2 false
    [(0x4000000000004, .force 49 33 (.force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 57 53 (.force 60 54 (.fork 63 59 62))))))))),
    (0xccc0000000000250, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))),
    (0x111b0b9dd9d0da0, .force 51 34 (.force 25 29 (.force 61 41 (.force 38 12 (.force 55 4 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0x1000, .force 49 33 (.force 51 34 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 15 26 (.force 39 27 (.force 38 36 (.force 55 4 (.fork 63 58 59))))))))))),
    (0xc000, .force 49 33 (.force 51 34 (.force 25 29 (.force 61 41 (.force 57 53 (.force 60 54 (.force 63 62 (.force 55 59 (.fork 38 4 12))))))))),
    (0x1000090000400000, .force 49 33 (.force 51 34 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x22000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x200000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 63 59 (.force 60 62 (.force 57 54 (.force 53 49 (.force 37 5 (.force 39 36 (.force 15 27 (.fork 48 26 58))))))))))))),
    (0x20000000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))))))),
    (0x2000000000000, .force 51 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 63 59 (.force 60 62 (.force 54 57 (.force 53 52 (.force 5 37 (.force 58 48 (.force 15 10 (.force 39 27 (.force 23 7 (.fork 22 6 20))))))))))))))),
    (0x220000000000000, .force 51 34 (.force 25 29 (.force 49 33 (.force 48 50 (.force 38 12 (.force 55 4 (.force 61 41 (.force 63 59 (.force 60 62 (.force 32 16 (.force 40 20 (.force 36 44 (.force 37 39 (.force 56 52 (.force 24 8 (.fork 26 15 27))))))))))))))))]
    [34, 38, 46, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2040000000408,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2040004000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_402040000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2040000008008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_2002040000000008,
     True.intro⟩

public theorem win_200003_40000002040 : Winning 30 0x200003 0x40000002040 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ff909bb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x400a000e000e4400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002080 : Winning 30 0x200003 0x40000002080 :=
  nodePacked 51 2 false
    [(0x400000000040000c, .force 61 41 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 49 33 (.force 53 57 (.fork 48 50 58))))))))),
    (0xbff4bbb0ff90df70, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404300050000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0xc000a0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002100 : Winning 30 0x200003 0x40000002100 :=
  nodePacked 37 2 false
    [(0xc011000020040084, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x1500200000400c08, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2eed9ddd99b5070, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x204008200, .force 5 53 (.force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x20000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 31 16 (.force 63 47 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 51 34 39)))))))))))),
    (0x2000000000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000020001200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000400020000200,
     True.intro⟩

public theorem win_200003_40000002200 : Winning 30 0x200003 0x40000002200 :=
  nodePacked 48 2 false
    [(0x400a000e000e0004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xbff4fbf0ff90ddf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400000, .force 16 32 (.force 2 3 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 61 41 (.force 60 62 (.force 52 56 (.force 54 55 (.fork 57 49 51)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000002800 : Winning 30 0x200003 0x40000002800 :=
  nodePacked 51 2 false
    [(0x400000000048000c, .force 61 41 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 49 33 (.force 53 57 (.fork 48 50 58))))))))),
    (0xbff4bbb0ff90d7f0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404300050000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 25 28 (.force 9 57 (.fork 12 6 38))))))),
    (0x800000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000003000 : Winning 30 0x200003 0x40000003000 :=
  nodePacked 15 2 false
    [(0x101000020000884, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x9efed9de5b9e4770, .force 41 61 (.force 3 2 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x184010000, .force 41 61 (.force 3 2 (.force 7 11 (.force 22 60 (.force 37 52 (.fork 5 10 53)))))),
    (0x4000000000400000, .force 5 10 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x2000000000, .force 10 5 (.force 41 61 (.force 3 2 (.force 11 7 (.force 8 9 (.force 56 26 (.force 40 24 (.fork 60 20 22)))))))),
    (0x20000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x2000200000000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000008040 : Winning 30 0x200003 0x40000008040 :=
  nodePacked 25 2 false
    [(0xddfdd9dddddd5d9c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 19 28 (.force 51 35 (.force 63 43 (.force 55 59 (.fork 38 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000008100 : Winning 30 0x200003 0x40000008100 :=
  nodePacked 25 2 false
    [(0xddddf9dddddd5cdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000a000 : Winning 30 0x200003 0x4000000a000 :=
  nodePacked 12 2 false
    [(0x248000000000244, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x9080000040000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0xd37d9bf9f9f4ca0, .force 3 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))),
    (0x4000000000400000, .force 4 8 (.force 41 61 (.force 38 55 (.force 25 51 (.force 9 57 (.fork 3 2 6)))))),
    (0x2000220020000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 25 51 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x4000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 41 61 (.force 22 60 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000040100 : Winning 30 0x200003 0x40000040100 :=
  nodePacked 25 2 false
    [(0xddddf9ddddd9dcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x22002220022020, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))),
    (0x20000000200, .force 2 3 (.force 17 29 (.force 51 34 (.force 49 33 (.force 48 50 (.force 37 13 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2200000000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 13 37 (.force 9 5 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000042000 : Winning 30 0x200003 0x40000042000 :=
  nodePacked 38 2 false
    [(0x8000000000004, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 4 55 (.force 12 8 (.force 41 61 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 54 6 (.fork 51 25 57))))))))),
    (0x8ae2000000000350, .force 3 2 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x4515d9bfdddbcca0, .force 4 55 (.force 12 8 (.force 25 51 (.force 41 61 (.force 9 57 (.fork 3 2 6)))))),
    (0x2001000, .force 4 55 (.force 41 61 (.force 44 35 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 36 (.force 6 54 (.fork 7 5 37))))))))),
    (0x3000220020000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000082000 : Winning 30 0x200003 0x40000082000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff0fbd0fd90dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400e000e02060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x2000000000, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.fork 34 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000100100 : Winning 30 0x200003 0x40000100100 :=
  nodePacked 25 2 false
    [(0xddddd9ddddcddedc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000102000 : Winning 30 0x200003 0x40000102000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ee80dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e110e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000400100 : Winning 30 0x200003 0x40000400100 :=
  nodePacked 25 2 false
    [(0x9dfdd9dddd9ddcd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x2000200000000, .force 17 29 (.force 51 34 (.force 38 12 (.force 4 55 (.force 41 61 (.force 35 44 (.fork 3 2 19))))))),
    (0x4000000000000000, .force 2 3 (.force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))))]
    [2, 17] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8021000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8001000000800002,
     True.intro⟩

public theorem win_200003_40000402000 : Winning 30 0x200003 0x40000402000 :=
  nodePacked 51 2 false
    [(0x1000002080010008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 61 41 57))))))))),
    (0x8dd0909079980dd0, .force 61 41 (.force 17 34 (.force 49 33 (.force 48 50 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x6220690a00000220, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 38 14 (.force 4 55 (.fork 12 8 25))))))))),
    (0x1000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 15 26 (.force 39 27 (.force 38 36 (.force 55 4 (.fork 63 58 59))))))))))),
    (0x400c000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.fork 12 24 38))))))))))),
    (0x1000100040000, .force 2 3 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 61 41 (.force 60 62 (.force 40 20 (.force 57 54 (.fork 49 33 53))))))))))),
    (0x2000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x4000000000, .force 2 3 (.force 34 17 (.force 50 18 (.force 48 49 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 55 59 (.force 54 52 (.force 61 41 (.fork 60 57 62))))))))))))),
    (0x20000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))))))),
    (0x6000000000000, .force 2 3 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 61 41 (.force 60 62 (.force 54 57 (.force 53 52 (.force 37 5 (.force 36 39 (.force 40 20 (.force 32 44 (.fork 48 16 58)))))))))))))))]
    [2, 17, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2040000400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2040000400020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2040000400400,
     True.intro⟩

public theorem win_200003_40000800040 : Winning 30 0x200003 0x40000800040 :=
  nodePacked 51 2 false
    [(0x40010008004d440c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0xbff4bbb1ff10bbb0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x2400600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))),
    (0x4000000000, .force 3 2 (.force 19 35 (.force 41 61 (.force 22 60 (.force 25 28 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000800080 : Winning 30 0x200003 0x40000800080 :=
  nodePacked 37 2 false
    [(0xdd5dd95fdd5ddd5c, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000000220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x2202220022020000, .force 5 53 (.force 3 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000b00000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000700000000,
     True.intro⟩

public theorem win_200003_40000800100 : Winning 30 0x200003 0x40000800100 :=
  nodePacked 25 2 false
    [(0xddddf9dddd5ddcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000800200 : Winning 30 0x200003 0x40000800200 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))))),
    (0xbff0fbf0ff18fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000800800 : Winning 30 0x200003 0x40000800800 :=
  nodePacked 25 2 false
    [(0xddddd9dddd5dd7dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000802000 : Winning 30 0x200003 0x40000802000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ff10dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000808000 : Winning 30 0x200003 0x40000808000 :=
  nodePacked 25 2 false
    [(0xddfdd9dddd5d5ddc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001000100 : Winning 30 0x200003 0x40001000100 :=
  nodePacked 25 2 false
    [(0xdcddf8dddcdddcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000080880000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000000008880000,
     True.intro⟩

public theorem win_200003_40001002000 : Winning 30 0x200003 0x40001002000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0xbff4fbf0ee80dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.fork 15 7 37))))))),
    (0x400a000e101e0000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001008000 : Winning 30 0x200003 0x40001008000 :=
  nodePacked 25 2 false
    [(0xddddf9dddcdd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2220022000002220, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40002000040 : Winning 30 0x200003 0x40002000040 :=
  nodePacked 48 2 false
    [(0x200040004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0xb7f4fbf0fd90bab0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x4002000400404400, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.fork 3 2 18)))))),
    (0x80009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_42101000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_842001000000,
     True.intro⟩

public theorem win_200003_40002000080 : Winning 30 0x200003 0x40002000080 :=
  nodePacked 17 2 false
    [(0x4000000000440004, .force 41 61 (.force 34 51 (.force 33 49 (.force 37 45 (.force 32 35 (.force 48 16 (.force 15 26 (.fork 5 10 53)))))))),
    (0x8, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0xb7f4fb90fd98ce70, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x8004800001000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 41 45 61))))))),
    (0x3002200012000, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 22 60 (.force 23 20 (.force 38 44 (.force 55 4 (.fork 63 43 59))))))))),
    (0x500000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_42100080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_842000080000,
     True.intro⟩

public theorem win_200003_40002002000 : Winning 30 0x200003 0x40002002000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 7 22)))))))),
    (0x8, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x90dcd9dfd99f1210, .force 3 2 (.force 5 53 (.force 41 61 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x222000000004060, .force 41 61 (.force 3 2 (.force 22 60 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))),
    (0x80, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 22)))))))),
    (0x501000004008c00, .force 53 5 (.force 41 61 (.force 3 2 (.force 22 60 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))),
    (0x4000000020400000, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))),
    (0x20000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x2000200000000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 41)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000020001200,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000400000001200,
     True.intro⟩

public theorem win_200003_40002040000 : Winning 30 0x200003 0x40002040000 :=
  nodePacked 37 2 false
    [(0x7ad4, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x8008, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36))))))))))),
    (0x20000000000420, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.force 7 52 (.force 15 11 (.force 63 43 (.force 31 47 (.fork 26 16 48))))))))),
    (0xf7dffbdffddb0000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8010000020001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8010400000001000,
     True.intro⟩

public theorem win_200003_40002100000 : Winning 30 0x200003 0x40002100000 :=
  nodePacked 37 2 false
    [(0x4, .force 5 53 (.force 13 9 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 26 48 (.force 11 56 (.fork 3 7 22))))))))),
    (0x8008, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36))))))))))),
    (0x20000000001e70, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0xb7dffbdffd8f4080, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x4000000000402000, .force 5 53 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000000020011000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8000400000011000,
     True.intro⟩

public theorem win_200003_40002800000 : Winning 30 0x200003 0x40002800000 :=
  nodePacked 17 2 false
    [(0x4000000000440004, .force 41 61 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))))),
    (0x80008, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0xb7f4bb91fd10def0, .force 3 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x3002200012000, .force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.force 22 60 (.force 38 44 (.force 4 55 (.force 6 54 (.fork 12 8 9))))))))),
    (0x400000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 16 19 (.force 22 60 (.fork 26 30 31))))))),
    (0x8404800000000, .force 3 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 41 45 61)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_42100800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_842000800000,
     True.intro⟩

public theorem win_200003_40004000100 : Winning 30 0x200003 0x40004000100 :=
  nodePacked 25 2 false
    [(0xd9ddd9ddd9dddadc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x2220222000002020, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8088000000800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8808000000800000,
     True.intro⟩

public theorem win_200003_40004002000 : Winning 30 0x200003 0x40004002000 :=
  nodePacked 51 2 false
    [(0x400000000040000c, .force 61 41 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 49 33 (.force 53 57 (.fork 48 50 58))))))))),
    (0xbbf4bbb0fb90dbf0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3404300050000, .force 41 61 (.force 3 2 (.force 22 60 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))),
    (0xc000a0000, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25)))))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2044400000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2444000000000,
     True.intro⟩

public theorem win_200003_40008000040 : Winning 30 0x200003 0x40008000040 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0xbff0fbf0f798bbb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x400e000e00064400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008000080 : Winning 30 0x200003 0x40008000080 :=
  nodePacked 25 2 false
    [(0xddfdd9ddd5dddd5c, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008000100 : Winning 30 0x200003 0x40008000100 :=
  nodePacked 25 2 false
    [(0xddfdd9ddd5dddcdc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008000200 : Winning 30 0x200003 0x40008000200 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))))),
    (0xbff0fbf0f798fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x400e000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40008000800 : Winning 30 0x200003 0x40008000800 :=
  nodePacked 25 2 false
    [(0xd5fdd1ddd5ddd5dc, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 3 2 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57)))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000808800000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8000088800000000,
     True.intro⟩

public theorem win_200003_40008001000 : Winning 30 0x200003 0x40008001000 :=
  nodePacked 48 2 false
    [(0x40000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 37 15 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25)))))))),
    (0xbff4fbf0f790eff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x400a000e00060000, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
