module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_91001_12400020 : Winning 29 0x91001 0x12400020 :=
  nodePacked 63 1 false
    [(0x7ff7bbbb0990efde, .force 17 18 (.force 46 29 (.force 34 51 (.fork 42 21 38)))),
    (0x84004e0060000, .force 4 8 (.force 48 32 (.force 53 58 (.force 36 24 (.force 52 20 (.force 55 54 (.fork 21 38 42))))))),
    (0x44000200000, .force 17 18 (.force 51 34 (.force 3 35 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0x4000000, .force 29 46 (.force 18 17 (.force 8 4 (.force 48 32 (.force 24 36 (.force 3 33 (.force 42 21 (.force 40 56 (.fork 43 23 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400040 : Winning 29 0x91001 0x12400040 :=
  nodePacked 38 1 false
    [(0x7777bbbbed90eeae, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.fork 17 18 51))))),
    (0x880040000200110, .force 48 32 (.force 36 24 (.force 37 39 (.force 26 15 (.force 50 14 (.force 51 49 (.fork 17 18 34))))))),
    (0x8008400400060000, .force 48 32 (.force 4 8 (.force 21 55 (.force 36 24 (.force 26 31 (.fork 37 15 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400100 : Winning 29 0x91001 0x12400100 :=
  nodePacked 42 1 false
    [(0x7ff7bbbb8900eefe, .force 63 21 (.force 17 18 (.force 34 51 (.fork 46 29 38)))),
    (0x8404400960000, .force 48 32 (.force 21 63 (.force 26 31 (.force 10 58 (.fork 15 5 37))))),
    (0x8000000020200000, .force 32 48 (.force 17 18 (.force 34 51 (.force 38 46 (.force 37 47 (.force 36 39 (.force 44 40 (.fork 35 33 41)))))))),
    (0x44000000, .force 18 17 (.force 48 32 (.force 3 33 (.force 35 51 (.force 21 63 (.force 1 2 (.force 41 61 (.force 43 40 (.force 39 47 (.force 38 44 (.fork 36 24 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12400200 : Winning 29 0x91001 0x12400200 :=
  nodePacked 41 1 false
    [(0x6088104e00060806, .force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.force 42 43 (.force 21 63 (.force 26 31 (.force 10 58 (.fork 15 5 37))))))))),
    (0x8, .force 17 18 (.force 4 8 (.force 34 51 (.force 32 48 (.force 33 35 (.force 37 45 (.force 42 47 (.force 21 63 (.fork 1 49 61))))))))),
    (0x800040020200510, .force 48 32 (.force 17 18 (.force 36 24 (.force 51 34 (.force 50 49 (.force 35 3 (.force 38 44 (.force 37 39 (.fork 26 14 15))))))))),
    (0x9776e9b0cd90e0e0, .force 4 8 (.force 48 32 (.force 18 17 (.force 3 33 (.force 1 2 (.force 21 61 (.force 35 51 (.fork 38 44 55)))))))),
    (0x100000000, .force 17 18 (.force 4 8 (.force 51 34 (.force 35 3 (.force 38 44 (.force 21 55 (.force 1 61 (.force 26 31 (.force 50 14 (.fork 49 33 48))))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200628000_1000002040088,
     True.intro⟩

public theorem win_91001_12400400 : Winning 29 0x91001 0x12400400 :=
  nodePacked 63 1 false
    [(0x7ff7bbbb0990ebfe, .force 17 18 (.force 46 29 (.force 34 51 (.fork 42 21 38)))),
    (0x8404400060000, .force 21 42 (.force 26 31 (.force 48 32 (.force 37 15 (.fork 53 5 58))))),
    (0x40000200000, .force 17 18 (.force 51 34 (.force 3 35 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59))))))),
    (0xc4000000, .force 29 46 (.force 18 17 (.force 8 4 (.force 48 32 (.force 24 36 (.force 3 33 (.force 42 21 (.force 40 56 (.fork 43 23 41))))))))),
    (0x20000000, .force 17 18 (.force 8 4 (.force 51 34 (.force 3 35 (.force 23 43 (.force 31 27 (.fork 21 26 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12408000 : Winning 29 0x91001 0x12408000 :=
  nodePacked 63 1 false
    [(0x7ff7bbbb09006ffe, .force 17 18 (.force 42 21 (.force 46 29 (.fork 34 38 51)))),
    (0x4004e0960000, .force 21 42 (.force 48 32 (.force 53 58 (.force 36 24 (.force 37 5 (.force 38 39 (.fork 4 8 55))))))),
    (0x200000, .force 29 46 (.force 17 18 (.force 4 8 (.force 51 34 (.force 3 35 (.force 23 43 (.force 6 9 (.force 7 5 (.fork 55 39 59))))))))),
    (0x4000000, .force 29 46 (.force 18 17 (.force 8 4 (.force 48 32 (.force 24 36 (.force 3 33 (.force 42 21 (.force 40 56 (.fork 43 23 41))))))))),
    (0x8004000000000, .force 18 17 (.force 21 42 (.force 31 26 (.force 8 4 (.force 48 32 (.force 3 33 (.fork 23 27 43))))))),
    (0x40000000000, .force 18 17 (.force 8 4 (.force 48 32 (.force 3 33 (.force 9 6 (.force 11 10 (.force 43 23 (.force 59 27 (.fork 51 35 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12420000 : Winning 29 0x91001 0x12420000 :=
  nodePacked 21 1 false
    [(0x7bfe7bde09946bde, .force 26 31 (.force 42 63 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8400800000000420, .force 4 8 (.force 26 31 (.force 38 55 (.force 14 50 (.force 48 32 (.fork 15 13 37)))))),
    (0xe0008000, .force 4 8 (.force 38 55 (.force 48 32 (.force 36 24 (.force 37 39 (.force 53 5 (.fork 63 42 58))))))),
    (0x4000000, .force 4 8 (.force 32 48 (.force 38 55 (.force 42 63 (.force 37 47 (.force 36 39 (.force 20 52 (.fork 40 44 60)))))))),
    (0x1000100000000, .force 4 8 (.force 26 31 (.force 38 55 (.force 14 50 (.force 15 13 (.force 10 5 (.fork 42 58 63))))))),
    (0x2000000000, .force 4 8 (.force 26 31 (.force 38 55 (.force 14 50 (.force 42 63 (.force 10 58 (.fork 15 5 13))))))),
    (0x40000000000, .force 26 31 (.force 48 32 (.force 36 24 (.force 37 15 (.force 5 53 (.force 38 39 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_12440000 : Winning 29 0x91001 0x12440000 :=
  nodePacked 26 1 false
    [(0x7bfe7bde09926bde, .force 21 31 (.force 42 63 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x8020, .force 21 31 (.force 4 8 (.force 48 32 (.force 24 36 (.force 38 55 (.force 50 14 (.force 51 49 (.force 34 17 (.fork 42 46 63))))))))),
    (0x40000000400, .force 21 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))),
    (0x84000000e0200000, .force 4 8 (.force 48 32 (.force 15 37 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7))))))),
    (0x2100000000, .force 21 31 (.force 4 8 (.force 42 63 (.force 10 58 (.force 15 5 (.force 38 55 (.fork 14 13 50))))))),
    (0x1800000000000, .force 21 31 (.force 4 8 (.force 38 55 (.force 14 50 (.force 42 63 (.force 15 13 (.fork 10 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_112400000 : Winning 29 0x91001 0x112400000 :=
  nodePacked 3 1 false
    [(0xfff7fff0edb0eff6, .force 51 35 (.fork 17 18 34)),
    (0x8000e00060000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_91001_812400000 : Winning 29 0x91001 0x812400000 :=
  nodePacked 3 1 false
    [(0xfffefff0edb0eff6, .force 48 32 (.fork 18 17 33)),
    (0x1000700060000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181001_8001800000008 : Winning 29 0x181001 0x8001800000008 :=
  nodePacked 28 1 false
    [(0xeff7eee7efe7eff6, .fork 60 40 44),
    (0x1000110000000000, .force 16 24 (.force 22 25 (.force 18 17 (.force 26 30 (.fork 21 23 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181001_8010800000008 : Winning 29 0x181001 0x8010800000008 :=
  nodePacked 22 1 false
    [(0x7ff7b2f7cd05eff6, .force 21 23 (.force 25 28 (.force 29 17 (.fork 63 42 46)))),
    (0x80004c0020a20000, .force 28 25 (.force 24 16 (.force 36 48 (.fork 4 8 52)))),
    (0x12000000, .force 21 23 (.force 4 8 (.force 52 36 (.force 7 37 (.force 6 5 (.fork 38 54 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_181001_1008000800000008 : Winning 29 0x181001 0x1008000800000008 :=
  nodePacked 48 1 false
    [(0xeda6fde7fea7eee6, .force 4 8 (.fork 36 24 52)),
    (0x10001000000110, .force 16 32 (.force 28 24 (.force 22 25 (.force 21 23 (.force 18 17 (.fork 26 30 31))))))]
    [22, 24, 41, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_202610000_1222004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_202610000_222004080000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_202610000_222004008000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_202610000_100222004000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_202610000_222004000800,
     True.intro⟩

public theorem win_188008_11010080 : Winning 29 0x188008 0x11010080 :=
  nodePacked 0 1 false
    [(0x7fe7735706067f76, .force 51 35 (.force 27 39 (.force 23 31 (.force 21 22 (.fork 63 42 43))))),
    (0x20e0600000, .force 1 2 (.force 5 10 (.force 9 13 (.force 51 35 (.force 17 34 (.force 60 40 (.force 57 54 (.force 25 41 (.fork 12 6 38))))))))),
    (0x80188c8808800000, .force 5 10 (.force 60 40 (.force 45 30 (.force 41 22 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_11010800 : Winning 29 0x188008 0x11010800 :=
  nodePacked 22 0 false
    [(0xfff7ff77620677f7, .force 23 21 (.force 51 35 (.fork 27 31 39))),
    (0x8008888a00000, .force 60 41 (.force 0 40 (.force 10 5 (.force 30 45 (.force 26 18 (.force 42 58 (.fork 2 1 62))))))),
    (0x4000000, .force 51 35 (.force 27 39 (.fork 23 21 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_11810000 : Winning 29 0x188008 0x11810000 :=
  nodePacked 60 0 false
    [(0xefeeddddaa227777, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x11202244040880, .force 22 41 (.force 0 40 (.force 10 5 (.force 2 1 (.force 6 14 (.force 51 35 (.fork 54 38 57))))))),
    (0x20000400000, .force 30 45 (.force 11 7 (.force 0 40 (.force 10 5 (.force 2 1 (.force 6 14 (.fork 9 8 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_19010000 : Winning 29 0x188008 0x19010000 :=
  nodePacked 26 0 false
    [(0xeefedddd02a27777, .force 48 37 (.force 18 33 (.force 22 30 (.force 11 7 (.fork 41 56 60))))),
    (0x1100000000400880, .force 51 35 (.force 48 37 (.force 18 33 (.force 50 49 (.force 38 14 (.force 34 2 (.force 42 46 (.force 10 58 (.fork 0 5 17))))))))),
    (0x2202e0040000, .force 7 11 (.force 51 35 (.force 37 48 (.force 22 52 (.force 23 21 (.force 55 39 (.fork 63 43 59))))))),
    (0x2000000000, .force 11 7 (.force 35 51 (.force 41 56 (.force 38 44 (.force 14 50 (.force 22 60 (.force 12 13 (.fork 6 9 54)))))))),
    (0x1000000000000, .force 11 7 (.force 51 35 (.force 41 56 (.force 60 22 (.force 57 54 (.force 9 25 (.force 0 40 (.force 8 10 (.fork 12 4 6)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_91010000 : Winning 29 0x188008 0x91010000 :=
  nodePacked 26 0 false
    [(0xeeeefcdd0aa27677, .force 11 7 (.force 48 37 (.force 18 33 (.force 41 56 (.fork 22 30 60))))),
    (0x1110030200440980, .force 51 35 (.force 39 27 (.force 37 48 (.force 38 36 (.force 12 25 (.fork 14 13 50)))))),
    (0x1002000000000, .force 7 11 (.force 51 35 (.force 39 27 (.force 23 55 (.force 22 21 (.force 30 18 (.fork 60 41 45)))))))]
    [29, 30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_600128_4e40,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_600128_e44,
     True.intro⟩

public theorem win_188008_811010000 : Winning 29 0x188008 0x811010000 :=
  nodePacked 22 0 false
    [(0x7fff77f760067ff7, .force 23 21 (.force 31 27 (.fork 63 43 47))),
    (0x800088008ea00000, .force 7 11 (.force 52 37 (.force 4 36 (.force 5 6 (.force 0 10 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_8011010000 : Winning 29 0x188008 0x8011010000 :=
  nodePacked 22 0 false
    [(0x7fff777762067ff7, .force 23 21 (.force 63 43 (.fork 31 27 47))),
    (0x8000880888a00000, .force 7 11 (.force 37 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x4000000, .force 21 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_80011010000 : Winning 29 0x188008 0x80011010000 :=
  nodePacked 22 0 false
    [(0xfff7777762067ff7, .force 23 21 (.force 51 35 (.fork 27 31 39))),
    (0x8808888a00000, .force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33))))),
    (0x4000000, .force 21 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_8000011010000 : Winning 29 0x188008 0x8000011010000 :=
  nodePacked 22 0 false
    [(0x7ff777ff62067ff7, .force 23 21 (.force 63 43 (.fork 31 27 47))),
    (0x800088008ca00000, .force 7 11 (.force 52 37 (.force 4 36 (.force 5 6 (.force 0 10 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008_800000011010000 : Winning 29 0x188008 0x800000011010000 :=
  nodePacked 22 0 false
    [(0xf7f7777766067ff7, .force 51 35 (.force 27 39 (.fork 23 21 31))),
    (0x8888888a00000, .force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_180104 : Winning 29 0x20000b 0x180104 :=
  nodePacked 15 4 false
    [(0x7ef0, .force 41 61 (.force 22 60 (.force 63 42 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0xffffffffffc70000, .force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_480104 : Winning 29 0x20000b 0x480104 :=
  nodePacked 25 4 false
    [(0x7770bbf0dd90eef0, .force 42 63 (.force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.fork 48 16 18)))))),
    (0x808c400f00071000, .force 41 61 (.force 9 57 (.force 5 13 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 37 48 53))))))),
    (0x803000020000000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 9 (.force 51 54 (.force 34 17 (.fork 38 12 46))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601011_40012000104,
     True.intro⟩

public theorem win_20000b_20000008804 : Winning 29 0x20000b 0x20000008804 :=
  nodePacked 33 4 false
    [(0xfef4fdd1fbd077f0, .force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x10028000d0000, .force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))),
    (0x8000000020000, .force 48 18 (.force 63 42 (.force 53 58 (.force 5 37 (.force 9 13 (.force 43 23 (.force 12 6 (.force 4 8 (.force 36 24 (.force 52 20 (.fork 55 38 54))))))))))),
    (0x400000000, .force 63 42 (.force 18 48 (.force 17 49 (.force 25 29 (.force 19 16 (.force 22 28 (.fork 23 20 43))))))),
    (0x2000000000000, .force 48 18 (.force 32 16 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_8024800000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_8120800000004,
     True.intro⟩

public theorem win_20000b_20000080104 : Winning 29 0x20000b 0x20000080104 :=
  nodePacked 48 4 false
    [(0xfff0fdf0ffd0fef0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0x100010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0xe000e00060000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_20009000004 : Winning 29 0x20000b 0x20009000004 :=
  nodePacked 25 4 false
    [(0xfff0fdf0c4c8fff0, .force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x7000f30170000, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))),
    (0x8000000000000, .force 29 17 (.force 63 42 (.force 12 46 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_20022000004 : Winning 29 0x20000b 0x20022000004 :=
  nodePacked 9 4 false
    [(0x100000000001890, .force 63 42 (.force 5 13 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))),
    (0x2020, .force 12 6 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.force 37 47 (.force 36 39 (.fork 48 16 24))))))))))),
    (0x4004540, .force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x8000, .force 5 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 42 63 (.force 48 24 (.fork 32 16 47))))))))),
    (0xfefffdffd9df0000, .force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_20802000004 : Winning 29 0x20000b 0x20802000004 :=
  nodePacked 9 4 false
    [(0x1000000000059d0, .force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))),
    (0x4000400, .force 5 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0x2000, .force 12 6 (.force 8 4 (.force 42 63 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))),
    (0x8000, .force 5 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 42 63 (.force 48 24 (.fork 32 16 47))))))))),
    (0xfeffedb7f9df0000, .force 12 6 (.force 8 4 (.force 10 11 (.fork 5 13 15))))]
    [5, 38, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020b_20802000024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020b_24802000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20020b_120802000004,
     True.intro⟩

public theorem win_20000b_22000008004 : Winning 29 0x20000b 0x22000008004 :=
  nodePacked 33 4 false
    [(0xfff0ed90ffd07ff0, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x41009000d0000, .force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))),
    (0x400000000, .force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 9 6 (.force 5 13 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35))))))))))))),
    (0x4000000000, .force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 34 (.force 9 6 (.force 5 13 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35))))))))))))),
    (0x2000000000000, .force 48 18 (.force 32 16 (.force 42 63 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))))))]
    [17, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_8020002000024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_8020002001004,
     moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_2000201079_1020004000408380))),
     True.intro⟩

public theorem win_20000b_22020000004 : Winning 29 0x20000b 0x22020000004 :=
  nodePacked 33 4 false
    [(0xfff4fdd0ddd8dff0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x2002000, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x1000000010000, .force 17 49 (.force 51 34 (.force 19 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))),
    (0x2000000020000, .force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 12 4 36))))))))))),
    (0x40000, .force 17 49 (.force 34 51 (.force 63 42 (.force 43 23 (.force 35 32 (.force 47 39 (.force 15 31 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))))))),
    (0x100000000, .force 17 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x400000000, .force 17 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43)))))))))),
    (0x800000000, .force 17 49 (.force 18 48 (.force 19 16 (.force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 28 (.fork 23 20 43))))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_20020002008004,
     True.intro⟩

public theorem win_20000b_40000080104 : Winning 29 0x20000b 0x40000080104 :=
  nodePacked 25 4 false
    [(0xbff4fbf0dd90fef0, .force 17 29 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35))))),
    (0x1000720070000, .force 41 61 (.force 9 57 (.force 12 6 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))),
    (0xa000800000000, .force 29 17 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 12 46 (.fork 9 6 57)))))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601011_40012000104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601011_800040010000104,
     True.intro⟩

public theorem win_20000b_80000008804 : Winning 29 0x20000b 0x80000008804 :=
  nodePacked 51 4 false
    [(0xf7f47770f7d077f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3808f000f0000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8088800000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8880800000004,
     True.intro⟩

public theorem win_20000b_80000080104 : Winning 29 0x20000b 0x80000080104 :=
  nodePacked 48 4 false
    [(0xfff0f7f0ffd0fef0, .force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))),
    (0xe000f00070000, .force 41 61 (.force 22 60 (.force 63 42 (.force 53 58 (.force 37 5 (.force 7 52 (.fork 15 11 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_80008008004 : Winning 29 0x20000b 0x80008008004 :=
  nodePacked 51 4 false
    [(0xf7f07771f7d077f0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7808e000f0000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 38 12 (.force 55 4 (.fork 63 42 59)))))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8088800000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8888000000004,
     True.intro⟩

public theorem win_20000b_80009000004 : Winning 29 0x20000b 0x80009000004 :=
  nodePacked 25 4 false
    [(0xd5ddf5ddd4ddd5d0, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 12 6 (.fork 8 4 59)))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601011_400040044100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601011_4000400040040100,
     True.intro⟩

public theorem win_20000b_80020008004 : Winning 29 0x20000b 0x80020008004 :=
  nodePacked 51 4 false
    [(0xfff0f7d1dbd07ff0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7002e040f0000, .force 41 61 (.force 22 60 (.force 63 42 (.force 55 59 (.force 38 4 (.force 6 54 (.fork 12 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_88000008004 : Winning 29 0x20000b 0x88000008004 :=
  nodePacked 51 4 false
    [(0xfff07751fbd07ff0, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x7802604070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))),
    (0x80000, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8080008000804,
     True.intro⟩

public theorem win_20000b_8880000000004 : Winning 29 0x20000b 0x8880000000004 :=
  nodePacked 15 4 false
    [(0x4002007670, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))),
    (0x880, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0xfff77737fddf0100, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [35, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800b_8880800000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800b_8888000000004,
     True.intro⟩

public theorem win_20000b_1000000000080104 : Winning 29 0x20000b 0x1000000000080104 :=
  nodePacked 15 4 false
    [(0x7ef0, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0xefffffffffd70000, .force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_1000002000008004 : Winning 29 0x20000b 0x1000002000008004 :=
  nodePacked 48 4 false
    [(0xeff4dfd0bfd07ff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x8000800090000, .force 33 18 (.force 61 41 (.force 63 42 (.force 53 58 (.fork 49 17 57))))),
    (0x100000000, .force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))),
    (0x400000000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.fork 33 17 18))))),
    (0x2000000000000, .force 16 32 (.force 18 33 (.force 19 17 (.force 41 61 (.force 31 26 (.force 23 27 (.fork 63 42 43)))))))]
    [17, 18, 30, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_1008000002000024,
     moveForcesPacked 61 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_204640008_10420c0000001),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_1048000002000004,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_100400700d088_100c003008402840))))),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_1208000002000004,
     True.intro⟩

public theorem win_20000b_1000020000800004 : Winning 29 0x20000b 0x1000020000800004 :=
  nodePacked 12 4 false
    [(0x110, .force 9 6 (.force 5 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))),
    (0xee60, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0xeffffdffff5f0080, .force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000000008804 : Winning 29 0x20000b 0x2000000000008804 :=
  nodePacked 48 4 false
    [(0xdff4fff0ffd077f0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xa000f000f0000, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 37 5 (.force 52 7 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000000080104 : Winning 29 0x20000b 0x2000000000080104 :=
  nodePacked 15 4 false
    [(0x200020007ef0, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0xdfffdfffdfd70000, .force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000002008004 : Winning 29 0x20000b 0x2000000002008004 :=
  nodePacked 48 4 false
    [(0xdff4fff0fdd07ff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xa000f000f0000, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 58 (.force 37 5 (.force 52 7 (.fork 60 41 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000009000004 : Winning 29 0x20000b 0x2000000009000004 :=
  nodePacked 25 4 false
    [(0xc08044c000409110, .force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x1f77bb3fd49d6ee0, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))),
    (0x8000000000000, .force 17 29 (.force 42 63 (.force 49 33 (.force 13 37 (.force 9 5 (.force 12 6 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000022000004 : Winning 29 0x20000b 0x2000000022000004 :=
  nodePacked 37 4 false
    [(0x220000000004ff0, .force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))),
    (0x2000000009000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 53 5 (.force 48 58 (.fork 33 18 45))))))),
    (0xdddddfdfdddf0000, .force 5 53 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13, 45] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_601011_b0002000000100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_601011_e0002000000100,
     True.intro⟩

public theorem win_20000b_2000002000008004 : Winning 29 0x20000b 0x2000002000008004 :=
  nodePacked 48 4 false
    [(0xdff4ffd0ffd07ff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x100010000, .force 33 18 (.force 17 49 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))))),
    (0xa000c000a0000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_2008000002000044,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym46 (by decide +kernel) (by decide +kernel) win_100400700d088_100c003008402840))))),
     True.intro⟩

public theorem win_20000b_6000000000001004 : Winning 29 0x20000b 0x6000000000001004 :=
  nodePacked 22 4 false
    [(0x1ffff3ffff0feff0, .force 63 42 (.fork 23 20 43)),
    (0x80000c0000000000, .force 60 41 (.fork 20 23 40))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000000000101004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000000000801004,
     True.intro⟩

public theorem win_20000b_6000000020000004 : Winning 29 0x20000b 0x6000000020000004 :=
  nodePacked 22 4 false
    [(0x8fffdcffdf0fdff0, .force 60 41 (.fork 20 23 40)),
    (0x1000030000000000, .force 63 42 (.fork 23 20 43))]
    [13, 20, 23, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000000020002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000000020100004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000000020800004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60000b_6000200020000004,
     True.intro⟩

public theorem win_20000b_8000000000080104 : Winning 29 0x20000b 0x8000000000080104 :=
  nodePacked 15 4 false
    [(0x7ef0, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x7fffffffffd70000, .force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000000000800044 : Winning 29 0x20000b 0x8000000000800044 :=
  nodePacked 5 4 false
    [(0x5bdcdddfdd5d9990, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22022200, .force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))),
    (0x4000, .force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x423002000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 25 57 59))))))))),
    (0x2000220000000000, .force 13 9 (.force 15 10 (.force 14 12 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002b_8000000000800444,
     True.intro⟩

public theorem win_20000b_8000000000800084 : Winning 29 0x20000b 0x8000000000800084 :=
  nodePacked 51 4 false
    [(0x7f74ff70ff50ff70, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8000000008880004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8000000080880004,
     True.intro⟩

public theorem win_20000b_8000000000800204 : Winning 29 0x20000b 0x8000000000800204 :=
  nodePacked 48 4 false
    [(0x7ff4fff0ff50fdf0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0xa000f000f0000, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 52 (.force 24 8 (.force 26 11 (.force 10 58 (.fork 15 5 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000000000800804 : Winning 29 0x20000b 0x8000000000800804 :=
  nodePacked 51 4 false
    [(0x7ff4fff0ff50f7f0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000000000808004 : Winning 29 0x20000b 0x8000000000808004 :=
  nodePacked 51 4 false
    [(0x7ff07ff17f507ff0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000e000f0000, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8088000000800004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8808000000800004,
     True.intro⟩

public theorem win_20000b_8000000002800004 : Winning 29 0x20000b 0x8000000002800004 :=
  nodePacked 15 4 false
    [(0x3ff0, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))),
    (0x7ffffffffd5f4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000000008008004 : Winning 29 0x20000b 0x8000000008008004 :=
  nodePacked 51 4 false
    [(0x7ff07ff177d07ff0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8088008000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8808008000000004,
     True.intro⟩

public theorem win_20000b_8000000008080004 : Winning 29 0x20000b 0x8000000008080004 :=
  nodePacked 15 4 false
    [(0x400020007670, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32))))),
    (0x880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 5 10 53))))),
    (0x7fffbfff57570100, .force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800b_8000000008880004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800b_8000000088080004,
     True.intro⟩

public theorem win_20000b_8000000008800004 : Winning 29 0x20000b 0x8000000008800004 :=
  nodePacked 51 4 false
    [(0x7ff0fff1f750fff0, .force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))),
    (0x7000a00050000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34))))),
    (0x400020000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 38 12 (.fork 35 19 44))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8000008000800084,
     True.intro⟩

public theorem win_20000b_8000008000008004 : Winning 29 0x20000b 0x8000008000008004 :=
  nodePacked 51 4 false
    [(0x7ff477707fd07ff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3080b000d0000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34))))),
    (0x400020000, .force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8088000008000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_8808000008000004,
     True.intro⟩

public theorem win_20000b_8000020000800004 : Winning 29 0x20000b 0x8000020000800004 :=
  nodePacked 5 4 false
    [(0x3310, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x840, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x7ffffdffff5f0080, .force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))),
    (0xc400, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 7 52 (.force 6 4 (.fork 38 12 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000200000800004 : Winning 29 0x20000b 0x8000200000800004 :=
  nodePacked 51 4 false
    [(0x7ff4dff0ff50fff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000f000f0000, .force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 57 54 (.force 25 9 (.force 8 59 (.fork 12 4 38))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
