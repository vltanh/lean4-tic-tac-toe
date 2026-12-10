module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_80200200 : Winning 30 0x29 0x80200200 :=
  nodePacked 48 1 false
    [(0xc000d088a0006, .force 15 10 (.force 11 7 (.force 18 33 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff2fff07750fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80000200200010,
     True.intro⟩

public theorem win_29_80200400 : Winning 30 0x29 0x80200400 :=
  nodePacked 12 1 false
    [(0x8cef8cef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200400,
     True.intro⟩

public theorem win_29_80208000 : Winning 30 0x29 0x80208000 :=
  nodePacked 12 1 false
    [(0xcef0cef08ce2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 16, 26, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80218000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800080208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000080208000,
     True.intro⟩

public theorem win_29_80210000 : Winning 30 0x29 0x80210000 :=
  nodePacked 26 1 false
    [(0x8000800000003356, .force 15 10 (.force 11 7 (.force 41 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x7fff7fff7bde4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 27 24 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84000002 : Winning 30 0x29 0x84000002 :=
  nodePacked 21 2 false
    [(0xea0ff8df73077054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000080, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0x1100000008088b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x470012000d00000, .force 15 10 (.force 42 63 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x20000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))))]
    [10, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_84000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40084000002,
     True.intro⟩

public theorem win_29_84000004 : Winning 30 0x29 0x84000004 :=
  nodePacked 12 1 false
    [(0xffffffff7bdeec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 16, 21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84000044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84010004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200004,
     True.intro⟩

public theorem win_29_84000010 : Winning 30 0x29 0x84000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 15 10 (.force 11 7 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27))))))))))),
    (0x4bfff1ff7b0ffbc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x94000c0000d00400, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84000040 : Winning 30 0x29 0x84000040 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2eff78ff7b0f7790, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd100850000d08800, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84000200 : Winning 30 0x29 0x84000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff1ff7b0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84000400 : Winning 30 0x29 0x84000400 :=
  nodePacked 12 1 false
    [(0x88ef88ef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 16, 21, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84000440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_84000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84010400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40084000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000084000400,
     True.intro⟩

public theorem win_29_84001000 : Winning 30 0x29 0x84001000 :=
  nodePacked 21 1 false
    [(0xe000180010000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffe1ff6b0fefd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x1000040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84010000 : Winning 30 0x29 0x84010000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xffffffff7bde0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_84200000 : Winning 30 0x29 0x84200000 :=
  nodePacked 16 1 false
    [(0x40004000000bed0, .force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xfbfffbff7bde4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10029_84200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10029_84200004,
     True.intro⟩

public theorem win_29_100200002 : Winning 30 0x29 0x100200002 :=
  nodePacked 12 2 false
    [(0xdffffdfeffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4100200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000100200010,
     True.intro⟩

public theorem win_29_100200004 : Winning 30 0x29 0x100200004 :=
  nodePacked 12 1 false
    [(0xfffffffeffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100200044,
     True.intro⟩

public theorem win_29_100200010 : Winning 30 0x29 0x100200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbeffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_100200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4100200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000100200010,
     True.intro⟩

public theorem win_29_100200040 : Winning 30 0x29 0x100200040 :=
  nodePacked 48 1 false
    [(0xeeee79dcbb9b3312, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0x1110860040400080, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 15 10 (.force 14 12 (.fork 37 25 26))))))),
    (0x800, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 19 16 (.force 15 10 (.force 26 37 (.force 22 30 (.force 25 28 (.force 24 27 (.force 42 62 (.force 12 36 (.fork 8 4 59))))))))))))),
    (0x4000, .force 2 1 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33))))))),
    (0x40000, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 49 25 (.force 17 33 (.fork 51 34 50)))))))),
    (0x200000000, .force 2 1 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.force 42 62 (.force 43 40 (.force 27 59 (.fork 51 17 39))))))))))))]
    [2, 10, 15, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_240104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000240100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000240100,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_200048009_1000004420800),
     True.intro⟩

public theorem win_29_100200200 : Winning 30 0x29 0x100200200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0fff0ffd0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100200400 : Winning 30 0x29 0x100200400 :=
  nodePacked 12 1 false
    [(0x8cef8cee8ccfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_100200440,
     True.intro⟩

public theorem win_29_100201000 : Winning 30 0x29 0x100201000 :=
  nodePacked 17 1 false
    [(0x7000200050006, .force 15 10 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))),
    (0xfff0fff0ffd0efd0, .force 1 2 (.force 33 49 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x8000800080000, .force 1 2 (.force 33 49 (.force 48 18 (.force 9 13 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))))),
    (0x400000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_104000002 : Winning 30 0x29 0x104000002 :=
  nodePacked 12 2 false
    [(0xfffffffefbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_104000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_104000042,
     True.intro⟩

public theorem win_29_104000004 : Winning 30 0x29 0x104000004 :=
  nodePacked 12 1 false
    [(0xfffffffefbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1429_104008044),
     True.intro⟩

public theorem win_29_104000010 : Winning 30 0x29 0x104000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfffffffefbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_104000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_104000042,
     True.intro⟩

public theorem win_29_104000040 : Winning 30 0x29 0x104000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fefb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x8000040000400000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_104000200 : Winning 30 0x29 0x104000200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0fff0fbf0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_104000400 : Winning 30 0x29 0x104000400 :=
  nodePacked 42 1 false
    [(0x2ffff0fe7b1efbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x50000b0080c10000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 4 6 (.force 8 12 (.force 25 59 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))))))))]
    [1, 2, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000010024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000010022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000010020,
     True.intro⟩

public theorem win_29_104001000 : Winning 30 0x29 0x104001000 :=
  nodePacked 21 1 false
    [(0x7000400020000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffb0fedb8fefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000d0000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_104008000 : Winning 30 0x29 0x104008000 :=
  nodePacked 37 1 false
    [(0x2202200022022206, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xddddddded9dd5dd0, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_42080000001,
     True.intro⟩

public theorem win_29_200200010 : Winning 30 0x29 0x200200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbdffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_200200412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000200200010,
     True.intro⟩

public theorem win_29_200200400 : Winning 30 0x29 0x200200400 :=
  nodePacked 12 1 false
    [(0xfffffffdffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200200600,
     True.intro⟩

public theorem win_29_200208000 : Winning 30 0x29 0x200208000 :=
  nodePacked 12 1 false
    [(0xfffffffdffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200208200,
     True.intro⟩

public theorem win_29_204000010 : Winning 30 0x29 0x204000010 :=
  nodePacked 22 1 false
    [(0xe002000000020006, .force 60 41 (.force 15 10 (.force 20 40 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0xffdf0fdfb1dffc0, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0xd0000a00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 51 35 38))))))),
    (0x1000020000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 54 (.force 42 62 (.force 46 34 (.fork 63 21 29))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_400200010 : Winning 30 0x29 0x400200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbbffdfcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4400200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000400200010,
     True.intro⟩

public theorem win_29_400200400 : Winning 30 0x29 0x400200400 :=
  nodePacked 12 1 false
    [(0xfffffffbffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400200600,
     True.intro⟩

public theorem win_29_400208000 : Winning 30 0x29 0x400208000 :=
  nodePacked 12 1 false
    [(0xfffffffbffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400208200,
     True.intro⟩

public theorem win_29_404000010 : Winning 30 0x29 0x404000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfffffffbfbffcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_404000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_404000210,
     True.intro⟩

public theorem win_29_800200002 : Winning 30 0x29 0x800200002 :=
  nodePacked 12 2 false
    [(0xdffffdf7ffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_20800200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80100000200010,
     True.intro⟩

public theorem win_29_800200004 : Winning 30 0x29 0x800200004 :=
  nodePacked 12 1 false
    [(0xfffffff7ffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800200044,
     True.intro⟩

public theorem win_29_800200010 : Winning 30 0x29 0x800200010 :=
  nodePacked 41 1 false
    [(0xee7efd95bb9b7346, .force 15 10 (.force 11 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33)))))),
    (0x1002204040080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 25 57 (.force 42 59 (.force 60 22 (.fork 40 20 43))))))))),
    (0x8c00, .force 1 2 (.force 9 13 (.force 57 25 (.force 60 22 (.force 20 40 (.force 51 54 (.force 17 34 (.force 33 49 (.force 37 45 (.force 18 48 (.force 16 19 (.force 28 24 (.fork 12 6 44))))))))))))),
    (0x1000000000400000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 25 57 (.force 26 56 (.force 27 24 (.force 51 39 (.fork 12 6 38))))))))),
    (0x100000040000000, .force 22 60 (.force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.fork 33 18 45))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_20004010800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_100020000010800,
     True.intro⟩

public theorem win_29_800200040 : Winning 30 0x29 0x800200040 :=
  nodePacked 48 1 false
    [(0x200e0005000b0002, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xdff0fdf0ffd0ff90, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x20000000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 15 10 (.force 14 12 (.fork 37 25 26)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_240804,
     True.intro⟩

public theorem win_29_800200200 : Winning 30 0x29 0x800200200 :=
  nodePacked 18 1 false
    [(0x200c0004000a0006, .force 15 10 (.force 11 7 (.force 48 33 (.force 32 16 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0xdff2fdf0ffd0fdd0, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32))))),
    (0x1000000010000, .force 2 1 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))),
    (0x20100000000, .force 1 2 (.force 33 48 (.force 17 49 (.force 19 16 (.force 51 34 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))),
    (0x200000000, .force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 48 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800200400 : Winning 30 0x29 0x800200400 :=
  nodePacked 12 1 false
    [(0xfffffff7ffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800200600,
     True.intro⟩

public theorem win_29_800201000 : Winning 30 0x29 0x800201000 :=
  nodePacked 48 1 false
    [(0x200e0005000b0006, .force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.fork 18 30 33)))))),
    (0xdff0fdf0ffd0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x20000000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 15 10 (.fork 37 25 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_800208000 : Winning 30 0x29 0x800208000 :=
  nodePacked 12 1 false
    [(0xfffffff7ffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800208200,
     True.intro⟩

public theorem win_29_804000002 : Winning 30 0x29 0x804000002 :=
  nodePacked 12 2 false
    [(0xfffffff7fbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_804000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_804000042,
     True.intro⟩

public theorem win_29_804000004 : Winning 30 0x29 0x804000004 :=
  nodePacked 12 1 false
    [(0xfffffff7fbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1429_804008044),
     True.intro⟩

public theorem win_29_804000010 : Winning 30 0x29 0x804000010 :=
  nodePacked 21 1 false
    [(0x2000000000400006, .force 15 10 (.force 7 11 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))),
    (0xffff8f7fb0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_804000040 : Winning 30 0x29 0x804000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8f7fb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x70000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_804000200 : Winning 30 0x29 0x804000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff1f7fb0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 37 53 (.force 15 10 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 45 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_804000400 : Winning 30 0x29 0x804000400 :=
  nodePacked 37 1 false
    [(0x2, .force 21 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))))))),
    (0x4, .force 21 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0xbdef8d7fb0ffbd0, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xd001010000d00000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61)))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 38 54 (.force 17 49 (.force 25 57 (.force 51 34 (.fork 39 27 36))))))))))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))))))),
    (0x2000000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 21 53 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_40004080400,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_400040000080400,
     True.intro⟩

public theorem win_29_804001000 : Winning 30 0x29 0x804001000 :=
  nodePacked 21 1 false
    [(0xe000400020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffb8f7db0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1000050000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_804008000 : Winning 30 0x29 0x804008000 :=
  nodePacked 21 1 false
    [(0x2202200022022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xddddddd7d9dd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20020000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2804008000,
     True.intro⟩

public theorem win_29_1000200002 : Winning 30 0x29 0x1000200002 :=
  nodePacked 12 2 false
    [(0xdffffdefffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9029_200200412),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4200200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000200200010,
     True.intro⟩

public theorem win_29_1000200004 : Winning 30 0x29 0x1000200004 :=
  nodePacked 12 1 false
    [(0xffffffefffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200200300,
     True.intro⟩

public theorem win_29_1000200010 : Winning 30 0x29 0x1000200010 :=
  nodePacked 38 1 false
    [(0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.force 22 60 (.force 18 30 (.fork 48 33 37))))))))))),
    (0xeda7eda7ed8f8980, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x1208100812003200, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))),
    (0x40020000404000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))]
    [1, 2, 10, 20, 52] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209048_4000104210),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000020082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20000020042,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20200020002,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_2020000020002,
     True.intro⟩

public theorem win_29_1000200040 : Winning 30 0x29 0x1000200040 :=
  nodePacked 48 1 false
    [(0xc110d000b0002, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 37 (.force 38 50 (.force 41 56 (.force 42 46 (.force 40 43 (.fork 60 20 22))))))))))))))),
    (0xfff2eee0ffd0ff90, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000200200 : Winning 30 0x29 0x1000200200 :=
  nodePacked 48 1 false
    [(0xe000d00030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xfff0ffe0ffd8fdd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 42 62 (.force 43 40 (.force 27 59 (.force 39 51 (.force 47 35 (.fork 63 23 31)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000200400 : Winning 30 0x29 0x1000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffefffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200200440,
     True.intro⟩

public theorem win_29_1000201000 : Winning 30 0x29 0x1000201000 :=
  nodePacked 48 1 false
    [(0xe000d02030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff0ffa0fdd8efd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x4200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1000208000 : Winning 30 0x29 0x1000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffffefffdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200208040,
     True.intro⟩

public theorem win_29_1004000002 : Winning 30 0x29 0x1004000002 :=
  nodePacked 21 2 false
    [(0xea0ff8cffb0f7054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000480, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1100000000008b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x470012000d00000, .force 42 63 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x20000000000, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_41004000002,
     True.intro⟩

public theorem win_29_1004000004 : Winning 30 0x29 0x1004000004 :=
  nodePacked 12 1 false
    [(0xffffffeffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_204008300),
     True.intro⟩

public theorem win_29_1004000010 : Winning 30 0x29 0x1004000010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 58 48 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfeff0effb8fffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000400000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1004100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_10001004000010,
     True.intro⟩

public theorem win_29_1004000040 : Winning 30 0x29 0x1004000040 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xffff8effb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
