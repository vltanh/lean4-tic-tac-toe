module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_70040 : Winning 29 0x200029 0x70040 :=
  nodePacked 19 1 false
    [(0x5002030200500006, .force 35 51 (.force 63 42 (.force 43 23 (.force 47 39 (.fork 15 10 31))))),
    (0x2ffdf8fdff00ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000800000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70080 : Winning 29 0x200029 0x70080 :=
  nodePacked 19 1 false
    [(0x7bff73de73507b56, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70100 : Winning 29 0x200029 0x70100 :=
  nodePacked 19 1 false
    [(0xd002070200d00006, .force 51 35 (.force 37 53 (.force 15 10 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 7 6 11))))))),
    (0x2ffdf8fdff00fed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70200 : Winning 29 0x200029 0x70200 :=
  nodePacked 19 1 false
    [(0xb0040e0400d00006, .force 51 35 (.force 37 53 (.force 15 10 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 7 6 11))))))),
    (0x4ffbf1fbff00fdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70400 : Winning 29 0x200029 0x70400 :=
  nodePacked 19 1 false
    [(0x1002020000400006, .force 51 35 (.force 37 53 (.force 63 42 (.force 55 59 (.force 38 4 (.force 39 36 (.fork 23 7 43))))))),
    (0x2ffdf8fdff00fbd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xc000050200900000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_70800 : Winning 29 0x200029 0x70800 :=
  nodePacked 19 1 false
    [(0x7f7773777f507356, .force 35 51 (.force 63 42 (.force 43 23 (.force 47 39 (.fork 15 10 31))))),
    (0x80888c8880808480, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_71000 : Winning 29 0x200029 0x71000 :=
  nodePacked 19 1 false
    [(0x7bff73de73506bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c800400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60))))),
    (0x8000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_72000 : Winning 29 0x200029 0x72000 :=
  nodePacked 19 1 false
    [(0x7bff73de73505bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x84008c218c800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_74000 : Winning 29 0x200029 0x74000 :=
  nodePacked 19 1 false
    [(0x77ff70ff775033d6, .force 63 42 (.force 23 43 (.force 31 27 (.fork 15 10 47)))),
    (0x8c00, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x88008f0088800000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_78000 : Winning 29 0x200029 0x78000 :=
  nodePacked 19 1 false
    [(0x3004020400400006, .force 51 35 (.force 37 53 (.force 63 42 (.force 55 59 (.force 38 4 (.force 39 36 (.fork 23 7 43))))))),
    (0xffbf1fbff007fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xc0000c0000900000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0002 : Winning 29 0x200029 0xb0002 :=
  nodePacked 18 2 false
    [(0xffdcffddfbd07bd4, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x2000004008400, .force 33 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 37 45 53)))))),
    (0x21002000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_2b2,
     True.intro⟩

public theorem win_200029_b0004 : Winning 29 0x200029 0xb0004 :=
  nodePacked 18 1 false
    [(0x2000004008402, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0xffdcffddfbd07bd0, .force 48 33 (.force 37 53 (.fork 15 10 26))),
    (0x21002200000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0010 : Winning 29 0x200029 0xb0010 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd07bc6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0040 : Winning 29 0x200029 0xb0040 :=
  nodePacked 18 1 false
    [(0x2000004008402, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0xffdcffddfbd07b94, .force 48 33 (.force 37 53 (.fork 15 10 26))),
    (0x21002200000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0080 : Winning 29 0x200029 0xb0080 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd07b56, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0100 : Winning 29 0x200029 0xb0100 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd070d6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008e00, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0200 : Winning 29 0x200029 0xb0200 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd070d6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008d00, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0400 : Winning 29 0x200029 0xb0400 :=
  nodePacked 18 1 false
    [(0x7bde7bdcfbd0fbd6, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0x8421842304000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b0800 : Winning 29 0x200029 0xb0800 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd070d6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008700, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b1000 : Winning 29 0x200029 0xb1000 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd06bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b2000 : Winning 29 0x200029 0xb2000 :=
  nodePacked 18 1 false
    [(0xffdeffddfbd05bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b4000 : Winning 29 0x200029 0xb4000 :=
  nodePacked 18 1 false
    [(0x7bde7bdcffd0bfd6, .force 53 37 (.force 63 42 (.fork 48 33 58))),
    (0x8421842300000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_b8000 : Winning 29 0x200029 0xb8000 :=
  nodePacked 18 1 false
    [(0x7bde7bdcffd07fd6, .force 63 42 (.force 53 37 (.fork 48 33 58))),
    (0x8421842300000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 12 6 (.force 4 8 (.force 38 55 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d0002 : Winning 29 0x200029 0xd0002 :=
  nodePacked 17 2 false
    [(0x880c044422001014, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7773fbbbddd0efc0, .force 51 34 (.force 25 29 (.force 38 12 (.force 63 42 (.fork 55 4 59))))),
    (0x80000000000000, .force 51 34 (.force 25 29 (.force 42 63 (.force 12 38 (.fork 8 4 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d0004 : Winning 29 0x200029 0xd0004 :=
  nodePacked 17 1 false
    [(0x7773bbbbddd0eec2, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0x888444022001110, .force 37 53 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))),
    (0x8004000000000000, .force 34 51 (.force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_4d4,
     True.intro⟩

public theorem win_200029_d0040 : Winning 29 0x200029 0xd0040 :=
  nodePacked 17 1 false
    [(0x2222002000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xddddffdfddd0dd90, .force 37 53 (.force 25 29 (.force 13 49 (.fork 1 2 9)))),
    (0x22002200, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d0200 : Winning 29 0x200029 0xd0200 :=
  nodePacked 17 1 false
    [(0x2226222600000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xddd9ddd9ffd0fdd0, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d0400 : Winning 29 0x200029 0xd0400 :=
  nodePacked 17 1 false
    [(0x2022202200000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xdfdddfddddd0dbd0, .force 25 29 (.force 37 53 (.force 49 13 (.fork 1 2 33)))),
    (0x22002000, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d1000 : Winning 29 0x200029 0xd1000 :=
  nodePacked 17 1 false
    [(0x2226222600000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xddd9ddd9ffd0efd0, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d8000 : Winning 29 0x200029 0xd8000 :=
  nodePacked 17 1 false
    [(0x2222002000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0xddddffdfddd05dd0, .force 25 29 (.force 37 53 (.force 13 49 (.fork 1 2 9)))),
    (0x22002200, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e0400 : Winning 29 0x200029 0xe0400 :=
  nodePacked 16 1 false
    [(0xffdeffde7bd07bd6, .force 37 53 (.force 48 32 (.fork 26 15 31))),
    (0x21002184008000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e8000 : Winning 29 0x200029 0xe8000 :=
  nodePacked 16 1 false
    [(0x7bde7bdeffd07fd6, .force 32 48 (.force 37 53 (.fork 42 47 63))),
    (0x8421842100000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_108082 : Winning 29 0x200029 0x108082 :=
  nodePacked 48 2 false
    [(0x7bdefbdfffcf7f54, .force 63 42 (.fork 53 37 58)),
    (0x20002000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 26 31 (.force 22 30 (.fork 42 62 63)))))))),
    (0x8400040000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 37 53 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_870000 : Winning 29 0x200029 0x870000 :=
  nodePacked 19 1 false
    [(0xf0040f0400500006, .force 51 35 (.force 37 53 (.force 15 10 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 7 6 11))))))),
    (0xffbf0fbff00ffd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8b0000 : Winning 29 0x200029 0x8b0000 :=
  nodePacked 18 1 false
    [(0xffdeffdd73507bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [27, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_80008000b0,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_800000008000b0,
     True.intro⟩

public theorem win_200029_100b000 : Winning 29 0x200029 0x100b000 :=
  nodePacked 14 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x50c0c040a04004d0, .force 1 2 (.force 53 37 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))),
    (0xf3e3baf5e9f0b00, .force 2 1 (.force 6 10 (.force 4 7 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))),
    (0xa000040000000000, .force 37 53 (.force 2 1 (.force 6 10 (.force 7 4 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))))]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_200048088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201821_1000000048088,
     True.intro⟩

public theorem win_200029_100d000 : Winning 29 0x200029 0x100d000 :=
  nodePacked 13 1 false
    [(0x206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0xfffeffeffedf0dd0, .fork 1 2 9)]
    [36, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_200048808,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2010a1_1000000048808,
     True.intro⟩

public theorem win_200029_100e000 : Winning 29 0x200029 0x100e000 :=
  nodePacked 12 1 false
    [(0xfffffffffedf0c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4008012 : Winning 29 0x200029 0x4008012 :=
  nodePacked 48 2 false
    [(0x7bdefbdffbdf7fc4, .force 53 37 (.fork 63 42 58)),
    (0x20002000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x8400040000000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 37 53 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4010082 : Winning 29 0x200029 0x4010082 :=
  nodePacked 22 2 false
    [(0xef7ffc7ffb0eff54, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 10 15 (.force 42 63 (.force 2 62 (.force 6 14 (.force 38 54 (.force 12 9 (.fork 4 8 55))))))),
    (0x1080038000000000, .force 63 42 (.fork 23 20 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4010402 : Winning 29 0x200029 0x4010402 :=
  nodePacked 22 2 false
    [(0x6ffff8fffb0efbd4, .force 42 63 (.force 20 23 (.fork 60 40 41))),
    (0x100000, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x800000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 20 40 (.force 28 44 (.force 25 19 (.fork 38 51 55))))))))),
    (0x9000030000000000, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000000120000,
     True.intro⟩

public theorem win_200029_7000010 : Winning 29 0x200029 0x7000010 :=
  nodePacked 27 1 false
    [(0x73fff3fff05f7246, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0x8c000c0000808d80, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000040 : Winning 29 0x200029 0x7000040 :=
  nodePacked 27 1 false
    [(0x73fff3fff05f3212, .force 15 10 (.force 11 7 (.force 43 59 (.fork 63 23 42)))),
    (0x4884, .force 63 42 (.force 23 43 (.force 31 19 (.fork 15 10 47)))),
    (0xc00080000008500, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x40000800000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 60 22 (.force 45 33 (.fork 15 10 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7008000 : Winning 29 0x200029 0x7008000 :=
  nodePacked 27 1 false
    [(0x7000800080500006, .force 63 42 (.force 43 23 (.force 59 11 (.force 55 51 (.force 4 38 (.force 12 8 (.fork 6 7 9))))))),
    (0xffe70df708f7fd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x1030000000000, .force 37 53 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))),
    (0x80000c0000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_100000400b000,
     True.intro⟩

public theorem win_200029_8070000 : Winning 29 0x200029 0x8070000 :=
  nodePacked 19 1 false
    [(0x7bf7737773507bd6, .force 35 51 (.force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39))))),
    (0x84088c8884808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80b0000 : Winning 29 0x200029 0x80b0000 :=
  nodePacked 18 1 false
    [(0xffdeffdd73507bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 43)))))]
    [23, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_80008000b0,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_800080000000b0,
     True.intro⟩

public theorem win_200029_b008000 : Winning 29 0x200029 0xb008000 :=
  nodePacked 26 1 false
    [(0x7bd47b5e70565fd6, .force 16 31 (.force 53 37 (.force 48 32 (.fork 63 42 58)))),
    (0x423802180092000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 37 53 (.force 41 61 (.fork 11 10 56)))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_4000004007000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_4004007000,
     True.intro⟩

public theorem win_200029_d000010 : Winning 29 0x200029 0xd000010 :=
  nodePacked 25 1 false
    [(0x22002000002206, .force 15 10 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41))))))),
    (0xffddffdff0dfddc0, .force 1 2 (.force 13 9 (.fork 37 49 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000040 : Winning 29 0x200029 0xd000040 :=
  nodePacked 25 1 false
    [(0x2200020000006606, .force 17 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xddfffdfff0df9990, .force 1 2 (.force 9 13 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d008000 : Winning 29 0x200029 0xd008000 :=
  nodePacked 25 1 false
    [(0x22000000002206, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0xffd5ff5ff0df5dd0, .force 37 53 (.force 1 2 (.fork 13 9 49)))]
    [37, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_2044048000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_200044048000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_1000000044048000,
     True.intro⟩

public theorem win_200029_e000010 : Winning 29 0x200029 0xe000010 :=
  nodePacked 24 1 false
    [(0xe000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x7fff0fff08ff7c0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x18000b0000500800, .force 1 2 (.force 9 13 (.force 12 6 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 36))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 37 53 (.force 41 61 (.force 48 36 (.fork 33 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000040 : Winning 29 0x200029 0xe000040 :=
  nodePacked 24 1 false
    [(0x3000030000500006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 12 36 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 33 18 35))))))))),
    (0xffff8ff7007ff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xc000040080880000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 40 56 (.force 41 61 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20070000 : Winning 29 0x200029 0x20070000 :=
  nodePacked 19 1 false
    [(0x7bff70ff53507bd6, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x84008f008c800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200b0000 : Winning 29 0x200029 0x200b0000 :=
  nodePacked 18 1 false
    [(0xffdeffdddbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200d0000 : Winning 29 0x200029 0x200d0000 :=
  nodePacked 17 1 false
    [(0x2226222600000006, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0xddd9ddd9dfd0ffd0, .force 1 2 (.force 33 49 (.force 37 53 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80070000 : Winning 29 0x200029 0x80070000 :=
  nodePacked 19 1 false
    [(0x6, .force 51 35 (.force 37 53 (.force 15 10 (.force 7 11 (.force 39 27 (.force 38 36 (.fork 4 6 55))))))),
    (0x400040000bed0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xfffbfffb7fd04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_800b0000 : Winning 29 0x200029 0x800b0000 :=
  nodePacked 18 1 false
    [(0xffdeffdd73507bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_800000008000b0,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_800080000000b0,
     True.intro⟩

public theorem win_200029_84000402 : Winning 29 0x200029 0x84000402 :=
  nodePacked 22 2 false
    [(0x7bfff3ff7b0ffbd4, .force 23 20 (.fork 63 42 43)),
    (0x8000000000900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 41 60 (.force 33 45 (.force 48 18 (.force 36 24 (.fork 38 39 55))))))))),
    (0x400080000000000, .force 42 63 (.force 60 41 (.fork 20 23 40)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8088000400100000,
     True.intro⟩

public theorem win_200029_100070000 : Winning 29 0x200029 0x100070000 :=
  nodePacked 19 1 false
    [(0x7bf773767b507bd6, .force 35 51 (.force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 39))))),
    (0x84088c8884808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1000b0000 : Winning 29 0x200029 0x1000b0000 :=
  nodePacked 18 1 false
    [(0xffdeffdcfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200030002 : Winning 29 0x200029 0x200030002 :=
  nodePacked 49 2 false
    [(0xffddffddfdd00004, .force 37 53 (.force 13 25 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 14)))))),
    (0x200ffd0, .force 53 37 (.force 61 57 (.force 63 42 (.force 23 43 (.force 60 62 (.fork 22 20 41)))))),
    (0x20002000000000, .force 63 42 (.force 23 43 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_272,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2b2,
     True.intro⟩

public theorem win_200029_200070000 : Winning 29 0x200029 0x200070000 :=
  nodePacked 19 1 false
    [(0x7bfd70fd73507bd4, .force 15 10 (.force 63 42 (.force 23 43 (.fork 31 27 47)))),
    (0x8400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x84028f008c800000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_272,
     True.intro⟩

public theorem win_200029_2000b0000 : Winning 29 0x200029 0x2000b0000 :=
  nodePacked 18 1 false
    [(0x4, .force 37 53 (.force 15 10 (.force 26 48 (.force 22 30 (.fork 7 11 52))))),
    (0xbed0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0xfffffffdffd04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220049_2b2,
     True.intro⟩

public theorem win_200029_201110000 : Winning 29 0x200029 0x201110000 :=
  nodePacked 28 1 false
    [(0x2206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x9d50, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 19 60))))),
    (0xfffffffdeece4080, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
