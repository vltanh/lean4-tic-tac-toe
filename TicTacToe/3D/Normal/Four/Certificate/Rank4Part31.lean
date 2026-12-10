module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_d000000000010 : Winning 29 0x200029 0xd000000000010 :=
  nodePacked 49 1 false
    [(0x400040006, .force 63 42 (.force 23 43 (.force 22 20 (.force 15 10 (.force 37 53 (.fork 7 11 52)))))),
    (0xffd0ffdbfddbddc0, .force 1 2 (.force 13 9 (.fork 37 25 53))),
    (0x20002002002200, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000040 : Winning 29 0x200029 0xd000000000040 :=
  nodePacked 49 1 false
    [(0x6, .force 53 37 (.force 61 57 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))))),
    (0xffd0ffdbfddb9990, .force 1 2 (.force 13 9 (.fork 37 25 53))),
    (0x20002402046600, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000200 : Winning 29 0x200029 0xd000000000200 :=
  nodePacked 49 1 false
    [(0x400040006, .force 15 10 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 53 (.fork 7 11 52)))))),
    (0xffd0ffd9ddd9ddd0, .force 1 2 (.force 17 33 (.force 25 29 (.fork 37 13 53)))),
    (0x20002222022000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000000400 : Winning 29 0x200029 0xd000000000400 :=
  nodePacked 49 1 false
    [(0x2002206, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 61 57 (.fork 60 41 62)))))),
    (0x7bd0ff9ffddfc9d0, .force 37 53 (.force 13 25 (.fork 1 2 9))),
    (0x8420006000001000, .force 1 2 (.force 17 33 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000000008000 : Winning 29 0x200029 0xd000000008000 :=
  nodePacked 49 1 false
    [(0x626062206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfff0ff59d1d95dd0, .force 1 2 (.force 17 33 (.force 25 29 (.fork 13 9 37))))]
    [27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_800800000d000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_800000200d000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_800000800d000,
     True.intro⟩

public theorem win_200029_d000000040000 : Winning 29 0x200029 0xd000000040000 :=
  nodePacked 49 1 false
    [(0x2000000002, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x5bd0dfd9ddd9dfd0, .force 37 53 (.force 25 13 (.force 17 29 (.fork 1 2 33)))),
    (0xa420200622022000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_d044,
     True.intro⟩

public theorem win_200029_d000020000000 : Winning 29 0x200029 0xd000020000000 :=
  nodePacked 49 1 false
    [(0x20002400040006, .force 15 10 (.force 63 42 (.force 23 43 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))),
    (0xffd0ffdbdddbddd0, .force 1 2 (.force 13 9 (.fork 37 25 53))),
    (0x2002200, .force 1 2 (.force 61 41 (.fork 53 37 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_d000400000000 : Winning 29 0x200029 0xd000400000000 :=
  nodePacked 49 1 false
    [(0x2000000002, .force 15 10 (.force 7 11 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39)))))),
    (0x5bd0dfd9ddd9dfd0, .force 37 53 (.force 25 13 (.force 17 29 (.fork 1 2 33)))),
    (0xa420200222062000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_d404,
     True.intro⟩

public theorem win_200029_e000000000002 : Winning 29 0x200029 0xe000000000002 :=
  nodePacked 48 2 false
    [(0x7bd0fbddffddffd4, .force 63 42 (.fork 53 37 58)),
    (0x8400040000020000, .force 33 18 (.force 15 10 (.fork 37 26 53))),
    (0x20002000000000, .force 16 32 (.force 10 15 (.force 26 31 (.fork 42 58 63))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_e202,
     True.intro⟩

public theorem win_200029_e000000000004 : Winning 29 0x200029 0xe000000000004 :=
  nodePacked 48 1 false
    [(0x7bd0fbdbfddbdfd2, .force 53 37 (.fork 63 42 58)),
    (0x8400040402002000, .force 18 33 (.force 37 53 (.fork 15 10 26))),
    (0x20002000000000, .force 16 32 (.force 26 31 (.force 42 63 (.fork 10 15 58))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_e044,
     True.intro⟩

public theorem win_200029_e000000000010 : Winning 29 0x200029 0xe000000000010 :=
  nodePacked 48 1 false
    [(0xffd0ffdffbdf7bc6, .force 15 10 (.fork 37 26 53)),
    (0x20002004008400, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000000040 : Winning 29 0x200029 0xe000000000040 :=
  nodePacked 48 1 false
    [(0xffd0ffde7bde7f96, .force 16 32 (.force 26 31 (.fork 37 15 53))),
    (0x20002184018000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000000200 : Winning 29 0x200029 0xe000000000200 :=
  nodePacked 48 1 false
    [(0xffd0ffdffbdf70d6, .force 15 10 (.fork 37 26 53)),
    (0x20002004008d00, .force 1 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000000400 : Winning 29 0x200029 0xe000000000400 :=
  nodePacked 48 1 false
    [(0xffd0ffde7bde7bd6, .force 16 32 (.force 26 31 (.fork 37 15 53))),
    (0x20002184018000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000000008000 : Winning 29 0x200029 0xe000000008000 :=
  nodePacked 48 1 false
    [(0x7bd0fb5ff7df7fd6, .force 63 42 (.fork 53 37 58)),
    (0x8420042000000000, .force 1 2 (.force 16 32 (.force 18 33 (.force 17 19 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_800800000e000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_800000800e000,
     True.intro⟩

public theorem win_200029_10000000070000 : Winning 29 0x200029 0x10000000070000 :=
  nodePacked 19 1 false
    [(0x7bef73de73507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c218c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100000000b0000 : Winning 29 0x200029 0x100000000b0000 :=
  nodePacked 18 1 false
    [(0xff0effddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0xe1002204008400, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000004100010 : Winning 29 0x200029 0x10000004100010 :=
  nodePacked 36 1 false
    [(0x220e220022007646, .force 37 53 (.force 38 39 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 34 35 46))))))),
    (0xdd81ddabd98d8980, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34))))))),
    (0x60004400420000, .force 1 2 (.force 9 13 (.force 41 61 (.force 10 15 (.force 8 11 (.force 42 63 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10001004000010 : Winning 29 0x200029 0x10001004000010 :=
  nodePacked 20 1 false
    [(0x7beff3effb0ffbc6, .force 63 42 (.fork 23 22 43)),
    (0x84000c0000c00400, .force 1 2 (.force 13 9 (.force 40 60 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10004004004000 : Winning 29 0x200029 0x10004004004000 :=
  nodePacked 50 1 false
    [(0x400006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0xfebb8bfbb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470040900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10800000100010 : Winning 29 0x200029 0x10800000100010 :=
  nodePacked 36 1 false
    [(0x7b0f330bfb4f7046, .force 37 53 (.force 39 38 (.force 15 10 (.force 7 11 (.force 63 42 (.fork 23 43 55)))))),
    (0xe048e400800080, .force 1 2 (.force 9 13 (.force 41 61 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x8400040004008f00, .force 1 2 (.force 37 53 (.force 38 39 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 33 45 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_14004004000000 : Winning 29 0x200029 0x14004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xffebffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_18000002001000 : Winning 29 0x200029 0x18000002001000 :=
  nodePacked 38 1 false
    [(0xff67ffbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008cd0, .force 1 2 (.force 63 42 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x300, .force 4 55 (.force 7 6 (.fork 15 10 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_18004000001000 : Winning 29 0x200029 0x18004000001000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0xdde7fdbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000502 : Winning 29 0x200029 0x20000000000502 :=
  nodePacked 11 2 false
    [(0x8008c000804054, .force 15 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))))),
    (0x8080, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0x7f17f30ff71f3200, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0x48003008400000, .force 7 15 (.force 4 6 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x8000040000000000, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 41 60 (.force 26 56 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000700 : Winning 29 0x200029 0x20000000000700 :=
  nodePacked 11 1 false
    [(0x7001030000500006, .force 15 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xbdef8ffff0ff0d0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8400040000800000, .force 1 2 (.force 15 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000000d00 : Winning 29 0x200029 0x20000000000d00 :=
  nodePacked 9 1 false
    [(0x2006, .force 63 42 (.force 6 12 (.force 4 7 (.force 23 43 (.force 22 20 (.fork 38 54 55)))))),
    (0xffdfffffffdfd0d0, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000008012 : Winning 29 0x200029 0x20000000008012 :=
  nodePacked 51 2 false
    [(0x77d73030735077c4, .force 19 35 (.force 63 42 (.force 23 43 (.force 31 27 (.force 17 34 (.fork 16 18 26)))))),
    (0x8800cfc000000800, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x800890000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.force 12 38 (.force 9 6 (.force 41 57 (.force 40 43 (.fork 60 20 22))))))))),
    (0x78c060000, .force 19 35 (.force 63 42 (.force 23 43 (.force 22 20 (.force 25 28 (.force 38 12 (.force 54 6 (.fork 60 41 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000010402 : Winning 29 0x200029 0x20000000010402 :=
  nodePacked 12 2 false
    [(0xffdfffffffdee004, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 41 60 (.fork 25 17 57))))))),
    (0xac0, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000018002 : Winning 29 0x200029 0x20000000018002 :=
  nodePacked 12 2 false
    [(0xffdfffffffde6c04, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x2c0, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000048002 : Winning 29 0x200029 0x20000000048002 :=
  nodePacked 12 2 false
    [(0xffdfffffffdb6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000000070000 : Winning 29 0x200029 0x20000000070000 :=
  nodePacked 19 1 false
    [(0x77df70ff775073d6, .force 63 42 (.force 23 43 (.force 31 27 (.fork 15 10 47)))),
    (0x8400, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x88008f0088800800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200000000b0000 : Winning 29 0x200029 0x200000000b0000 :=
  nodePacked 18 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.force 15 10 (.fork 48 33 37)))))),
    (0xbed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xffdfffffffd04100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200000000e0000 : Winning 29 0x200029 0x200000000e0000 :=
  nodePacked 16 1 false
    [(0xffdeffde7bd07bd6, .force 15 10 (.force 48 32 (.fork 26 31 37))),
    (0x1002184008400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000004000012 : Winning 29 0x200029 0x20000004000012 :=
  nodePacked 22 2 false
    [(0xefdffcfffb0fffc4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 10 15 (.force 42 63 (.force 2 62 (.force 6 14 (.force 38 54 (.force 12 9 (.force 51 25 (.fork 34 17 46)))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000004001004 : Winning 29 0x200029 0x20000004001004 :=
  nodePacked 22 1 false
    [(0xefdffcfffb0fefd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 15 10 (.force 7 11 (.force 37 52 (.force 41 60 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000070000000 : Winning 29 0x200029 0x20000070000000 :=
  nodePacked 31 1 false
    [(0x7fdf7bff0fdf7bd6, .force 15 10 (.fork 63 42 47)),
    (0x8000840000008400, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200000b0000000 : Winning 29 0x200029 0x200000b0000000 :=
  nodePacked 30 1 false
    [(0xcfdfdcff0f0f5bd6, .force 15 10 (.force 60 45 (.force 20 40 (.fork 22 23 41)))),
    (0x8400, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x3000230000d02000, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_200000e0000000 : Winning 29 0x200029 0x200000e0000000 :=
  nodePacked 28 1 false
    [(0x6, .force 63 42 (.force 15 10 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0xbfd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0xffdfffff0fdf4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000400008002 : Winning 29 0x200029 0x20000400008002 :=
  nodePacked 12 2 false
    [(0xffdffffbffdf6c04, .force 4 8 (.fork 6 7 9)),
    (0x110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 38 54 (.fork 25 17 51))))))),
    (0x2c0, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20001000100010 : Winning 29 0x200029 0x20001000100010 :=
  nodePacked 52 1 false
    [(0x3000026000400306, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0xcfcffd0fff8f7040, .force 15 10 (.force 7 11 (.force 22 37 (.force 41 60 (.fork 1 2 61))))),
    (0x8000008c80, .force 1 2 (.force 41 61 (.force 60 22 (.force 48 56 (.force 16 32 (.force 33 18 (.force 49 17 (.force 37 45 (.fork 13 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20004002001000 : Winning 29 0x200029 0x20004002001000 :=
  nodePacked 51 1 false
    [(0x5000f104f0006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 63 23 42))))),
    (0xffd2ffb0ed90efd0, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20004004000002 : Winning 29 0x200029 0x20004004000002 :=
  nodePacked 22 2 false
    [(0xefdbfcbffb0fbfd4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))))),
    (0x1000030000000000, .force 23 20 (.fork 63 42 43))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8008000108100,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_8000008108100,
     True.intro⟩

public theorem win_200029_20004004004000 : Winning 29 0x200029 0x20004004004000 :=
  nodePacked 50 1 false
    [(0x4, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.fork 8 4 11))))))))),
    (0x800000200bed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfbd3fbbff9df0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400040000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_4004024000002,
     True.intro⟩

public theorem win_200029_20010001000100 : Winning 29 0x200029 0x20010001000100 :=
  nodePacked 56 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 26 41 (.force 16 31 (.fork 48 32 37))))),
    (0xfed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xfedffefffedf0000, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20020000008010 : Winning 29 0x200029 0x20020000008010 :=
  nodePacked 12 1 false
    [(0x2006, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 6 9 (.force 22 54 (.fork 23 20 43))))))),
    (0x240, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))))),
    (0xffdffdffffdf4d80, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20020000010400 : Winning 29 0x200029 0x20020000010400 :=
  nodePacked 12 1 false
    [(0x6246, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0xffdffdffffde8990, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20020004001000 : Winning 29 0x200029 0x20020004001000 :=
  nodePacked 11 1 false
    [(0x706, .force 7 15 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0xffdffdfffbdf00d0, .force 1 2 (.force 9 13 (.fork 10 8 15))),
    (0xe000, .force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.force 1 2 (.fork 33 48 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20040000001004 : Winning 29 0x200029 0x20040000001004 :=
  nodePacked 22 1 false
    [(0xefdff8ffff0fefd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x1000030000000000, .force 20 23 (.force 15 10 (.force 7 11 (.force 52 37 (.fork 4 6 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20040000001040 : Winning 29 0x200029 0x20040000001040 :=
  nodePacked 48 1 false
    [(0xffde7bde7bde6b96, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2004008400, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x800180010000, .force 33 18 (.force 1 2 (.force 41 61 (.force 37 45 (.fork 15 10 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20040000001400 : Winning 29 0x200029 0x20040000001400 :=
  nodePacked 26 1 false
    [(0xe000000020006, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0xffd07bd87bd0ebd0, .force 2 1 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))),
    (0x800580090000, .force 1 2 (.force 41 61 (.force 22 60 (.force 11 56 (.force 15 7 (.force 18 30 (.fork 48 33 37))))))),
    (0x1002200040000, .force 31 16 (.force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.fork 25 28 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20040000009000 : Winning 29 0x200029 0x20040000009000 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0xffd0fbf0ffd10fd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x600020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.force 6 7 (.fork 22 54 60))))))),
    (0x70009000c0000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.fork 17 25 34)))))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_b040020000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_d040020000000,
     True.intro⟩

public theorem win_200029_20040002000100 : Winning 29 0x200029 0x20040002000100 :=
  nodePacked 59 1 false
    [(0x2000000006, .force 15 10 (.force 11 7 (.force 43 27 (.force 23 63 (.force 22 20 (.force 41 60 (.force 26 56 (.force 18 30 (.force 16 31 (.fork 48 32 33)))))))))),
    (0x400a004000407250, .force 15 10 (.force 11 7 (.force 43 27 (.force 63 23 (.force 31 47 (.force 26 16 (.force 41 56 (.fork 1 2 61)))))))),
    (0x8c80, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 9 13 (.force 63 43 (.force 55 51 (.force 38 4 (.fork 6 12 54))))))))),
    (0xb7d5fb9ffd9f0000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20040004001000 : Winning 29 0x200029 0x20040004001000 :=
  nodePacked 51 1 false
    [(0x2000000004006, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0xfbd0fbb0fbd1abd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x5004f000e0000, .force 1 2 (.force 9 13 (.force 41 61 (.force 57 25 (.fork 60 22 54))))),
    (0x400000000000000, .force 10 15 (.force 1 2 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_1044420000000,
     True.intro⟩

public theorem win_200029_24004000004000 : Winning 29 0x200029 0x24004000004000 :=
  nodePacked 26 1 false
    [(0xffdaff9e7bde3bd6, .force 16 31 (.force 48 32 (.fork 15 10 37))),
    (0x1002180018400, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_24004004000000 : Winning 29 0x200029 0x24004004000000 :=
  nodePacked 14 1 false
    [(0x6, .force 15 10 (.force 12 13 (.force 4 8 (.fork 6 7 9)))),
    (0xffdbffbffbdf3b90, .force 2 1 (.fork 10 6 15)),
    (0x8440, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_28000000008002 : Winning 29 0x200029 0x28000000008002 :=
  nodePacked 12 2 false
    [(0xffd7ff7ff7df6c04, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 60 41 44)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_28000008008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201029_28008000008002,
     True.intro⟩

public theorem win_200029_28000002001000 : Winning 29 0x200029 0x28000002001000 :=
  nodePacked 38 1 false
    [(0xff57ffbffddf6006, .force 15 10 (.force 7 11 (.fork 4 6 55))),
    (0x80000000008fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_28000008008000 : Winning 29 0x200029 0x28000008008000 :=
  nodePacked 39 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 7 55 (.force 6 4 (.force 52 37 (.force 12 9 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 60 41 44))))))))))),
    (0xdd5f07ff78f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x7202000000500000, .force 63 42 (.force 23 43 (.force 7 55 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))),
    (0x30000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43))))))),
    (0x80000c0000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 55 38 (.force 23 7 (.force 22 20 (.fork 41 60 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_28004000001000 : Winning 29 0x200029 0x28004000001000 :=
  nodePacked 25 1 false
    [(0x2202020000002206, .force 15 10 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))),
    (0xddd5fdbffddfcdd0, .force 1 2 (.force 41 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_28008000008000 : Winning 29 0x200029 0x28008000008000 :=
  nodePacked 27 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 19 31 (.force 25 28 (.force 29 17 (.force 12 46 (.force 9 6 (.fork 41 57 60))))))))),
    (0x4fd77077f70f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x3000030800d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 59 25 (.fork 11 10 43))))))),
    (0x80008c0000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 26 24 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_28020000008000 : Winning 29 0x200029 0x28020000008000 :=
  nodePacked 48 1 false
    [(0x6fd65150030a7fd6, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0x1000a009d4910000, .force 1 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 12 6 (.force 63 42 (.fork 29 25 46))))))),
    (0x82620440000, .force 1 2 (.force 16 32 (.force 9 13 (.force 26 31 (.force 12 6 (.force 8 4 (.force 10 11 (.fork 42 58 63)))))))),
    (0x8000040000000000, .force 1 2 (.force 16 32 (.force 18 33 (.force 17 19 (.force 9 13 (.force 25 29 (.force 12 6 (.force 24 36 (.fork 26 27 31)))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8028020008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8020028008000,
     True.intro⟩

public theorem win_200029_30000000008002 : Winning 29 0x200029 0x30000000008002 :=
  nodePacked 55 2 false
    [(0xff4fffbfffdf6c04, .force 4 38 (.force 12 8 (.fork 6 7 9))),
    (0xd0, .force 63 42 (.force 23 43 (.force 51 59 (.force 19 35 (.force 17 34 (.force 25 29 (.fork 22 20 28))))))),
    (0x1300, .force 63 42 (.force 23 43 (.force 4 38 (.fork 7 6 39)))),
    (0x4000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 51 59 (.force 19 35 (.force 25 28 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_30000000100010 : Winning 29 0x200029 0x30000000100010 :=
  nodePacked 36 1 false
    [(0x1002101017246, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xff0effce7ace0980, .force 1 2 (.force 9 13 (.force 12 6 (.force 48 24 (.force 16 32 (.force 26 31 (.fork 15 10 37))))))),
    (0x84008400, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 32 44 (.force 48 16 (.force 33 18 (.fork 37 45 47))))))))]
    [54, 55] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_88b0000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_341001_808b0000,
     True.intro⟩

end TicTacToe.Qubic
