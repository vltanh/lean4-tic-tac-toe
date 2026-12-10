module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_2001000000000040 : Winning 30 0x29 0x2001000000000040 :=
  nodePacked 63 1 false
    [(0x5000070000700002, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x4, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffef0ffff0fff90, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 15 10 (.force 47 31 (.force 7 11 (.force 42 21 (.force 37 32 (.force 22 52 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2001000000000200 : Winning 30 0x29 0x2001000000000200 :=
  nodePacked 63 1 false
    [(0x5000070000700006, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xffef0ffff0ffdd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 31 47 (.force 26 16 (.force 41 56 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2001000000000400 : Winning 30 0x29 0x2001000000000400 :=
  nodePacked 63 1 false
    [(0x4000000000000006, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xffef0ffff0ffbd0, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x1000070000700000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x800000, .force 1 2 (.force 9 13 (.force 21 42 (.force 37 53 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 26 16 (.force 22 52 (.force 60 41 (.fork 30 18 45)))))))))))),
    (0x80000000000, .force 1 2 (.force 9 13 (.force 21 42 (.force 37 53 (.force 6 12 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2001000000001000 : Winning 30 0x29 0x2001000000001000 :=
  nodePacked 21 1 false
    [(0x5020000000400006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xbdeb8efde0fefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x430020900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 42 62 63)))))),
    (0x8400040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2001000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2001001000001000,
     True.intro⟩

public theorem win_29_2001000000008000 : Winning 30 0x29 0x2001000000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xdffeffdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81002000008000,
     True.intro⟩

public theorem win_29_2008000000000002 : Winning 30 0x29 0x2008000000000002 :=
  nodePacked 21 2 false
    [(0x5bd67bde7bde7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840184010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000000004 : Winning 30 0x29 0x2008000000000004 :=
  nodePacked 21 1 false
    [(0x59d47bdefbde3b92, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x222002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000000010 : Winning 30 0x29 0x2008000000000010 :=
  nodePacked 21 1 false
    [(0x5880030000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x777f8ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000000040 : Winning 30 0x29 0x2008000000000040 :=
  nodePacked 21 1 false
    [(0x30000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000000200 : Winning 30 0x29 0x2008000000000200 :=
  nodePacked 21 1 false
    [(0x5bd67bde7bde70d6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x421802184018d00, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000000400 : Winning 30 0x29 0x2008000000000400 :=
  nodePacked 21 1 false
    [(0x5800000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x777f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x80030000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2008000000001000 : Winning 30 0x29 0x2008000000001000 :=
  nodePacked 21 1 false
    [(0x5bd67b9e79de6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x421802184018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008000002001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008004000001000,
     True.intro⟩

public theorem win_29_2008000000008000 : Winning 30 0x29 0x2008000000008000 :=
  nodePacked 21 1 false
    [(0x5800800080000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x777787f770f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x10000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47)))))))),
    (0x80020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52))))))))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2008008000008000,
     True.intro⟩

public theorem win_29_2020000000000400 : Winning 30 0x29 0x2020000000000400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xddddffffffff8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 49, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a0000000000600,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102d_a0000000000442),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b0000000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e0000000000400,
     True.intro⟩

public theorem win_29_2040000000000002 : Winning 30 0x29 0x2040000000000002 :=
  nodePacked 21 2 false
    [(0x5b9e7bde7bde7bd4, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x21802180010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8400040004000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 52 22 (.force 4 6 (.force 38 55 (.fork 36 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000000004 : Winning 30 0x29 0x2040000000000004 :=
  nodePacked 21 1 false
    [(0x1b9e7bde7b9e3b92, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x404040, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400000004008400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x21002180010000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x4000840000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000000010 : Winning 30 0x29 0x2040000000000010 :=
  nodePacked 48 1 false
    [(0x5f9e7bde7bde7bc6, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8020842084208400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000000040 : Winning 30 0x29 0x2040000000000040 :=
  nodePacked 22 1 false
    [(0xc0000d0000b00002, .force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))),
    (0x4, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 15 10 26))))))),
    (0xfbff0ffff0fff90, .force 60 41 (.force 20 40 (.force 2 1 (.force 21 23 (.fork 42 62 63))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.force 60 45 (.force 20 40 (.fork 21 23 53)))))))),
    (0x1000000000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.force 32 16 (.force 42 47 (.fork 21 53 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000000200 : Winning 30 0x29 0x2040000000000200 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xdfb4fff0fff0fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000000400 : Winning 30 0x29 0x2040000000000400 :=
  nodePacked 21 1 false
    [(0x4020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 11 7 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27))))))))))),
    (0xbbbf8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd400050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000001000 : Winning 30 0x29 0x2040000000001000 :=
  nodePacked 48 1 false
    [(0x5f9e7bde7bde6bd6, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8020842084208400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2040000000008000 : Winning 30 0x29 0x2040000000008000 :=
  nodePacked 21 1 false
    [(0x5404000080000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xbbb78ff7f0f7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x10000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47)))))))),
    (0x8000820000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x40000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 16 32 (.force 26 31 (.force 56 11 (.fork 60 22 52)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000002 : Winning 30 0x29 0x2080000000000002 :=
  nodePacked 21 2 false
    [(0x5d0c7bdf7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x4000400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x273002000010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x840080000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000004 : Winning 30 0x29 0x2080000000000004 :=
  nodePacked 21 1 false
    [(0x5047bdefbde3b92, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x4004440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x1273002100010000, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0x4808840000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000010 : Winning 30 0x29 0x2080000000000010 :=
  nodePacked 21 1 false
    [(0x5808030000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x777f8ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000040 : Winning 30 0x29 0x2080000000000040 :=
  nodePacked 21 1 false
    [(0x30000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd808040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000200 : Winning 30 0x29 0x2080000000000200 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xdf74fff0fff0fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000000400 : Winning 30 0x29 0x2080000000000400 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.force 11 7 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.fork 51 17 27))))))))))),
    (0x777f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd808050000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000001000 : Winning 30 0x29 0x2080000000001000 :=
  nodePacked 48 1 false
    [(0x5f5e7bde7bde6bd6, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8020842084208400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2080000000008000 : Winning 30 0x29 0x2080000000008000 :=
  nodePacked 60 1 false
    [(0x6, .force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))))),
    (0xf7ff07fff0f7f50, .force 20 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x8000098000b00080, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x4000060000400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2200000000000004 : Winning 30 0x29 0x2200000000000004 :=
  nodePacked 48 1 false
    [(0x5ddc7bde7bde3b92, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x8000840180210000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0x2004000000, .force 32 16 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [6, 10, 14, 15, 49, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200000040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200400000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2004200000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2008200000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200000002004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200020000004,
     True.intro⟩

public theorem win_29_2200000000000010 : Winning 30 0x29 0x2200000000000010 :=
  nodePacked 63 1 false
    [(0x5ddc7bde7bde7bc6, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0x1802184018400, .force 43 23 (.force 42 21 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x40000200000, .force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))]
    [49, 53] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_8000000700,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_8000000d00,
     True.intro⟩

public theorem win_29_2200000000000040 : Winning 30 0x29 0x2200000000000040 :=
  nodePacked 48 1 false
    [(0x5ddc7bde7bde3b92, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0x800084208400c400, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100210000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))]
    [2, 49, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200000040004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200000042000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200020040000,
     True.intro⟩

public theorem win_29_2200000000000200 : Winning 30 0x29 0x2200000000000200 :=
  nodePacked 41 1 false
    [(0xc0480d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 60 22 (.fork 45 30 33)))))),
    (0xd95f0ffff1ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x400000, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.force 60 30 (.force 40 20 (.force 42 43 (.fork 21 53 63))))))))),
    (0x1000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))]
    [49, 53] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2022000000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_2220000000000020,
     True.intro⟩

public theorem win_29_2200000000000400 : Winning 30 0x29 0x2200000000000400 :=
  nodePacked 48 1 false
    [(0xcd94fff0fff0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))))),
    (0x1048000e000e0000, .force 1 2 (.force 32 16 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.fork 21 53 63)))))))))]
    [1, 2, 49, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200400000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200400000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200400002000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_2000200420000000,
     True.intro⟩

public theorem win_29_2200000000001000 : Winning 30 0x29 0x2200000000001000 :=
  nodePacked 21 1 false
    [(0x59dc7bde7bde6bd6, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x403800184018400, .force 53 37 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8000042000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2220000000001000,
     True.intro⟩

public theorem win_29_2200000000008000 : Winning 30 0x29 0x2200000000008000 :=
  nodePacked 21 1 false
    [(0x4002000002000206, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xddd78ff7d0f7dd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x9000830080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 53 37 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44)))))))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2220000000008000,
     True.intro⟩

public theorem win_29_2202000000000000 : Winning 30 0x29 0x2202000000000000 :=
  nodePacked 53 1 false
    [(0x2, .force 21 37 (.force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38))))))),
    (0x204, .force 37 21 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x95d0, .force 21 37 (.force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0xddddffffffff4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2220000000000000 : Winning 30 0x29 0x2220000000000000 :=
  nodePacked 49 1 false
    [(0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 37 25 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 22 52 60)))))))))),
    (0x3210, .force 1 2 (.force 17 33 (.force 51 34 (.force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))))))),
    (0x8dc0, .force 1 2 (.force 17 33 (.force 51 34 (.force 13 9 (.force 25 37 (.force 21 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0xddddffffffff4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_22009_2000200020000002,
     True.intro⟩

public theorem win_29_2800000000000002 : Winning 30 0x29 0x2800000000000002 :=
  nodePacked 21 2 false
    [(0x51dc7bdefbde7bd4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x222002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000000004 : Winning 30 0x29 0x2800000000000004 :=
  nodePacked 21 1 false
    [(0x13de7bde799e3a92, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x2404140, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xc401840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000000010 : Winning 30 0x29 0x2800000000000010 :=
  nodePacked 21 1 false
    [(0x5088030000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x777f8ffff0fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000000040 : Winning 30 0x29 0x2800000000000040 :=
  nodePacked 21 1 false
    [(0x5088030000d00002, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8ffff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000000200 : Winning 30 0x29 0x2800000000000200 :=
  nodePacked 48 1 false
    [(0xa000e000e0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xd7f4fff0fff0fdd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000000400 : Winning 30 0x29 0x2800000000000400 :=
  nodePacked 21 1 false
    [(0x5008000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x777f8ffff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x80030000d00000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000001000 : Winning 30 0x29 0x2800000000001000 :=
  nodePacked 21 1 false
    [(0x51dc7bdefbde6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x623802104018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2800000000008000 : Winning 30 0x29 0x2800000000008000 :=
  nodePacked 60 1 false
    [(0x300030007646, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x85f7c9b7cdb70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x4208064802480000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000200010 : Winning 30 0x29 0x4000000000200010 :=
  nodePacked 48 1 false
    [(0xc000d000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xbf72ffb0ffd0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000000080210000,
     True.intro⟩

public theorem win_29_4000000000200400 : Winning 30 0x29 0x4000000000200400 :=
  nodePacked 9 1 false
    [(0xbfffffffffdfd9d0, .fork 1 2 13)]
    [1, 2, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229_4000000000200402,
     moveForcesPacked 6 12 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_269_4000000000201404),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229_4000000000202400,
     True.intro⟩

public theorem win_29_4000000000201000 : Winning 30 0x29 0x4000000000201000 :=
  nodePacked 51 1 false
    [(0x7040600470006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xbff0fbf1ff90efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000208000 : Winning 30 0x29 0x4000000000208000 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))))))),
    (0xbff4ffd07bd07fd0, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x3002784070000, .force 1 2 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.force 22 60 (.force 26 30 (.force 45 37 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4008000000200002,
     True.intro⟩

public theorem win_29_4000000004000010 : Winning 30 0x29 0x4000000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xbffffffffbffcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000004000042,
     True.intro⟩

public theorem win_29_4000040000000080 : Winning 30 0x29 0x4000040000000080 :=
  nodePacked 22 1 false
    [(0x3b56, .force 15 10 (.force 60 41 (.force 30 45 (.force 26 18 (.force 37 48 (.force 21 53 (.fork 20 23 40))))))),
    (0x8400, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0xbffffbffffbf4000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001000000000010 : Winning 30 0x29 0x4001000000000010 :=
  nodePacked 21 1 false
    [(0x20000c0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xeeef1ffff0fffc0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x1110000000d00000, .force 1 2 (.force 42 63 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x20000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4008000000000200 : Winning 30 0x29 0x4008000000000200 :=
  nodePacked 21 1 false
    [(0x30000b0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0ffff0ffdd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))),
    (0x8000000000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4020000000000400 : Winning 30 0x29 0x4020000000000400 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))))))),
    (0xbfd4fff0fff0fbd0, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xa000d000b0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))))),
    (0x200040000, .force 32 16 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 26 (.force 42 47 (.force 21 63 (.force 22 52 (.fork 41 60 61)))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4000000420000002,
     True.intro⟩

public theorem win_29_8000000000040002 : Winning 30 0x29 0x8000000000040002 :=
  nodePacked 22 2 false
    [(0x4b100a000b04004, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x10, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 7 56)))))))))),
    (0x40004000000340, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 4 7)))))))))),
    (0x80, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 4 56)))))))))),
    (0x8c00, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 28 44 (.force 16 24 (.force 25 19 (.fork 38 51 54))))))))))),
    (0x7b0eff1fff0b3000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000040004 : Winning 30 0x29 0x8000000000040004 :=
  nodePacked 22 1 false
    [(0x7b0aff0bff0b3002, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x10, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 7 56)))))))))),
    (0x40004000004e40, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 48 56 (.force 26 15 (.fork 16 31 32))))))))),
    (0x80, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 4 56)))))))))),
    (0x100, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 28 (.force 36 12 (.fork 52 4 7)))))))))),
    (0x8000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x4b100b000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1000000200020002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1002000000020002,
     True.intro⟩

public theorem win_29_8000000000040010 : Winning 30 0x29 0x8000000000040010 :=
  nodePacked 60 1 false
    [(0x6bcef0dfff0b7346, .force 20 40 (.force 15 10 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x4310d2000900080, .force 1 2 (.force 13 9 (.force 15 10 (.force 45 30 (.force 61 29 (.fork 41 21 22)))))),
    (0x8c00, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x20000600000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.force 8 56 (.fork 10 11 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000040040 : Winning 30 0x29 0x8000000000040040 :=
  nodePacked 60 1 false
    [(0x6eaedd9dbbbb3312, .force 41 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0xc404, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x111002200000880, .force 1 2 (.force 13 9 (.force 41 22 (.force 61 21 (.force 45 29 (.fork 15 10 30)))))),
    (0x40224044400000, .force 1 2 (.force 9 13 (.force 40 20 (.force 10 15 (.force 8 11 (.force 12 4 (.force 44 28 (.force 36 32 (.fork 24 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000040200 : Winning 30 0x29 0x8000000000040200 :=
  nodePacked 60 1 false
    [(0x8406, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x9d8d9d9bb9b79d0, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))),
    (0x6004262444600000, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x200000000, .force 1 2 (.force 41 22 (.force 21 61 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 48 53)))))))),
    (0x1000000000000, .force 1 2 (.force 41 22 (.force 21 61 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 53)))))))),
    (0x622000000000000, .force 1 2 (.force 41 22 (.force 21 61 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000040400 : Winning 30 0x29 0x8000000000040400 :=
  nodePacked 22 1 false
    [(0x624c104c12087246, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32)))))))),
    (0xdb3edb3edb38990, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 38 54 (.force 37 52 (.force 36 39 (.force 48 26 (.force 32 16 (.force 44 40 (.force 41 35 (.fork 21 53 61)))))))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1000040000020200,
     True.intro⟩

public theorem win_29_8000000000041000 : Winning 30 0x29 0x8000000000041000 :=
  nodePacked 22 1 false
    [(0x6b0ebcdfdf0b6056, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41)))))),
    (0x10000000000b80, .force 2 1 (.force 15 10 (.force 42 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))))),
    (0x8400, .force 2 1 (.force 42 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.fork 32 16 47))))))))),
    (0x4e0030000b00000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.force 32 47 (.fork 48 16 26))))))),
    (0x1002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 54 38 (.force 60 41 (.force 20 40 (.force 51 57 (.force 39 27 (.fork 23 21 55))))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 48 26 (.force 32 16 (.fork 42 47 62)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1000000040028000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_1000200000028000,
     True.intro⟩

public theorem win_29_8000000000048000 : Winning 30 0x29 0x8000000000048000 :=
  nodePacked 60 1 false
    [(0x4000400002206, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 16 32 (.fork 24 12 28))))))))),
    (0x9d859d939995dd0, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0x2423202200220000, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x4200060046400000, .force 1 2 (.force 9 13 (.force 20 40 (.force 12 6 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_10070000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_100e0000000000,
     True.intro⟩

end TicTacToe.Qubic
