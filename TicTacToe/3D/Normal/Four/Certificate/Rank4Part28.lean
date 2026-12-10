module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_1000001009000 : Winning 29 0x200029 0x1000001009000 :=
  nodePacked 36 1 false
    [(0x70000e0004800006, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xffef1cffa0f0fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [13, 14, 37] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1011000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1101000200000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_1001000200400008,
     True.intro⟩

public theorem win_200029_1000001021000 : Winning 29 0x200029 0x1000001021000 :=
  nodePacked 36 1 false
    [(0xf0000e0000d00002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53))))),
    (0x4, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0xffef1effe0defd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001041000 : Winning 29 0x200029 0x1000001041000 :=
  nodePacked 36 1 false
    [(0x7b0eff0ffe8bef06, .force 37 53 (.force 38 39 (.force 4 55 (.force 7 6 (.fork 52 20 22))))),
    (0x4f000e0000000d0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000500000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 39 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000001101000 : Winning 29 0x200029 0x1000001101000 :=
  nodePacked 36 1 false
    [(0x2222226220022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0x59dcdd0dcccccdd0, .force 1 2 (.force 37 53 (.force 38 39 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x8400008002000000, .force 15 10 (.force 11 7 (.force 1 2 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [16, 28] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_100020002000a,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_3000200020008,
     True.intro⟩

public theorem win_200029_1000040440000 : Winning 29 0x200029 0x1000040440000 :=
  nodePacked 26 1 false
    [(0x7bdefbffbb9b7bd6, .force 42 63 (.fork 10 15 58)),
    (0x8400, .force 16 31 (.force 1 2 (.force 13 9 (.force 61 41 (.force 37 53 (.force 25 49 (.fork 29 17 45))))))),
    (0x8420040000000000, .force 15 10 (.force 11 7 (.force 41 56 (.fork 1 2 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000044040000 : Winning 29 0x200029 0x1000044040000 :=
  nodePacked 22 1 false
    [(0x3004022400000006, .force 15 10 (.force 23 20 (.fork 63 42 43))),
    (0xcffafddbbb9b7fd0, .force 1 2 (.fork 41 60 61)),
    (0x8000, .force 37 53 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000200020002 : Winning 29 0x200029 0x1000200020002 :=
  nodePacked 49 2 false
    [(0x7bdcffddfddd0004, .force 37 53 (.force 13 25 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 14)))))),
    (0x400000002007fd0, .force 53 37 (.force 61 57 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000400040004 : Winning 29 0x200029 0x1000400040004 :=
  nodePacked 50 1 false
    [(0x6a0afcdbff0b3012, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x40000000000c4c0, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x11f0032000100300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc00800, .force 53 37 (.force 42 63 (.force 10 15 (.force 26 58 (.force 38 14 (.force 4 55 (.force 12 8 (.fork 6 7 9)))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 57 25 (.force 60 22 (.force 51 54 (.force 19 35 (.force 27 39 (.force 31 23 (.force 26 16 (.force 45 30 (.fork 37 33 53)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001002 : Winning 29 0x200029 0x1001000001002 :=
  nodePacked 24 2 false
    [(0x6a0efccffe0f6054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x11f0030000500a80, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.force 27 25 (.fork 23 19 43)))))),
    (0x400000000008500, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x800000, .force 10 15 (.force 42 63 (.force 26 58 (.force 53 37 (.force 25 27 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))))),
    (0x8000002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 17 34 (.force 19 35 (.force 16 18 (.force 28 20 (.fork 25 22 29)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000001010 : Winning 29 0x200029 0x1001000001010 :=
  nodePacked 24 1 false
    [(0x7000020000400006, .force 63 42 (.force 43 23 (.force 15 10 (.force 31 47 (.force 26 16 (.force 11 7 (.fork 27 25 59))))))),
    (0xfeef1effe0fefc0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_100020002000a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_300020000000a,
     True.intro⟩

public theorem win_200029_1001000021000 : Winning 29 0x200029 0x1001000021000 :=
  nodePacked 24 1 false
    [(0x6000020000000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffef1effe0defd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000041000 : Winning 29 0x200029 0x1001000041000 :=
  nodePacked 24 1 false
    [(0x6004020400000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0xffaf1ebfe0befd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x90000c0000d00000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 41 61 (.force 25 57 (.fork 26 27 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001000101000 : Winning 29 0x200029 0x1001000101000 :=
  nodePacked 24 1 false
    [(0x2222222222022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xddccddcddccdcdc0, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [4, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_100020002000a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_241021_3000200020008,
     True.intro⟩

public theorem win_200029_1001001000100 : Winning 29 0x200029 0x1001001000100 :=
  nodePacked 12 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xfefefeeffedfcc90, .force 1 2 (.fork 9 6 13))]
    [40, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_1000600040004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_5000200040004,
     True.intro⟩

public theorem win_200029_1001001040000 : Winning 29 0x200029 0x1001001040000 :=
  nodePacked 12 1 false
    [(0xfffeffeffedbec06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002000008010 : Winning 29 0x200029 0x1002000008010 :=
  nodePacked 26 1 false
    [(0x7522200000007706, .force 31 16 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 30 18 (.fork 28 25 29))))))),
    (0xacc59df59df00c0, .force 42 63 (.force 1 2 (.force 9 13 (.force 41 61 (.force 11 56 (.fork 10 8 58)))))),
    (0x8010840080000800, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x20022000000, .force 2 1 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002000048000 : Winning 29 0x200029 0x1002000048000 :=
  nodePacked 26 1 false
    [(0x6, .force 31 16 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 28 25 (.force 29 30 (.force 12 46 (.fork 60 41 44))))))))),
    (0xbde78df7b0b7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x7020830080d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))))),
    (0x8400040000000000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1002001008000 : Winning 29 0x200029 0x1002001008000 :=
  nodePacked 26 1 false
    [(0x2102200000006f56, .force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))),
    (0xdefcddcfd8df0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))),
    (0x20022000000, .force 2 1 (.force 42 63 (.force 58 10 (.force 62 22 (.force 50 54 (.force 38 14 (.fork 34 18 46)))))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1002006002000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_3002004002000,
     True.intro⟩

public theorem win_200029_1010001000100 : Winning 29 0x200029 0x1010001000100 :=
  nodePacked 56 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 26 41 (.force 31 16 (.fork 63 42 47))))),
    (0xeed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfefefeeffedf0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_8000e00000001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_e00020001,
     True.intro⟩

public theorem win_200029_2000000030002 : Winning 29 0x200029 0x2000000030002 :=
  nodePacked 33 2 false
    [(0xdddcffddfbd07bd4, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x4088400, .force 18 48 (.force 63 42 (.force 23 43 (.force 37 53 (.force 41 45 (.fork 22 20 60)))))),
    (0x2221002000000000, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 4 6 (.fork 55 38 39))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_2072,
     True.intro⟩

public theorem win_200029_2000000070000 : Winning 29 0x200029 0x2000000070000 :=
  nodePacked 19 1 false
    [(0x7bfd70fd73507bd4, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x8400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x84008f028c800000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_2072,
     True.intro⟩

public theorem win_200029_20000000b0000 : Winning 29 0x200029 0x20000000b0000 :=
  nodePacked 18 1 false
    [(0xffd6, .force 33 48 (.force 37 53 (.force 41 45 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0xfffdffffffd00000, .force 1 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2002003000000 : Winning 29 0x200029 0x2002003000000 :=
  nodePacked 13 1 false
    [(0xfffdffdff0df0006, .force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 14)))),
    (0xdfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [26, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_10002004440000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_10002040440000,
     True.intro⟩

public theorem win_200029_2004000020002 : Winning 29 0x200029 0x2004000020002 :=
  nodePacked 33 2 false
    [(0xdddcff9dfbd97bd4, .force 37 53 (.force 15 10 (.fork 48 18 26))),
    (0x2201000004048400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 37 45 53))))),
    (0x20002000000000, .force 48 18 (.force 16 32 (.force 10 15 (.force 26 31 (.fork 42 58 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_3000000020002 : Winning 29 0x200029 0x3000000020002 :=
  nodePacked 33 2 false
    [(0x49d0d0ddff8dffd4, .force 37 53 (.force 41 45 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x3220202000500000, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 4 6 (.fork 55 38 39)))))),
    (0x84000f0000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_7022,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_b022,
     True.intro⟩

public theorem win_200029_3000200000002 : Winning 29 0x200029 0x3000200000002 :=
  nodePacked 17 2 false
    [(0xfff4bbb0ddddec04, .force 51 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 7 9))))),
    (0x44d22001010, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4000000003c0, .force 51 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_b202,
     True.intro⟩

public theorem win_200029_4000000050004 : Winning 29 0x200029 0x4000000050004 :=
  nodePacked 34 1 false
    [(0x7bd27bd07fd07fd2, .force 37 53 (.force 42 63 (.force 32 47 (.force 35 33 (.fork 51 17 19))))),
    (0x420802b80088000, .force 17 51 (.force 29 25 (.force 63 42 (.force 12 46 (.force 6 9 (.fork 4 7 8)))))),
    (0x8009040000000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220409_4074,
     True.intro⟩

public theorem win_200029_4000000070000 : Winning 29 0x200029 0x4000000070000 :=
  nodePacked 19 1 false
    [(0x7bfb70fb73507bd2, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x4008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x84008f0488800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_4074,
     True.intro⟩

public theorem win_200029_40000000b0000 : Winning 29 0x200029 0x40000000b0000 :=
  nodePacked 18 1 false
    [(0xffdaffddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000004004010 : Winning 29 0x200029 0x4000004004010 :=
  nodePacked 38 1 false
    [(0x2000020000000006, .force 63 42 (.force 37 53 (.force 43 23 (.force 39 36 (.force 47 35 (.fork 15 10 31)))))),
    (0xbbbb8bfbb0fbfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd440450040d00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 12 6 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000004004200 : Winning 29 0x200029 0x4000004004200 :=
  nodePacked 38 1 false
    [(0xff7bffbffbdf3102, .force 4 55 (.force 7 6 (.fork 15 10 11))),
    (0x80000000008cd4, .force 37 53 (.force 39 36 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.fork 32 33 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000400c000 : Winning 29 0x200029 0x400000400c000 :=
  nodePacked 38 1 false
    [(0xff0bff9ffbdf0c06, .force 37 53 (.force 4 55 (.force 12 8 (.fork 6 7 9)))),
    (0xf00000000003d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [12, 13, 37] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_1007001000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_100b001000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_601088_1003001008000,
     True.intro⟩

public theorem win_200029_4002000008002 : Winning 29 0x200029 0x4002000008002 :=
  nodePacked 48 2 false
    [(0x6ff850dc3b087fd4, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 16 31 32)))))),
    (0x800280060000, .force 32 16 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))),
    (0x10022b0044d00000, .force 32 16 (.force 33 18 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))),
    (0x8000000000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 29 25 (.force 31 26 (.force 28 30 (.force 24 20 (.force 12 36 (.force 4 8 (.fork 6 7 9)))))))))))]
    [16, 32, 42] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8000002004012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8000002004102,
     moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221109_8040002004012),
     True.intro⟩

public theorem win_200029_4002000040004 : Winning 29 0x200029 0x4002000040004 :=
  nodePacked 34 1 false
    [(0x7773bb9bddd9eec2, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25))))),
    (0x80400020001110, .force 51 17 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43)))))),
    (0x808000002020000, .force 42 63 (.force 38 46 (.force 15 10 (.force 7 11 (.fork 4 6 55))))),
    (0x8000044000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 17 51 (.fork 25 29 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4002004008000 : Winning 29 0x200029 0x4002004008000 :=
  nodePacked 48 1 false
    [(0x400006, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0xfff0ff90bb903fd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000f400f0000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [14, 38] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_c004002004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8004006004000,
     True.intro⟩

public theorem win_200029_400400000c000 : Winning 29 0x200029 0x400400000c000 :=
  nodePacked 26 1 false
    [(0x7bda7b0e7bde0fd6, .force 16 31 (.force 53 37 (.force 48 32 (.fork 63 42 58)))),
    (0x42180b180010000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 41 61 (.fork 33 17 45))))))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_800800e000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_800800d000000,
     True.intro⟩

public theorem win_200029_4004000014000 : Winning 29 0x200029 0x4004000014000 :=
  nodePacked 26 1 false
    [(0xffdaff9ffbde3bd6, .force 37 53 (.fork 15 10 48)),
    (0x21002000008400, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004000010 : Winning 29 0x200029 0x4004004000010 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xfffbffbffbdf3b80, .force 2 1 (.fork 10 6 15))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004000080 : Winning 29 0x200029 0x4004004000080 :=
  nodePacked 14 1 false
    [(0x2, .force 42 63 (.force 10 15 (.force 2 6 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 37 53 (.force 15 10 (.force 13 12 (.force 25 49 (.force 29 17 (.force 61 45 (.fork 1 9 41))))))),
    (0xfffbffbffbdf3b10, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004000100 : Winning 29 0x200029 0x4004004000100 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffbffbffbdf3a90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004000200 : Winning 29 0x200029 0x4004004000200 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffbffbffbdf3990, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004008000 : Winning 29 0x200029 0x4004004008000 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.force 12 8 (.force 46 29 (.force 62 30 (.fork 60 41 61)))))))))),
    (0x4000000000017d0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xfbfafb9ffbdf2800, .force 2 1 (.force 6 10 (.force 4 7 (.fork 12 8 9)))),
    (0x1040000000000, .force 37 53 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.fork 41 60 61)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_100022004008000,
     True.intro⟩

public theorem win_200029_4004004010000 : Winning 29 0x200029 0x4004004010000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbffbde3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004020000 : Winning 29 0x200029 0x4004004020000 :=
  nodePacked 14 1 false
    [(0x2000200000006, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfff9ffbdfbdd3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004080000 : Winning 29 0x200029 0x4004004080000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbffbd73b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004100000 : Winning 29 0x200029 0x4004004100000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbffbcf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004800000 : Winning 29 0x200029 0x4004004800000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbffb5f3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004014000000 : Winning 29 0x200029 0x4004014000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbfebdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004024000000 : Winning 29 0x200029 0x4004024000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 13)))),
    (0xfffbffbfdbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004084000000 : Winning 29 0x200029 0x4004084000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbf7bdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004104000000 : Winning 29 0x200029 0x4004104000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbffbefbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004204000000 : Winning 29 0x200029 0x4004204000000 :=
  nodePacked 14 1 false
    [(0x2000000020006, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfff9ffbdfbdd3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4006000004000 : Winning 29 0x200029 0x4006000004000 :=
  nodePacked 26 1 false
    [(0x7bfbfb0ffbdf3bd6, .force 42 63 (.fork 10 15 58)),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x8400040000000000, .force 15 10 (.force 11 7 (.force 41 56 (.fork 1 2 61))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_b008008000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_d008008000000,
     True.intro⟩

public theorem win_200029_4006004000000 : Winning 29 0x200029 0x4006004000000 :=
  nodePacked 14 1 false
    [(0x1000000000006, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffaff0ffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [15, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_100022004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_100022204000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_100222004000000,
     True.intro⟩

public theorem win_200029_4007000000000 : Winning 29 0x200029 0x4007000000000 :=
  nodePacked 39 1 false
    [(0x7f7bf30ffb5f3056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80080000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 1 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [14, 26] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_100100d000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_100000100d000,
     True.intro⟩

public theorem win_200029_400e000000000 : Winning 29 0x200029 0x400e000000000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xffbf10bfb0bbfd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0400d40000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [14, 26] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_100000044400800,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_20044400800,
     True.intro⟩

public theorem win_200029_4014004000000 : Winning 29 0x200029 0x4014004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 6 9 (.fork 4 7 8)))),
    (0xfffbfebffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4084004000000 : Winning 29 0x200029 0x4084004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbf7bffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4204004000000 : Winning 29 0x200029 0x4204004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffbdfbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4804004000000 : Winning 29 0x200029 0x4804004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xfffb7fbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_5000000040004 : Winning 29 0x200029 0x5000000040004 :=
  nodePacked 34 1 false
    [(0x7b52bbbbfdd0eec2, .force 51 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x4a0404000001110, .force 51 17 (.force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43)))))),
    (0x20b0000, .force 42 63 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 6 7 9))))),
    (0x8000040000000000, .force 51 17 (.force 19 35 (.force 15 10 (.force 7 11 (.force 39 27 (.force 55 23 (.fork 4 6 38)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220409_d044,
     True.intro⟩

public theorem win_200029_5000400000004 : Winning 29 0x200029 0x5000400000004 :=
  nodePacked 18 1 false
    [(0x3ff030bb2a0a7bd2, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.force 31 16 (.fork 15 10 47)))))),
    (0x8400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x4000cd4091910000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 60 41 (.fork 30 26 45)))))),
    (0x400000, .force 37 53 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 45 33 (.force 60 30 (.force 40 20 (.fork 42 43 63))))))))))),
    (0x20044000000, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_7404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_d404,
     True.intro⟩

public theorem win_200029_5002000008000 : Winning 29 0x200029 0x5002000008000 :=
  nodePacked 26 1 false
    [(0x6, .force 31 16 (.force 63 42 (.force 23 43 (.force 19 27 (.force 22 20 (.force 28 25 (.fork 30 18 29))))))),
    (0x4ee050debb0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x3110ab0140d00000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63))))))),
    (0x8000040000000000, .force 31 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_100b004000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_100e004000000,
     True.intro⟩

public theorem win_200029_7000000000002 : Winning 29 0x200029 0x7000000000002 :=
  nodePacked 51 2 false
    [(0x7ff0737577557bd4, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x888a88888400, .force 17 34 (.force 63 42 (.force 25 29 (.force 55 59 (.fork 38 4 12))))),
    (0x8000040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 25)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_7022,
     True.intro⟩

end TicTacToe.Qubic
