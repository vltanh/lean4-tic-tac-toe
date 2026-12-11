module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_88800000 : Winning 30 0x200003 0x88800000 :=
  nodePacked 19 2 false
    [(0xffff0ff7707fff0, .force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xf0000f0000500000, .force 3 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_80008000800004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200083_80008000800008,
     True.intro⟩

public theorem win_200003_a0000008 : Winning 30 0x200003 0xa0000008 :=
  nodePacked 37 2 false
    [(0x7bde7bde0bde7bd4, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_12001000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100012000000100,
     True.intro⟩

public theorem win_200003_a0100000 : Winning 30 0x200003 0xa0100000 :=
  nodePacked 25 2 false
    [(0xaa00400000445c, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0xdd55ddbf0dcf88a0, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x1100, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 51 34 (.force 22 60 (.fork 19 28 35))))))))),
    (0x2200220000002200, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400050004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000400010004,
     True.intro⟩

public theorem win_200003_a0400000 : Winning 30 0x200003 0xa0400000 :=
  nodePacked 25 2 false
    [(0xea00400000445c, .force 42 63 (.force 59 8 (.force 41 61 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x9d15d9bf0d9f88a0, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x40000000100, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 38 12 (.force 35 44 (.fork 3 2 19))))))))),
    (0x6200220000002200, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x1000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 55 4 (.fork 63 42 59)))))))))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_1000400040004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_5000400000004,
     True.intro⟩

public theorem win_200003_100000108 : Winning 30 0x200003 0x100000108 :=
  nodePacked 15 2 false
    [(0x7bde7bdc7bda70d4, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20002200000e20, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401840084050000, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000208 : Winning 30 0x200003 0x100000208 :=
  nodePacked 12 2 false
    [(0x7777bbb6ddd5e0e4, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x8880008000a0510, .force 63 42 (.force 29 46 (.force 61 41 (.force 45 13 (.force 60 62 (.force 30 15 (.fork 28 31 44))))))),
    (0x4000000800, .force 8 4 (.force 61 41 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))))),
    (0x400022000000, .force 41 61 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x8000000000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100000808 : Winning 30 0x200003 0x100000808 :=
  nodePacked 15 2 false
    [(0x7bde7bde7bde70d4, .force 5 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20002000000720, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8401840084010000, .force 5 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100001008 : Winning 30 0x200003 0x100001008 :=
  nodePacked 9 2 false
    [(0xddfd79dcddddcdd4, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x2202020222020000, .force 5 13 (.force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))),
    (0x840000000000, .force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100002008 : Winning 30 0x200003 0x100002008 :=
  nodePacked 25 2 false
    [(0x7f773b9addddcee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x88c06400021010, .force 42 63 (.force 41 61 (.force 43 40 (.force 59 8 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))),
    (0x100, .force 17 29 (.force 61 41 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 41 61 (.force 45 37 (.force 57 9 (.force 60 54 (.fork 40 20 43))))))))))),
    (0x40000000000, .force 17 29 (.force 61 41 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0x8000000000000000, .force 17 29 (.force 33 49 (.force 41 61 (.force 45 37 (.force 57 9 (.force 51 34 (.force 12 38 (.force 60 54 (.force 28 44 (.force 22 19 (.fork 20 23 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100008008 : Winning 30 0x200003 0x100008008 :=
  nodePacked 25 2 false
    [(0xddddfddcdddd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 59 8 (.force 56 58 (.force 11 26 (.fork 43 27 40)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7020000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e020000000,
     True.intro⟩

public theorem win_200003_100100100 : Winning 30 0x200003 0x100100100 :=
  nodePacked 25 2 false
    [(0xdfdddddeddcddcdc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 38 12 (.fork 35 19 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100100200 : Winning 30 0x200003 0x100100200 :=
  nodePacked 51 2 false
    [(0x3000a000d000c, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xfff4fff0ffc0fdf0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100100800 : Winning 30 0x200003 0x100100800 :=
  nodePacked 25 2 false
    [(0xddddfddcddcdd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100101000 : Winning 30 0x200003 0x100101000 :=
  nodePacked 37 2 false
    [(0xdfdddddcddcdcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100102000 : Winning 30 0x200003 0x100102000 :=
  nodePacked 51 2 false
    [(0x7f77bbbaddcdceec, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x8080444020001110, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x402020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100108000 : Winning 30 0x200003 0x100108000 :=
  nodePacked 25 2 false
    [(0xddddfddcddcd5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100400100 : Winning 30 0x200003 0x100400100 :=
  nodePacked 25 2 false
    [(0xddddfddcdd9ddcdc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022000002220, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x220020000, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100400200 : Winning 30 0x200003 0x100400200 :=
  nodePacked 25 2 false
    [(0x7777fbbadd9decec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044000001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x420020000, .force 41 61 (.force 42 63 (.force 8 59 (.force 12 4 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 38 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100400800 : Winning 30 0x200003 0x100400800 :=
  nodePacked 25 2 false
    [(0xddddfddcdd9dd5dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100401000 : Winning 30 0x200003 0x100401000 :=
  nodePacked 37 2 false
    [(0xdfdddddcdd9dcddc, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x2002220222022200, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100402000 : Winning 30 0x200003 0x100402000 :=
  nodePacked 25 2 false
    [(0x7737fbbadd9dceac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x888000000000110, .force 29 17 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.fork 63 42 46)))))),
    (0x8000000000001040, .force 17 29 (.force 61 41 (.force 33 49 (.force 3 2 (.force 51 34 (.force 19 35 (.fork 18 16 48))))))),
    (0x40004400020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57)))))),
    (0x20000000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61)))))),
    (0x40000000000, .force 17 29 (.force 61 41 (.force 33 49 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 3 2 (.force 62 60 (.force 19 35 (.fork 18 16 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_100408000 : Winning 30 0x200003 0x100408000 :=
  nodePacked 25 2 false
    [(0xddddfddcdd9d5ddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_101000008 : Winning 30 0x200003 0x101000008 :=
  nodePacked 25 2 false
    [(0xddddfddcdcddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_101100000 : Winning 30 0x200003 0x101100000 :=
  nodePacked 25 2 false
    [(0xdfdddddeccccdddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_200d0000,
     True.intro⟩

public theorem win_200003_101400000 : Winning 30 0x200003 0x101400000 :=
  nodePacked 25 2 false
    [(0x7777fbbadc9deeec, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102000008 : Winning 30 0x200003 0x102000008 :=
  nodePacked 15 2 false
    [(0x7bde7bdc79da7bd4, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421000204050420, .force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.force 29 13 (.fork 46 12 44))))))),
    (0x8000800080000000, .force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 48 26 (.force 60 30 (.force 20 40 (.force 52 56 (.fork 22 7 23))))))))),
    (0x2000000000, .force 5 10 (.force 61 41 (.force 63 42 (.force 47 31 (.force 60 62 (.force 45 30 (.fork 13 9 29))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 61 41 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102100000 : Winning 30 0x200003 0x102100000 :=
  nodePacked 15 2 false
    [(0x77de7bde79ce7adc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x520, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8821842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_102400000 : Winning 30 0x200003 0x102400000 :=
  nodePacked 37 2 false
    [(0x7bde7bde69967bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400800084008420, .force 41 61 (.force 33 45 (.force 17 49 (.force 3 2 (.force 51 34 (.force 18 48 (.fork 19 16 35))))))),
    (0x1040000010000, .force 61 41 (.force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 26 15 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000801000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001801000,
     True.intro⟩

public theorem win_200003_104000008 : Winning 30 0x200003 0x104000008 :=
  nodePacked 25 2 false
    [(0xddddfddcd9ddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104100000 : Winning 30 0x200003 0x104100000 :=
  nodePacked 25 2 false
    [(0xddddfddcd9cddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_104400000 : Winning 30 0x200003 0x104400000 :=
  nodePacked 25 2 false
    [(0xddddfddc9999dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b000020000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_d000020000000,
     True.intro⟩

public theorem win_200003_108000008 : Winning 30 0x200003 0x108000008 :=
  nodePacked 25 2 false
    [(0xddddfddcd5ddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108100000 : Winning 30 0x200003 0x108100000 :=
  nodePacked 25 2 false
    [(0xdfddddded5cddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_108400000 : Winning 30 0x200003 0x108400000 :=
  nodePacked 25 2 false
    [(0xddddfddcd59ddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 17 29 (.fork 49 33 37))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120000008 : Winning 30 0x200003 0x120000008 :=
  nodePacked 5 2 false
    [(0x7bde7bde5bde7bd4, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x8401840084018400, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x2000000000, .force 9 13 (.force 10 15 (.force 11 8 (.force 42 63 (.force 26 58 (.fork 41 56 61)))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 49 37 (.force 17 33 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120100000 : Winning 30 0x200003 0x120100000 :=
  nodePacked 5 2 false
    [(0xdfdddddcddcddddc, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2002220202022200, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20002000000000, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_120400000 : Winning 30 0x200003 0x120400000 :=
  nodePacked 37 2 false
    [(0x7bde7bde5b9e7bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000020, .force 41 61 (.force 45 33 (.force 3 2 (.force 42 63 (.force 40 43 (.force 60 20 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x8401840084018400, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180000008 : Winning 30 0x200003 0x180000008 :=
  nodePacked 25 2 false
    [(0xcfddddde5d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000402220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180100000 : Winning 30 0x200003 0x180100000 :=
  nodePacked 25 2 false
    [(0xdfddddde5dcddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_180400000 : Winning 30 0x200003 0x180400000 :=
  nodePacked 25 2 false
    [(0xcfddddde5d9dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200002008 : Winning 30 0x200003 0x200002008 :=
  nodePacked 48 2 false
    [(0x7fde73dcfb5e5bd4, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0x800100818020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x20000004000400, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 56 52 (.force 32 16 (.force 36 44 (.fork 24 8 12)))))))),
    (0x42000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 18 30 (.force 19 17 (.fork 28 24 25)))))))))),
    (0x80000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 58 63))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200102000 : Winning 30 0x200003 0x200102000 :=
  nodePacked 37 2 false
    [(0x7fde7bdcfbce5bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 42 63 (.fork 32 16 47))))),
    (0x20000000008420, .force 41 61 (.force 3 2 (.force 42 63 (.force 47 32 (.force 43 40 (.force 35 39 (.force 51 19 (.force 34 17 (.fork 38 44 46))))))))),
    (0x8001840104010000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200402000 : Winning 30 0x200003 0x200402000 :=
  nodePacked 37 2 false
    [(0x7fde7bdc7b9e5bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 26 11 15)))))))),
    (0x4008000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 60 62 (.force 2 3 (.force 51 54 (.force 59 55 (.fork 58 48 56))))))))),
    (0x8000800180010000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.fork 26 48 56)))))),
    (0x40000000000, .force 5 53 (.force 41 61 (.force 15 10 (.force 26 48 (.force 16 31 (.force 11 56 (.fork 3 2 7))))))),
    (0x1000000000000, .force 5 53 (.force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_202000008 : Winning 30 0x200003 0x202000008 :=
  nodePacked 48 2 false
    [(0x7fde73dc795e7bd4, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x800180818020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 54 55 (.fork 57 49 51))))))),
    (0x20002000000400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 42 63 (.fork 40 20 43))))))),
    (0x4000000, .force 61 41 (.force 63 42 (.force 60 62 (.force 40 20 (.force 32 16 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000080000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_202100000 : Winning 30 0x200003 0x202100000 :=
  nodePacked 15 2 false
    [(0x7bdefbdc79ce7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_202400000 : Winning 30 0x200003 0x202400000 :=
  nodePacked 37 2 false
    [(0x7fde7bdc69967bdc, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26))))),
    (0x20000000000420, .force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.force 40 43 (.force 60 20 (.force 56 52 (.fork 26 11 15)))))))),
    (0x8000, .force 53 5 (.force 61 41 (.force 57 49 (.force 63 42 (.force 48 58 (.force 60 62 (.force 2 3 (.force 52 56 (.fork 54 51 55))))))))),
    (0x8001800184010000, .force 61 41 (.force 3 2 (.force 5 53 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))))),
    (0x40000000000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000001080,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000001001080,
     True.intro⟩

public theorem win_200003_208000004 : Winning 30 0x200003 0x208000004 :=
  nodePacked 25 3 false
    [(0xdfddddddd5ddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208000008 : Winning 30 0x200003 0x208000008 :=
  nodePacked 48 2 false
    [(0x7bdefbd073de7bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xd80018020, .force 61 41 (.force 63 42 (.force 60 62 (.force 52 56 (.force 53 58 (.force 57 49 (.fork 54 51 55))))))),
    (0x420000004000400, .force 61 41 (.force 63 42 (.force 32 16 (.force 60 62 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x42000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 28 24 (.force 22 23 (.force 19 25 (.fork 18 17 30)))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208100000 : Winning 30 0x200003 0x208100000 :=
  nodePacked 25 2 false
    [(0xdfddddddd5cddddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_208400000 : Winning 30 0x200003 0x208400000 :=
  nodePacked 25 2 false
    [(0xcfddddddd59dddd4, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3022222000002228, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220000008 : Winning 30 0x200003 0x220000008 :=
  nodePacked 48 2 false
    [(0x7bdefbdc5bde7354, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0x1800188a0, .force 63 42 (.force 53 58 (.force 61 41 (.force 57 49 (.force 60 62 (.force 54 51 (.fork 52 55 56))))))),
    (0x420002000000400, .force 41 61 (.force 16 32 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x4000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.fork 15 10 14))))))))),
    (0x40000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 22 23 (.force 30 18 (.fork 15 37 45))))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220100000 : Winning 30 0x200003 0x220100000 :=
  nodePacked 15 2 false
    [(0x7bde7bdd5bce7bdc, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842084010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_220400000 : Winning 30 0x200003 0x220400000 :=
  nodePacked 15 2 false
    [(0x7bde7bdc9b9a7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x8421802144050000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000004 : Winning 30 0x200003 0x280000004 :=
  nodePacked 25 3 false
    [(0xdfdddddd5dddddd8, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2022222000002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280000008 : Winning 30 0x200003 0x280000008 :=
  nodePacked 25 2 false
    [(0x7f76bbb95dd9eee4, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8088444400001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2002400002000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_2402002000,
     True.intro⟩

public theorem win_200003_280100000 : Winning 30 0x200003 0x280100000 :=
  nodePacked 12 2 false
    [(0x7f77bbbd5dcdeeec, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8088444022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_280400000 : Winning 30 0x200003 0x280400000 :=
  nodePacked 25 2 false
    [(0xc088444000001114, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3f77bbbd5d9deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.force 3 2 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800002008 : Winning 30 0x200003 0x800002008 :=
  nodePacked 51 2 false
    [(0x7f77b3b3dd5dcee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x400422821110, .force 61 41 (.force 63 42 (.force 60 62 (.force 57 54 (.force 59 55 (.force 58 56 (.fork 53 48 49))))))),
    (0x80004000000000, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 40 20 (.fork 42 43 63))))))))),
    (0x40000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.force 63 59 (.force 60 62 (.force 57 54 (.fork 49 33 53))))))))),
    (0x80000000000, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.force 61 41 (.fork 63 42 59)))))),
    (0x8000000000000000, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 60 54 (.force 40 20 (.fork 42 43 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800102000 : Winning 30 0x200003 0x800102000 :=
  nodePacked 12 2 false
    [(0x7777bbb3fdcdceec, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x888004400000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46)))))),
    (0x8000440002020000, .force 4 8 (.force 38 55 (.force 3 2 (.force 6 9 (.force 5 7 (.force 22 54 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_800402000 : Winning 30 0x200003 0x800402000 :=
  nodePacked 48 2 false
    [(0x7fde73567b9e5bdc, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0x80a180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x20000004000400, .force 32 16 (.force 3 2 (.force 41 61 (.force 42 63 (.force 37 47 (.fork 33 18 45)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))))),
    (0x8000080000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 3 2 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_802100000 : Winning 30 0x200003 0x802100000 :=
  nodePacked 15 2 false
    [(0x7bdefbd679ce7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_808000004 : Winning 30 0x200003 0x808000004 :=
  nodePacked 25 3 false
    [(0xddddfdd5d5ddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 43 40 (.force 9 57 (.force 10 11 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_808000008 : Winning 30 0x200003 0x808000008 :=
  nodePacked 51 2 false
    [(0x7f77b3b3d55deee4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0x80804c4000801110, .force 17 34 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_808100000 : Winning 30 0x200003 0x808100000 :=
  nodePacked 25 2 false
    [(0xddddfdd5d5cddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
