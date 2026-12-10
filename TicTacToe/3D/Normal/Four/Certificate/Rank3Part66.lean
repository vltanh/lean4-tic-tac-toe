module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000200000004000 : Winning 30 0x200003 0x2000200000004000 :=
  nodePacked 29 2 false
    [(0x1f770bbf9dddaeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080d44040001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200000010000 : Winning 30 0x200003 0x2000200000010000 :=
  nodePacked 12 2 false
    [(0x5f779bbfdddcceec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 3 2 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))),
    (0x8088444002020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000010080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000810000,
     True.intro⟩

public theorem win_200003_2000200000020000 : Winning 30 0x200003 0x2000200000020000 :=
  nodePacked 48 2 false
    [(0x5bdedbde5bdc5bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420040000000420, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180018000, .force 63 42 (.force 3 2 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))),
    (0x2000000000, .force 2 3 (.force 42 63 (.force 62 22 (.force 16 32 (.force 26 31 (.force 10 58 (.force 14 6 (.force 38 50 (.fork 46 30 34)))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000020,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000000020,
     True.intro⟩

public theorem win_200003_2000200010000000 : Winning 30 0x200003 0x2000200010000000 :=
  nodePacked 29 2 false
    [(0x5f770bbfcdddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000200040000000 : Winning 30 0x200003 0x2000200040000000 :=
  nodePacked 29 2 false
    [(0xf770bbf9ddd2eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080d44000005110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [15, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_4004000004400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_4000004004400,
     True.intro⟩

public theorem win_200003_2000200400000000 : Winning 30 0x200003 0x2000200400000000 :=
  nodePacked 48 2 false
    [(0xfde0bdadbde5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x20002000000020, .force 16 32 (.force 3 2 (.force 31 26 (.force 63 42 (.force 47 15 (.force 23 43 (.force 19 27 (.fork 18 17 33)))))))),
    (0x4000440000000400, .force 16 32 (.force 26 31 (.force 37 15 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 3 2 18)))))))),
    (0x900100018000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 18)))))))),
    (0x9000000000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 38 50 (.force 4 55 (.fork 12 8 13)))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000400,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_e0000000000400,
     True.intro⟩

public theorem win_200003_2000400000000010 : Winning 30 0x200003 0x2000400000000010 :=
  nodePacked 15 2 false
    [(0x59dc3bdefbde7bcc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x623002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840000000000, .force 5 10 (.force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 3 2 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000000020 : Winning 30 0x200003 0x2000400000000020 :=
  nodePacked 17 2 false
    [(0x223000b0005000c, .force 51 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xddd4bff0ffd8ffd0, .force 3 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8000000000000, .force 25 29 (.force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000000400 : Winning 30 0x200003 0x2000400000000400 :=
  nodePacked 37 2 false
    [(0x5bdebb9a7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x420004004000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x1000580018000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))))))),
    (0x8000040000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000004000 : Winning 30 0x200003 0x2000400000004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0x9fffbfffbfdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080000000800,
     True.intro⟩

public theorem win_200003_2000400000010000 : Winning 30 0x200003 0x2000400000010000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 6 9 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0xdfffbfffffde4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400000020000 : Winning 30 0x200003 0x2000400000020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffbfffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400010000000 : Winning 30 0x200003 0x2000400010000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfffbfffefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000400040000000 : Winning 30 0x200003 0x2000400040000000 :=
  nodePacked 12 2 false
    [(0x7f7bbbb9dddaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x9808044422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80080008000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080008000000,
     True.intro⟩

public theorem win_200003_2000400400000000 : Winning 30 0x200003 0x2000400400000000 :=
  nodePacked 38 2 false
    [(0x74000000d4004c, .force 4 55 (.force 12 8 (.force 63 42 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x80000000000010, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 35 44 (.force 51 19 (.force 6 54 (.fork 12 9 25))))))))),
    (0x5f0bb3bbff0be0a0, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x1f00, .force 55 4 (.force 3 2 (.force 63 42 (.force 23 43 (.force 7 39 (.force 22 20 (.force 52 37 (.fork 54 6 53)))))))),
    (0x80000c0000000000, .force 4 55 (.force 3 2 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000000010 : Winning 30 0x200003 0x2000800000000010 :=
  nodePacked 37 2 false
    [(0x5bde7bde7bde7f0c, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))),
    (0x84000400800100c0, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x1000104008000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000000020 : Winning 30 0x200003 0x2000800000000020 :=
  nodePacked 51 2 false
    [(0x3088b000d000c, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xdff47770ffd0ffd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000000400 : Winning 30 0x200003 0x2000800000000400 :=
  nodePacked 51 2 false
    [(0x57f71bbbddddcaec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800644022003110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000004000 : Winning 30 0x200003 0x2000800000004000 :=
  nodePacked 51 2 false
    [(0x57777b9addddaeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880046122001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000010000 : Winning 30 0x200003 0x2000800000010000 :=
  nodePacked 25 2 false
    [(0x7777bbb5ddc6eec, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0xc880044000009110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x1008000080000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800000020000 : Winning 30 0x200003 0x2000800000020000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))))),
    (0xdfff7fffffdd4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800010000000 : Winning 30 0x200003 0x2000800010000000 :=
  nodePacked 51 2 false
    [(0x57777b9acdddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880046122001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800040000000 : Winning 30 0x200003 0x2000800040000000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xddd07ff1bfd0fff0, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000800400000000 : Winning 30 0x200003 0x2000800400000000 :=
  nodePacked 12 2 false
    [(0x57773bbbddddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0x8888444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2001000000004000 : Winning 30 0x200003 0x2001000000004000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0xdffeffffffdf0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2001000010000000 : Winning 30 0x200003 0x2001000010000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 22 54 (.fork 23 20 43)))))))),
    (0xdffeffffefdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2001000040000000 : Winning 30 0x200003 0x2001000040000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 29 46 (.fork 25 17 51)))))))),
    (0xdffeffffbfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002000000004000 : Winning 30 0x200003 0x2002000000004000 :=
  nodePacked 17 2 false
    [(0x5555bbbbddddaeec, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8880444000001110, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0x22000000, .force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.force 31 27 (.fork 16 18 26))))))),
    (0x8000400000000, .force 25 29 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))))))]
    [53, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000000000700,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000000000e00,
     True.intro⟩

public theorem win_200003_2002000010000000 : Winning 30 0x200003 0x2002000010000000 :=
  nodePacked 53 2 false
    [(0x5bdcfbde6bde7fdc, .force 37 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x2000008020, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x8401040184010000, .force 5 37 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2002000040000000 : Winning 30 0x200003 0x2002000040000000 :=
  nodePacked 5 2 false
    [(0x59dc7bde3bde7bdc, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x400, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x8000, .force 9 13 (.force 63 42 (.force 3 2 (.force 12 6 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55)))))))),
    (0x8401842184010000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))),
    (0x200000000000000, .force 53 37 (.force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100000000000444,
     True.intro⟩

public theorem win_200003_2004000000004000 : Winning 30 0x200003 0x2004000000004000 :=
  nodePacked 26 2 false
    [(0x5bdafbde7bde0fdc, .force 16 31 (.force 48 32 (.force 63 42 (.force 37 15 (.fork 53 5 58))))),
    (0x842004200000b020, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x180010000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 30 (.force 48 33 (.force 53 58 (.fork 37 5 15)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 28 25 (.fork 30 18 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004000000008000 : Winning 30 0x200003 0x2004000000008000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdff0fff0ffd07ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x20000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 3 2 (.force 19 35 (.force 22 28 (.fork 23 20 43)))))))),
    (0x400000000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004000010000000 : Winning 30 0x200003 0x2004000010000000 :=
  nodePacked 15 2 false
    [(0x5fda7bde6ace7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8021842185110000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004000020000000 : Winning 30 0x200003 0x2004000020000000 :=
  nodePacked 5 2 false
    [(0x400045bdc, .force 37 53 (.force 15 10 (.force 63 42 (.force 26 48 (.fork 31 16 47))))),
    (0x400, .force 3 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 49 25 (.fork 33 17 18))))))))),
    (0x200000008000, .force 13 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0xdffbdffbdfdb0000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40000000000700,
     True.intro⟩

public theorem win_200003_2004000040000000 : Winning 30 0x200003 0x2004000040000000 :=
  nodePacked 15 2 false
    [(0x5fda7bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51))))))),
    (0x8021842184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004000080000000 : Winning 30 0x200003 0x2004000080000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff0fff07fd0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.fork 26 15 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004100000000000 : Winning 30 0x200003 0x2004100000000000 :=
  nodePacked 15 2 false
    [(0x400043bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdffbeffbffdb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004200000000000 : Winning 30 0x200003 0x2004200000000000 :=
  nodePacked 29 2 false
    [(0x5f700bbfddddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0xb000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004400000000000 : Winning 30 0x200003 0x2004400000000000 :=
  nodePacked 15 2 false
    [(0x400043bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 47 31 (.force 3 2 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdffbbffbffdb4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2004800000000000 : Winning 30 0x200003 0x2004800000000000 :=
  nodePacked 12 2 false
    [(0x57703bbfddddeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 3 2 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))),
    (0x888b444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008000010000000 : Winning 30 0x200003 0x2008000010000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0xdff7ffffefdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2008000040000000 : Winning 30 0x200003 0x2008000040000000 :=
  nodePacked 15 2 false
    [(0x5fd67bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47)))))))),
    (0x8021842184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010000010000000 : Winning 30 0x200003 0x2010000010000000 :=
  nodePacked 15 2 false
    [(0x200020007adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfefdfffcfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010000020000000 : Winning 30 0x200003 0x2010000020000000 :=
  nodePacked 5 2 false
    [(0x5bce5bde5bde5bdc, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x200000008400, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8421842184010000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40700,
     True.intro⟩

public theorem win_200003_2010000040000000 : Winning 30 0x200003 0x2010000040000000 :=
  nodePacked 15 2 false
    [(0x5fce7bde3bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8021842184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010000080000000 : Winning 30 0x200003 0x2010000080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0xdfe4fff07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010100000000000 : Winning 30 0x200003 0x2010100000000000 :=
  nodePacked 51 2 false
    [(0x5767ebabddcdeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880045022101110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010200000000000 : Winning 30 0x200003 0x2010200000000000 :=
  nodePacked 29 2 false
    [(0x5f670bbfddddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010400000000000 : Winning 30 0x200003 0x2010400000000000 :=
  nodePacked 15 2 false
    [(0x200020007adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xdfef9fffdfdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2010800000000000 : Winning 30 0x200003 0x2010800000000000 :=
  nodePacked 51 2 false
    [(0x3088b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdfe47770ffd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2020000040000000 : Winning 30 0x200003 0x2020000040000000 :=
  nodePacked 5 2 false
    [(0x44, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))),
    (0x200000000008, .force 42 63 (.force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 25 59 (.force 49 37 (.fork 17 29 33)))))))),
    (0x20003210, .force 63 42 (.force 3 2 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 11 7 56))))))))),
    (0x8880, .force 3 2 (.force 63 42 (.force 9 13 (.force 12 6 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0xdddddfff9fdf4100, .force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x400, .force 9 13 (.force 63 42 (.force 3 2 (.force 6 12 (.force 4 7 (.force 23 43 (.force 22 20 (.fork 38 54 55))))))))]
    [49, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100000000000444,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_100000000004404,
     True.intro⟩

public theorem win_200003_2040000040000000 : Winning 30 0x200003 0x2040000040000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xdfbfffffbfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040000080000000 : Winning 30 0x200003 0x2040000080000000 :=
  nodePacked 51 2 false
    [(0x5737fbbb5dddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.fork 17 29 34))))),
    (0x8880044022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040100000000000 : Winning 30 0x200003 0x2040100000000000 :=
  nodePacked 51 2 false
    [(0x5737ebbbddddeeec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040200000000000 : Winning 30 0x200003 0x2040200000000000 :=
  nodePacked 29 2 false
    [(0x4d370bbfddddeeec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x9080d44000001110, .force 17 25 (.force 33 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35)))))),
    (0x208000002020000, .force 3 2 (.force 63 42 (.force 12 46 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040400000000000 : Winning 30 0x200003 0x2040400000000000 :=
  nodePacked 37 2 false
    [(0x1b9abb9a7bde7fdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20004000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0xc405040584010000, .force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2040800000000000 : Winning 30 0x200003 0x2040800000000000 :=
  nodePacked 51 2 false
    [(0x57371bbbddddcfec, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880644022003010, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 27 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_3000000000000010 : Winning 30 0x200003 0x3000000000000010 :=
  nodePacked 17 2 false
    [(0x50000000d000c, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0xff0fff0ffd0ffe0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0xa000b00000000, .force 25 29 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))),
    (0x400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x4000000000000000, .force 63 42 (.force 29 25 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004100400,
     True.intro⟩

public theorem win_200003_3000000000000020 : Winning 30 0x200003 0x3000000000000020 :=
  nodePacked 17 2 false
    [(0x47779bbbddddcfcc, .force 63 42 (.force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x880644022003010, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x8000000000000, .force 25 29 (.force 49 33 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40004000410,
     True.intro⟩

public theorem win_200003_3000000000000400 : Winning 30 0x200003 0x3000000000000400 :=
  nodePacked 17 2 false
    [(0x4377bbbbd9ddeaec, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0xc80444026001110, .force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 63 42 (.force 53 58 (.force 26 31 (.fork 37 5 15)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_80040004000400,
     True.intro⟩

public theorem win_200003_3000000000004000 : Winning 30 0x200003 0x3000000000004000 :=
  nodePacked 17 2 false
    [(0x4777bbbbddddaeec, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880444022001110, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x400000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 18 48 (.force 16 19 (.fork 26 30 31))))))))),
    (0x8000000000000, .force 29 25 (.force 49 33 (.force 3 2 (.force 63 42 (.force 12 46 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40040004000400,
     True.intro⟩

public theorem win_200003_4000000000000014 : Winning 30 0x200003 0x4000000000000014 :=
  nodePacked 17 3 false
    [(0x9dddf9dddd9ddfc8, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x220000022402020, .force 42 63 (.force 34 51 (.force 33 49 (.force 32 35 (.force 37 47 (.fork 41 45 61)))))),
    (0x2002200000000, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x20000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040000010004,
     True.intro⟩

public theorem win_200003_4000000000000018 : Winning 30 0x200003 0x4000000000000018 :=
  nodePacked 5 2 false
    [(0x3bde7bdefbde7bc4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401840104018400, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20002000000000, .force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000000000000024 : Winning 30 0x200003 0x4000000000000024 :=
  nodePacked 17 3 false
    [(0x37f3bbbbdd99ee08, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x4040224411d0, .force 42 63 (.force 33 49 (.force 34 51 (.force 32 35 (.force 37 47 (.fork 41 45 61)))))),
    (0xc000400000000, .force 25 29 (.force 49 33 (.force 61 41 (.force 57 53 (.force 37 13 (.force 42 63 (.force 32 47 (.force 48 16 (.force 59 8 (.force 58 56 (.fork 26 10 15))))))))))),
    (0x800000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 63 (.force 32 47 (.fork 48 16 50))))))))),
    (0x8000000000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200023_4000040000020004,
     True.intro⟩

end TicTacToe.Qubic
