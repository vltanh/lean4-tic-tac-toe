module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200049_8000c00080 : Winning 29 0x200049 0x8000c00080 :=
  nodePacked 55 1 false
    [(0xff6fff1fff1fec26, .force 12 9 (.fork 4 8 38)),
    (0x4000001210, .force 2 1 (.force 63 42 (.force 51 59 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))))),
    (0x100, .force 38 4 (.force 12 9 (.force 63 42 (.fork 51 25 59))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600218_a023,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600218_2423,
     True.intro⟩

public theorem win_200049_20000000032 : Winning 29 0x200049 0x20000000032 :=
  nodePacked 51 2 false
    [(0xfff7fdbbddddcd84, .force 17 34 (.force 25 29 (.fork 12 9 38))),
    (0x4422021000, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))),
    (0x2000, .force 9 12 (.force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_20200030002,
     True.intro⟩

public theorem win_200049_20000000212 : Winning 29 0x200049 0x20000000212 :=
  nodePacked 51 2 false
    [(0xfdb7edb00d95cd84, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 38 12 54))))),
    (0x40104670421000, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x980080000, .force 17 34 (.force 25 29 (.force 38 12 (.force 63 42 (.force 22 54 (.fork 23 20 43))))))]
    [5, 13, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_20200030002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_2020200010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_22200010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_220200010002,
     True.intro⟩

public theorem win_200049_20000001012 : Winning 29 0x200049 0x20000001012 :=
  nodePacked 15 2 false
    [(0x7bde79cf7ade6b84, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421003005010420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0x8000800080000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))),
    (0x40000000000, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000002012 : Winning 29 0x200049 0x20000002012 :=
  nodePacked 15 2 false
    [(0xfffffdffffdf4004, .force 9 12 (.force 10 5 (.fork 11 7 8))),
    (0x420, .force 9 12 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))),
    (0x1b80, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000020012 : Winning 29 0x200049 0x20000020012 :=
  nodePacked 15 2 false
    [(0x7624, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0xfffdfdfdffdd0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_20200020012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_2020000020012,
     True.intro⟩

public theorem win_200049_20000400012 : Winning 29 0x200049 0x20000400012 :=
  nodePacked 51 2 false
    [(0xfff7fdbbdd9deda4, .force 17 34 (.force 25 29 (.fork 12 9 38))),
    (0x4422021200, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000400022 : Winning 29 0x200049 0x20000400022 :=
  nodePacked 25 2 false
    [(0x7777f9fffd9fcc84, .force 42 63 (.force 8 59 (.fork 12 4 9))),
    (0x888000000000110, .force 29 17 (.force 63 42 (.fork 12 9 46))),
    (0x8000040000001000, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 27 24 (.force 15 39 (.fork 48 32 37)))))))),
    (0x2000, .force 9 12 (.force 63 42 (.force 43 23 (.force 17 29 (.force 51 34 (.force 35 19 (.force 39 47 (.force 59 55 (.fork 27 11 15)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601201_4002000070,
     True.intro⟩

public theorem win_200049_20000400220 : Winning 29 0x200049 0x20000400220 :=
  nodePacked 25 1 false
    [(0x7777b9bbdd9dcd84, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880440000001010, .force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))),
    (0x2000, .force 1 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34)))))),
    (0x20000000, .force 1 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x400000000, .force 1 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 29 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x8004000000000, .force 1 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 24 27 (.force 12 36 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))))))))]
    [1, 17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601201_4002000070,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601201_4002100060,
     True.intro⟩

public theorem win_200049_20000401002 : Winning 29 0x200049 0x20000401002 :=
  nodePacked 15 2 false
    [(0xfffffdffff9f6304, .force 5 10 (.fork 7 4 11)),
    (0x890, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000401400 : Winning 29 0x200049 0x20000401400 :=
  nodePacked 48 1 false
    [(0x7bde79de7b9e0b96, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x842084008400e020, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 42 63 (.force 37 47 (.force 5 53 (.force 4 7 (.fork 38 46 55)))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))))),
    (0x2000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000403000 : Winning 29 0x200049 0x20000403000 :=
  nodePacked 15 1 false
    [(0xfffffdffff9f4306, .force 5 10 (.fork 7 4 11)),
    (0x890, .force 2 1 (.fork 10 5 14)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20000405000 : Winning 29 0x200049 0x20000405000 :=
  nodePacked 15 1 false
    [(0xfffffdffff9f2306, .force 5 10 (.fork 7 4 11)),
    (0x890, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.fork 48 16 26))))),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20002000012 : Winning 29 0x200049 0x20002000012 :=
  nodePacked 51 2 false
    [(0x75777156651774a4, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x88088a998888900, .force 34 17 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))),
    (0x200000000400000, .force 9 12 (.force 63 42 (.force 43 23 (.force 59 55 (.force 11 27 (.force 10 8 (.fork 15 5 7))))))),
    (0x8000040000000000, .force 9 12 (.force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.force 10 5 (.fork 11 7 8)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_22200010002,
     True.intro⟩

public theorem win_200049_20020000012 : Winning 29 0x200049 0x20020000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0xfffffdffdfdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20022000002 : Winning 29 0x200049 0x20022000002 :=
  nodePacked 5 2 false
    [(0xfdfffdffdddfec04, .force 4 7 (.fork 12 8 9)),
    (0x1090, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x200000000000100, .force 9 12 (.force 7 4 (.fork 15 10 11)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200069_20022000202,
     True.intro⟩

public theorem win_200049_20080401000 : Winning 29 0x200049 0x20080401000 :=
  nodePacked 48 1 false
    [(0x6, .force 32 16 (.force 42 63 (.force 37 47 (.force 15 26 (.fork 5 10 53))))),
    (0xfff0ddd87f90efb0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xe2007000f0000, .force 42 63 (.force 2 1 (.force 10 14 (.force 26 58 (.fork 15 5 37))))),
    (0x2000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_20200000012 : Winning 29 0x200049 0x20200000012 :=
  nodePacked 37 2 false
    [(0x7bdc79dd7bdc7b84, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000420, .force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 12 9 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))))),
    (0x8000, .force 5 53 (.force 12 9 (.force 63 42 (.force 29 46 (.force 25 17 (.force 49 13 (.force 38 51 (.force 22 54 (.fork 23 20 43))))))))),
    (0x8401840084010000, .force 5 53 (.force 12 9 (.force 15 10 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_1000000010110020,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_1000000011100020,
     True.intro⟩

public theorem win_200049_20400000012 : Winning 29 0x200049 0x20400000012 :=
  nodePacked 15 2 false
    [(0x4000000047624, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0xfffbfdfbffdb0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_24000000012 : Winning 29 0x200049 0x24000000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 63 42 (.force 43 23 (.force 11 7 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0xffffedb7ffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_24800000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_124000000012,
     True.intro⟩

public theorem win_200049_40000500080 : Winning 29 0x200049 0x40000500080 :=
  nodePacked 37 1 false
    [(0x20000000000022, .force 12 9 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 13 49 (.force 15 14 (.force 48 26 (.fork 36 24 39))))))))),
    (0xffdffbdfff8f3b10, .force 2 1 (.force 5 53 (.fork 10 14 15))),
    (0xc400, .force 5 53 (.force 9 12 (.fork 1 2 13)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_800000000080004a,
     True.intro⟩

public theorem win_200049_40022000002 : Winning 29 0x200049 0x40022000002 :=
  nodePacked 4 2 false
    [(0xf7fffbffdddfeca4, .fork 12 8 9),
    (0x1200, .force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))),
    (0x800000000000000, .force 8 12 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_40022000102,
     True.intro⟩

public theorem win_200049_60000000012 : Winning 29 0x200049 0x60000000012 :=
  nodePacked 48 2 false
    [(0xfffc50d00000ffa4, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 28 24 (.fork 19 17 25))))))),
    (0x200e70de0000, .force 16 32 (.force 26 31 (.force 37 15 (.force 12 9 (.force 36 24 (.force 38 39 (.force 50 14 (.fork 51 25 49)))))))),
    (0x2000003000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 14 (.force 26 31 (.fork 15 5 37)))))))),
    (0x80208c000000, .force 33 18 (.force 12 9 (.force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 22 23 (.force 34 35 (.force 38 54 (.fork 51 17 25))))))))))]
    [16, 32, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_60000010012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_60000010102,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_70000010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_e0000010002,
     True.intro⟩

public theorem win_200049_420000000012 : Winning 29 0x200049 0x420000000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xffffbdffffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1002000008020 : Winning 29 0x200049 0x1002000008020 :=
  nodePacked 26 1 false
    [(0x8e004000007716, .force 31 16 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 28 29 (.fork 19 25 27))))))),
    (0xff70ff9ffbdf0880, .force 2 1 (.force 14 10 (.force 38 50 (.force 4 55 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1002004000020 : Winning 29 0x200049 0x1002004000020 :=
  nodePacked 15 1 false
    [(0x40000000006, .force 12 9 (.force 13 14 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))),
    (0xfbfefbdffbdf0990, .force 2 1 (.force 14 10 (.fork 12 9 13))),
    (0x400000000007600, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2000002002020 : Winning 29 0x200049 0x2000002002020 :=
  nodePacked 37 1 false
    [(0x3220000000000006, .force 9 12 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 38 54 (.fork 55 4 39))))))),
    (0xdddd0dfdd8fdf90, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xc000290020100000, .force 1 2 (.force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x20000400000, .force 1 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.fork 12 8 9))))))))),
    (0x40000000000, .force 1 2 (.force 12 9 (.force 41 61 (.force 45 33 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2002002000020 : Winning 29 0x200049 0x2002002000020 :=
  nodePacked 13 1 false
    [(0x6, .force 63 42 (.force 12 9 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 4 8 55)))))),
    (0xfffdffddfddd0990, .force 2 1 (.force 14 10 (.fork 12 9 15))),
    (0x20002d600, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_2020000000012 : Winning 29 0x200049 0x2020000000012 :=
  nodePacked 17 2 false
    [(0xfff5fdbbddddeda4, .force 25 29 (.force 51 34 (.fork 12 9 38))),
    (0x22001200, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0x8004400000000, .force 12 9 (.force 63 42 (.fork 29 25 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_8020000000012 : Winning 29 0x200049 0x8020000000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0xfff7fdffffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_10000000500080 : Winning 29 0x200049 0x10000000500080 :=
  nodePacked 37 1 false
    [(0x4006, .force 42 63 (.force 5 53 (.force 32 47 (.force 15 10 (.fork 48 16 26))))),
    (0x20000000008420, .force 9 12 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 25 13 57)))))),
    (0xffcfffcfff8f3b00, .force 2 1 (.force 10 14 (.fork 5 15 53)))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_26a,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_224a,
     True.intro⟩

public theorem win_200049_10000000c00080 : Winning 29 0x200049 0x10000000c00080 :=
  nodePacked 37 1 false
    [(0x2000000000c426, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0xff4fff5fff1f3b10, .force 2 1 (.force 10 14 (.fork 5 15 53)))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_424c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_64c,
     True.intro⟩

public theorem win_200049_40020000000012 : Winning 29 0x200049 0x40020000000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xffbffdffffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_80000000c00080 : Winning 29 0x200049 0x80000000c00080 :=
  nodePacked 39 1 false
    [(0x7767fb1bdd1dec26, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0x4422021310, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x8800040000000000, .force 2 1 (.force 10 14 (.force 15 5 (.force 51 27 (.force 17 34 (.force 25 29 (.fork 12 9 38))))))),
    (0x8000000000000, .force 1 2 (.force 9 12 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37)))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602018_8223,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602018_623,
     True.intro⟩

public theorem win_200049_80002000400080 : Winning 29 0x200049 0x80002000400080 :=
  nodePacked 52 1 false
    [(0x7767fb0bdd1dec26, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0x1000001310, .force 2 1 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))),
    (0x8808004422020000, .force 1 2 (.force 12 9 (.force 4 8 (.force 36 20 (.force 48 24 (.force 16 32 (.force 26 31 (.force 56 60 (.fork 41 11 61))))))))),
    (0x40000000000, .force 2 1 (.force 12 9 (.force 4 8 (.force 36 20 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))))))]
    [23, 39] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600281_144c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600281_5448,
     True.intro⟩

public theorem win_200049_80008000400080 : Winning 29 0x200049 0x80008000400080 :=
  nodePacked 23 1 false
    [(0x7f6ff35fff1fff36, .fork 63 42 43),
    (0x40000000000, .force 2 1 (.force 12 9 (.force 63 43 (.force 29 46 (.force 17 25 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x8000080000000000, .force 1 2 (.force 9 12 (.force 5 13 (.force 15 10 (.force 37 53 (.force 41 61 (.force 48 26 (.fork 33 18 45))))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500029_10005000200010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500029_90001000200010,
     True.intro⟩

public theorem win_200049_90000000400080 : Winning 29 0x200049 0x90000000400080 :=
  nodePacked 37 1 false
    [(0x40000000004402, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32))))),
    (0x8024, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0xff0fff5fff1f3b10, .force 2 1 (.force 10 14 (.fork 5 15 53)))]
    [23, 39, 53] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_64c,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_4648,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_601081_748,
     True.intro⟩

public theorem win_200049_b0000000000020 : Winning 29 0x200049 0xb0000000000020 :=
  nodePacked 54 1 false
    [(0xef0ffc3fff0fff16, .force 22 38 (.force 20 23 (.fork 60 40 41))),
    (0x1000020000400080, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0x1c000900000, .force 1 2 (.force 9 12 (.force 41 61 (.force 60 22 (.fork 57 25 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_e0000000000020 : Winning 29 0x200049 0xe0000000000020 :=
  nodePacked 52 1 false
    [(0x1000000000000002, .force 63 42 (.force 23 43 (.force 20 22 (.force 4 36 (.fork 12 8 9))))),
    (0xa0000c0000000004, .force 12 9 (.force 4 8 (.force 20 36 (.force 22 23 (.fork 60 40 41))))),
    (0x4f0ff0ffff0fff90, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x30000d00000, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_201000002000200 : Winning 29 0x200049 0x201000002000200 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 63 42 (.force 23 43 (.fork 22 20 60))),
    (0xddfefdfffddffdb0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_201020000000002 : Winning 29 0x200049 0x201020000000002 :=
  nodePacked 25 2 false
    [(0x75fef9fffddfcc84, .force 12 9 (.force 8 4 (.fork 42 59 63))),
    (0x8800040000003330, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 28 22 (.force 26 31 (.fork 24 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_201020000000200 : Winning 29 0x200049 0x201020000000200 :=
  nodePacked 25 1 false
    [(0x7db6bda3cc95edb6, .force 17 29 (.force 51 34 (.force 38 12 (.force 22 54 (.fork 19 28 35))))),
    (0x8004000001000, .force 1 2 (.force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 7 4 (.fork 15 10 11))))))),
    (0x8040401c314a0000, .force 2 1 (.force 10 14 (.force 5 15 (.force 4 7 (.force 12 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000000040028000 : Winning 29 0x200049 0x1000000040028000 :=
  nodePacked 45 1 false
    [(0x2000120030002006, .force 12 9 (.force 4 8 (.force 5 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))),
    (0xcfffcdff8fdd4d90, .force 1 2 (.force 61 41 (.force 9 12 (.fork 13 5 29)))),
    (0x1220, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 39 7 (.force 1 2 (.force 41 61 (.fork 37 33 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000000200020002 : Winning 29 0x200049 0x1000000200020002 :=
  nodePacked 49 2 false
    [(0xef55ff9dfdddc004, .force 12 9 (.force 4 8 (.force 5 7 (.force 37 53 (.force 25 13 (.fork 38 51 55)))))),
    (0x990, .force 12 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 51 25 (.force 59 55 (.force 19 35 (.force 48 50 (.force 31 27 (.fork 16 26 32))))))))))),
    (0x20002000003620, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 55 4 (.force 51 59 (.force 19 35 (.force 39 7 (.fork 27 15 31))))))))),
    (0x88004002000000, .force 42 63 (.force 12 9 (.force 4 8 (.force 5 7 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000020000000012 : Winning 29 0x200049 0x1000020000000012 :=
  nodePacked 15 2 false
    [(0x7624, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0xeffffdffffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000040000020200 : Winning 29 0x200049 0x1000040000020200 :=
  nodePacked 15 1 false
    [(0xeffffbffffdd7006, .force 7 11 (.fork 5 4 10)),
    (0x990, .force 10 5 (.fork 2 1 14)),
    (0x420, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1000200000028000 : Winning 29 0x200049 0x1000200000028000 :=
  nodePacked 30 1 false
    [(0xe000440020006006, .force 12 9 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37))))))),
    (0xfff9bff9fdd09b0, .force 12 9 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 2 1 10))))),
    (0x1600, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1002000000020002 : Winning 29 0x200049 0x1002000000020002 :=
  nodePacked 33 2 false
    [(0xbfc7bdc7bd87b94, .force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.fork 15 5 37)))))),
    (0x6401802184058420, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))),
    (0x8000040000000000, .force 12 9 (.force 48 18 (.force 4 8 (.force 5 7 (.force 37 53 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_1002000200000002 : Winning 29 0x200049 0x1002000200000002 :=
  nodePacked 17 2 false
    [(0xeff5ffb0ddddedb4, .force 25 29 (.force 51 34 (.fork 12 9 38))),
    (0x22001200, .force 51 34 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 55 4 59)))))),
    (0x8004d00000000, .force 12 9 (.force 63 42 (.fork 29 25 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_4000020000000022 : Winning 29 0x200049 0x4000020000000022 :=
  nodePacked 51 2 false
    [(0xbff7fdbbddddcd94, .force 17 34 (.force 25 29 (.fork 12 9 38))),
    (0x4422021000, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55)))))),
    (0x2000, .force 9 12 (.force 63 42 (.force 55 59 (.force 38 4 (.force 22 54 (.fork 23 20 43))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4000020200020002,
     True.intro⟩

public theorem win_200049_4000020000000202 : Winning 29 0x200049 0x4000020000000202 :=
  nodePacked 51 2 false
    [(0x3577b9bbddddcd84, .force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880440000000010, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.fork 38 12 54))))),
    (0x4420021000, .force 35 19 (.force 63 42 (.force 43 23 (.force 39 47 (.force 27 15 (.fork 59 11 55))))))]
    [5, 13, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4000020200020002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4002020200000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4000022200000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4000220200000002,
     True.intro⟩

public theorem win_200049_4000020000001002 : Winning 29 0x200049 0x4000020000001002 :=
  nodePacked 15 2 false
    [(0xbffffdffffdf6304, .force 5 10 (.fork 7 4 11)),
    (0x890, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_4000020000002002 : Winning 29 0x200049 0x4000020000002002 :=
  nodePacked 5 2 false
    [(0xbffffdffffdfcc04, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_4000020002000002 : Winning 29 0x200049 0x4000020002000002 :=
  nodePacked 51 2 false
    [(0xd75b9b99dddaca4, .force 34 17 (.force 42 63 (.force 38 46 (.force 4 55 (.fork 12 8 9))))),
    (0x3082000020005010, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 63 42 (.fork 23 27 43)))))),
    (0x200404640020100, .force 9 12 (.force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 39 47 (.fork 27 11 15))))))),
    (0x8000040000000000, .force 9 12 (.force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.force 10 5 (.fork 11 7 8)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_248009_4000022200000002,
     True.intro⟩

public theorem win_200049_4200020000000002 : Winning 29 0x200049 0x4200020000000002 :=
  nodePacked 25 2 false
    [(0x35fff9fffddfcc84, .force 12 9 (.force 8 4 (.fork 42 59 63))),
    (0x8800040000003330, .force 17 29 (.force 51 34 (.force 19 35 (.force 16 18 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_8000020000000012 : Winning 29 0x200049 0x8000020000000012 :=
  nodePacked 15 2 false
    [(0x7004, .force 5 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))),
    (0x7ffffdffffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13))),
    (0x200, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))))]
    [5, 10] (by decide +kernel)
    ⟨moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209289_8000004000000872)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208049_8000020000000412,
     True.intro⟩

public theorem win_200049_8000020000400020 : Winning 29 0x200049 0x8000020000400020 :=
  nodePacked 51 1 false
    [(0x7ff7fdbbdd9ded96, .force 17 34 (.force 25 29 (.fork 12 9 38))),
    (0x4002001200, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x420020000, .force 12 9 (.force 4 8 (.fork 38 25 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200049_8000020000401000 : Winning 29 0x200049 0x8000020000401000 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 26 31 (.force 15 37 (.force 7 11 (.fork 5 4 10))))),
    (0x7ffe3dde5b9e2b90, .force 16 32 (.force 26 31 (.force 2 1 (.force 10 14 (.fork 15 5 37))))),
    (0x80008400c420, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 10 14 (.force 26 31 (.fork 15 5 37)))))))),
    (0x2000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [16, 29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_8001020000400010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_8021020000400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_241009_8401020000400000,
     True.intro⟩

public theorem win_200049_8021000000000020 : Winning 29 0x200049 0x8021000000000020 :=
  nodePacked 58 1 false
    [(0x6000000000000004, .force 12 9 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60))))))),
    (0xada000000001910, .force 2 1 (.force 10 14 (.force 42 26 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x104fdbfff9fe080, .force 12 9 (.force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))))),
    (0x4000000200, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 26 10 (.force 56 11 (.force 8 24 (.fork 59 25 57))))))))),
    (0x400, .force 12 9 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 4 8 55))))))),
    (0x1000000000400000, .force 12 9 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 10 26 (.fork 2 1 14)))))))),
    (0x20000000000, .force 12 9 (.force 4 8 (.force 38 55 (.force 54 22 (.force 50 62 (.force 14 26 (.fork 2 1 10)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_104488000_8420c0000000,
     True.intro⟩

public theorem win_200051_4000400120 : Winning 29 0x200051 0x4000400120 :=
  nodePacked 41 1 false
    [(0x20000000000004, .force 42 63 (.force 40 43 (.force 20 60 (.force 36 52 (.force 32 44 (.force 48 16 (.force 12 24 (.force 37 47 (.force 3 9 (.fork 33 18 45)))))))))),
    (0x1dd099b0dd90cc80, .force 1 61 (.force 3 2 (.force 9 12 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x20e600e220e3200, .force 1 61 (.force 2 3 (.force 42 63 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.force 56 11 (.force 60 52 (.fork 40 20 43)))))))))),
    (0x100000000, .force 1 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 9 12 (.force 57 25 (.force 51 54 (.force 17 34 (.force 33 49 (.force 37 45 (.force 18 48 (.fork 19 16 35))))))))))))),
    (0x1000000000000, .force 1 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 3 2 (.force 12 9 (.force 44 28 (.force 32 36 (.force 37 47 (.force 33 45 (.force 17 49 (.fork 34 35 51)))))))))))),
    (0x4000000000000000, .force 42 63 (.force 40 43 (.force 60 20 (.force 1 61 (.force 3 2 (.force 12 9 (.force 44 28 (.force 32 36 (.force 37 47 (.force 33 45 (.fork 48 16 18)))))))))))]
    [1, 3, 16, 42, 61, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_22000030004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_1022000020004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_22000020014,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_62000020004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_22080020004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_8000022000020004,
     True.intro⟩

public theorem win_200051_4000400500 : Winning 29 0x200051 0x4000400500 :=
  nodePacked 9 1 false
    [(0x2006, .force 12 3 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x8, .force 5 7 (.force 13 1 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 34 (.force 57 41 (.force 60 54 (.force 20 40 (.fork 52 36 56))))))))))))),
    (0x100020000000a0, .force 3 12 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0xffefff9fff9fc800, .force 5 7 (.force 1 13 (.fork 3 2 12))),
    (0x1000, .force 5 7 (.force 1 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 36 44 (.fork 20 52 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200051_4000408100 : Winning 29 0x200051 0x4000408100 :=
  nodePacked 3 1 false
    [(0x4, .force 5 7 (.force 37 53 (.force 9 12 (.force 13 1 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 41 45 57))))))))))),
    (0x20000000a0, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x18000002005200, .force 1 2 (.force 5 7 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 48 18 (.fork 32 16 47)))))))),
    (0xffe7ff9ffd9f0c00, .force 5 7 (.force 9 12 (.fork 1 2 13))),
    (0x2000, .force 12 9 (.force 1 2 (.force 5 7 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.force 44 28 (.fork 32 36 47))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_4000408102,
     True.intro⟩

public theorem win_200051_4000410100 : Winning 29 0x200051 0x4000410100 :=
  nodePacked 41 1 false
    [(0x200400000000400e, .force 5 7 (.force 37 53 (.force 45 33 (.force 42 63 (.force 15 10 (.force 60 30 (.fork 40 20 43))))))),
    (0x4008480, .force 1 61 (.force 3 2 (.force 9 12 (.force 13 5 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))),
    (0xdffbfdbffb9e3a00, .force 1 61 (.force 2 3 (.force 10 14 (.fork 5 7 15))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_204200003_22000020014,
     True.intro⟩

public theorem win_200051_4004400100 : Winning 29 0x200051 0x4004400100 :=
  nodePacked 3 1 false
    [(0x6, .force 5 7 (.force 12 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))),
    (0x100020000084a0, .force 1 2 (.force 9 12 (.force 41 61 (.force 25 57 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0xffebff9fbb9b3a00, .force 2 1 (.force 5 7 (.fork 10 14 15)))]
    [14, 18, 30, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_4004404100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_4004440100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_4044400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200059_4004004400100,
     True.intro⟩

end TicTacToe.Qubic
