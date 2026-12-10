module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_8000000000480 : Winning 30 0x29 0x8000000000480 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x2777f8ffff0ffb50, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000500 : Winning 30 0x29 0x8000000000500 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 15 26 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x2777f8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x5880050000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 18 48 (.force 49 17 (.fork 13 9 25))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000d00,
     True.intro⟩

public theorem win_29_8000000000600 : Winning 30 0x29 0x8000000000600 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23))))))))))),
    (0x777f8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd880050000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [8, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000700,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000e00,
     True.intro⟩

public theorem win_29_8000000000802 : Winning 30 0x29 0x8000000000802 :=
  nodePacked 37 2 false
    [(0x7bd67bdf7bde70d4, .force 21 53 (.force 63 42 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x401800084018700, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x200000, .force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.force 6 4 (.force 9 12 (.force 38 54 (.force 57 25 (.force 44 35 (.force 36 39 (.fork 32 16 40))))))))))))),
    (0x40000000000, .force 15 10 (.force 21 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8020000000000000, .force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 32 16 (.force 42 47 (.force 40 43 (.fork 60 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000804 : Winning 30 0x29 0x8000000000804 :=
  nodePacked 21 1 false
    [(0x73567bde7bde73d2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x20002000000400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.fork 38 54 55))))))))),
    (0x401800184018000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x40000000000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45))))))))),
    (0x8880000000000000, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 33 18 (.force 41 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000810 : Winning 30 0x29 0x8000000000810 :=
  nodePacked 21 1 false
    [(0x38800b0000500006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x4777f0ffff8ff7c0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000840 : Winning 30 0x29 0x8000000000840 :=
  nodePacked 21 1 false
    [(0x7000030000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x777f8ffff0ff790, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000900 : Winning 30 0x29 0x8000000000900 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xff7f0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000200, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000d00,
     True.intro⟩

public theorem win_29_8000000000a00 : Winning 30 0x29 0x8000000000a00 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xff7f0ffff8ff0d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000100, .force 10 15 (.force 2 1 (.force 6 14 (.force 7 4 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000e00,
     True.intro⟩

public theorem win_29_8000000000c00 : Winning 30 0x29 0x8000000000c00 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x777f8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x5880050000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 18 48 (.force 49 17 (.fork 13 9 25))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 41 60 61)))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000d00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000e00,
     True.intro⟩

public theorem win_29_8000000001080 : Winning 30 0x29 0x8000000001080 :=
  nodePacked 21 1 false
    [(0x7bd67b9ef9de6b56, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001080,
     True.intro⟩

public theorem win_29_8000000001100 : Winning 30 0x29 0x8000000001100 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd8feed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001100,
     True.intro⟩

public theorem win_29_8000000001200 : Winning 30 0x29 0x8000000001200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 63 42 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0xff7f1bffd0fedd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001200,
     True.intro⟩

public theorem win_29_8000000001800 : Winning 30 0x29 0x8000000001800 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f0bffd8fe7d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000001800,
     True.intro⟩

public theorem win_29_8000000002002 : Winning 30 0x29 0x8000000002002 :=
  nodePacked 6 2 false
    [(0xfff7ffffffffcc04, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_1000000004084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_1000000004014,
     True.intro⟩

public theorem win_29_8000000002004 : Winning 30 0x29 0x8000000002004 :=
  nodePacked 21 1 false
    [(0x7bd67bdefbde1b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8040, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0x4400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002010 : Winning 30 0x29 0x8000000002010 :=
  nodePacked 21 1 false
    [(0x7bd67bdf7bde5bc6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002040 : Winning 30 0x29 0x8000000002040 :=
  nodePacked 21 1 false
    [(0x5880030000d00002, .force 63 42 (.force 37 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x2777f8ffff0fdf90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002080 : Winning 30 0x29 0x8000000002080 :=
  nodePacked 21 1 false
    [(0x7bd67bdefbde5b56, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421802104018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002100 : Winning 30 0x29 0x8000000002100 :=
  nodePacked 21 1 false
    [(0x5880030000d00006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x2777f8ffff0fded0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002200 : Winning 30 0x29 0x8000000002200 :=
  nodePacked 21 1 false
    [(0x70000b0000d00006, .force 37 53 (.force 63 42 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0xff7f0ffff0fddd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000002400 : Winning 30 0x29 0x8000000002400 :=
  nodePacked 21 1 false
    [(0x800000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8ffff0fdbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x5000010000d00000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))),
    (0x8080000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000004200 : Winning 30 0x29 0x8000000004200 :=
  nodePacked 21 1 false
    [(0x32400b0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4db7f0ffff0fbdd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000004800 : Winning 30 0x29 0x8000000004800 :=
  nodePacked 21 1 false
    [(0x73567bde7bde33d6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x421802184018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8880040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000006000 : Winning 30 0x29 0x8000000006000 :=
  nodePacked 12 1 false
    [(0xfff7ffffffff8c06, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000006010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000006040,
     True.intro⟩

public theorem win_29_8000000008080 : Winning 30 0x29 0x8000000008080 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xff7f17ff70f7f50, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008080,
     True.intro⟩

public theorem win_29_8000000008100 : Winning 30 0x29 0x8000000008100 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f7ed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008100,
     True.intro⟩

public theorem win_29_8000000008200 : Winning 30 0x29 0x8000000008200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f7dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8000000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.force 60 22 (.force 56 52 (.fork 26 11 31)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008200,
     True.intro⟩

public theorem win_29_8000000008800 : Winning 30 0x29 0x8000000008800 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78f77d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000008800,
     True.intro⟩

public theorem win_29_800000000a000 : Winning 30 0x29 0x800000000a000 :=
  nodePacked 12 1 false
    [(0xfff7ff7ff7ff4c06, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000a010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000a040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000a080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000a100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000000a200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000800a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800800000a000,
     True.intro⟩

public theorem win_29_8000000010002 : Winning 30 0x29 0x8000000010002 :=
  nodePacked 21 2 false
    [(0xef07fcdfff0e7054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000080, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1070002000500000, .force 15 10 (.force 63 42 (.force 23 43 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))),
    (0x30000800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000010004 : Winning 30 0x29 0x8000000010004 :=
  nodePacked 21 1 false
    [(0xef07fcdfff0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4340, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x20002000000080, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))),
    (0x40000000000c00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x90000000d00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45))))))))),
    (0x1000030000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000010010 : Winning 30 0x29 0x8000000010010 :=
  nodePacked 41 1 false
    [(0xe0000c0000b00006, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0xff7f1ffff0effc0, .force 1 2 (.force 21 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000010040 : Winning 30 0x29 0x8000000010040 :=
  nodePacked 41 1 false
    [(0xe2400d0000a00002, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x4, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xdb7f0ffff1eff90, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0x1000000000400000, .force 10 15 (.force 1 2 (.force 9 13 (.force 11 8 (.force 26 56 (.force 42 58 (.fork 21 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000010200 : Winning 30 0x29 0x8000000010200 :=
  nodePacked 41 1 false
    [(0xe0000c0000b00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0xff7f1ffff0efdd0, .force 1 2 (.force 21 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000010400 : Winning 30 0x29 0x8000000010400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8ffff0efbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000011000 : Winning 30 0x29 0x8000000011000 :=
  nodePacked 21 1 false
    [(0xe0000c0000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xff7f1bffd0eefd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x1000000000500000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x20000800000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000011000,
     True.intro⟩

public theorem win_29_8000000018000 : Winning 30 0x29 0x8000000018000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f17ff70e7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000018000,
     True.intro⟩

public theorem win_29_8000000020002 : Winning 30 0x29 0x8000000020002 :=
  nodePacked 21 2 false
    [(0x7fd07bdd7bdc7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8005840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000200020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_a000000020002,
     True.intro⟩

public theorem win_29_8000000020004 : Winning 30 0x29 0x8000000020004 :=
  nodePacked 21 1 false
    [(0x73567bde7bd07bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))))),
    (0x8c018401840d0000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa0002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 26 56 (.fork 31 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000020040 : Winning 30 0x29 0x8000000020040 :=
  nodePacked 21 1 false
    [(0x32400b0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4db7f0ffff0dff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000020200 : Winning 30 0x29 0x8000000020200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xff7f1ffff0dfdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000020400 : Winning 30 0x29 0x8000000020400 :=
  nodePacked 21 1 false
    [(0x2000200000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2775f8fdff0dfbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000021000 : Winning 30 0x29 0x8000000021000 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0xff7f0bffd8defd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.fork 41 60 61))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000021000,
     True.intro⟩

public theorem win_29_8000000028000 : Winning 30 0x29 0x8000000028000 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff7f07ff78d7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000028000,
     True.intro⟩

public theorem win_29_8000000040002 : Winning 30 0x29 0x8000000040002 :=
  nodePacked 21 2 false
    [(0x7bd67bdf7bda7bd4, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8401840084010000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000040004 : Winning 30 0x29 0x8000000040004 :=
  nodePacked 21 1 false
    [(0x73527bda7bd07bd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xa0002000008000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 29 46 (.fork 25 17 57))))))))),
    (0x8c018401840b0000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400040004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_c000000040004,
     True.intro⟩

public theorem win_29_8000000040010 : Winning 30 0x29 0x8000000040010 :=
  nodePacked 21 1 false
    [(0x7bd67bdf7bda7bc6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000040040 : Winning 30 0x29 0x8000000040040 :=
  nodePacked 42 1 false
    [(0x70000b0000c00006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xff7f0ffff1bff90, .force 63 21 (.force 2 1 (.force 43 23 (.force 22 62 (.fork 41 40 60))))),
    (0x8000000000200000, .force 2 1 (.force 15 10 (.force 7 11 (.force 22 62 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000040200 : Winning 30 0x29 0x8000000040200 :=
  nodePacked 21 1 false
    [(0x7bd67bdf7bda70d6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018d00, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000040400 : Winning 30 0x29 0x8000000040400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x2777f8ffff0bfbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd880050000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000041000 : Winning 30 0x29 0x8000000041000 :=
  nodePacked 21 1 false
    [(0x7bd67b9f79da6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421802084018400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000002041000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000041000,
     True.intro⟩

public theorem win_29_8000000048000 : Winning 30 0x29 0x8000000048000 :=
  nodePacked 21 1 false
    [(0x2004000400000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xff3f17bf70b7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 8 12 (.force 23 20 (.fork 55 38 39)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8008000048000,
     True.intro⟩

public theorem win_29_8000000080200 : Winning 30 0x29 0x8000000080200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0xff7f1ffff07fdd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100200 : Winning 30 0x29 0x8000000100200 :=
  nodePacked 41 1 false
    [(0xc2400d0000a00006, .force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.fork 22 30 60)))))),
    (0x2db7f0ffff0ffdd0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x1000000000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000200002 : Winning 30 0x29 0x8000000200002 :=
  nodePacked 12 2 false
    [(0xdff7fdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_8000000200412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8020000200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080000000200010,
     True.intro⟩

public theorem win_29_8000000200004 : Winning 30 0x29 0x8000000200004 :=
  nodePacked 12 1 false
    [(0xfff7ffffffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200044,
     True.intro⟩

public theorem win_29_8000000200010 : Winning 30 0x29 0x8000000200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff77ffbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9029_8000000200412),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_88000000200010,
     True.intro⟩

public theorem win_29_8000000200040 : Winning 30 0x29 0x8000000200040 :=
  nodePacked 48 1 false
    [(0xeef6ddddbb9b3312, .force 15 10 (.force 26 37 (.force 18 33 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x22004400080, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))),
    (0x800, .force 2 1 (.force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 22 60 (.force 7 52 (.force 42 62 (.fork 32 16 47))))))))),
    (0x1000200240044000, .force 15 10 (.force 2 1 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x100000000000000, .force 33 18 (.force 15 10 (.force 7 11 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))]
    [2, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_248004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_400248000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000248000,
     True.intro⟩

public theorem win_29_8000000200200 : Winning 30 0x29 0x8000000200200 :=
  nodePacked 12 1 false
    [(0xfff7ffffffdf6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x800, .force 10 15 (.force 4 8 (.force 6 7 (.fork 2 1 14))))]
    [4, 6, 7, 8, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200300,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000208200,
     True.intro⟩

public theorem win_29_8000000200400 : Winning 30 0x29 0x8000000200400 :=
  nodePacked 12 1 false
    [(0xfff7ffffffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000200600,
     True.intro⟩

public theorem win_29_8000000201000 : Winning 30 0x29 0x8000000201000 :=
  nodePacked 48 1 false
    [(0xeef6dd9db99b6356, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 11 7 (.fork 41 56 60)))))),
    (0x1100220040400080, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 15 10 (.fork 37 25 26)))))),
    (0x800, .force 1 2 (.force 33 18 (.force 49 17 (.force 15 10 (.force 37 26 (.fork 13 9 25)))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47)))))))]
    [10, 15, 25, 26, 37, 38] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000400208000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_9000000208000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1002000208000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2101b_1004000208104)),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000002208000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_1000004208000,
     True.intro⟩

public theorem win_29_8000000208000 : Winning 30 0x29 0x8000000208000 :=
  nodePacked 12 1 false
    [(0xfff7ff7ff7df6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000008208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8008000208000,
     True.intro⟩

public theorem win_29_8000000400004 : Winning 30 0x29 0x8000000400004 :=
  nodePacked 12 1 false
    [(0xbff7fbffffbfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 42, 62] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_1000004000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8040000400004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1800000002000100,
     True.intro⟩

end TicTacToe.Qubic
