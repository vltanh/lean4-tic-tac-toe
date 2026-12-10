module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_8000000000000500 : Winning 30 0x200003 0x8000000000000500 :=
  nodePacked 9 2 false
    [(0xdfdfdddddddd8dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x20002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 25 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0x6202002202020000, .force 5 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))),
    (0x20000000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x1000000000000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000600 : Winning 30 0x200003 0x8000000000000600 :=
  nodePacked 25 2 false
    [(0x5dddbdddddddc0dc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2220022000002020, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2400220021000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 56 24 (.force 48 52 (.force 16 32 (.fork 26 11 31))))))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80040000800080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80048000000080,
     True.intro⟩

public theorem win_200003_8000000000000810 : Winning 30 0x200003 0x8000000000000810 :=
  nodePacked 37 2 false
    [(0xfddddddddddd5cc, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))),
    (0x22000002020220, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x20002000, .force 5 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.fork 15 10 30)))))),
    (0x5000220200000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000820 : Winning 30 0x200003 0x8000000000000820 :=
  nodePacked 51 2 false
    [(0x80008000c, .force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))),
    (0x7ff4fff0ffd0f7d0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000c00 : Winning 30 0x200003 0x8000000000000c00 :=
  nodePacked 9 2 false
    [(0xdfdfdddddddd1dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x20002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 25 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))),
    (0x4202002202020000, .force 3 2 (.force 6 12 (.force 5 13 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 41 60 61))))))),
    (0x3000020000000000, .force 13 5 (.force 3 2 (.force 12 6 (.force 14 15 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000001010 : Winning 30 0x200003 0x8000000000001010 :=
  nodePacked 17 2 false
    [(0xd000d0005000c, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x7ff0bff0dfd8efe0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x2000200000000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29)))))),
    (0x400000000000, .force 29 25 (.force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000500004,
     True.intro⟩

public theorem win_200003_8000000000001020 : Winning 30 0x200003 0x8000000000001020 :=
  nodePacked 17 2 false
    [(0x4, .force 33 49 (.force 41 61 (.force 37 45 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 20 40 (.force 56 52 (.fork 26 11 15))))))))))),
    (0x400000000008, .force 29 25 (.force 49 33 (.force 61 41 (.force 57 53 (.force 45 13 (.force 51 34 (.force 48 50 (.force 60 54 (.force 15 30 (.force 26 37 (.fork 16 31 32))))))))))),
    (0x7774bfb0ddd8efd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 34 51 (.fork 32 16 35))))),
    (0x883000b00010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 51 34 (.force 57 54 (.fork 25 9 29)))))),
    (0x40000, .force 33 49 (.force 41 61 (.force 37 45 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 2 (.force 60 22 (.force 20 40 (.force 56 52 (.fork 26 11 15))))))))))),
    (0x8004002000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x400000000, .force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 16 19 (.force 26 31 (.fork 22 30 60)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000400014,
     True.intro⟩

public theorem win_200003_8000000000002004 : Winning 30 0x200003 0x8000000000002004 :=
  nodePacked 12 3 false
    [(0x100000001800008, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 44 35 (.force 60 28 (.fork 40 20 43))))))))),
    (0x677ccb7ce0fcee0, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x10000500000, .force 4 8 (.force 41 61 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 26 14 (.force 16 31 (.force 35 44 (.fork 19 3 18))))))))))),
    (0x100810000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 41 61 (.force 40 43 (.force 60 20 (.force 54 57 (.fork 22 3 6)))))))))),
    (0x4000000020000000, .force 4 8 (.force 38 55 (.force 61 41 (.force 51 25 (.force 17 34 (.force 49 33 (.force 57 53 (.force 54 60 (.force 22 6 (.force 20 23 (.force 36 52 (.fork 48 24 50)))))))))))),
    (0x3000220000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 50 48 (.force 26 14 (.force 16 31 (.force 18 19 (.force 22 30 (.force 6 54 (.force 5 7 (.force 9 3 (.force 15 10 (.force 23 20 (.force 39 27 (.fork 37 36 53)))))))))))))))))]
    [4, 8, 38, 51, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000000182,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000000000184,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000020000000180,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_9000000000000180,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20001d_a000000000000182),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_c000000000000180,
     True.intro⟩

public theorem win_200003_8000000000002010 : Winning 30 0x200003 0x8000000000002010 :=
  nodePacked 48 2 false
    [(0x60004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 15 37 (.force 10 5 (.force 42 58 (.fork 40 20 43))))))))),
    (0x7ff4fff0ffd0dfe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002020 : Winning 30 0x200003 0x8000000000002020 :=
  nodePacked 51 2 false
    [(0x800000004, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x7ff4fff0ffd0dfd0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002400 : Winning 30 0x200003 0x8000000000002400 :=
  nodePacked 51 2 false
    [(0x800004004, .force 41 61 (.force 17 34 (.force 33 49 (.force 25 29 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))))),
    (0x80048, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x7ff4fff0ffd09bb0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000700070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004010 : Winning 30 0x200003 0x8000000000004010 :=
  nodePacked 48 2 false
    [(0x6000600000444, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0ffd8bba0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x8000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004020 : Winning 30 0x200003 0x8000000000004020 :=
  nodePacked 48 2 false
    [(0x4000600000444, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff0fff0ffd8bb90, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004080 : Winning 30 0x200003 0x8000000000004080 :=
  nodePacked 25 2 false
    [(0x5fdddddfdddd9d5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004100 : Winning 30 0x200003 0x8000000000004100 :=
  nodePacked 51 2 false
    [(0x50008000d044c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1ffd0bab0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004200 : Winning 30 0x200003 0x8000000000004200 :=
  nodePacked 48 2 false
    [(0x4, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0ffd0b9b0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000e000e0440, .force 16 32 (.force 41 61 (.force 26 31 (.force 11 56 (.force 15 37 (.fork 3 2 7)))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 5 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000004800 : Winning 30 0x200003 0x8000000000004800 :=
  nodePacked 51 2 false
    [(0x10009000d044c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff4fff0ffd0b3b0, .force 3 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000006000 : Winning 30 0x200003 0x8000000000006000 :=
  nodePacked 12 2 false
    [(0x404, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x110, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x777cdb7ddd78aa0, .force 41 61 (.force 4 8 (.force 3 2 (.force 38 55 (.force 35 44 (.fork 51 19 25)))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7000320822080000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37))))))))),
    (0x888004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000008010 : Winning 30 0x200003 0x8000000000008010 :=
  nodePacked 5 2 false
    [(0xbdc5ddd7ddd5dcc, .force 37 53 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))),
    (0x2000200, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))))),
    (0x2000, .force 37 53 (.force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.force 44 46 (.force 35 38 (.force 51 19 (.force 17 34 (.force 25 29 (.force 12 28 (.fork 9 6 57))))))))))))))),
    (0x423002200020000, .force 3 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))),
    (0x5000220000000000, .force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26))))))))))),
    (0x2000000000000000, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_70000020000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_e0000020000,
     True.intro⟩

public theorem win_200003_8000000000008020 : Winning 30 0x200003 0x8000000000008020 :=
  nodePacked 17 2 false
    [(0x7000b00050004, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x8, .force 25 29 (.force 49 33 (.force 61 41 (.force 51 34 (.force 12 38 (.force 48 50 (.force 24 36 (.force 26 27 (.fork 16 31 32))))))))),
    (0x7ff07ff07fd87fd0, .force 33 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 41 61 (.force 3 2 (.force 18 48 (.force 19 16 (.fork 22 28 60))))))),
    (0x8000000000000, .force 29 25 (.force 33 49 (.force 41 61 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_44400000010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_444000000010,
     True.intro⟩

public theorem win_200003_8000000000008400 : Winning 30 0x200003 0x8000000000008400 :=
  nodePacked 25 2 false
    [(0x4fdd5ddf1ddd59dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020222040002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80044400000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_80444000000000,
     True.intro⟩

public theorem win_200003_800000000000c000 : Winning 30 0x200003 0x800000000000c000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x110, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x77769b77dd72ee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))),
    (0x7000160802080000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x888004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080008800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000008800,
     True.intro⟩

public theorem win_200003_8000000000010010 : Winning 30 0x200003 0x8000000000010010 :=
  nodePacked 5 2 false
    [(0x5bdcdddfdddcddcc, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x403000022022200, .force 41 61 (.force 3 2 (.force 60 22 (.force 20 40 (.force 15 10 (.force 45 30 (.fork 37 33 53))))))),
    (0x2000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x2000220000000000, .force 13 9 (.force 3 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x20000000000000, .force 13 9 (.force 41 61 (.force 3 2 (.force 60 22 (.force 15 10 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010020 : Winning 30 0x200003 0x8000000000010020 :=
  nodePacked 17 2 false
    [(0x841048000c0114, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 60 54 (.force 20 40 (.fork 22 3 23))))))),
    (0x1000020000000008, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 4 8 (.force 48 50 (.force 24 36 (.fork 26 15 27))))))))),
    (0xf73edb3fdd0eec0, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x8000002001000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 60 22 (.force 20 40 (.force 56 52 (.fork 26 11 15))))))))),
    (0x400000000, .force 25 29 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x6000000000000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010040 : Winning 30 0x200003 0x8000000000010040 :=
  nodePacked 25 2 false
    [(0x5fdddddfddd0dd9c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x20000000220, .force 17 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 48 50 (.force 26 15 (.force 24 27 (.fork 12 36 38)))))))),
    (0x2202020022000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.force 57 9 (.fork 51 38 54))))))))),
    (0x20200000000c0000, .force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 51 34 (.fork 12 14 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010080 : Winning 30 0x200003 0x8000000000010080 :=
  nodePacked 5 2 false
    [(0xdd5c, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x7fffffffffde0000, .force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010100 : Winning 30 0x200003 0x8000000000010100 :=
  nodePacked 37 2 false
    [(0x5dddfddddddcdedc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x222000022022020, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2000020200000000, .force 5 53 (.force 9 13 (.force 15 10 (.force 48 26 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010200 : Winning 30 0x200003 0x8000000000010200 :=
  nodePacked 17 2 false
    [(0x5dddbddddddccddc, .force 25 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x222402220002020, .force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))),
    (0x2001000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 15 26 (.fork 5 10 53))))))),
    (0x20000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 25 29 (.force 3 2 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010400 : Winning 30 0x200003 0x8000000000010400 :=
  nodePacked 25 2 false
    [(0x5fdddddfddd0d9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x222020200e2020, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.fork 9 6 57)))))))),
    (0x2000020000000200, .force 17 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 37 13 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000010800 : Winning 30 0x200003 0x8000000000010800 :=
  nodePacked 25 2 false
    [(0x5ddd9ddddddcc7dc, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x22602200003020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2200020000000000, .force 3 2 (.force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000011000 : Winning 30 0x200003 0x8000000000011000 :=
  nodePacked 17 2 false
    [(0x5ddd9ddddddccddc, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x22202200002020, .force 41 61 (.force 3 2 (.force 60 22 (.force 20 40 (.force 51 34 (.force 57 54 (.fork 25 9 29))))))),
    (0x2000200, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 15 26 (.fork 5 10 53))))))),
    (0x400000000000, .force 29 25 (.force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))),
    (0x200000000000000, .force 29 25 (.force 41 61 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 34 51 (.force 38 46 (.force 55 4 (.force 35 44 (.fork 33 32 49)))))))))))]
    [29, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000420004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000428000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_40000420400,
     True.intro⟩

public theorem win_200003_8000000000012000 : Winning 30 0x200003 0x8000000000012000 :=
  nodePacked 12 2 false
    [(0x262000402024644, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.fork 22 3 23))))))),
    (0x7000220000400008, .force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 49 33 (.force 48 50 (.force 36 24 (.force 37 39 (.force 5 53 (.fork 15 10 26)))))))))),
    (0xd95ddbbdd9c89b0, .force 3 2 (.force 9 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))),
    (0x8004020000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000014000 : Winning 30 0x200003 0x8000000000014000 :=
  nodePacked 5 2 false
    [(0x5bdcdddfdddc9ddc, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 41 61 (.force 15 10 (.force 37 53 (.force 45 33 (.force 60 30 (.fork 3 2 22)))))),
    (0x2423222022020000, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000018000 : Winning 30 0x200003 0x8000000000018000 :=
  nodePacked 25 2 false
    [(0x5ddd3ddd5ddc0fdc, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x22402200007020, .force 41 61 (.force 57 9 (.force 3 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x20020000, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x2200020000000000, .force 17 29 (.force 49 33 (.force 3 2 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_44400020000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_444000020000,
     True.intro⟩

public theorem win_200003_8000000000020020 : Winning 30 0x200003 0x8000000000020020 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x110, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x777edb7fdd5eec0, .force 41 61 (.force 4 8 (.force 38 55 (.force 35 44 (.force 3 2 (.fork 51 19 25)))))),
    (0x2000100802080000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0x888004000000000, .force 8 4 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32)))))))),
    (0x20000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 60 40 (.force 28 44 (.fork 25 19 51))))))))),
    (0x5000000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 3 2 (.force 35 19 (.fork 41 44 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020040 : Winning 30 0x200003 0x8000000000020040 :=
  nodePacked 48 2 false
    [(0x4404, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x110840180400890, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x10020, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 37 15 (.fork 33 18 45))))))),
    (0x5eee79de7b9c3300, .force 16 32 (.force 26 31 (.force 15 37 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))),
    (0x4008000, .force 32 16 (.force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52)))))))),
    (0x2000002000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 16 32 (.force 3 2 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 60 40 (.force 52 56 (.fork 37 7 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020080 : Winning 30 0x200003 0x8000000000020080 :=
  nodePacked 12 2 false
    [(0x204, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xed30, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffffffdd0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020100 : Winning 30 0x200003 0x8000000000020100 :=
  nodePacked 5 2 false
    [(0x200c, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))))),
    (0xded0, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 32 16 47))))))))),
    (0x7fffffffffdd0000, .force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020200 : Winning 30 0x200003 0x8000000000020200 :=
  nodePacked 48 2 false
    [(0x4, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0xdd8ddd9dbd059d0, .force 3 2 (.force 33 18 (.force 41 61 (.force 37 45 (.force 5 53 (.fork 15 10 26)))))),
    (0x226000420092020, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 37 15 (.fork 33 18 45))))))),
    (0x202004008400, .force 16 32 (.force 3 2 (.force 18 33 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 56 (.force 36 4 (.fork 24 12 28))))))))),
    (0x7000020200040000, .force 16 32 (.force 2 3 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020400 : Winning 30 0x200003 0x8000000000020400 :=
  nodePacked 26 2 false
    [(0x4044, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 31 (.force 48 32 (.force 15 37 (.force 41 61 (.force 56 11 (.force 60 52 (.force 20 40 (.force 30 45 (.fork 22 18 23))))))))),
    (0xffa5dd87bd83bb0, .force 3 2 (.force 16 31 (.force 48 32 (.force 33 18 (.force 41 61 (.fork 37 15 45)))))),
    (0x4a00600048000, .force 3 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 48 52 (.fork 16 31 32)))))),
    (0x180010000, .force 3 2 (.force 41 61 (.force 11 56 (.force 15 7 (.force 48 37 (.force 18 33 (.fork 22 30 60))))))),
    (0x2000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x20000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 60 40 (.force 52 56 (.fork 37 7 15))))))))),
    (0x1000000000000, .force 16 31 (.force 3 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 24 28 (.force 25 27 (.force 57 9 (.force 51 54 (.force 38 12 (.fork 35 19 44))))))))))),
    (0x1000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 15 37 (.force 11 7 (.fork 41 56 61)))))))),
    (0x6000000000000000, .force 16 31 (.force 3 2 (.force 48 32 (.force 18 33 (.force 22 30 (.force 15 37 (.force 11 7 (.fork 41 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000020800 : Winning 30 0x200003 0x8000000000020800 :=
  nodePacked 15 2 false
    [(0x8c840c020803054, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 3 7))))))))),
    (0x8, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 7 23))))))))),
    (0x420, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))),
    (0x80, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 20 40 (.force 48 26 (.force 52 56 (.fork 22 3 23))))))))),
    (0x7379d3fdf1d4100, .force 5 10 (.force 9 13 (.force 41 61 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60)))))))),
    (0x7000220000400200, .force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000021000 : Winning 30 0x200003 0x8000000000021000 :=
  nodePacked 5 2 false
    [(0x48cc, .force 37 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 48 26 (.force 32 16 (.force 60 30 (.force 40 20 (.fork 42 43 47))))))))),
    (0xefebdde5bdc2310, .force 41 61 (.force 3 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x400, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))),
    (0x8000, .force 37 53 (.force 41 61 (.force 33 45 (.force 3 2 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))))),
    (0x7100020184010000, .force 37 53 (.force 9 13 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))),
    (0x1002000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 10 11 15)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_40002000110,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_800040002000010,
     True.intro⟩

public theorem win_200003_8000000000022000 : Winning 30 0x200003 0x8000000000022000 :=
  nodePacked 37 2 false
    [(0x48cc, .force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 61 (.force 45 33 (.force 60 30 (.fork 40 20 43))))))))),
    (0x8dcdddfdbdd1310, .force 5 53 (.force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.fork 26 48 56)))))),
    (0x421000000008420, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.force 44 46 (.force 12 28 (.force 4 8 (.fork 38 35 55))))))))))),
    (0x7302220024000000, .force 5 53 (.force 3 2 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000024000 : Winning 30 0x200003 0x8000000000024000 :=
  nodePacked 12 2 false
    [(0x604, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0xa9b0, .force 3 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 25 51 (.fork 9 6 57))))))),
    (0x40, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 23))))))))),
    (0x7fffffffffdd0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000028000 : Winning 30 0x200003 0x8000000000028000 :=
  nodePacked 12 2 false
    [(0x4, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 3 6))))))))),
    (0x8, .force 4 8 (.force 41 61 (.force 38 55 (.force 44 35 (.force 60 28 (.force 20 40 (.force 51 25 (.force 54 57 (.fork 22 6 23))))))))),
    (0x880000000000110, .force 41 61 (.force 3 2 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57))))))),
    (0x77769b77dd56ee0, .force 4 8 (.force 38 55 (.force 51 25 (.force 41 61 (.force 35 44 (.fork 3 2 19)))))),
    (0x7000160802080000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))),
    (0x8004000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000000080108000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8000800000108000,
     True.intro⟩

public theorem win_200003_8000000000040400 : Winning 30 0x200003 0x8000000000040400 :=
  nodePacked 37 2 false
    [(0x5dddfdddddd9dbdc, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x20000020002020, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))))),
    (0x2202000202020000, .force 5 53 (.force 3 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))),
    (0x20000000000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 15 14 (.force 27 39 (.fork 26 24 48)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000044000 : Winning 30 0x200003 0x8000000000044000 :=
  nodePacked 37 2 false
    [(0x5bdcdddfddd99ddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x421000020002220, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 32 47 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))))),
    (0x2002220002020000, .force 5 53 (.force 3 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000080400 : Winning 30 0x200003 0x8000000000080400 :=
  nodePacked 25 2 false
    [(0x5fdddddfddd0d9dc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000020070000, .force 3 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.force 12 4 (.fork 9 6 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000084000 : Winning 30 0x200003 0x8000000000084000 :=
  nodePacked 37 2 false
    [(0x5dddfdddddd59ddc, .force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 25 13 29))))),
    (0x20000000002220, .force 3 2 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x2202020222020000, .force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000100010 : Winning 30 0x200003 0x8000000000100010 :=
  nodePacked 37 2 false
    [(0x5bccddcfddcdddcc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x403000022022200, .force 41 61 (.force 45 33 (.force 3 2 (.force 60 22 (.force 15 30 (.fork 5 10 53)))))),
    (0x2000220000000000, .force 3 2 (.force 5 53 (.force 13 9 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400000b0000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40000070000,
     True.intro⟩

public theorem win_200003_8000000000100020 : Winning 30 0x200003 0x8000000000100020 :=
  nodePacked 51 2 false
    [(0x800000004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 12 38 (.force 60 54 (.force 28 44 (.fork 22 3 19))))))))),
    (0x80008, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 26 15 (.fork 16 31 32))))))),
    (0x7ff0fff1ffc0ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000400010 : Winning 30 0x200003 0x8000000000400010 :=
  nodePacked 37 2 false
    [(0x4dddfddddd9ddf04, .force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x3000000000000008, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))),
    (0x2220000020200e0, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x20002000, .force 5 53 (.force 15 10 (.force 48 26 (.force 3 2 (.force 41 61 (.fork 33 18 45)))))),
    (0x20200000000, .force 5 53 (.force 15 10 (.force 13 9 (.force 25 49 (.force 17 29 (.force 12 14 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000400020 : Winning 30 0x200003 0x8000000000400020 :=
  nodePacked 17 2 false
    [(0xc, .force 25 29 (.force 49 33 (.force 37 13 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x7770fff0ff90ffd0, .force 34 51 (.force 33 49 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x883000300010000, .force 25 29 (.force 41 61 (.force 3 2 (.force 51 34 (.force 35 19 (.fork 38 12 44)))))),
    (0x4000c000c0000, .force 25 29 (.force 41 61 (.force 9 57 (.force 3 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x8000000000000, .force 33 49 (.force 41 61 (.force 37 45 (.force 3 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000800010 : Winning 30 0x200003 0x8000000000800010 :=
  nodePacked 5 2 false
    [(0x5bdcd5dfdd5dddc4, .force 37 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x422280022022200, .force 3 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x1002000000000, .force 9 13 (.force 41 61 (.force 25 57 (.force 3 2 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x2000020000000000, .force 3 2 (.force 15 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_42100020000,
     True.intro⟩

public theorem win_200003_8000000000800020 : Winning 30 0x200003 0x8000000000800020 :=
  nodePacked 51 2 false
    [(0x800080004, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))),
    (0x7ff0fff1ff50ffd0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x7000600070000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8000000000820008,
     True.intro⟩

public theorem win_200003_8000000000804000 : Winning 30 0x200003 0x8000000000804000 :=
  nodePacked 5 2 false
    [(0x400020009cd4, .force 37 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x7fffbfffdf5f0100, .force 3 2 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x2200, .force 3 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_200042100000000,
     True.intro⟩

public theorem win_200003_8000000001000010 : Winning 30 0x200003 0x8000000001000010 :=
  nodePacked 25 2 false
    [(0x5fdddddfdcddddcc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000001000020 : Winning 30 0x200003 0x8000000001000020 :=
  nodePacked 48 2 false
    [(0x600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0eec0ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009101b0000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000001004000 : Winning 30 0x200003 0x8000000001004000 :=
  nodePacked 51 2 false
    [(0x50008000d044c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1fed0bbb0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.fork 12 8 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000001010000 : Winning 30 0x200003 0x8000000001010000 :=
  nodePacked 25 2 false
    [(0x5fdddddfccc0dddc, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020200e2020, .force 3 2 (.force 41 61 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))),
    (0x22000000000200, .force 17 29 (.force 3 2 (.force 51 34 (.force 35 19 (.force 41 61 (.fork 38 12 44)))))),
    (0x2000020000000000, .force 3 2 (.force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 9 6 (.fork 13 5 37)))))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000b0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000e0000,
     True.intro⟩

public theorem win_200003_8000000001020000 : Winning 30 0x200003 0x8000000001020000 :=
  nodePacked 15 2 false
    [(0x884, .force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 22 3 (.fork 20 23 40))))))),
    (0x8, .force 5 10 (.force 37 53 (.force 13 9 (.force 12 14 (.force 25 49 (.force 38 51 (.fork 4 8 55))))))),
    (0x7670, .force 3 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x7ffffffffedd0100, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002000004 : Winning 30 0x200003 0x8000000002000004 :=
  nodePacked 37 3 false
    [(0x10040d00008, .force 41 61 (.force 5 53 (.force 33 45 (.force 15 10 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x9dcdcddbd0f3b90, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x400000000004460, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 56 52 (.fork 26 11 15)))))))))),
    (0x200000000008000, .force 53 5 (.force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 60 22 (.force 40 20 (.fork 42 43 47))))))))))),
    (0x200200000000, .force 41 61 (.force 5 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 40 43 (.force 60 20 (.force 52 56 (.fork 22 3 7))))))))))]
    [41, 48, 49, 53, 60, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040000009000,
     moveForcesPacked 53 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_20802d_20040000401402)),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040000001040,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040000001004,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040004001000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_20040000001400,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_420040000001000,
     True.intro⟩

public theorem win_200003_8000000002000010 : Winning 30 0x200003 0x8000000002000010 :=
  nodePacked 48 2 false
    [(0x600000004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0fdd0ffe0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53)))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000002000020 : Winning 30 0x200003 0x8000000002000020 :=
  nodePacked 48 2 false
    [(0x600080004, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 18))))))))),
    (0x8, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 18 23))))))))),
    (0x7ff4fff0fdd0ffd0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45))))))),
    (0x40000, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 20 40 (.force 15 37 (.force 30 45 (.fork 22 3 23)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
