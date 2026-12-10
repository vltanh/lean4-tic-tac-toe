module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_20800000000400 : Winning 30 0x29 0x20800000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xffd07ff8fff0fbd0, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0xe0005000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.force 21 61 (.force 20 23 (.force 28 24 (.fork 25 19 57)))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_800000420000002,
     True.intro⟩

public theorem win_29_20800000001000 : Winning 30 0x29 0x20800000001000 :=
  nodePacked 41 1 false
    [(0xc0001d0010a00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x2fdf60ffef1fefd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20800000008000 : Winning 30 0x29 0x20800000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7fd27bd07ff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0xc042e000e0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))))),
    (0x100000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 13 9 (.force 37 25 (.force 41 45 (.force 21 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))))]
    [1, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_808000020000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_888000020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808000020000000,
     True.intro⟩

public theorem win_29_21000000000004 : Winning 30 0x29 0x21000000000004 :=
  nodePacked 63 1 false
    [(0x77567777777f3312, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x8000000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x80008800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x888088808800000, .force 15 10 (.force 11 7 (.force 31 47 (.force 21 42 (.force 26 16 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_21000000000010 : Winning 30 0x29 0x21000000000010 :=
  nodePacked 63 1 false
    [(0x3010071000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x4fcef0efff0fffc0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 12 6 (.force 29 46 (.fork 25 17 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_21000000000040 : Winning 30 0x29 0x21000000000040 :=
  nodePacked 63 1 false
    [(0x5000070000700002, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x4, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x2fdef0ffff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 21 42 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_21000000000200 : Winning 30 0x29 0x21000000000200 :=
  nodePacked 63 1 false
    [(0x3000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x4fdef0ffff0ffdd0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_21000000000400 : Winning 30 0x29 0x21000000000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2fdef0ffff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000900000, .force 21 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x5000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10020000000820,
     True.intro⟩

public theorem win_29_21000000001000 : Winning 30 0x29 0x21000000001000 :=
  nodePacked 63 1 false
    [(0x3000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x4fdef0effe0fefd0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 2 1 (.force 42 21 (.force 37 32 (.fork 22 52 62)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_124000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_24800000800,
     True.intro⟩

public theorem win_29_21000000008000 : Winning 30 0x29 0x21000000008000 :=
  nodePacked 12 1 false
    [(0x8ce8ccf88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_421000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8021000000008000,
     True.intro⟩

public theorem win_29_22000000000400 : Winning 30 0x29 0x22000000000400 :=
  nodePacked 12 1 false
    [(0xddddffffffffe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_22000000000440,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_30000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_70000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b0000000000400,
     True.intro⟩

public theorem win_29_24000000000400 : Winning 30 0x29 0x24000000000400 :=
  nodePacked 63 1 false
    [(0x4, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2fdbf0ffff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000900000, .force 21 42 (.force 1 2 (.force 9 13 (.force 6 12 (.force 41 61 (.force 4 7 (.force 22 60 (.fork 38 54 55)))))))),
    (0x5000060000600000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_210000000000820,
     True.intro⟩

public theorem win_29_24000000008000 : Winning 30 0x29 0x24000000008000 :=
  nodePacked 60 1 false
    [(0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59))))))))),
    (0x2fdbf0ffff0f7fd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x8000090000b00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x4000060000400000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_40020000000024,
     True.intro⟩

public theorem win_29_28000000000004 : Winning 30 0x29 0x28000000000004 :=
  nodePacked 41 1 false
    [(0xeec6fdddbbbb3312, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x4040, .force 10 15 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 58 (.force 56 11 (.force 21 63 (.force 48 52 (.fork 16 31 32))))))))),
    (0x111000000000880, .force 15 10 (.force 60 22 (.force 40 20 (.force 42 43 (.force 45 30 (.force 37 33 (.force 47 32 (.fork 63 21 31)))))))),
    (0x400, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))))))),
    (0x2244048000, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 25 57 59))))))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.force 60 30 (.force 40 20 (.force 42 43 (.force 47 32 (.fork 63 21 31)))))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 16 32 (.force 19 17 (.force 21 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_28000000000010 : Winning 30 0x29 0x28000000000010 :=
  nodePacked 41 1 false
    [(0xa2420c0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4d95f1ffff0fffc0, .force 1 2 (.force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x1000000000400000, .force 15 10 (.force 1 2 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_28000000000040 : Winning 30 0x29 0x28000000000040 :=
  nodePacked 42 1 false
    [(0x6, .force 10 15 (.force 26 58 (.force 63 21 (.force 43 23 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x2fd7f0ffff0fff90, .force 63 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x90000b0000b00000, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26))))))),
    (0x4000000000400000, .force 10 15 (.force 26 58 (.force 1 2 (.force 9 13 (.force 11 8 (.force 41 56 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_28000000000200 : Winning 30 0x29 0x28000000000200 :=
  nodePacked 41 1 false
    [(0xa0000d0000b00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x4fd7f0ffff0ffdd0, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_28000000000400 : Winning 30 0x29 0x28000000000400 :=
  nodePacked 41 1 false
    [(0x4, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))))))),
    (0x2d97f0ffff1ffbd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x80000d0000a00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 22 60 (.force 37 52 (.force 33 45 (.fork 48 18 26))))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 21 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26))))))))))))),
    (0x4240000000000000, .force 60 22 (.force 40 20 (.force 42 43 (.force 1 2 (.fork 21 61 63))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 61 (.force 38 55 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_201000000000042,
     True.intro⟩

public theorem win_29_28000000001000 : Winning 30 0x29 0x28000000001000 :=
  nodePacked 21 1 false
    [(0x3000000000500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x4fd7f0bffd0fefd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x80000d0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43)))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_28004000001000,
     True.intro⟩

public theorem win_29_30000000000004 : Winning 30 0x29 0x30000000000004 :=
  nodePacked 63 1 false
    [(0x7f07777777773312, .force 23 43 (.force 15 10 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0x8000000040c0, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x80008800, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8088808880000, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.force 11 7 (.force 41 56 (.force 61 1 (.fork 60 22 62))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_820080000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20080008000800,
     True.intro⟩

public theorem win_29_30000000000010 : Winning 30 0x29 0x30000000000010 :=
  nodePacked 21 1 false
    [(0x5001030000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x2b0ef8efff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 63 42 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x8400040000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [20, 36, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_30000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_30001000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000010,
     True.intro⟩

public theorem win_29_30000000000200 : Winning 30 0x29 0x30000000000200 :=
  nodePacked 21 1 false
    [(0x7202020000500006, .force 63 42 (.force 15 10 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xd0df1ffff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000200,
     True.intro⟩

public theorem win_29_30000000000400 : Winning 30 0x29 0x30000000000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xff0fffffffff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 54, 55] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_30000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_22000000000440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_70000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b0000000000400,
     True.intro⟩

public theorem win_29_30000000001000 : Winning 30 0x29 0x30000000001000 :=
  nodePacked 21 1 false
    [(0x7202000000500006, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xd0df1ffff0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000001000,
     True.intro⟩

public theorem win_29_30000000008000 : Winning 30 0x29 0x30000000008000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0xd0df1ffff0f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x2200020000100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))),
    (0x5002080000c00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 41 57 61))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [1, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_30000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_70000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000008000,
     True.intro⟩

public theorem win_29_40000000004002 : Winning 30 0x29 0x40000000004002 :=
  nodePacked 21 2 false
    [(0x7b0e7bde7bde3bd4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000004008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x21002180010000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x840000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x90000000000000, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000004004 : Winning 30 0x29 0x40000000004004 :=
  nodePacked 6 1 false
    [(0xffbfffffffff3302, .force 7 4 (.fork 15 10 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_20000000002082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_20000000002012,
     True.intro⟩

public theorem win_29_40000000004010 : Winning 30 0x29 0x40000000004010 :=
  nodePacked 21 1 false
    [(0x5004430040d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2bbbb8ffbf0fbfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8400040000000000, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000004040 : Winning 30 0x29 0x40000000004040 :=
  nodePacked 22 1 false
    [(0x6, .force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63))))))))),
    (0xfbff0ffff0fbf90, .force 2 1 (.force 60 41 (.force 20 40 (.force 21 23 (.fork 42 62 63))))),
    (0x30000b0000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63)))))),
    (0xc000040000200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000004200 : Winning 30 0x29 0x40000000004200 :=
  nodePacked 21 1 false
    [(0x32080b0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4db7f0ffff0fbdd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000004400 : Winning 30 0x29 0x40000000004400 :=
  nodePacked 42 1 false
    [(0x2000020000000002, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27)))))))))),
    (0xfbff0ffff0fbbd0, .force 2 1 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62))))),
    (0x5000090000d00000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [2, 21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_200000000002022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_200040000002020,
     True.intro⟩

public theorem win_29_40000000004800 : Winning 30 0x29 0x40000000004800 :=
  nodePacked 21 1 false
    [(0x7b0e7bde7bde33d6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xb1802184018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8400040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000005000 : Winning 30 0x29 0x40000000005000 :=
  nodePacked 21 1 false
    [(0x5004030040d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2bbbb8ff9f0f0fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8400440020002000, .force 15 10 (.force 7 11 (.force 6 4 (.force 37 53 (.force 1 2 (.force 41 61 (.fork 22 52 60)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000000000d000,
     True.intro⟩

public theorem win_29_40000000006000 : Winning 30 0x29 0x40000000006000 :=
  nodePacked 21 1 false
    [(0x7b0e7bde7bde0bd6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4b1802184010400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000001000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000000000e000,
     True.intro⟩

public theorem win_29_4000000000c000 : Winning 30 0x29 0x4000000000c000 :=
  nodePacked 21 1 false
    [(0x2000200000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4db7d0ffbf0f0fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x92080d0040d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000000000d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000000000e000,
     True.intro⟩

public theorem win_29_40000000200010 : Winning 30 0x29 0x40000000200010 :=
  nodePacked 38 1 false
    [(0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 50 (.force 41 56 (.force 60 22 (.force 45 30 (.fork 37 33 48)))))))))),
    (0x9bbbb9bbbb0f3b80, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 62 22 (.fork 46 30 34))))))),
    (0x404004000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35)))))))),
    (0x6404460040d08000, .force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [1, 2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000000042,
     True.intro⟩

public theorem win_29_40000000200400 : Winning 30 0x29 0x40000000200400 :=
  nodePacked 12 1 false
    [(0xffbfffffffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000200600,
     True.intro⟩

public theorem win_29_40000000201000 : Winning 30 0x29 0x40000000201000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xffb0fff1ffd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40000000208000 : Winning 30 0x29 0x40000000208000 :=
  nodePacked 12 1 false
    [(0xffbfffffffdf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000208200,
     True.intro⟩

public theorem win_29_40000004000010 : Winning 30 0x29 0x40000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffbffffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000004000210,
     True.intro⟩

public theorem win_29_40002000000002 : Winning 30 0x29 0x40002000000002 :=
  nodePacked 12 2 false
    [(0xffbfffdfffffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40002000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40002000000042,
     True.intro⟩

public theorem win_29_40002000000004 : Winning 30 0x29 0x40002000000004 :=
  nodePacked 60 1 false
    [(0xa080200008000002, .force 41 22 (.force 40 20 (.force 10 15 (.force 42 43 (.force 26 58 (.force 11 56 (.force 8 9 (.force 12 4 (.force 44 28 (.force 38 35 (.fork 25 51 59))))))))))),
    (0x4737d05573063310, .force 20 40 (.force 15 10 (.force 11 7 (.force 22 41 (.force 23 21 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))))))),
    (0x840, .force 20 40 (.force 22 41 (.force 21 23 (.force 10 15 (.force 42 63 (.force 26 58 (.force 31 16 (.force 30 18 (.force 28 29 (.force 12 44 (.force 4 8 (.force 38 55 (.fork 25 19 51))))))))))))),
    (0x808000000000080, .force 20 40 (.force 22 41 (.force 21 23 (.force 10 15 (.force 42 63 (.force 26 58 (.force 31 16 (.force 30 18 (.force 28 29 (.force 12 44 (.force 9 6 (.fork 8 4 11)))))))))))),
    (0x8a8409c400, .force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 25 57 (.force 8 59 (.fork 12 4 6))))))))),
    (0x30000500000, .force 15 10 (.force 45 30 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 61 29 (.force 63 62 (.force 42 21 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))))))),
    (0x200000, .force 20 40 (.force 15 10 (.force 45 30 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 61 29 (.force 63 62 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))))))))),
    (0x80000800000, .force 41 22 (.force 20 40 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 21 61 (.force 25 57 (.force 29 17 (.force 30 45 (.force 31 28 (.fork 63 42 47))))))))))))),
    (0x40000000000, .force 40 20 (.force 15 10 (.force 45 30 (.force 7 11 (.force 22 41 (.force 6 4 (.force 9 12 (.force 13 1 (.force 61 29 (.force 63 62 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40002000000010 : Winning 30 0x29 0x40002000000010 :=
  nodePacked 60 1 false
    [(0x2, .force 41 22 (.force 40 20 (.force 15 10 (.force 7 11 (.force 43 42 (.force 23 63 (.force 39 55 (.force 51 27 (.fork 35 19 47))))))))),
    (0x4, .force 20 40 (.force 15 10 (.force 11 7 (.force 22 41 (.force 23 21 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))))))),
    (0x2fbfd0ddff0fffc0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0xc0000d0200900000, .force 15 10 (.force 45 30 (.force 11 7 (.force 1 2 (.force 13 9 (.force 61 29 (.fork 41 21 22))))))),
    (0x220000200000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15))))))))),
    (0x400000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40002000000200 : Winning 30 0x29 0x40002000000200 :=
  nodePacked 51 1 false
    [(0x3000700070006, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0xffb4ffd0fff0fdd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 2 1 (.force 34 17 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.fork 42 46 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40002000000400 : Winning 30 0x29 0x40002000000400 :=
  nodePacked 60 1 false
    [(0x4, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 25 57 (.force 8 59 (.fork 12 4 6))))))))),
    (0x2fbfd0ddff0ffbd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x90200900000, .force 41 22 (.force 1 2 (.force 21 61 (.force 9 13 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6)))))))),
    (0x8000060000600000, .force 1 2 (.force 9 13 (.force 20 40 (.force 6 12 (.force 4 7 (.force 52 36 (.force 48 56 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x4000200000000000, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.fork 1 2 61)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2004000000000028,
     True.intro⟩

public theorem win_29_40002000001000 : Winning 30 0x29 0x40002000001000 :=
  nodePacked 63 1 false
    [(0x5000070000300006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x2fbff0dfff0fefd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x80000800000, .force 1 2 (.force 21 42 (.force 41 61 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40002000008000 : Winning 30 0x29 0x40002000008000 :=
  nodePacked 48 1 false
    [(0xffb4ffd0fff07fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.fork 17 49 51))))))))))),
    (0x8000e000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x2000000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000042000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000042000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000042000100,
     True.intro⟩

public theorem win_29_41000000000002 : Winning 30 0x29 0x41000000000002 :=
  nodePacked 63 2 false
    [(0x77b6777777777354, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x80, .force 21 42 (.force 37 53 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x8c00, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x808808888080000, .force 21 42 (.force 37 53 (.force 15 10 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 38 55 (.fork 36 20 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000000004 : Winning 30 0x29 0x41000000000004 :=
  nodePacked 21 1 false
    [(0x33b6737773173312, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))))),
    (0xc0800008c08cc00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x400000, .force 37 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x40008c8800800000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60)))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000000010 : Winning 30 0x29 0x41000000000010 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0xfbef1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000080000900000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53))))))),
    (0x60000400000, .force 1 2 (.force 13 9 (.force 15 10 (.force 11 7 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000000040 : Winning 30 0x29 0x41000000000040 :=
  nodePacked 22 1 false
    [(0xc000000000000002, .force 60 41 (.force 15 10 (.force 7 11 (.force 20 40 (.force 21 23 (.fork 37 52 53)))))),
    (0x4, .force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 26 58 (.force 53 37 (.force 31 16 (.force 30 18 (.force 28 29 (.force 12 44 (.force 8 4 (.fork 25 19 59))))))))))))),
    (0x2fbef0ffff0fff90, .force 60 41 (.force 20 40 (.force 2 1 (.force 21 23 (.fork 42 62 63))))),
    (0xb0000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 21 63 (.fork 37 52 53)))))),
    (0x200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 41 60 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 42 62 (.force 63 21 (.force 47 31 (.fork 37 32 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000000200 : Winning 30 0x29 0x41000000000200 :=
  nodePacked 63 1 false
    [(0x7000060000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xfbef1ffff0ffdd0, .force 1 2 (.force 21 42 (.force 41 61 (.force 23 43 (.fork 22 20 60))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 42 21 (.force 37 32 (.force 2 1 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000000400 : Winning 30 0x29 0x41000000000400 :=
  nodePacked 21 1 false
    [(0x2200000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x48a6f0fffb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x95180d0004d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_41000000001000 : Winning 30 0x29 0x41000000001000 :=
  nodePacked 21 1 false
    [(0x7000000000500006, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xfbef1effe0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xe0000800000, .force 37 53 (.force 15 10 (.force 7 11 (.force 52 22 (.force 4 6 (.force 38 55 (.fork 36 20 39))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_41000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_41001000001000,
     True.intro⟩

public theorem win_29_41000000008000 : Winning 30 0x29 0x41000000008000 :=
  nodePacked 12 1 false
    [(0xffbeffdffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41002000008000,
     True.intro⟩

public theorem win_29_48000000000002 : Winning 30 0x29 0x48000000000002 :=
  nodePacked 60 2 false
    [(0xef07f0dfff0f7354, .force 20 40 (.force 22 41 (.force 21 23 (.force 15 10 (.force 37 53 (.fork 7 11 52)))))),
    (0x8c80, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))))),
    (0xa00d0000b00000, .force 41 22 (.force 15 10 (.force 11 7 (.force 26 56 (.force 45 30 (.fork 37 33 48)))))),
    (0x10002000000000, .force 20 40 (.force 22 41 (.force 21 23 (.force 10 15 (.force 42 63 (.force 2 62 (.force 6 14 (.force 4 7 (.fork 12 8 9))))))))),
    (0x20000000000, .force 40 20 (.force 15 10 (.force 45 30 (.force 7 11 (.force 4 6 (.force 8 12 (.force 56 24 (.force 48 52 (.force 16 32 (.force 18 33 (.force 17 19 (.force 26 37 (.force 21 31 (.force 42 63 (.fork 25 29 59)))))))))))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_5004000000020,
     True.intro⟩

public theorem win_29_48000000000004 : Winning 30 0x29 0x48000000000004 :=
  nodePacked 21 1 false
    [(0x65067bdefbde3b92, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x80000000008040, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x800000004004400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x31002100010000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x8000840000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000000004,
     True.intro⟩

public theorem win_29_48000000000010 : Winning 30 0x29 0x48000000000010 :=
  nodePacked 60 1 false
    [(0xc0000d0000b00006, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x2fb7f0ffff0fffc0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x400000, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.force 21 41 (.fork 63 42 62))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_48000000000040 : Winning 30 0x29 0x48000000000040 :=
  nodePacked 22 1 false
    [(0xc0000d0000b00002, .force 60 41 (.force 15 10 (.force 7 11 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 15 10 26))))))),
    (0x2fb7f0ffff0fff90, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x20000000000, .force 15 10 (.force 2 1 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_8021000000000020,
     True.intro⟩

public theorem win_29_48000000000200 : Winning 30 0x29 0x48000000000200 :=
  nodePacked 60 1 false
    [(0xc2000d0002b00006, .force 15 10 (.force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.fork 26 48 56)))))),
    (0x2db7f0fffd0ffdd0, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x20000400000, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_48000000000400 : Winning 30 0x29 0x48000000000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xdb7f0bfff8fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d4000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000000400,
     True.intro⟩

public theorem win_29_48000000001000 : Winning 30 0x29 0x48000000001000 :=
  nodePacked 21 1 false
    [(0x60000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xdb7f1bffd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48004000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_248000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1048000000001000,
     True.intro⟩

public theorem win_29_48000000008000 : Winning 30 0x29 0x48000000008000 :=
  nodePacked 60 1 false
    [(0x4000002246, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8d05d91dd59d5d90, .force 41 22 (.force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x62b2262222220000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))]
    [22, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_5024000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_4124000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_4024800000000,
     True.intro⟩

public theorem win_29_50000000000004 : Winning 30 0x29 0x50000000000004 :=
  nodePacked 63 1 false
    [(0x3f0e7bde7b9e3b92, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0x800080004040, .force 43 23 (.force 10 15 (.force 42 21 (.force 41 40 (.force 26 58 (.force 11 56 (.force 8 9 (.fork 59 25 27)))))))),
    (0x8400, .force 21 42 (.force 53 37 (.force 23 43 (.force 22 20 (.force 41 60 (.force 61 1 (.force 57 49 (.force 25 9 (.force 17 29 (.force 51 34 (.fork 19 28 35))))))))))),
    (0x4001042104610000, .force 15 10 (.force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))]
    [53, 55] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_820080000000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_820080008000000,
     True.intro⟩

end TicTacToe.Qubic
