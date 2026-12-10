module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_20000e000000000 : Winning 29 0x200029 0x20000e000000000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfdffff0fffdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200044400000000 : Winning 29 0x200029 0x200044400000000 :=
  nodePacked 46 1 false
    [(0x4000000003306, .force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))),
    (0x400c4d0, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0xfdfbbbbbfbdf0800, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200444000000000 : Winning 29 0x200029 0x200444000000000 :=
  nodePacked 34 1 false
    [(0x6, .force 51 17 (.force 35 19 (.force 33 32 (.force 37 53 (.force 15 10 (.fork 48 18 26)))))),
    (0xfdf2bbb0fbd1bfd0, .force 2 1 (.force 18 50 (.force 33 48 (.force 51 17 (.fork 35 19 32))))),
    (0xd000b040e4000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_201000001001000 : Winning 29 0x200029 0x201000001001000 :=
  nodePacked 36 1 false
    [(0xb0000f0010d10002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4dfef0efee0eefd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_201001000001000 : Winning 29 0x200029 0x201001000001000 :=
  nodePacked 24 1 false
    [(0x2026222022022206, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x59d0ddcfdcddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x8408000000000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_204004004000000 : Winning 29 0x200029 0x204004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfdfbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_208000002001000 : Winning 29 0x200029 0x208000002001000 :=
  nodePacked 38 1 false
    [(0xed37fdbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008dd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 35 (.force 40 20 (.force 36 32 (.fork 37 39 53)))))))]
    [9, 41, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_888004002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8808004002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_808004002000100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_808044002000000,
     True.intro⟩

public theorem win_200029_208004000001000 : Winning 29 0x200029 0x208004000001000 :=
  nodePacked 25 1 false
    [(0x2000220020022206, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xcdb7ddbfddddcdd0, .force 29 17 (.force 1 2 (.force 13 9 (.fork 61 41 45))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1240020000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1048020000000008,
     True.intro⟩

public theorem win_200029_208020000000200 : Winning 29 0x200029 0x208020000000200 :=
  nodePacked 25 1 false
    [(0x22002220022006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 26 24 (.fork 31 16 47))))))),
    (0xed95fdddddddddd0, .force 1 2 (.force 17 29 (.force 37 53 (.fork 49 13 33))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1240004000000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1048004000000040,
     True.intro⟩

public theorem win_200029_220000000008002 : Winning 29 0x200029 0x220000000008002 :=
  nodePacked 17 2 false
    [(0xddd5bbbbdddd6c04, .force 51 34 (.force 25 29 (.force 12 38 (.force 6 9 (.fork 4 7 8))))),
    (0x220013d0, .force 51 34 (.force 19 35 (.force 16 18 (.force 63 42 (.force 23 43 (.fork 31 26 27)))))),
    (0x8000400000000, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 27))))))),
    (0x444000000000, .force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))]
    [49, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_8200020002002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_2008200020000002,
     True.intro⟩

public theorem win_200029_220000000008004 : Winning 29 0x200029 0x220000000008004 :=
  nodePacked 61 1 false
    [(0xddff0ffff0f7fd2, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0xd000090000d00000, .force 1 41 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x40000000000, .force 1 41 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 33 49 (.force 48 18 (.force 36 24 (.force 32 16 (.force 40 44 (.fork 20 52 60)))))))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_20440000c_3040040000002,
     True.intro⟩

public theorem win_200029_222000000001000 : Winning 29 0x200029 0x222000000001000 :=
  nodePacked 61 1 false
    [(0x20000000002, .force 63 42 (.force 60 62 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.fork 23 39 43))))))),
    (0x4, .force 41 1 (.force 60 22 (.fork 63 42 62))),
    (0xddddfdffffdfefd0, .fork 1 2 41)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_222000000008000 : Winning 29 0x200029 0x222000000008000 :=
  nodePacked 61 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0xddddfdffffdf7fd0, .fork 1 2 41),
    (0x20000000000, .force 1 2 (.force 63 42 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 29 46 (.fork 25 17 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_248000000000004 : Winning 29 0x200029 0x248000000000004 :=
  nodePacked 60 1 false
    [(0xedb7fcffff0fffd2, .force 20 40 (.fork 22 23 41)),
    (0x30000d00000, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_248000000000400 : Winning 29 0x200029 0x248000000000400 :=
  nodePacked 60 1 false
    [(0xedb7fcffff0ffbd6, .force 20 40 (.fork 22 23 41)),
    (0x10000d00000, .force 1 2 (.force 61 41 (.fork 63 42 62))),
    (0x20000000000, .force 20 40 (.force 23 22 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_248000000001000 : Winning 29 0x200029 0x248000000001000 :=
  nodePacked 60 1 false
    [(0x2000020000400006, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xcdb7fdbffd9fefd0, .force 1 2 (.fork 41 22 61))]
    [25, 38] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_4004002005000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200003_c004002004000,
     True.intro⟩

public theorem win_200029_400000000070000 : Winning 29 0x200029 0x400000000070000 :=
  nodePacked 19 1 false
    [(0x7bf7737773507bd6, .force 51 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x80088c888c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000000000b0000 : Winning 29 0x200029 0x4000000000b0000 :=
  nodePacked 18 1 false
    [(0xfbdefbddfbd07bd6, .force 15 10 (.force 37 53 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x40000000000, .force 48 33 (.force 37 53 (.fork 15 10 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000004000012 : Winning 29 0x200029 0x400000004000012 :=
  nodePacked 22 2 false
    [(0x7beff3effb0ffbc4, .force 23 20 (.fork 63 42 43)),
    (0x400, .force 42 63 (.force 20 23 (.fork 60 40 41))),
    (0x900000, .force 15 10 (.force 42 63 (.force 7 11 (.fork 37 52 53)))),
    (0x80100c1000000000, .force 10 15 (.force 20 23 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_408000002001000 : Winning 29 0x200029 0x408000002001000 :=
  nodePacked 38 1 false
    [(0x7377ffbffddf6306, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x8880000000008cd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 44 35 (.force 40 20 (.force 36 32 (.fork 37 39 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_408000008008000 : Winning 29 0x200029 0x408000008008000 :=
  nodePacked 39 1 false
    [(0x70000f0000500006, .force 37 53 (.force 38 36 (.force 4 55 (.force 6 7 (.fork 12 8 9))))),
    (0xbf7f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_408004000001000 : Winning 29 0x200029 0x408004000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 42 63 (.force 37 53 (.force 48 26 (.fork 32 16 47))))),
    (0xd9f7fdbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_408008000008000 : Winning 29 0x200029 0x408008000008000 :=
  nodePacked 27 1 false
    [(0x2206, .force 63 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 33 48 (.fork 41 45 60))))))))),
    (0xc9d5dd5d95dd5dd0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x3222222262020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420000000000202 : Winning 29 0x200029 0x420000000000202 :=
  nodePacked 48 2 false
    [(0xfbdeffde7bde79d4, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 15 10 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420000000000204 : Winning 29 0x200029 0x420000000000204 :=
  nodePacked 48 1 false
    [(0xfbdeffde7bde79d2, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 15 10 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420000000001004 : Winning 29 0x200029 0x420000000001004 :=
  nodePacked 48 1 false
    [(0xfbdeffde7bde6bd2, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 32 16 (.force 42 63 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 61 41 (.fork 29 25 45))))))))),
    (0x180010000, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 15 10 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420000000800002 : Winning 29 0x200029 0x420000000800002 :=
  nodePacked 48 2 false
    [(0xfbdeffde7b5e7bd4, .force 16 32 (.force 15 10 (.fork 26 31 37))),
    (0x2004008400, .force 32 16 (.force 33 18 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))),
    (0x180010000, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_420040000001000 : Winning 29 0x200029 0x420040000001000 :=
  nodePacked 48 1 false
    [(0xfbde7bde7bde6bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x100018000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 13 9 (.force 61 41 (.fork 29 25 45))))))),
    (0x802084000000, .force 10 15 (.force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_1440420000000,
     True.intro⟩

public theorem win_200029_444002000000000 : Winning 29 0x200029 0x444002000000000 :=
  nodePacked 62 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3bbbfbdfff9fffd0, .force 2 1 (.fork 42 22 63)),
    (0x8000040000400000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_444800000000000 : Winning 29 0x200029 0x444800000000000 :=
  nodePacked 62 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3bbb7bffff9fffd0, .force 2 1 (.fork 42 22 63)),
    (0x8000040000400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_464000000000000 : Winning 29 0x200029 0x464000000000000 :=
  nodePacked 62 1 false
    [(0x1000000000006, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 61)))),
    (0x3b0afbffff9fffd0, .force 2 1 (.fork 42 22 63)),
    (0x40000400000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [52, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_20440c000_2000000022202,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_20440c000_2000000022022,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_20440c000_2002000022002,
     True.intro⟩

public theorem win_200029_700000000008000 : Winning 29 0x200029 0x700000000008000 :=
  nodePacked 59 1 false
    [(0x2003200202022206, .force 63 42 (.force 55 51 (.force 38 4 (.force 23 43 (.force 39 7 (.fork 37 36 53)))))),
    (0x50dcddddfddd5dd0, .force 1 2 (.force 41 61 (.force 13 9 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))),
    (0x8020022000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 42 (.force 17 29 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_700000000010000 : Winning 29 0x200029 0x700000000010000 :=
  nodePacked 59 1 false
    [(0x70fff3fff35e7356, .force 15 10 (.force 11 7 (.force 43 27 (.fork 63 23 42)))),
    (0x8000c808c80, .force 42 63 (.force 8 25 (.force 12 4 (.force 9 6 (.fork 1 2 13))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800000000070000 : Winning 29 0x200029 0x800000000070000 :=
  nodePacked 19 1 false
    [(0x77f7737777507bd6, .force 51 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x80088c8888808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000000b0000 : Winning 29 0x200029 0x8000000000b0000 :=
  nodePacked 18 1 false
    [(0xf7deffddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800004004004000 : Winning 29 0x200029 0x800004004004000 :=
  nodePacked 50 1 false
    [(0x400006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0x4100200000bf50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf7baff9ffb9f0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800040000000180 : Winning 29 0x200029 0x800040000000180 :=
  nodePacked 25 1 false
    [(0x2222002000002206, .force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 60 41 (.fork 20 23 40)))))),
    (0xd5ddfbdffddfdc50, .force 37 53 (.force 13 49 (.fork 1 2 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_804004004000000 : Winning 29 0x200029 0x804004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 6 9 (.fork 4 7 8)))),
    (0xf7fbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_808000008000800 : Winning 29 0x200029 0x808000008000800 :=
  nodePacked 43 1 false
    [(0x77f7f37ff75f77d6, .fork 63 23 42),
    (0x800000, .force 15 10 (.force 2 1 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0x8000000000, .force 15 10 (.force 2 1 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 42)))))),
    (0x40000000000, .force 15 10 (.force 2 1 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 23 47))))))]
    [15, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_a000000020003,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_b000000020002,
     True.intro⟩

public theorem win_200029_840040002000000 : Winning 29 0x200029 0x840040002000000 :=
  nodePacked 8 1 false
    [(0xf7bffbfffddf6086, .force 10 15 (.force 12 4 (.fork 9 6 11))),
    (0x9e50, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00000000008000 : Winning 29 0x200029 0xb00000000008000 :=
  nodePacked 58 1 false
    [(0x70defbdffbdf7fd6, .force 53 37 (.fork 63 42 48)),
    (0x21002004000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b00000000010000 : Winning 29 0x200029 0xb00000000010000 :=
  nodePacked 58 1 false
    [(0x70defbdfffdeffd6, .force 53 37 (.fork 63 42 48)),
    (0x8021042000000000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d00000000008000 : Winning 29 0x200029 0xd00000000008000 :=
  nodePacked 57 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 61 49 (.fork 60 41 62)))))),
    (0xd0fffdfffddf5dd0, .force 1 2 (.force 41 61 (.fork 9 13 25))),
    (0x2002200, .force 1 2 (.force 53 37 (.fork 61 41 49))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 42 63 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d00000000010000 : Winning 29 0x200029 0xd00000000010000 :=
  nodePacked 57 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xd0ddfddfffdeffd0, .force 1 2 (.force 53 37 (.fork 61 41 49))),
    (0x2022022000000000, .force 1 2 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00000000008000 : Winning 29 0x200029 0xe00000000008000 :=
  nodePacked 56 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 52 7 (.fork 60 41 48)))))),
    (0xddf0ffff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x90000d0000500000, .force 1 2 (.force 53 37 (.force 41 61 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 11 10 26))))))),
    (0x2000020000000000, .force 53 37 (.force 63 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 23 43 (.force 40 24 (.fork 20 22 60))))))))),
    (0x4022000000000000, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e00000000010000 : Winning 29 0x200029 0xe00000000010000 :=
  nodePacked 56 1 false
    [(0xf0def9dff9de7156, .force 15 10 (.force 11 7 (.force 26 41 (.fork 37 48 53)))),
    (0x1002006008e80, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20060000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000014001000 : Winning 29 0x200029 0x1000000014001000 :=
  nodePacked 44 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))),
    (0xcdddcddfc9ddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x222202022022200, .force 1 2 (.force 15 10 (.force 41 61 (.force 38 35 (.force 4 55 (.fork 7 6 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000040028000 : Winning 29 0x200029 0x1000000040028000 :=
  nodePacked 45 1 false
    [(0x2000000020002206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xcfffddff9fdd5dd0, .force 1 2 (.force 61 41 (.fork 13 9 29))),
    (0x20000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 29 61 (.force 63 42 (.force 12 46 (.force 4 8 (.force 38 55 (.fork 25 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000000044008000 : Winning 29 0x200029 0x1000000044008000 :=
  nodePacked 45 1 false
    [(0x2000000020002206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xcffedddf9b9b5dd0, .force 1 2 (.force 13 9 (.fork 61 29 41))),
    (0x1020000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.fork 29 17 61)))))]
    [18, 22, 37] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10440000c_8000842080000000,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10440000c_8000842000008000,
     transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_10440000c_8000842000000001,
     True.intro⟩

public theorem win_200029_1000002004008000 : Winning 29 0x200029 0x1000002004008000 :=
  nodePacked 48 1 false
    [(0x2000000000006, .force 42 63 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0xeff4dfd0bb907fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x8000900090000, .force 1 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))),
    (0x600460000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 4 8 (.fork 38 51 55)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_1048004002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_1208004002000000,
     True.intro⟩

public theorem win_200029_1000004004004000 : Winning 29 0x200029 0x1000004004004000 :=
  nodePacked 50 1 false
    [(0x20000003646, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0x500040000008990, .force 1 2 (.force 37 53 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0xeafbf9bffbdf0000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000100004001000 : Winning 29 0x200029 0x1000100004001000 :=
  nodePacked 28 1 false
    [(0x2202200022022206, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xcdddcddfc9ddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20002000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 25 19 (.force 29 17 (.force 31 30 (.fork 15 10 47))))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 19 22 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000200000028000 : Winning 29 0x200029 0x1000200000028000 :=
  nodePacked 30 1 false
    [(0x6bde50dc3b087fd6, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 18 (.force 16 31 (.fork 48 32 58))))))),
    (0x4218d2384d50000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61))))))),
    (0x8000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 52 20 (.force 48 24 (.force 18 33 (.fork 22 7 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000200004008000 : Winning 29 0x200029 0x1000200004008000 :=
  nodePacked 30 1 false
    [(0x6a0ed01fbb0f7b06, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1040000400450, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 35 19 (.force 38 12 (.fork 41 44 61))))))))),
    (0x8010000000000080, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))))),
    (0x5e00bc000900000, .force 2 1 (.force 42 63 (.force 62 22 (.force 14 46 (.force 6 10 (.force 4 7 (.fork 12 8 9)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610801_101020004008000,
     True.intro⟩

public theorem win_200029_1004004004000000 : Winning 29 0x200029 0x1004004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xeffbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1008000002001000 : Winning 29 0x200029 0x1008000002001000 :=
  nodePacked 38 1 false
    [(0xed37efbfeddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000000bd0, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 4 55 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 6 7 54)))))]
    [28, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8044402000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8444002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_8044002000100,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_808044002000000,
     True.intro⟩

public theorem win_200029_1008000010001000 : Winning 29 0x200029 0x1008000010001000 :=
  nodePacked 44 1 false
    [(0x69966b9f69de6bd6, .force 63 42 (.force 15 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8400840084018400, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x21002000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 41 61 (.force 38 35 (.fork 4 6 55))))))]
    [25, 38, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_8001000000210001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_8001040000010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_8401000000010001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_100408048_8021000000010001,
     True.intro⟩

public theorem win_200029_1008004000001000 : Winning 29 0x200029 0x1008004000001000 :=
  nodePacked 25 1 false
    [(0x2000220020022206, .force 15 10 (.force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0xcdb7cdbfcdddcdd0, .force 1 2 (.force 13 9 (.force 29 17 (.fork 61 41 45))))]
    [28, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1008020000080008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1008020800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1208020000000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1048020000000008,
     True.intro⟩

public theorem win_200029_1008100000001000 : Winning 29 0x200029 0x1008100000001000 :=
  nodePacked 28 1 false
    [(0x69966b9ee9de6bd6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400840104018400, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x21002000000000, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [25, 38, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_1008000800400008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_1008020800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_1208000800000008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_281021_1048000800000008,
     True.intro⟩

public theorem win_200029_1011000000000010 : Winning 29 0x200029 0x1011000000000010 :=
  nodePacked 56 1 false
    [(0x2000002000000006, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x440ccc0, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0xceeefdcffb8f3300, .force 1 2 (.force 15 10 (.force 11 7 (.fork 41 26 61)))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 42 63 (.force 10 15 (.force 8 11 (.force 59 25 (.fork 58 26 57)))))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_10000000d0001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_10000000b0001,
     True.intro⟩

public theorem win_200029_1011000000040000 : Winning 29 0x200029 0x1011000000040000 :=
  nodePacked 56 1 false
    [(0x6aee79de7b9a7356, .force 63 42 (.force 15 10 (.force 31 47 (.force 11 7 (.fork 26 16 41))))),
    (0x8400862184410080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x8c00, .force 1 2 (.force 37 53 (.force 41 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1048000000000004 : Winning 29 0x200029 0x1048000000000004 :=
  nodePacked 57 1 false
    [(0x69067bdefbde3b92, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8040, .force 53 37 (.force 61 49 (.force 63 42 (.force 48 58 (.force 41 1 (.force 25 9 (.force 17 29 (.force 18 33 (.fork 16 19 32))))))))),
    (0x4400, .force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x84b1842104010000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.fork 41 25 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1048000000000040 : Winning 29 0x200029 0x1048000000000040 :=
  nodePacked 57 1 false
    [(0x6020002002006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xcd90fd9ffd9fdf90, .force 53 37 (.force 61 49 (.fork 1 2 41))),
    (0x2021002000000000, .force 1 2 (.force 9 13 (.force 25 41 (.force 29 17 (.force 10 15 (.force 8 11 (.fork 42 59 63)))))))]
    [22, 38] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_842080008000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104480008_8000842080000000,
     True.intro⟩

public theorem win_200029_1048000000000400 : Winning 29 0x200029 0x1048000000000400 :=
  nodePacked 57 1 false
    [(0x20002006246, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 33 18 (.force 34 35 (.force 38 46 (.force 55 4 (.force 39 36 (.fork 7 11 23))))))))))),
    (0xcdb7fdfffddf9990, .force 1 2 (.force 9 13 (.fork 41 25 61))),
    (0x2000000000000000, .force 1 2 (.force 9 13 (.force 25 41 (.force 29 17 (.force 63 42 (.fork 12 6 46))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
