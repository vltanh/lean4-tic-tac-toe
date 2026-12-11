module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_2000000000002800 : Winning 30 0x200003 0x2000000000002800 :=
  nodePacked 29 2 false
    [(0x5f77bbbfddddc6ec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000003000 : Winning 30 0x200003 0x2000000000003000 :=
  nodePacked 15 2 false
    [(0x5fde5bde5bde4bdc, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002104010420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x8000840080000000, .force 3 2 (.force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000000020003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_2000200000003000,
     True.intro⟩

public theorem win_200003_2000000000008004 : Winning 30 0x200003 0x2000000000008004 :=
  nodePacked 17 3 false
    [(0x1773bbbbdd996ee8, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880404022001110, .force 33 49 (.force 63 42 (.force 34 51 (.force 32 35 (.force 48 16 (.force 53 58 (.force 37 5 (.force 3 18 (.force 23 43 (.force 22 20 (.fork 41 45 60))))))))))),
    (0xc000400040000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 12 6 (.fork 8 4 59))))))))))),
    (0x8000000000400000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 51 34 (.force 12 38 (.force 8 4 (.force 11 10 (.force 26 56 (.force 24 27 (.fork 48 36 50)))))))))))),
    (0x4000040000000000, .force 49 33 (.force 51 34 (.force 50 48 (.force 25 29 (.force 38 12 (.force 26 14 (.force 13 37 (.force 16 31 (.force 24 27 (.force 28 20 (.fork 19 18 22)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000008008 : Winning 30 0x200003 0x2000000000008008 :=
  nodePacked 25 2 false
    [(0x77773bb5d5d6664, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x1880880080801110, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 63 42 (.force 53 58 (.fork 37 5 13))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x400000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 49 33 (.force 48 50 (.force 32 16 (.fork 37 13 47))))))))),
    (0x4000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.fork 37 13 47))))))),
    (0x40000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.fork 37 5 13))))))))),
    (0xc000000000000000, .force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))]
    [7, 11, 17, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e000000400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_6000000402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_26000000400,
     True.intro⟩

public theorem win_200003_2000000000008040 : Winning 30 0x200003 0x2000000000008040 :=
  nodePacked 51 2 false
    [(0x5777fbbbdddd6e0c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x88800440220011b0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000008080 : Winning 30 0x200003 0x2000000000008080 :=
  nodePacked 25 2 false
    [(0x5f77bbbbdddd6664, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8080444000001910, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x420020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8000000000000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 28 19 (.force 29 17 (.force 12 46 (.fork 9 6 57)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_7000000400,
     True.intro⟩

public theorem win_200003_2000000000008100 : Winning 30 0x200003 0x2000000000008100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0ffd07ef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000008200 : Winning 30 0x200003 0x2000000000008200 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0ffd07df0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_200000000000a000 : Winning 30 0x200003 0x200000000000a000 :=
  nodePacked 29 2 false
    [(0x5f77bb3fd5dd0eec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x808044c008000110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [12, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_4000400440,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200025_40004000000440,
     True.intro⟩

public theorem win_200003_2000000000040100 : Winning 30 0x200003 0x2000000000040100 :=
  nodePacked 15 2 false
    [(0xbfefbde7bda7adc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd401042184010000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000042000 : Winning 30 0x200003 0x2000000000042000 :=
  nodePacked 48 2 false
    [(0x5bde5bde5bda5fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x20002000000020, .force 2 3 (.force 16 32 (.force 26 31 (.force 42 63 (.force 62 22 (.force 10 58 (.force 14 6 (.force 38 50 (.fork 46 30 34))))))))),
    (0x800180018000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))),
    (0x4000000, .force 32 16 (.force 3 2 (.force 42 63 (.force 37 47 (.force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))))),
    (0x40000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 58 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))))),
    (0x400000000000000, .force 16 32 (.force 3 2 (.force 26 31 (.force 37 15 (.force 53 5 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56)))))))))),
    (0x8000000000000000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 42 58 (.force 14 6 (.force 38 50 (.force 4 55 (.force 46 34 (.fork 62 22 30)))))))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_b0000000000200,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_d0000000000200,
     True.intro⟩

public theorem win_200003_2000000000048000 : Winning 30 0x200003 0x2000000000048000 :=
  nodePacked 25 2 false
    [(0x5f77bb3fd5d06eec, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8004000001010, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 63 42 (.force 3 2 (.force 23 43 (.fork 22 20 60))))))))),
    (0x8080448008090100, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.fork 51 34 38))))))),
    (0x20020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000082000 : Winning 30 0x200003 0x2000000000082000 :=
  nodePacked 17 2 false
    [(0x57779bbbddd5ceec, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8880444000001110, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x2000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.fork 15 10 26)))))))),
    (0x400000000, .force 29 25 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 49 (.force 37 45 (.force 53 5 (.fork 48 18 58)))))))))),
    (0x8200000000000, .force 29 25 (.force 3 2 (.force 63 42 (.force 12 46 (.force 23 43 (.force 22 20 (.force 6 9 (.force 38 54 (.fork 4 8 55)))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_200000444,
     True.intro⟩

public theorem win_200003_2000000000088000 : Winning 30 0x200003 0x2000000000088000 :=
  nodePacked 25 2 false
    [(0x57779bbbddd54fec, .force 17 29 (.force 51 34 (.force 63 42 (.force 55 59 (.fork 38 4 12))))),
    (0x8880444000001010, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x200420022000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100004 : Winning 30 0x200003 0x2000000000100004 :=
  nodePacked 25 3 false
    [(0x1f77bbbfdd8deee8, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0xc080040000400010, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38))))))),
    (0x400000000100, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x1000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.force 27 39 (.force 63 42 (.force 55 59 (.force 26 24 (.fork 31 16 47))))))))))),
    (0x20000000, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))),
    (0x4000000000, .force 42 63 (.force 8 59 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 4 14))))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20000000010402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_20020000010400,
     True.intro⟩

public theorem win_200003_2000000000100008 : Winning 30 0x200003 0x2000000000100008 :=
  nodePacked 5 2 false
    [(0x59dc7bdf7bce7bd4, .force 37 53 (.force 15 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x223002004000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100040 : Winning 30 0x200003 0x2000000000100040 :=
  nodePacked 51 2 false
    [(0xf77bbbbfdcdeeac, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0xd080444002001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100080 : Winning 30 0x200003 0x2000000000100080 :=
  nodePacked 48 2 false
    [(0x5bde7bde7bce7f5c, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100100 : Winning 30 0x200003 0x2000000000100100 :=
  nodePacked 37 2 false
    [(0x53defbde79ce7edc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 53 5 (.force 3 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))))),
    (0x8c01040186010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100200 : Winning 30 0x200003 0x2000000000100200 :=
  nodePacked 51 2 false
    [(0x3000b110d000c, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xdff4fff0eec0fdf0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000100800 : Winning 30 0x200003 0x2000000000100800 :=
  nodePacked 48 2 false
    [(0x5bfe7bde7bce73dc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400842084008420, .force 3 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000101000 : Winning 30 0x200003 0x2000000000101000 :=
  nodePacked 48 2 false
    [(0x5bde7bde7bce6fdc, .force 63 42 (.force 16 32 (.force 53 58 (.force 26 31 (.fork 37 5 15))))),
    (0x8420842084008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.force 60 41 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000102000 : Winning 30 0x200003 0x2000000000102000 :=
  nodePacked 17 2 false
    [(0x57679babddcdceec, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8890445002001110, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 19 16 (.force 51 35 (.force 55 59 (.force 38 4 (.fork 25 12 29))))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 33 49 (.force 63 42 (.force 3 2 (.force 48 18 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_10444,
     True.intro⟩

public theorem win_200003_2000000000108000 : Winning 30 0x200003 0x2000000000108000 :=
  nodePacked 51 2 false
    [(0x227000a000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xddd0fff1ffc07ff0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 3 2 (.force 35 19 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000400100 : Winning 30 0x200003 0x2000000000400100 :=
  nodePacked 17 2 false
    [(0x57779bbbdd9dceec, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880644022003010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000000, .force 3 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000402000 : Winning 30 0x200003 0x2000000000402000 :=
  nodePacked 37 2 false
    [(0x59dc5bdf5b9e5bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420000000000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x80010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63)))))))))),
    (0x202800000000000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [15, 26, 29, 42, 45, 48, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1020000000600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1001000000000600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8001000000000600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000e00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000400600,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1040000000600,
     True.intro⟩

public theorem win_200003_2000000000408000 : Winning 30 0x200003 0x2000000000408000 :=
  nodePacked 25 2 false
    [(0x57779bbbdd9d0fec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000005010, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x200020022000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))))),
    (0x8000400000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 3 2 (.force 12 6 (.force 42 63 (.fork 8 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000500000 : Winning 30 0x200003 0x2000000000500000 :=
  nodePacked 25 2 false
    [(0x727fbabdd8deeac, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x98d0005000001150, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x4000040000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800004 : Winning 30 0x200003 0x2000000000800004 :=
  nodePacked 5 3 false
    [(0x59dc7bdefb5e3b98, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x223002104000040, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))),
    (0x4400, .force 13 9 (.force 42 63 (.force 37 53 (.force 49 25 (.force 17 33 (.force 32 47 (.force 48 16 (.fork 51 34 50)))))))),
    (0x8400840000010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_20020100000400,
     True.intro⟩

public theorem win_200003_2000000000800040 : Winning 30 0x200003 0x2000000000800040 :=
  nodePacked 48 2 false
    [(0x5bdefbde73567f9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x842004208c008020, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100090000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800080 : Winning 30 0x200003 0x2000000000800080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdf74ff70ff50ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80000070000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_800000b0000000,
     True.intro⟩

public theorem win_200003_2000000000800100 : Winning 30 0x200003 0x2000000000800100 :=
  nodePacked 15 2 false
    [(0x200020003adc, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x420, .force 3 2 (.force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))))),
    (0xdfffdfffdf5f4000, .force 5 10 (.force 9 13 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800200 : Winning 30 0x200003 0x2000000000800200 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xdff4fff0ff50fdf0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 42 63 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000800800 : Winning 30 0x200003 0x2000000000800800 :=
  nodePacked 48 2 false
    [(0x5bdefbde7b5e73dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 42 63 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000801000 : Winning 30 0x200003 0x2000000000801000 :=
  nodePacked 48 2 false
    [(0x5bdefbde7b5e6bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.force 60 41 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000802000 : Winning 30 0x200003 0x2000000000802000 :=
  nodePacked 17 2 false
    [(0x57779bbbdd5dceec, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x8880444002001110, .force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x400000000, .force 33 49 (.force 3 2 (.force 63 42 (.force 18 48 (.force 19 16 (.force 51 35 (.force 55 59 (.force 38 4 (.fork 25 12 29))))))))),
    (0x200000000000, .force 29 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000000000000, .force 33 49 (.force 63 42 (.force 3 2 (.force 48 18 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_100000444,
     True.intro⟩

public theorem win_200003_2000000000808000 : Winning 30 0x200003 0x2000000000808000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0xdff4fff0ff507ff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.force 60 41 (.fork 54 6 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000900000 : Winning 30 0x200003 0x2000000000900000 :=
  nodePacked 12 2 false
    [(0x5f77bbbbdd4deeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8088444422020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000000c00000 : Winning 30 0x200003 0x2000000000c00000 :=
  nodePacked 25 2 false
    [(0x737f3bbdd1deea4, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x4000040000000008, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.fork 51 34 38))))))),
    (0x98c0084000001150, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001000100 : Winning 30 0x200003 0x2000000001000100 :=
  nodePacked 37 2 false
    [(0x52defade78de7edc, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8c01040186010000, .force 5 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12))))))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b0000400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_70000400,
     True.intro⟩

public theorem win_200003_2000000001002000 : Winning 30 0x200003 0x2000000001002000 :=
  nodePacked 29 2 false
    [(0x5f77bbbfdcddceec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8080444000001110, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001008000 : Winning 30 0x200003 0x2000000001008000 :=
  nodePacked 51 2 false
    [(0x5777fbbbdcdd6eec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044022001110, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 55 59 (.force 38 4 (.fork 41 44 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001100000 : Winning 30 0x200003 0x2000000001100000 :=
  nodePacked 16 2 false
    [(0x5bdefbde7ace7fdc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x21002100000020, .force 2 3 (.force 26 31 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))),
    (0x84008000, .force 48 32 (.force 3 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))))),
    (0x400040000000000, .force 48 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 26 31 (.force 37 15 (.force 5 53 (.fork 13 9 25)))))))),
    (0x8000000000000000, .force 48 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 50 38 (.force 34 18 (.fork 51 17 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000001800000 : Winning 30 0x200003 0x2000000001800000 :=
  nodePacked 12 2 false
    [(0xaeec, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.fork 4 8 55))))),
    (0x110, .force 3 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xdffffffffe5f4000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002000040 : Winning 30 0x200003 0x2000000002000040 :=
  nodePacked 48 2 false
    [(0x53defbde79de7e9c, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x8c20042084008120, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002000080 : Winning 30 0x200003 0x2000000002000080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37))))),
    (0xdff4fff0fdd0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002002000 : Winning 30 0x200003 0x2000000002002000 :=
  nodePacked 37 2 false
    [(0x53dedbde59de5adc, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000520, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0x8000, .force 5 53 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))),
    (0x8c01040184010000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1700,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1e00,
     True.intro⟩

public theorem win_200003_2000000002040000 : Winning 30 0x200003 0x2000000002040000 :=
  nodePacked 15 2 false
    [(0xbdefbde79da7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0xd421042184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002100000 : Winning 30 0x200003 0x2000000002100000 :=
  nodePacked 15 2 false
    [(0x10001000003bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 3 2 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51))))))),
    (0xdfefffeffdcf4000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000002800000 : Winning 30 0x200003 0x2000000002800000 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.fork 16 31 32))))),
    (0xdff4fff0fd50fff0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.force 60 41 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000003000000 : Winning 30 0x200003 0x2000000003000000 :=
  nodePacked 26 2 false
    [(0x5bde7bde78de7fdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x21802180018020, .force 2 3 (.force 42 63 (.force 62 22 (.force 58 10 (.force 50 54 (.force 38 14 (.fork 34 18 46))))))),
    (0x8400040000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004000100 : Winning 30 0x200003 0x2000000004000100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdff4fff0fbd0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004002000 : Winning 30 0x200003 0x2000000004002000 :=
  nodePacked 29 2 false
    [(0x5b77bbbfd9ddcaec, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8480444000001510, .force 17 25 (.force 3 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))),
    (0x8000002020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 12 46 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004008000 : Winning 30 0x200003 0x2000000004008000 :=
  nodePacked 25 2 false
    [(0x5b76bb9bd9dd6aec, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x8480444000001510, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x420020000, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 51 35 (.force 55 59 (.fork 38 4 12)))))))),
    (0x8000000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 18 16 48))))))))]
    [37, 48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004000001400,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_8004002000400,
     True.intro⟩

public theorem win_200003_2000000004100000 : Winning 30 0x200003 0x2000000004100000 :=
  nodePacked 51 2 false
    [(0xf77bbbbd9cdeeec, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 19 35 (.force 63 42 (.force 23 43 (.force 55 59 (.force 27 31 (.fork 39 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000004800000 : Winning 30 0x200003 0x2000000004800000 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0xdff4fff0fb50fff0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 41 44 (.force 57 9 (.fork 60 22 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000004 : Winning 30 0x200003 0x2000000008000004 :=
  nodePacked 5 3 false
    [(0x1bde7bde739e3b98, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xc440, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 22 (.force 48 18 (.fork 32 16 47))))))))))),
    (0xc400840080410000, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1002104000000, .force 9 13 (.force 63 42 (.force 10 15 (.force 8 11 (.force 12 4 (.force 29 46 (.force 25 17 (.force 41 57 (.force 3 6 (.force 22 60 (.fork 23 20 43))))))))))),
    (0x20000000000000, .force 13 9 (.force 15 10 (.force 63 42 (.force 31 47 (.force 14 12 (.force 26 16 (.force 37 48 (.force 49 25 (.force 17 33 (.force 38 50 (.force 36 39 (.force 55 4 (.fork 51 34 59)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000008 : Winning 30 0x200003 0x2000000008000008 :=
  nodePacked 5 2 false
    [(0x5bde7bde73de7bd4, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8400840080010000, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x21002104000000, .force 13 9 (.force 15 10 (.force 12 14 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000040 : Winning 30 0x200003 0x2000000008000040 :=
  nodePacked 51 2 false
    [(0xf77bbbbd5ddeeac, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 25))))),
    (0xd080444022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000080 : Winning 30 0x200003 0x2000000008000080 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xdff4fff0f7d0ff70, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000100 : Winning 30 0x200003 0x2000000008000100 :=
  nodePacked 51 2 false
    [(0x3000b000d000c, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0xdff4fff0f7d0fef0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 63 42 (.force 3 2 (.force 35 19 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000200 : Winning 30 0x200003 0x2000000008000200 :=
  nodePacked 48 2 false
    [(0x5bdefbde73de79dc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_2000000008000800 : Winning 30 0x200003 0x2000000008000800 :=
  nodePacked 48 2 false
    [(0xa000e000e000c, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0xd7f4f7f0f7d0f7f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 3 2 (.force 18 33 (.force 22 30 (.fork 23 20 43))))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80700000000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_80b00000000000,
     True.intro⟩

public theorem win_200003_2000000008001000 : Winning 30 0x200003 0x2000000008001000 :=
  nodePacked 48 2 false
    [(0x5bdefbde73de6bdc, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x8420042084008420, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 3 2 (.force 63 42 (.force 53 58 (.force 37 5 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 56))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
