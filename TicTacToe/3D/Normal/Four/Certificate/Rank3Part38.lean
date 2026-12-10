module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_40000104 : Winning 30 0x200003 0x40000104 :=
  nodePacked 37 3 false
    [(0xddddfddd9dddded8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000108 : Winning 30 0x200003 0x40000108 :=
  nodePacked 37 2 false
    [(0xcdddfddd9d9dded4, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x3202020222422000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000204 : Winning 30 0x200003 0x40000204 :=
  nodePacked 37 3 false
    [(0xddddfddd9dddddd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000208 : Winning 30 0x200003 0x40000208 :=
  nodePacked 12 2 false
    [(0x77f7f3bb9d5dece4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x110, .force 63 42 (.force 29 46 (.force 61 41 (.force 25 17 (.force 13 45 (.force 37 49 (.force 5 53 (.fork 15 10 14)))))))),
    (0x808004420820000, .force 61 41 (.force 63 42 (.force 8 4 (.force 60 62 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x40002000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 22 23 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40000404 : Winning 30 0x200003 0x40000404 :=
  nodePacked 25 3 false
    [(0x7777fbbb9dddaaa8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_b4000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e4000000000000,
     True.intro⟩

public theorem win_200003_40000408 : Winning 30 0x200003 0x40000408 :=
  nodePacked 25 2 false
    [(0xddddfddd9dddd9d4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.force 57 9 (.fork 56 26 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001004 : Winning 30 0x200003 0x40001004 :=
  nodePacked 37 3 false
    [(0xddddfddd9dddcdd8, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2202020222022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40001008 : Winning 30 0x200003 0x40001008 :=
  nodePacked 9 2 false
    [(0xddfdfddd9dddcdd4, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2000002020, .force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0x2202020222020000, .force 63 42 (.force 5 13 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40002004 : Winning 30 0x200003 0x40002004 :=
  nodePacked 26 3 false
    [(0x3fde7bdf3b9e5bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0xc020842000008420, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000080410000, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40002008 : Winning 30 0x200003 0x40002008 :=
  nodePacked 48 2 false
    [(0x7bdefbde3bde5bd4, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x2180018020, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 51 50 (.fork 17 33 34)))))),
    (0x420000004000400, .force 32 16 (.force 41 61 (.force 42 63 (.force 43 40 (.force 47 37 (.force 35 39 (.force 34 33 (.fork 38 44 46)))))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x8000000000000000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40004004 : Winning 30 0x200003 0x40004004 :=
  nodePacked 25 3 false
    [(0x9dddbddd9ddd9998, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 17 29 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [6, 10, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_74000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_e4000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4064000000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_464000000000000,
     True.intro⟩

public theorem win_200003_40004008 : Winning 30 0x200003 0x40004008 :=
  nodePacked 25 2 false
    [(0x9dddbddd9ddd9dd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 42 63 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4044002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444002000000000,
     True.intro⟩

public theorem win_200003_40008004 : Winning 30 0x200003 0x40008004 :=
  nodePacked 25 3 false
    [(0xcdfddddd0ddd5dd8, .force 41 61 (.force 17 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202022290002220, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 56 58 (.fork 11 26 27)))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_24004000004000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_24004004000000,
     True.intro⟩

public theorem win_200003_40008008 : Winning 30 0x200003 0x40008008 :=
  nodePacked 25 2 false
    [(0xcddcdddd99dd5554, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2223022204002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20020000, .force 41 61 (.force 57 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58)))))))]
    [7, 11, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4007000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400e000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4006000004000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4006004000000,
     True.intro⟩

public theorem win_200003_40010004 : Winning 30 0x200003 0x40010004 :=
  nodePacked 25 3 false
    [(0x7777fbbb9ddceee8, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x8888044400001110, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40010008 : Winning 30 0x200003 0x40010008 :=
  nodePacked 25 2 false
    [(0xddddfddd9ddcddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020004 : Winning 30 0x200003 0x40020004 :=
  nodePacked 26 3 false
    [(0x7bdefbde3bdc7bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x21002180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400040000000400, .force 16 31 (.force 41 61 (.force 56 11 (.force 48 32 (.force 60 52 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40020008 : Winning 30 0x200003 0x40020008 :=
  nodePacked 37 2 false
    [(0x7bdefbde3bdc7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x421000084018420, .force 42 63 (.force 41 61 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))),
    (0x8000040100000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 15 10 (.force 12 14 (.force 38 51 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40040004 : Winning 30 0x200003 0x40040004 :=
  nodePacked 26 3 false
    [(0x7bdafbda3bda7bd8, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x21002180018020, .force 41 61 (.force 11 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x8400040000000400, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23)))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_2000000020006000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_200020006000,
     True.intro⟩

public theorem win_200003_40080004 : Winning 30 0x200003 0x40080004 :=
  nodePacked 25 3 false
    [(0xddddfddd9dd5ddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40080008 : Winning 30 0x200003 0x40080008 :=
  nodePacked 51 2 false
    [(0x7777fbbb9dd5eee4, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8880044000001110, .force 41 61 (.force 17 34 (.force 49 33 (.force 25 29 (.force 13 37 (.fork 9 5 57)))))),
    (0x422020000, .force 61 41 (.force 63 42 (.force 59 55 (.force 60 62 (.force 57 54 (.force 53 49 (.fork 58 48 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100010 : Winning 30 0x200003 0x40100010 :=
  nodePacked 37 2 false
    [(0x7fce7bcf3bce7bcc, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1000000000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_100000000070000,
     True.intro⟩

public theorem win_200003_40100020 : Winning 30 0x200003 0x40100020 :=
  nodePacked 51 2 false
    [(0x7000a000d000c, .force 42 63 (.force 17 34 (.force 25 29 (.force 12 38 (.fork 8 4 59))))),
    (0xfff0fff1bfc0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100040 : Winning 30 0x200003 0x40100040 :=
  nodePacked 37 2 false
    [(0x800184008401c404, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x7fde7bdf3bce3b98, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100080 : Winning 30 0x200003 0x40100080 :=
  nodePacked 37 2 false
    [(0x7fde7bdf3bce7b5c, .force 63 42 (.force 5 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x8001840084018400, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100100 : Winning 30 0x200003 0x40100100 :=
  nodePacked 37 2 false
    [(0xddddfddd9dcddedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2202020222022000, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100200 : Winning 30 0x200003 0x40100200 :=
  nodePacked 37 2 false
    [(0xddddfddd9dcddddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2202020222022000, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40100400 : Winning 30 0x200003 0x40100400 :=
  nodePacked 25 2 false
    [(0xddddfddd9dcdd9dc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 41 61 (.fork 9 6 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40101000 : Winning 30 0x200003 0x40101000 :=
  nodePacked 37 2 false
    [(0x7bde7bdf3bce6bdc, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x8401840084018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40102000 : Winning 30 0x200003 0x40102000 :=
  nodePacked 51 2 false
    [(0x7767fbab9dcdceec, .force 63 42 (.force 55 59 (.force 38 4 (.force 17 34 (.fork 25 12 29))))),
    (0x8890045022001110, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40104000 : Winning 30 0x200003 0x40104000 :=
  nodePacked 37 2 false
    [(0x9fdd9dddbdcd9ddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 41 61 (.fork 33 18 45)))))),
    (0x2002220202022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31)))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_b00000000010000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_700000000010000,
     True.intro⟩

public theorem win_200003_40108000 : Winning 30 0x200003 0x40108000 :=
  nodePacked 25 2 false
    [(0xcddddddd0dcd5fdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 53 57 (.fork 37 5 13))))),
    (0x2222022290002020, .force 29 17 (.force 63 42 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004000014000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4004004010000,
     True.intro⟩

public theorem win_200003_40110000 : Winning 30 0x200003 0x40110000 :=
  nodePacked 25 2 false
    [(0xddfdfddd0cccdddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x2202022280002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_40000000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4000000070000,
     True.intro⟩

public theorem win_200003_40120000 : Winning 30 0x200003 0x40120000 :=
  nodePacked 15 2 false
    [(0x7bfefbde3bcc7bdc, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 63 42 (.fork 31 16 47)))))),
    (0x8401042184010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40140000 : Winning 30 0x200003 0x40140000 :=
  nodePacked 26 2 false
    [(0x7bdefbde3bca7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x421002100000420, .force 3 2 (.force 41 61 (.force 11 56 (.force 31 16 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000, .force 16 31 (.force 3 2 (.force 48 32 (.force 63 42 (.force 41 61 (.force 56 11 (.fork 60 22 52))))))),
    (0x8000040080010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40180000 : Winning 30 0x200003 0x40180000 :=
  nodePacked 25 2 false
    [(0xddddfddd9dc5dddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400010 : Winning 30 0x200003 0x40400010 :=
  nodePacked 26 2 false
    [(0x2080018004, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 59 25 (.fork 43 27 40))))))),
    (0x3fde7bdf3b9e7bc8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x8020800000000420, .force 16 31 (.force 3 2 (.force 41 61 (.force 11 56 (.force 48 32 (.fork 15 7 37)))))),
    (0x4000040000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x1000000000000, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400020 : Winning 30 0x200003 0x40400020 :=
  nodePacked 26 2 false
    [(0x218001800c, .force 41 61 (.force 11 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 43 40 (.fork 59 25 27))))))),
    (0x1eff79de3b9e7750, .force 63 42 (.force 31 16 (.force 15 47 (.force 41 61 (.force 11 56 (.fork 3 2 7)))))),
    (0x8100800000000880, .force 16 31 (.force 48 32 (.force 41 61 (.force 3 2 (.force 33 18 (.fork 37 15 45)))))),
    (0x2000020000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 37 15 (.force 33 18 (.force 49 17 (.force 25 13 (.force 24 27 (.force 28 20 (.force 12 36 (.fork 51 38 50))))))))))),
    (0x4000040000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 41 61 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 2 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400040 : Winning 30 0x200003 0x40400040 :=
  nodePacked 26 2 false
    [(0x40000000004, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x3f9e7b9f3b9e7b98, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0xc020000000000420, .force 16 31 (.force 48 32 (.force 41 61 (.force 11 56 (.force 15 37 (.fork 3 2 7)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x1800080010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 3 2 (.force 15 7 (.fork 10 5 58))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_1000000010005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_100010005000,
     True.intro⟩

public theorem win_200003_40400080 : Winning 30 0x200003 0x40400080 :=
  nodePacked 37 2 false
    [(0x7fde7bde3b9a7b5c, .force 42 63 (.force 32 47 (.force 5 53 (.force 48 16 (.fork 15 10 26))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 33 18 45)))))),
    (0x8001840180018400, .force 5 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45)))))]
    [18, 26] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_111000200000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1101000200000000,
     True.intro⟩

public theorem win_200003_40400100 : Winning 30 0x200003 0x40400100 :=
  nodePacked 26 2 false
    [(0x7bfe7bde0b9e7adc, .force 42 63 (.force 16 31 (.force 10 58 (.force 48 32 (.fork 15 5 37))))),
    (0x1000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x84008001b0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400200 : Winning 30 0x200003 0x40400200 :=
  nodePacked 26 2 false
    [(0x4000000000008004, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x3fde7bdf3b9e79d8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000800080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53)))))),
    (0x2000000000, .force 42 63 (.force 41 61 (.force 11 56 (.force 3 2 (.force 10 58 (.fork 15 5 7)))))),
    (0x40000000000, .force 41 61 (.force 16 31 (.force 56 11 (.force 48 32 (.force 60 52 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40400400 : Winning 30 0x200003 0x40400400 :=
  nodePacked 26 2 false
    [(0x6bde5bde0b9e7bdc, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x1421200130000020, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x802000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40401000 : Winning 30 0x200003 0x40401000 :=
  nodePacked 26 2 false
    [(0x7bdebbde0b9e6bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421400130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000000080010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 5 10 (.fork 37 48 53)))))),
    (0x40000000000, .force 41 61 (.force 16 31 (.force 48 32 (.force 56 11 (.force 60 52 (.force 37 15 (.force 33 45 (.fork 3 2 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40402000 : Winning 30 0x200003 0x40402000 :=
  nodePacked 26 2 false
    [(0x4000040000000004, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 53 5 (.force 49 57 (.force 17 33 (.fork 51 34 50)))))))),
    (0x3fde7bdf3b9e5bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000800080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40404000 : Winning 30 0x200003 0x40404000 :=
  nodePacked 26 2 false
    [(0x40000000404, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x3fde3bdf3b9e3bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x2000008020, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x21800080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 42 63 (.fork 10 5 58)))))),
    (0x8000000000000000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000000040005000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_400040005000,
     True.intro⟩

public theorem win_200003_40408000 : Winning 30 0x200003 0x40408000 :=
  nodePacked 37 2 false
    [(0xcddddddf99995ddc, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x222000022022220, .force 42 63 (.force 47 32 (.force 41 61 (.force 43 40 (.force 35 39 (.force 45 33 (.fork 44 38 46))))))),
    (0x2000020000000000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))))]
    [18, 26, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_111020000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1101020000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_101020000000800,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_101020004000000,
     True.intro⟩

public theorem win_200003_40420000 : Winning 30 0x200003 0x40420000 :=
  nodePacked 26 2 false
    [(0x7bdefbde0b9c7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x421000130000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x8000000000008000, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.force 24 8 (.force 25 27 (.force 9 57 (.fork 12 6 36))))))))))),
    (0x2080010000, .force 42 63 (.force 3 2 (.force 10 58 (.force 41 61 (.force 15 5 (.fork 11 7 56)))))),
    (0x40000000000, .force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 41 61 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 2 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40440000 : Winning 30 0x200003 0x40440000 :=
  nodePacked 26 2 false
    [(0x7bdefbde0b9a7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x8000000000008020, .force 16 31 (.force 3 2 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.force 24 8 (.force 25 27 (.force 9 57 (.fork 12 6 36))))))))))),
    (0x400040000000400, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x210001b0010000, .force 3 2 (.force 41 61 (.force 42 63 (.force 11 56 (.force 15 7 (.fork 10 5 58)))))),
    (0x2000000000, .force 42 63 (.force 3 2 (.force 10 58 (.force 41 61 (.force 15 5 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_40480000 : Winning 30 0x200003 0x40480000 :=
  nodePacked 26 2 false
    [(0x7bcefbde29967b5c, .force 42 63 (.force 10 58 (.force 15 5 (.force 48 37 (.fork 16 31 32))))),
    (0x8430000000000420, .force 16 31 (.force 48 32 (.force 41 61 (.force 11 56 (.force 3 2 (.fork 15 7 37)))))),
    (0x2000008080, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x1000180010000, .force 41 61 (.force 11 56 (.force 42 63 (.force 3 2 (.force 15 7 (.fork 10 5 58)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_5208,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_5240,
     True.intro⟩

public theorem win_200003_41000004 : Winning 30 0x200003 0x41000004 :=
  nodePacked 25 3 false
    [(0xddddfddd9cddddd8, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 8 59 (.force 41 61 (.force 9 57 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41000008 : Winning 30 0x200003 0x41000008 :=
  nodePacked 25 2 false
    [(0xddddfddd9cddddd4, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))),
    (0x20020000, .force 42 63 (.force 41 61 (.force 9 57 (.force 8 59 (.force 10 11 (.fork 5 13 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41100000 : Winning 30 0x200003 0x41100000 :=
  nodePacked 16 2 false
    [(0x7bde7bde3ace7bdc, .force 63 42 (.force 48 32 (.force 53 58 (.force 37 5 (.fork 26 15 31))))),
    (0x8420840000000420, .force 3 2 (.force 48 32 (.force 18 33 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 15 7 37))))))),
    (0x2080008000, .force 3 2 (.force 48 32 (.force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x4000000, .force 32 48 (.force 41 61 (.force 42 63 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51))))))),
    (0x1000100000000, .force 3 2 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_41400000 : Winning 30 0x200003 0x41400000 :=
  nodePacked 26 2 false
    [(0x7bdefbde0a9e7bdc, .force 42 63 (.force 10 58 (.force 15 5 (.force 16 31 (.fork 48 32 37))))),
    (0x8400000000000420, .force 16 31 (.force 3 2 (.force 48 32 (.force 15 37 (.force 41 61 (.fork 11 7 56)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x210001b0010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 42 63 (.force 15 7 (.fork 10 5 58)))))),
    (0x40000000000, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42000004 : Winning 30 0x200003 0x42000004 :=
  nodePacked 37 3 false
    [(0x7bde7bdf39de3b98, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x42100008401c460, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 35 39 (.fork 44 38 46))))))),
    (0x8000840000000000, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 15 26 (.fork 5 10 53))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42000008 : Winning 30 0x200003 0x42000008 :=
  nodePacked 15 2 false
    [(0x77de7bde39de7ad4, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.force 37 48 (.force 33 45 (.force 17 49 (.force 51 34 (.force 59 55 (.fork 27 39 43))))))))))),
    (0x820800000000100, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x1000080010000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 53 37 (.force 61 41 (.force 57 49 (.force 63 42 (.fork 29 45 46))))))))),
    (0x4000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 53 37 (.force 61 41 (.force 57 49 (.force 63 42 (.force 58 48 (.fork 29 45 46))))))))),
    (0x100000000, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 37 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x2000000000, .force 10 5 (.force 41 61 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 56 11 (.force 60 52 (.fork 40 20 43))))))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 8 4 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 61 (.force 33 45 (.force 56 11 (.force 24 40 (.force 28 20 (.force 44 60 (.force 35 38 (.force 34 32 (.fork 17 49 51)))))))))))))))),
    (0x8000000000000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42100000 : Winning 30 0x200003 0x42100000 :=
  nodePacked 15 2 false
    [(0x7bde7bdeb9ce7bdc, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x8421842104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_42400000 : Winning 30 0x200003 0x42400000 :=
  nodePacked 37 2 false
    [(0x2000000000aefc, .force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39))))))),
    (0xbfdffbdfa9930100, .force 5 53 (.force 9 13 (.force 15 10 (.force 3 2 (.force 7 11 (.fork 6 4 12)))))),
    (0x4000040000005000, .force 5 53 (.force 13 9 (.force 41 61 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))]
    [18, 19, 26, 28] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_111000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_101001000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_1101000000001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_101000001001000,
     True.intro⟩

public theorem win_200003_44040000 : Winning 30 0x200003 0x44040000 :=
  nodePacked 22 2 false
    [(0xc, .force 20 23 (.force 63 42 (.force 60 40 (.fork 61 41 62)))),
    (0x3ffffbffbb9bfff0, .force 42 63 (.fork 2 3 62)),
    (0xc000040000000000, .force 41 61 (.fork 3 2 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48000004 : Winning 30 0x200003 0x48000004 :=
  nodePacked 37 3 false
    [(0xdfdddddf95ddddd8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 42 63 (.force 32 47 (.force 41 61 (.force 33 45 (.force 34 35 (.fork 17 49 51)))))),
    (0x2002220022022200, .force 42 63 (.force 32 47 (.force 48 16 (.force 5 53 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48000008 : Winning 30 0x200003 0x48000008 :=
  nodePacked 37 2 false
    [(0x7bdefbde33de7bd4, .force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x20000000000020, .force 42 63 (.force 41 61 (.force 33 45 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))),
    (0x8401040184018400, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48100000 : Winning 30 0x200003 0x48100000 :=
  nodePacked 25 2 false
    [(0xddddfddd95cddddc, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2222022200002220, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_48400000 : Winning 30 0x200003 0x48400000 :=
  nodePacked 26 2 false
    [(0x4000040000000004, .force 16 31 (.force 61 41 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45)))))))),
    (0x3fde7bdf339e7bd8, .force 31 16 (.force 63 42 (.force 15 47 (.force 37 48 (.fork 5 10 53))))),
    (0x21000000000420, .force 31 16 (.force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.fork 63 42 47)))))),
    (0x2000008000, .force 16 31 (.force 3 2 (.force 61 41 (.force 48 32 (.force 33 18 (.force 49 17 (.force 53 57 (.fork 63 42 58)))))))),
    (0x8000800080010000, .force 41 61 (.force 11 56 (.force 3 2 (.force 15 7 (.force 37 48 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_50000004 : Winning 30 0x200003 0x50000004 :=
  nodePacked 29 3 false
    [(0xcfdddddf8ddd5dd8, .force 25 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x302222200000a220, .force 25 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x2020000, .force 61 41 (.force 13 45 (.force 63 42 (.force 12 46 (.force 15 14 (.force 62 60 (.fork 5 9 10)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
