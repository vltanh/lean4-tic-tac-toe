module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_8000000400010 : Winning 30 0x29 0x8000000400010 :=
  nodePacked 21 1 false
    [(0x7bd07bdf7b9e7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8405800084018400, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 37 53 (.fork 25 17 49)))))),
    (0x22002000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x40000000000, .force 37 53 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400040 : Winning 30 0x29 0x8000000400040 :=
  nodePacked 21 1 false
    [(0x73167b9e7b9e7b96, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8c81800184018000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20002000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 56 (.fork 1 2 61)))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000400040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48000000400040,
     True.intro⟩

public theorem win_29_8000000400200 : Winning 30 0x29 0x8000000400200 :=
  nodePacked 21 1 false
    [(0x73567bde7b9e79d6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4000400, .force 42 63 (.force 1 2 (.force 41 61 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x8000, .force 1 2 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x8c80800180010000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2000000000, .force 1 2 (.force 10 15 (.force 41 61 (.force 42 63 (.force 26 58 (.force 40 43 (.force 56 11 (.force 8 24 (.force 4 12 (.force 7 6 (.force 60 20 (.force 48 52 (.fork 16 31 32))))))))))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 16 31 (.force 41 56 (.fork 1 2 61))))))),
    (0x21000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000400400 : Winning 30 0x29 0x8000000400400 :=
  nodePacked 21 1 false
    [(0x6202000022006246, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38))))))))),
    (0x9dd5d9dddd9d9990, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x220200020000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 42 63 (.force 37 53 (.force 32 47 (.fork 48 16 26))))))))),
    (0x2000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 41 61 (.force 25 57 (.force 29 17 (.force 42 63 (.force 43 40 (.force 59 8 (.fork 11 15 27))))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.force 32 47 (.fork 48 16 26)))))))))))))]
    [42] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002d_8040000400402),
     True.intro⟩

public theorem win_29_8000000401000 : Winning 30 0x29 0x8000000401000 :=
  nodePacked 21 1 false
    [(0x7bd67b9eb99a6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8401800144058400, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 37 53 (.fork 25 17 49)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x40000000000, .force 15 10 (.force 11 7 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002401000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000401000,
     True.intro⟩

public theorem win_29_8000000800004 : Winning 30 0x29 0x8000000800004 :=
  nodePacked 21 1 false
    [(0x7bd67bdefb5e3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4004440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8400840100010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 60 41 (.force 30 45 (.fork 26 18 48))))))),
    (0x21002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000808004,
     True.intro⟩

public theorem win_29_8000000800010 : Winning 30 0x29 0x8000000800010 :=
  nodePacked 21 1 false
    [(0x7bd67bdefb5e7bc6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800040 : Winning 30 0x29 0x8000000800040 :=
  nodePacked 42 1 false
    [(0x4000000000400406, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.force 44 36 (.fork 35 34 38))))))))),
    (0x777f0ffff0fbb90, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xb8800b0000304000, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800200 : Winning 30 0x29 0x8000000800200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0ffff0ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000800400 : Winning 30 0x29 0x8000000800400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0xff7f0ffff0fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 15 11 (.force 32 47 (.fork 48 16 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000801000 : Winning 30 0x29 0x8000000801000 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd0fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002801000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000801000,
     True.intro⟩

public theorem win_29_8000000808000 : Winning 30 0x29 0x8000000808000 :=
  nodePacked 21 1 false
    [(0xff7f07ff70f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [1, 2, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000808002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000808004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000808000,
     True.intro⟩

public theorem win_29_8000001000200 : Winning 30 0x29 0x8000001000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1fffe0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000002000200 : Winning 30 0x29 0x8000002000200 :=
  nodePacked 41 1 false
    [(0xe2400c0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0xdb7f1bffd0fedd0, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1002000008020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_1002004000020,
     True.intro⟩

public theorem win_29_8000004000002 : Winning 30 0x29 0x8000004000002 :=
  nodePacked 12 2 false
    [(0xfff7fffffbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000004000042,
     True.intro⟩

public theorem win_29_8000004000004 : Winning 30 0x29 0x8000004000004 :=
  nodePacked 6 1 false
    [(0xfff7fffffbffec02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_1000002000082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_1000002000012,
     True.intro⟩

public theorem win_29_8000004000010 : Winning 30 0x29 0x8000004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfff7fffffbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000004000210,
     True.intro⟩

public theorem win_29_8000004000040 : Winning 30 0x29 0x8000004000040 :=
  nodePacked 21 1 false
    [(0x7800000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x777f8fffb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x8080040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000004000200 : Winning 30 0x29 0x8000004000200 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x777f8fffb0ffdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc880010000900000, .force 1 2 (.force 37 53 (.force 15 10 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000004000400 : Winning 30 0x29 0x8000004000400 :=
  nodePacked 12 1 false
    [(0xfbf7fbfffbffe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_8000004000442),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000004000600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8040004000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_408000004000400,
     True.intro⟩

public theorem win_29_8000004001000 : Winning 30 0x29 0x8000004001000 :=
  nodePacked 37 1 false
    [(0x2000000000000006, .force 15 10 (.force 7 11 (.force 6 4 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0xddd5dd9df9ddcdd0, .force 1 2 (.force 13 9 (.force 21 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x202220200022200, .force 15 10 (.force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x20000000200000, .force 15 10 (.force 7 11 (.force 1 2 (.force 22 52 (.force 41 60 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8044000001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8040002001000,
     True.intro⟩

public theorem win_29_8000004008000 : Winning 30 0x29 0x8000004008000 :=
  nodePacked 48 1 false
    [(0xddd0dd19b0904dd0, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61))))))),
    (0x22262266426e0000, .force 1 2 (.force 9 13 (.force 16 32 (.force 12 6 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))))]
    [1, 2, 9, 12, 13, 16, 24, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000008002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000008004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004200008000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202620002_1002022024000000)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_a004000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004000008010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8005000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_800c000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8004008008000,
     True.intro⟩

public theorem win_29_8000008000200 : Winning 30 0x29 0x8000008000200 :=
  nodePacked 21 1 false
    [(0x70000b8000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0xff7f07ff78f7dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 15 10 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008200,
     True.intro⟩

public theorem win_29_8000008000800 : Winning 30 0x29 0x8000008000800 :=
  nodePacked 21 1 false
    [(0x7000038000500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x7f7f07ff78f77d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [15, 43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8080008000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_808000008000800,
     True.intro⟩

public theorem win_29_8000010000200 : Winning 30 0x29 0x8000010000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1ffef0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000002 : Winning 30 0x29 0x8000020000002 :=
  nodePacked 21 2 false
    [(0x7bd67bdf5bde7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000004 : Winning 30 0x29 0x8000020000004 :=
  nodePacked 21 1 false
    [(0x7bd67bdedbde3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4440, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000010 : Winning 30 0x29 0x8000020000010 :=
  nodePacked 21 1 false
    [(0x7bd67bdedbde7bc6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000040 : Winning 30 0x29 0x8000020000040 :=
  nodePacked 21 1 false
    [(0x32400b0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4db7f0ffdf0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000200 : Winning 30 0x29 0x8000020000200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0ffdf0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020000400 : Winning 30 0x29 0x8000020000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777b8ffdf0febd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880450000d01000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000020001000 : Winning 30 0x29 0x8000020001000 :=
  nodePacked 63 1 false
    [(0x30000b0000d00006, .force 15 10 (.force 31 47 (.force 21 42 (.force 26 16 (.fork 37 48 53))))),
    (0x4ff7f0bfdd0fefd0, .force 23 43 (.force 1 2 (.force 21 42 (.force 22 20 (.fork 41 60 61)))))]
    [21, 25, 38, 42] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004600080_1000400200c000),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_4002005000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_8004002004000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_1004002004000,
     True.intro⟩

public theorem win_29_8000020008000 : Winning 30 0x29 0x8000020008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4ff7f07fd70f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90000d0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 12 8 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000028008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008020008000,
     True.intro⟩

public theorem win_29_8000040000002 : Winning 30 0x29 0x8000040000002 :=
  nodePacked 21 2 false
    [(0x7bd67bdf3bde7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040000004 : Winning 30 0x29 0x8000040000004 :=
  nodePacked 21 1 false
    [(0x73567bde3bde7bd2, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x20002000000400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x880000080000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040000010 : Winning 30 0x29 0x8000040000010 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1ffbf0fffc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040000040 : Winning 30 0x29 0x8000040000040 :=
  nodePacked 21 1 false
    [(0x5000430000d04006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777b8ffbf0fbf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8880040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040000200 : Winning 30 0x29 0x8000040000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1ffbf0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040000400 : Winning 30 0x29 0x8000040000400 :=
  nodePacked 21 1 false
    [(0x4006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777b8ffbf0fbbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880450000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000040001000 : Winning 30 0x29 0x8000040001000 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1bfbd0fefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000042001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004040001000,
     True.intro⟩

public theorem win_29_8000040008000 : Winning 30 0x29 0x8000040008000 :=
  nodePacked 60 1 false
    [(0x2206, .force 22 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x8dd5d95d91995dd0, .force 41 22 (.force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x6222262226660000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_100124000000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_100024800000000,
     True.intro⟩

public theorem win_29_8000080000200 : Winning 30 0x29 0x8000080000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f1ff7f0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000002 : Winning 30 0x29 0x8000100000002 :=
  nodePacked 21 2 false
    [(0x7bd67bde7bde7bd4, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.force 47 31 (.fork 23 39 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000004 : Winning 30 0x29 0x8000100000004 :=
  nodePacked 21 1 false
    [(0x7bd07bde7bde3b92, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4040, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8407840084010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 47 31 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000010 : Winning 30 0x29 0x8000100000010 :=
  nodePacked 21 1 false
    [(0x7bd67bde7bde7bc6, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000040 : Winning 30 0x29 0x8000100000040 :=
  nodePacked 41 1 false
    [(0xc2400d0000a00002, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x4, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0x2db7f0feff1fff90, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 10 15 (.force 1 2 (.force 9 13 (.force 11 8 (.force 26 56 (.force 21 61 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000200 : Winning 30 0x29 0x8000100000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0xff7f0feff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100000400 : Winning 30 0x29 0x8000100000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8feff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000100001000 : Winning 30 0x29 0x8000100001000 :=
  nodePacked 21 1 false
    [(0x7bd67b9e79de6bd6, .force 15 10 (.force 37 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000102001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004100001000,
     True.intro⟩

public theorem win_29_8000100008000 : Winning 30 0x29 0x8000100008000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ef78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000108008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008100008000,
     True.intro⟩

public theorem win_29_8000200000200 : Winning 30 0x29 0x8000200000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f1fdff0ffdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000400000002 : Winning 30 0x29 0x8000400000002 :=
  nodePacked 21 2 false
    [(0x7bd67bdafbde7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000400000004 : Winning 30 0x29 0x8000400000004 :=
  nodePacked 21 1 false
    [(0x73527bda7bda7bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))))),
    (0x8c01840184010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa0002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 26 56 (.fork 31 16 47)))))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c000400000004,
     True.intro⟩

public theorem win_29_8000400000040 : Winning 30 0x29 0x8000400000040 :=
  nodePacked 42 1 false
    [(0x50000b0000d00006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2ff7f0fbff0fff90, .force 63 21 (.force 43 23 (.force 41 40 (.force 2 1 (.fork 22 60 62))))),
    (0x8000000000200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000400000200 : Winning 30 0x29 0x8000400000200 :=
  nodePacked 21 1 false
    [(0x7bd67bdafbde70d6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018d00, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000400000400 : Winning 30 0x29 0x8000400000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8fbff0ffbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000400001000 : Winning 30 0x29 0x8000400001000 :=
  nodePacked 21 1 false
    [(0x7bd67b9af9de6bd6, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000402001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004400001000,
     True.intro⟩

public theorem win_29_8000400008000 : Winning 30 0x29 0x8000400008000 :=
  nodePacked 21 1 false
    [(0x2004000000040006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff3f07bf78b7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000408008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008400008000,
     True.intro⟩

public theorem win_29_8000800000002 : Winning 30 0x29 0x8000800000002 :=
  nodePacked 21 2 false
    [(0x7bd67bd6fbde7bd4, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840104010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000800000004 : Winning 30 0x29 0x8000800000004 :=
  nodePacked 21 1 false
    [(0x7bd67bd6fbde3b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0x20002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000800000010 : Winning 30 0x29 0x8000800000010 :=
  nodePacked 41 1 false
    [(0xa8800d0000300006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x4777f0f7ff8fffc0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000800000040 : Winning 30 0x29 0x8000800000040 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8f7ff0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000800000200 : Winning 30 0x29 0x8000800000200 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0f7ff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000800000400 : Winning 30 0x29 0x8000800000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.fork 40 20 43)))))))),
    (0xff7f0f7ff8fbb90, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
