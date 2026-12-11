module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_1000100000002000 : Winning 30 0x200003 0x1000100000002000 :=
  nodePacked 12 2 false
    [(0x6775ab9bfdddceec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x88a002000000110, .force 3 2 (.force 9 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))),
    (0x404400020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 42 63 (.force 25 59 (.fork 41 57 61)))))),
    (0x8000040002000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100002000000 : Winning 30 0x200003 0x1000100002000000 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 63 42 (.force 17 34 (.force 33 49 (.force 41 61 (.force 37 45 (.force 53 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))),
    (0xeee4efd1edd0cff0, .force 17 34 (.force 33 49 (.force 3 2 (.force 18 48 (.fork 19 16 35))))),
    (0x113002600072000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [12, 28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1101002000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_1110002000000000,
     True.intro⟩

public theorem win_200003_1000100008000000 : Winning 30 0x200003 0x1000100008000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffeffff7df0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100020000000 : Winning 30 0x200003 0x1000100020000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xefffefffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100080000000 : Winning 30 0x200003 0x1000100080000000 :=
  nodePacked 12 2 false
    [(0x6777abbb7dddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000100100000000 : Winning 30 0x200003 0x1000100100000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffeeeeffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [36, 40] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000b00000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000d00000000,
     True.intro⟩

public theorem win_200003_1000108000000000 : Winning 30 0x200003 0x1000108000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefffef7fffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200000000100 : Winning 30 0x200003 0x1000200000000100 :=
  nodePacked 15 2 false
    [(0x2000000020007adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xcfffdfffdfdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200000002000 : Winning 30 0x200003 0x1000200000002000 :=
  nodePacked 15 2 false
    [(0x4bde5bdedbde5bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840020000000, .force 61 41 (.force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_3000200000002000,
     True.intro⟩

public theorem win_200003_1000200000800000 : Winning 30 0x200003 0x1000200000800000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffdfffff5f4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200002000000 : Winning 30 0x200003 0x1000200002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffdffffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200080000000 : Winning 30 0x200003 0x1000200080000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 63 42 (.force 41 61 (.force 3 2 (.force 23 43 (.force 22 20 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37))))))))),
    (0xefffdfff7fdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000200100000000 : Winning 30 0x200003 0x1000200100000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffdffeffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000208000000000 : Winning 30 0x200003 0x1000208000000000 :=
  nodePacked 15 2 false
    [(0x6bde5b5efbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000000100 : Winning 30 0x200003 0x1000400000000100 :=
  nodePacked 15 2 false
    [(0x7adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefffbfffffdf0000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000002000 : Winning 30 0x200003 0x1000400000002000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xeff4bff0ffd0dff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400000008000 : Winning 30 0x200003 0x1000400000008000 :=
  nodePacked 45 2 false
    [(0x40008000d000c, .force 41 61 (.force 33 37 (.force 17 49 (.force 25 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59)))))))),
    (0xff09dd0ffd07ff0, .force 41 61 (.force 3 2 (.force 33 37 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))),
    (0x1000500020000, .force 41 61 (.force 37 33 (.force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57))))))))),
    (0x200000000, .force 61 41 (.force 29 13 (.force 17 25 (.force 34 51 (.force 42 63 (.force 2 3 (.force 22 62 (.force 23 20 (.force 18 50 (.force 19 16 (.force 30 26 (.fork 31 27 28)))))))))))),
    (0x2000000000, .force 61 41 (.force 13 29 (.force 9 5 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))))))))),
    (0x2000000000000, .force 41 61 (.force 37 33 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.fork 38 4 44))))))))))),
    (0x8000000000000, .force 61 41 (.force 13 29 (.force 5 9 (.force 53 37 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.fork 49 17 57))))))))),
    (0xc000000000000000, .force 3 2 (.force 61 41 (.force 29 13 (.force 17 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [41, 61] (by decide +kernel)
    ⟨moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_104440008_1142040000000),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004008024_5040000400400),
     True.intro⟩

public theorem win_200003_1000400008000000 : Winning 30 0x200003 0x1000400008000000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26))))),
    (0xeff4bff0f7d0fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 3 2 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400020000000 : Winning 30 0x200003 0x1000400020000000 :=
  nodePacked 12 2 false
    [(0xc, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xaee0, .force 42 63 (.force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))),
    (0xefffbfffdfdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000400100000000 : Winning 30 0x200003 0x1000400100000000 :=
  nodePacked 25 2 false
    [(0x67772b90cdddefec, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x8888044e10001010, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x902020020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000402000000000 : Winning 30 0x200003 0x1000402000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 17 29 (.fork 51 34 38)))))),
    (0xefffbfdfffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000408000000000 : Winning 30 0x200003 0x1000408000000000 :=
  nodePacked 37 2 false
    [(0x6bde3b5efbde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000000100 : Winning 30 0x200003 0x1000800000000100 :=
  nodePacked 51 2 false
    [(0x67773b9addddeeec, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x8880446122001010, .force 3 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800000002000 : Winning 30 0x200003 0x1000800000002000 :=
  nodePacked 51 2 false
    [(0x3088a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xeff47770ffd0dff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x500020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800002000000 : Winning 30 0x200003 0x1000800002000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefff7ffffddf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800008000000 : Winning 30 0x200003 0x1000800008000000 :=
  nodePacked 51 2 false
    [(0x67f73bbbd5ddeeec, .force 17 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800444022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800020000000 : Winning 30 0x200003 0x1000800020000000 :=
  nodePacked 15 2 false
    [(0x2bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xefff7fffdfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800080000000 : Winning 30 0x200003 0x1000800080000000 :=
  nodePacked 15 2 false
    [(0x58dc, .force 41 61 (.force 5 10 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2620, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))))),
    (0xefff7fff7fdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000800100000000 : Winning 30 0x200003 0x1000800100000000 :=
  nodePacked 37 2 false
    [(0xcddd5ddedddddddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20000000002220, .force 41 61 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 48 26 (.fork 33 18 45))))))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 15 10 (.force 3 2 (.force 7 11 (.fork 6 4 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1000808000000000 : Winning 30 0x200003 0x1000808000000000 :=
  nodePacked 35 2 false
    [(0x40004000c000c, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))),
    (0x8880544010001010, .force 3 2 (.force 51 19 (.force 17 34 (.force 49 33 (.force 25 29 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))))),
    (0x67732b33cdd1efe0, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x8000022020000, .force 2 3 (.force 41 61 (.force 38 44 (.force 42 63 (.force 62 22 (.force 46 34 (.force 14 30 (.force 10 6 (.fork 26 50 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1001000000002000 : Winning 30 0x200003 0x1001000000002000 :=
  nodePacked 25 2 false
    [(0x6e66bbbbddddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x80000000001110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.fork 22 20 28))))))),
    (0x8000420020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 31 27 (.force 15 47 (.force 5 10 (.force 37 53 (.fork 7 11 52)))))))))),
    (0x8000444000000000, .force 17 29 (.force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000040,
     True.intro⟩

public theorem win_200003_1001000020000000 : Winning 30 0x200003 0x1001000020000000 :=
  nodePacked 12 2 false
    [(0x6666bbbbddddeeec, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 3 2 (.force 9 6 (.force 25 57 (.force 51 38 (.force 17 34 (.force 49 33 (.fork 13 5 37)))))))),
    (0x8888444402020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b000000800000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d000000800000,
     True.intro⟩

public theorem win_200003_1001000080000000 : Winning 30 0x200003 0x1001000080000000 :=
  nodePacked 12 2 false
    [(0x6e66bbbb5dddeeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_b000080000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_d000080000000,
     True.intro⟩

public theorem win_200003_1002000000002000 : Winning 30 0x200003 0x1002000000002000 :=
  nodePacked 25 2 false
    [(0x6f75bbbbddddceec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080040000000110, .force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))),
    (0x8000000001000, .force 41 61 (.force 2 3 (.force 42 63 (.force 62 22 (.force 59 8 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))))),
    (0x404420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000000008000 : Winning 30 0x200003 0x1002000000008000 :=
  nodePacked 25 2 false
    [(0x67f59bbb9ddd6eec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x808000000000110, .force 29 17 (.force 41 61 (.force 3 2 (.force 63 42 (.force 12 46 (.fork 9 6 57)))))),
    (0x420021000, .force 41 61 (.force 2 3 (.force 42 63 (.force 62 22 (.force 59 8 (.force 43 40 (.force 11 27 (.force 56 26 (.fork 57 9 58))))))))),
    (0x8000444000000000, .force 17 29 (.force 51 34 (.force 3 2 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004000200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004200,
     True.intro⟩

public theorem win_200003_1002000020000000 : Winning 30 0x200003 0x1002000020000000 :=
  nodePacked 15 2 false
    [(0x6fdc7bde5bde7bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0x8021842184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002000080000000 : Winning 30 0x200003 0x1002000080000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffdffff7fdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002100000000000 : Winning 30 0x200003 0x1002100000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xeffdefffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002200000000000 : Winning 30 0x200003 0x1002200000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xeffddfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002400000000000 : Winning 30 0x200003 0x1002400000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xeffdbfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1002800000000000 : Winning 30 0x200003 0x1002800000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xeffd7fffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1008000020000000 : Winning 30 0x200003 0x1008000020000000 :=
  nodePacked 37 2 false
    [(0x69967bdedbde7bdc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 41 45 61)))))),
    (0x8401840104018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_4004004000100,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_4004004100,
     True.intro⟩

public theorem win_200003_1008200000000000 : Winning 30 0x200003 0x1008200000000000 :=
  nodePacked 15 2 false
    [(0x69965bdefbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1048200000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_1208200000000000,
     True.intro⟩

public theorem win_200003_1008800000000000 : Winning 30 0x200003 0x1008800000000000 :=
  nodePacked 37 2 false
    [(0x69967bde7bde7bdc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401040184018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_4084004000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_84004004000,
     True.intro⟩

public theorem win_200003_1020000020000000 : Winning 30 0x200003 0x1020000020000000 :=
  nodePacked 15 2 false
    [(0x2bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xefdfffffdfdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020000080000000 : Winning 30 0x200003 0x1020000080000000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xefd4fff07fd0fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 55 59 (.force 38 4 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020100000000000 : Winning 30 0x200003 0x1020100000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefdfefffffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020200000000000 : Winning 30 0x200003 0x1020200000000000 :=
  nodePacked 15 2 false
    [(0x3bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 63 42 (.force 3 2 (.force 11 7 (.force 31 47 (.force 26 16 (.fork 41 56 61)))))),
    (0xefdfdfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020400000000000 : Winning 30 0x200003 0x1020400000000000 :=
  nodePacked 15 2 false
    [(0x2bdc, .force 42 63 (.force 10 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0xefdfbfffffdf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1020800000000000 : Winning 30 0x200003 0x1020800000000000 :=
  nodePacked 12 2 false
    [(0xee6c, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xefdf7fffffdf0080, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080000080000000 : Winning 30 0x200003 0x1080000080000000 :=
  nodePacked 25 2 false
    [(0x6777bbbb0dddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444410001110, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x60020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 8 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080100000000000 : Winning 30 0x200003 0x1080100000000000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 3 2 (.fork 9 6 57)))))),
    (0xef7fefffffdf4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080400000000000 : Winning 30 0x200003 0x1080400000000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xef7fbfffffdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_1080800000000000 : Winning 30 0x200003 0x1080800000000000 :=
  nodePacked 15 2 false
    [(0x7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0xef7f7fffffdf0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000108 : Winning 30 0x200003 0x2000000000000108 :=
  nodePacked 51 2 false
    [(0x57779bbbddddcee4, .force 17 34 (.force 25 29 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880000000000010, .force 17 34 (.force 49 33 (.force 25 29 (.force 12 38 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))),
    (0x604022003000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x40000000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 37 5 13)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2000000100000028,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_2000000100000408,
     True.intro⟩

public theorem win_200003_2000000000000140 : Winning 30 0x200003 0x2000000000000140 :=
  nodePacked 51 2 false
    [(0x3000b000d440c, .force 63 42 (.force 17 34 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0xdff4fff0ffd0bab0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 59 55 (.force 3 2 (.force 43 23 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000180 : Winning 30 0x200003 0x2000000000000180 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ffd0fe70, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 39 47 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000000300 : Winning 30 0x200003 0x2000000000000300 :=
  nodePacked 15 2 false
    [(0xbfefbde7bde78dc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1401002104010020, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4000040080000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))),
    (0x8000000000000000, .force 3 2 (.force 5 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000000000700,
     True.intro⟩

public theorem win_200003_2000000000000900 : Winning 30 0x200003 0x2000000000000900 :=
  nodePacked 9 2 false
    [(0x59dc5bdf5bde50dc, .force 5 13 (.force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x423a0208401a020, .force 3 2 (.force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 23 43 (.force 22 20 (.fork 41 57 60)))))))),
    (0x8200040000000400, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x20000000, .force 3 2 (.force 12 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000002008 : Winning 30 0x200003 0x2000000000002008 :=
  nodePacked 12 2 false
    [(0x57779bbfddddcee4, .force 4 8 (.force 63 42 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0x8000400000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))),
    (0x800000000000000, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))]
    [4, 8, 17, 25, 29, 38, 42, 45, 51, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000001082,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_100400700d200_c023008002440))))),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_100400700d200_c023008002440))))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000401080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80000000801080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80020000001080,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_100400700d200_c023008002440))))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_80008000001080,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_100400700d200_c023008002440))))),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 46 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 38 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym145 (by decide +kernel) (by decide +kernel) win_100400700d200_c023008002440))))),
     True.intro⟩

public theorem win_200003_2000000000002040 : Winning 30 0x200003 0x2000000000002040 :=
  nodePacked 17 2 false
    [(0x57779bbbddddce0c, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x88804440020011b0, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 3 2 (.force 63 42 (.force 33 49 (.force 48 18 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10000000000444,
     True.intro⟩

public theorem win_200003_2000000000002080 : Winning 30 0x200003 0x2000000000002080 :=
  nodePacked 29 2 false
    [(0x5f77bbbfddddce6c, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000002100 : Winning 30 0x200003 0x2000000000002100 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xdff4dff0dfd0def0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 33 18 45))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000100000000,
     True.intro⟩

public theorem win_200003_2000000000002200 : Winning 30 0x200003 0x2000000000002200 :=
  nodePacked 17 2 false
    [(0x57779bbbddddccec, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8880444002001110, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 60 41 (.fork 20 23 40)))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 33 49 (.force 63 42 (.force 3 2 (.force 48 18 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_4c4,
     True.intro⟩

end TicTacToe.Qubic
