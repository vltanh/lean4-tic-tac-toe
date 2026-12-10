module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_80000800000200 : Winning 30 0x29 0x80000800000200 :=
  nodePacked 21 1 false
    [(0x30000a0000d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4f7ff1f7ff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80000800000400 : Winning 30 0x29 0x80000800000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0xf7ff0f7ff8fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80000800001000 : Winning 30 0x29 0x80000800001000 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xf7ff0f7ff8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80000800008000 : Winning 30 0x29 0x80000800008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xf7ff0f7ff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80004000200000 : Winning 30 0x29 0x80004000200000 :=
  nodePacked 4 1 false
    [(0xff7fffbfffdfec06, .force 12 8 (.fork 6 7 9)),
    (0xc0, .force 1 2 (.force 10 15 (.force 9 13 (.fork 8 11 12)))),
    (0x1300, .force 15 10 (.fork 7 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000002 : Winning 30 0x29 0x80010000000002 :=
  nodePacked 21 2 false
    [(0x77067adefbde7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 7 11 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0x71002100010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 10 (.force 7 11 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8808800000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000004 : Winning 30 0x29 0x80010000000004 :=
  nodePacked 21 1 false
    [(0x3377727773173312, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x404cc0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))))))),
    (0xcc088c888c880000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000010 : Winning 30 0x29 0x80010000000010 :=
  nodePacked 21 1 false
    [(0x30000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4f7ff0ffff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000040 : Winning 30 0x29 0x80010000000040 :=
  nodePacked 21 1 false
    [(0x30000a0000d04006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4f7ff0ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000200 : Winning 30 0x29 0x80010000000200 :=
  nodePacked 21 1 false
    [(0x30000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4f7ff0ffff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000000400 : Winning 30 0x29 0x80010000000400 :=
  nodePacked 21 1 false
    [(0x2000020000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 15 26 (.fork 51 17 27)))))))))),
    (0xf7ff0ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000001000 : Winning 30 0x29 0x80010000001000 :=
  nodePacked 63 1 false
    [(0x7777767777776356, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x808888888888c80, .force 1 2 (.force 13 9 (.force 21 42 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80010000008000 : Winning 30 0x29 0x80010000008000 :=
  nodePacked 21 1 false
    [(0x7000000000d00006, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xf7ff0ffff0f7fd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x80000e0000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 16 18 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000002 : Winning 30 0x29 0x80200000000002 :=
  nodePacked 21 2 false
    [(0x7f0e5bdf7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x400, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.force 7 11 (.force 4 6 (.force 52 22 (.force 20 36 (.fork 60 40 56)))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0x71002000010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 20 36 (.fork 60 40 56)))))))))),
    (0x8000840080000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 8 12 (.force 37 53 (.force 52 22 (.force 20 36 (.force 60 40 (.fork 48 26 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000004 : Winning 30 0x29 0x80200000000004 :=
  nodePacked 21 1 false
    [(0x7b0e5bdf7bde3b92, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xc040, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.fork 41 60 61))))))))))),
    (0x400, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 61 1 (.force 57 49 (.force 25 9 (.force 17 29 (.force 19 28 (.fork 51 34 35))))))))))),
    (0x71002000010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x8400840084000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 22 52 (.force 54 38 (.fork 41 60 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000010 : Winning 30 0x29 0x80200000000010 :=
  nodePacked 21 1 false
    [(0x7f0e5bdf7bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x71802084018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000040 : Winning 30 0x29 0x80200000000040 :=
  nodePacked 21 1 false
    [(0x73060bde7bde7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x471d02184018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8808040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000200 : Winning 30 0x29 0x80200000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xf7fd0ffff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000000400 : Winning 30 0x29 0x80200000000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 7 11 (.force 6 4 (.force 22 52 (.force 54 38 (.force 20 23 (.fork 60 40 41))))))))))),
    (0x2777d8ddff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x5808030000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x2200000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 54 38 (.fork 41 60 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80200000001000 : Winning 30 0x29 0x80200000001000 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xf7fd0ffff0fefd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000002 : Winning 30 0x29 0x80400000000002 :=
  nodePacked 21 2 false
    [(0x7f0e3b9b7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.force 41 45 (.force 44 38 (.fork 40 36 43))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x71002000010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x844480000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000004 : Winning 30 0x29 0x80400000000004 :=
  nodePacked 63 1 false
    [(0x3f0e3b9b7b9e3b92, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x80008000c440, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x4071046404610000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000010 : Winning 30 0x29 0x80400000000010 :=
  nodePacked 21 1 false
    [(0x30000a4400d00006, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4f7fb1bbff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000040 : Winning 30 0x29 0x80400000000040 :=
  nodePacked 21 1 false
    [(0x30000b4400d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4f7fb0bbff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000200 : Winning 30 0x29 0x80400000000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xf7fb0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000000400 : Winning 30 0x29 0x80400000000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))),
    (0xf7fb1ffff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000001000 : Winning 30 0x29 0x80400000001000 :=
  nodePacked 63 1 false
    [(0x30000b0000d00006, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0x4f7fb0bbff0fefd0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x44400200000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80400000008000 : Winning 30 0x29 0x80400000008000 :=
  nodePacked 21 1 false
    [(0x2052000022022206, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xdf0d9ddfdddd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20222000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_81000000000010 : Winning 30 0x29 0x81000000000010 :=
  nodePacked 21 1 false
    [(0x7000020000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xf7ef1ffff0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_88000000000200 : Winning 30 0x29 0x88000000000200 :=
  nodePacked 60 1 false
    [(0x20000d0000b00006, .force 15 10 (.force 45 30 (.force 41 22 (.force 37 33 (.force 26 48 (.fork 11 7 56)))))),
    (0x4777f0ffff0ffdd0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x20000400000, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_404400002000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_44400002000,
     True.intro⟩

public theorem win_29_90000000000004 : Winning 30 0x29 0x90000000000004 :=
  nodePacked 63 1 false
    [(0x3f0e7bde7b9e3b92, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0xc040, .force 21 42 (.force 53 37 (.force 23 43 (.force 48 58 (.force 18 33 (.force 22 20 (.force 26 30 (.fork 16 31 32)))))))),
    (0x800080000400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x4001042104610000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20080008000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_820080008000000,
     True.intro⟩

public theorem win_29_90000000000010 : Winning 30 0x29 0x90000000000010 :=
  nodePacked 21 1 false
    [(0x7b0e7bce7bce7bc6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x40000000000400, .force 53 37 (.force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))),
    (0x8401842184018000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [20, 36, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_90000000100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_90001000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000010,
     True.intro⟩

public theorem win_29_90000000000040 : Winning 30 0x29 0x90000000000040 :=
  nodePacked 21 1 false
    [(0x5808030000d00002, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x40000000000004, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x2707f8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000040,
     True.intro⟩

public theorem win_29_90000000000200 : Winning 30 0x29 0x90000000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xf0ff1ffff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x40000000000000, .force 53 37 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000200,
     True.intro⟩

public theorem win_29_90000000000400 : Winning 30 0x29 0x90000000000400 :=
  nodePacked 21 1 false
    [(0x40000000000004, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 61 1 (.force 57 49 (.force 25 9 (.force 17 29 (.force 19 28 (.fork 51 34 35))))))))))),
    (0x2707f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd808050000d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))))))]
    [1, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_90000000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000400,
     True.intro⟩

public theorem win_29_90000000001000 : Winning 30 0x29 0x90000000001000 :=
  nodePacked 21 1 false
    [(0x2202222220022206, .force 15 10 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xdd0dddddddddcdd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x40000002000000, .force 53 37 (.force 1 2 (.force 13 9 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000001000,
     True.intro⟩

public theorem win_29_90000000008000 : Winning 30 0x29 0x90000000008000 :=
  nodePacked 21 1 false
    [(0x2242000022022206, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xcd0ddddd9ddd5dd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x1000222240000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000008000,
     True.intro⟩

public theorem win_29_a0000000000004 : Winning 30 0x29 0xa0000000000004 :=
  nodePacked 63 1 false
    [(0x7707777777773312, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x800800004040, .force 43 23 (.force 42 21 (.force 41 40 (.force 10 15 (.force 26 58 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))),
    (0x808008088088880, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x400, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 57 25 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 26 16 (.fork 37 48 52))))))))))))),
    (0x80000800000, .force 15 10 (.force 31 47 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 21 42 (.force 26 16 (.force 37 48 (.force 41 61 (.fork 22 52 60)))))))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_20080008000800,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_820000008000800,
     True.intro⟩

public theorem win_29_a0000000000010 : Winning 30 0x29 0xa0000000000010 :=
  nodePacked 21 1 false
    [(0x7202031000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd0df0efff8fffc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e0000000000010,
     True.intro⟩

public theorem win_29_a0000000000200 : Winning 30 0x29 0xa0000000000200 :=
  nodePacked 21 1 false
    [(0x7202030000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd0df0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e0000000000200,
     True.intro⟩

public theorem win_29_a0000000000400 : Winning 30 0x29 0xa0000000000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xff0fffffffff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 52, 54] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_a0000000000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_a0000000000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b0000000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e0000000000400,
     True.intro⟩

public theorem win_29_a0000000001000 : Winning 30 0x29 0xa0000000001000 :=
  nodePacked 21 1 false
    [(0x7202030000500006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xd0df0ffff8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))))]
    [52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e0000000001000,
     True.intro⟩

public theorem win_29_a0000000008000 : Winning 30 0x29 0xa0000000008000 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x4f0ff0ffff0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x3000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))))]
    [1, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_a0000000008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_b0000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e0000000008000,
     True.intro⟩

public theorem win_29_b0000000000000 : Winning 30 0x29 0xb0000000000000 :=
  nodePacked 54 1 false
    [(0x2010, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.force 38 22 (.force 51 25 (.force 34 17 (.force 50 18 (.force 58 62 (.fork 42 26 46)))))))))),
    (0xa80, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 38 (.force 60 41 (.force 20 40 (.force 42 62 (.fork 21 23 63)))))))),
    (0xff0fffffffff4100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 22 38 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))))]
    [1, 2, 6, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600180_800e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600180_100e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600180_e10,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600180_4000000e00,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600180_2000000e00,
     True.intro⟩

public theorem win_29_d0000000000000 : Winning 30 0x29 0xd0000000000000 :=
  nodePacked 53 1 false
    [(0x6, .force 37 21 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33))))))),
    (0xff50, .force 21 37 (.force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))),
    (0xff0fffffffff0080, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_e0000000000000 : Winning 30 0x29 0xe0000000000000 :=
  nodePacked 52 1 false
    [(0x5006, .force 15 10 (.force 7 11 (.force 22 37 (.force 60 41 (.force 20 40 (.fork 4 6 36)))))),
    (0x50, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 37 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))))),
    (0x8080, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 20 36 (.force 60 40 (.force 56 48 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))))))),
    (0x300, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 20 36 (.force 60 40 (.force 22 41 (.force 42 62 (.fork 21 23 63))))))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 37 (.force 41 60 (.force 21 61 (.force 23 20 (.fork 63 42 43))))))))),
    (0xff0fffffffff2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010002 : Winning 30 0x29 0x100000000010002 :=
  nodePacked 21 2 false
    [(0xee0efcdffb0e7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x800080, .force 37 53 (.force 42 63 (.force 47 32 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0x10f1032000500300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4008c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010004 : Winning 30 0x29 0x100000000010004 :=
  nodePacked 21 1 false
    [(0xee0efcdffb0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xc0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))),
    (0x10f1032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x400cc00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xc00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010010 : Winning 30 0x29 0x100000000010010 :=
  nodePacked 51 1 false
    [(0x7000700060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfef0fff0fff0ffc0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010040 : Winning 30 0x29 0x100000000010040 :=
  nodePacked 21 1 false
    [(0x6000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xefff8ffff0eff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x9000040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010200 : Winning 30 0x29 0x100000000010200 :=
  nodePacked 21 1 false
    [(0x3000020000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x4efff0ffff8efdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x80000d0000100000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000010400 : Winning 30 0x29 0x100000000010400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xefff8ffff0efbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000011000 : Winning 30 0x29 0x100000000011000 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xefff1ffff0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000018000 : Winning 30 0x29 0x100000000018000 :=
  nodePacked 21 1 false
    [(0x2002200026022a06, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdedddddfd9dc55d0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20022000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000200002 : Winning 30 0x29 0x100000000200002 :=
  nodePacked 12 2 false
    [(0xdefffdffffdfec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_84000000200010,
     True.intro⟩

public theorem win_29_100000000200004 : Winning 30 0x29 0x100000000200004 :=
  nodePacked 12 1 false
    [(0xfeffffffffdfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000200300,
     True.intro⟩

public theorem win_29_100000000200010 : Winning 30 0x29 0x100000000200010 :=
  nodePacked 48 1 false
    [(0xc000d000a0006, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0xfe72ffb0ffd0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 15 10 (.force 26 37 (.force 22 30 (.force 38 14 (.force 54 6 (.fork 62 42 58))))))))),
    (0x40000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 26 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))),
    (0x200000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 26 (.force 49 25 (.force 51 50 (.force 19 35 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_100004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_100080210000,
     True.intro⟩

public theorem win_29_100000000200040 : Winning 30 0x29 0x100000000200040 :=
  nodePacked 51 1 false
    [(0x1013000704070002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xeee4fff07bd0ff90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000200200 : Winning 30 0x29 0x100000000200200 :=
  nodePacked 48 1 false
    [(0xc000d000a0006, .force 15 10 (.force 37 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0xfef2fff0ffd0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 49 51 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62))))))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000200400 : Winning 30 0x29 0x100000000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xfeffffffffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000200440,
     True.intro⟩

public theorem win_29_100000000201000 : Winning 30 0x29 0x100000000201000 :=
  nodePacked 48 1 false
    [(0xc004d020a0006, .force 15 10 (.force 7 11 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0xfef2ffb0fdd0efd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x10000, .force 2 1 (.force 18 33 (.force 50 34 (.force 10 15 (.force 14 6 (.force 26 38 (.force 22 30 (.fork 42 58 62)))))))),
    (0x40000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 26 (.force 49 25 (.force 17 33 (.fork 51 34 50))))))),
    (0x200000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 26 (.force 49 25 (.force 51 50 (.force 19 35 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_100000000208000 : Winning 30 0x29 0x100000000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfeffffffffdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000000208040,
     True.intro⟩

public theorem win_29_100000004000002 : Winning 30 0x29 0x100000004000002 :=
  nodePacked 12 2 false
    [(0xfefffdfffbffe404, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000004004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004000010,
     True.intro⟩

public theorem win_29_100000004000004 : Winning 30 0x29 0x100000004000004 :=
  nodePacked 6 1 false
    [(0xfefffdfffbff7302, .force 7 4 (.fork 15 10 11)),
    (0x8400, .force 4 7 (.fork 12 8 9))]
    [4, 7, 11, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100000004000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100000004000084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100000004000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_100020004000004,
     True.intro⟩

end TicTacToe.Qubic
