module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_210110000 : Winning 29 0x200029 0x210110000 :=
  nodePacked 24 1 false
    [(0x2206, .force 37 53 (.force 63 42 (.force 23 43 (.force 15 10 (.force 26 48 (.force 27 25 (.fork 31 19 47))))))),
    (0x9d50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0xfffffffdeece4080, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400050004 : Winning 29 0x200029 0x400050004 :=
  nodePacked 50 1 false
    [(0xef0bfcdbff003012, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4fc0, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 58 48 (.force 62 54 (.fork 60 41 61))))))),
    (0x8000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1070002000100000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x80030000c00000, .force 37 53 (.force 15 10 (.force 7 11 (.force 26 48 (.force 14 38 (.force 12 13 (.fork 4 6 8)))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_474,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_224009_4d4,
     True.intro⟩

public theorem win_200029_400070000 : Winning 29 0x200029 0x400070000 :=
  nodePacked 19 1 false
    [(0xd002070200d00002, .force 37 53 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 39 36 (.fork 51 27 35))))))),
    (0x2ffdf8f9ff00ffd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_474,
     True.intro⟩

public theorem win_200029_4000b0000 : Winning 29 0x200029 0x4000b0000 :=
  nodePacked 18 1 false
    [(0xffdeffd9fbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4000d0000 : Winning 29 0x200029 0x4000d0000 :=
  nodePacked 17 1 false
    [(0xd000070000d00002, .force 37 53 (.force 25 29 (.force 13 49 (.force 15 10 (.force 7 11 (.force 4 6 (.fork 12 8 14))))))),
    (0x2ffff8fbff00ffd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220029_4d4,
     True.intro⟩

public theorem win_200029_1001001400 : Winning 29 0x200029 0x1001001400 :=
  nodePacked 48 1 false
    [(0x7bdefbcffadfebd6, .force 63 42 (.fork 53 37 58)),
    (0x8420042004000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_1001009000 : Winning 29 0x200029 0x1001009000 :=
  nodePacked 48 1 false
    [(0x7bdefbcffedf0fd6, .force 63 42 (.fork 53 37 58)),
    (0x8420042000000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 16 32 (.fork 17 19 51)))))]
    [13, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_b001001000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_d001001000000,
     True.intro⟩

public theorem win_200029_1004100010 : Winning 29 0x200029 0x1004100010 :=
  nodePacked 52 1 false
    [(0xfbcffbcffb8f7346, .force 37 53 (.force 15 10 (.fork 7 11 22))),
    (0x400040000408c80, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x20002000000000, .force 1 2 (.force 9 13 (.force 63 42 (.force 12 6 (.force 29 46 (.force 25 17 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2000008012 : Winning 29 0x200029 0x2000008012 :=
  nodePacked 51 2 false
    [(0x77f63010735077c4, .force 19 35 (.force 63 42 (.force 17 34 (.force 23 43 (.force 31 27 (.fork 16 18 26)))))),
    (0x8800cfc000000800, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27))))))),
    (0x900890000, .force 42 63 (.force 17 34 (.force 25 29 (.force 8 59 (.force 12 38 (.force 9 6 (.force 41 57 (.force 40 43 (.fork 60 20 22))))))))),
    (0x688060000, .force 19 35 (.force 63 42 (.force 23 43 (.force 22 20 (.force 25 28 (.force 38 12 (.force 54 6 (.fork 60 41 57))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8004002010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000002011002,
     True.intro⟩

public theorem win_200029_2000070000 : Winning 29 0x200029 0x2000070000 :=
  nodePacked 19 1 false
    [(0x7bf773577b507bd6, .force 35 51 (.force 15 10 (.force 63 42 (.force 47 31 (.fork 43 23 39))))),
    (0x84088c8884808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000b0000 : Winning 29 0x200029 0x20000b0000 :=
  nodePacked 18 1 false
    [(0x6, .force 10 15 (.force 42 63 (.force 26 58 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0xbfd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xffffffdfffd04000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000e0000 : Winning 29 0x200029 0x20000e0000 :=
  nodePacked 16 1 false
    [(0x7bff7bdf7bd07bd6, .force 42 63 (.force 10 15 (.fork 26 31 58))),
    (0x400800084008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2001008002 : Winning 29 0x200029 0x2001008002 :=
  nodePacked 51 2 false
    [(0x77f63b9b58dd6ec4, .force 17 34 (.force 25 29 (.force 42 63 (.force 8 59 (.fork 12 4 38))))),
    (0x8800c44000001110, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x4a2020000, .force 35 19 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 44 (.fork 55 4 59)))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8005002000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8001002001002,
     True.intro⟩

public theorem win_200029_2003002000 : Winning 29 0x200029 0x2003002000 :=
  nodePacked 49 1 false
    [(0x20000000006, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))),
    (0xffdf8dff00fdfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000050000d00000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [26, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_2007002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_222009_200b002000000,
     True.intro⟩

public theorem win_200029_2004000012 : Winning 29 0x200029 0x2004000012 :=
  nodePacked 51 2 false
    [(0x7bf7730773577bc4, .force 15 10 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x84008cd008000400, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x880880000, .force 17 34 (.force 25 29 (.force 15 10 (.force 42 63 (.force 59 8 (.force 11 7 (.fork 27 39 43)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8004002010002,
     True.intro⟩

public theorem win_200029_2004008010 : Winning 29 0x200029 0x2004008010 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))),
    (0xffe70df7b8f7fc0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0008f0080100000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x400000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2004008100 : Winning 29 0x200029 0x2004008100 :=
  nodePacked 48 1 false
    [(0x20000000006, .force 32 16 (.force 33 18 (.force 34 35 (.force 42 63 (.force 38 46 (.force 4 55 (.force 6 7 (.force 12 9 (.fork 51 17 25))))))))),
    (0xffe78df7b0f7ed0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000850080d00000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2004018000 : Winning 29 0x200029 0x2004018000 :=
  nodePacked 48 1 false
    [(0x4, .force 33 18 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 17 49 (.force 9 13 (.fork 25 29 57))))))))),
    (0xffe78df7b0e7fd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000870080900000, .force 1 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 25 29 (.force 12 6 (.fork 51 34 38))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61))))))),
    (0x2000000000000000, .force 33 18 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 17 49 (.force 9 13 (.fork 25 29 57)))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8004002000012,
     True.intro⟩

public theorem win_200029_2004028000 : Winning 29 0x200029 0x2004028000 :=
  nodePacked 48 1 false
    [(0x2, .force 32 16 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))),
    (0x4, .force 18 33 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))))))),
    (0xffed1dfbb0d7fd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0040d00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))),
    (0x2000220000000000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2005008000 : Winning 29 0x200029 0x2005008000 :=
  nodePacked 48 1 false
    [(0x400006, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))),
    (0xffe70df708f7fd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf0008f0080100000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8007002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_800d002000000,
     True.intro⟩

public theorem win_200029_2007000000 : Winning 29 0x200029 0x2007000000 :=
  nodePacked 27 1 false
    [(0x100020000001bd6, .force 15 10 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 63 42 43))))),
    (0x400040000000400, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.force 35 51 (.force 38 44 (.force 4 55 (.fork 6 7 54))))))))),
    (0xfafdf9dff0df4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [13, 15, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_100000100b000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_100000400b000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_100100000b000,
     True.intro⟩

public theorem win_200029_200b000000 : Winning 29 0x200029 0x200b000000 :=
  nodePacked 26 1 false
    [(0xf779f79ff0df0002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))),
    (0x88408400000dfd4, .force 16 31 (.force 48 32 (.force 18 33 (.force 22 30 (.force 20 23 (.force 19 17 (.fork 60 40 41)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1000001007000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_618001_1001000007000,
     True.intro⟩

public theorem win_200029_200d000000 : Winning 29 0x200029 0x200d000000 :=
  nodePacked 25 1 false
    [(0x2200020000002206, .force 17 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xddfefddff0df5dd0, .force 1 2 (.force 9 13 (.fork 41 57 61))),
    (0x1000000000000, .force 15 10 (.force 1 2 (.force 9 13 (.fork 41 57 61))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601021_2044048000,
     True.intro⟩

public theorem win_200029_2080000012 : Winning 29 0x200029 0x2080000012 :=
  nodePacked 22 2 false
    [(0xeffffcdf7707ffc4, .force 20 23 (.fork 60 40 41)),
    (0x1000030008080000, .force 63 42 (.fork 23 20 43)),
    (0x900000, .force 15 10 (.force 7 11 (.force 60 41 (.force 63 42 (.force 61 62 (.force 45 30 (.force 29 13 (.force 25 17 (.force 19 28 (.force 51 35 (.fork 12 38 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_2804008000 : Winning 29 0x200029 0x2804008000 :=
  nodePacked 48 1 false
    [(0x2, .force 32 16 (.force 63 42 (.force 58 53 (.force 23 43 (.force 20 22 (.force 40 60 (.force 36 44 (.force 12 24 (.fork 4 8 52))))))))),
    (0x4, .force 33 18 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 17 49 (.force 9 13 (.fork 25 29 57))))))))),
    (0xffe78d77b0f7fd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000850080d00000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x20000000000, .force 1 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 25 29 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4002021000 : Winning 29 0x200029 0x4002021000 :=
  nodePacked 51 1 false
    [(0x70004b0020500006, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xff7b0bfdd8defd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 19 35 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004010 : Winning 29 0x200029 0x4004004010 :=
  nodePacked 50 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.fork 51 19 49))))))),
    (0xffbb8bfbb0fbfc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000450040d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004080 : Winning 29 0x200029 0x4004004080 :=
  nodePacked 50 1 false
    [(0x400446, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xffbf1bffb0fbb10, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004100 : Winning 29 0x200029 0x4004004100 :=
  nodePacked 50 1 false
    [(0x2000020000000446, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.fork 51 19 49))))))),
    (0xffbf1bffb0fba90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0000c0000d00000, .force 1 2 (.force 37 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004004200 : Winning 29 0x200029 0x4004004200 :=
  nodePacked 50 1 false
    [(0x2000020000000446, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.fork 51 19 49))))))),
    (0xffbf0bffb8fb990, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 48 18 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004014000 : Winning 29 0x200029 0x4004014000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbb8bfbb0ebfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470040900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004024000 : Winning 29 0x200029 0x4004024000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x40800000200bed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfbf3fbbff9dd0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004084000 : Winning 29 0x200029 0x4004084000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbf0bffb87bb90, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x400440, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xf0000f0000100000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004104000 : Winning 29 0x200029 0x4004104000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.fork 51 19 49))))))),
    (0x4000000040bf50, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xffbaff9ffb8f0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x1002000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4004804000 : Winning 29 0x200029 0x4004804000 :=
  nodePacked 50 1 false
    [(0x400446, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xffbf0bffb0fbb90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xf0000f0000100000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4014004000 : Winning 29 0x200029 0x4014004000 :=
  nodePacked 50 1 false
    [(0x400006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xffbb8bfab0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470040900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4024004000 : Winning 29 0x200029 0x4024004000 :=
  nodePacked 50 1 false
    [(0x20000002646, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 51 49 (.force 35 19 (.fork 33 18 34))))))),
    (0x500040000009990, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 13 9 (.fork 49 17 25)))))),
    (0xfafbf9bfdbdf0000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4084004000 : Winning 29 0x200029 0x4084004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x800000200bed0, .force 2 1 (.force 18 34 (.force 48 33 (.force 53 37 (.fork 63 42 58))))),
    (0xfbf3fbbf79df0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x400040000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4104004000 : Winning 29 0x200029 0x4104004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffbb8bebb0fbfd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf000470040900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4200020002 : Winning 29 0x200029 0x4200020002 :=
  nodePacked 49 2 false
    [(0xffd5ff9dfddd0004, .force 37 53 (.force 13 25 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 12 9 14)))))),
    (0x800000200ffd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 53 37 (.force 61 57 (.fork 60 41 62)))))),
    (0x20002000000000, .force 63 42 (.force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_4204004000 : Winning 29 0x200029 0x4204004000 :=
  nodePacked 50 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x40800000200bed0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xfbf3fbbdf9df0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000020000 : Winning 29 0x200029 0x7000020000 :=
  nodePacked 39 1 false
    [(0x7f7ff30fff5d7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80000000808f80, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_7000040000 : Winning 29 0x200029 0x7000040000 :=
  nodePacked 39 1 false
    [(0x7f7ff30fff5b7056, .force 15 10 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x80080000008f80, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000040000800000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000070000 : Winning 29 0x200029 0x8000070000 :=
  nodePacked 19 1 false
    [(0x7bff735673507bd6, .force 15 10 (.force 63 42 (.force 31 47 (.fork 23 27 43)))),
    (0x84008c298c808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000b0000 : Winning 29 0x200029 0x80000b0000 :=
  nodePacked 18 1 false
    [(0xffdeff5dfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008008010 : Winning 29 0x200029 0x8008008010 :=
  nodePacked 51 1 false
    [(0x2200224022007646, .force 34 17 (.force 35 19 (.force 37 53 (.force 42 63 (.fork 32 33 47))))),
    (0xddf7dd3fd5df0980, .force 1 2 (.force 9 13 (.force 41 61 (.force 12 6 (.fork 25 38 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8008028000 : Winning 29 0x200029 0x8008028000 :=
  nodePacked 51 1 false
    [(0x6, .force 63 42 (.force 55 59 (.force 4 38 (.force 6 7 (.fork 12 8 9))))),
    (0x80004002007750, .force 42 63 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 43))))),
    (0xff77ff3ff5dd0880, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.fork 38 25 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000020000 : Winning 29 0x200029 0xe000020000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xffff10fff0dffd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000d00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_e000040000 : Winning 29 0x200029 0xe000040000 :=
  nodePacked 36 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.fork 31 16 47)))))))),
    (0xf7ff80fff0bff50, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf080070000d00080, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_10000070000 : Winning 29 0x200029 0x10000070000 :=
  nodePacked 19 1 false
    [(0x7bf772777b507bd6, .force 35 51 (.force 15 10 (.force 63 42 (.force 43 23 (.fork 47 31 39))))),
    (0x84088c8884808400, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_100000b0000 : Winning 29 0x200029 0x100000b0000 :=
  nodePacked 18 1 false
    [(0xffdefeddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x21002204008400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_12001000100 : Winning 29 0x200029 0x12001000100 :=
  nodePacked 56 1 false
    [(0x6, .force 15 10 (.force 11 7 (.force 26 41 (.force 31 16 (.fork 63 42 47))))),
    (0x200000200fed0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfefdfedffcdf0000, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_14004004000 : Winning 29 0x200029 0x14004004000 :=
  nodePacked 50 1 false
    [(0x400446, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 51 49 (.force 34 17 (.fork 33 18 35))))))),
    (0xffbf0bffb0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0000e0000900000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20000008012 : Winning 29 0x200029 0x20000008012 :=
  nodePacked 51 2 false
    [(0x7bd479d07fd07fc4, .force 34 17 (.force 35 19 (.force 37 53 (.force 42 63 (.fork 32 33 47))))),
    (0xc800f0000, .force 63 42 (.force 55 59 (.force 53 37 (.force 54 52 (.force 57 60 (.force 49 61 (.fork 48 50 58))))))),
    (0x300000000, .force 17 34 (.force 35 19 (.force 37 53 (.force 25 29 (.force 38 12 (.force 39 36 (.force 43 47 (.fork 63 23 42)))))))),
    (0x8423842000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 22 28 (.force 23 20 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20004000810 : Winning 29 0x200029 0x20004000810 :=
  nodePacked 56 1 false
    [(0x2000000000000006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 60 52 (.force 40 20 (.force 36 44 (.fork 24 8 12)))))))),
    (0xacef8dffb0ff740, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 48 (.fork 37 7 53))))))),
    (0xd411010000d00080, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))),
    (0x20002000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 48 52 (.force 16 32 (.force 24 28 (.force 10 15 (.force 6 14 (.fork 12 9 36))))))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20004000840 : Winning 29 0x200029 0x20004000840 :=
  nodePacked 56 1 false
    [(0x2000000000400006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 60 52 (.force 40 20 (.force 36 44 (.fork 24 8 12)))))))),
    (0xacef8dffb0ff710, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 48 (.fork 37 7 53))))))),
    (0xd411010000900080, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))),
    (0x20002000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 48 52 (.force 16 32 (.force 28 24 (.force 25 19 (.force 8 59 (.fork 12 4 44))))))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_20004001800 : Winning 29 0x200029 0x20004001800 :=
  nodePacked 56 1 false
    [(0x7010400020500086, .force 53 37 (.force 63 42 (.force 58 48 (.force 15 10 (.force 59 57 (.force 51 55 (.force 35 19 (.force 39 27 (.fork 43 23 47))))))))),
    (0xa4eb85fdb0fe750, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 52 7 (.force 20 23 (.fork 60 40 48))))))),
    (0x480058000800000, .force 1 2 (.force 37 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 52 7 (.fork 48 33 60))))))))))),
    (0x20002000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 48 52 (.force 16 32 (.force 33 18 (.force 28 24 (.force 25 19 (.force 29 17 (.force 15 10 (.fork 30 31 45))))))))))))),
    (0x1000000000000, .force 1 2 (.force 37 53 (.force 10 15 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 23 20 (.fork 63 42 43)))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100c08008_1008842000000000,
     True.intro⟩

public theorem win_200029_22000008010 : Winning 29 0x200029 0x22000008010 :=
  nodePacked 33 1 false
    [(0x4, .force 48 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 29 25 (.force 63 42 (.force 12 46 (.force 9 6 (.fork 1 13 49))))))))),
    (0xfff0fdd0fdd85fc0, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x2000002002000, .force 2 1 (.force 42 63 (.force 22 62 (.force 18 48 (.force 26 30 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))))),
    (0x4000900050000, .force 1 2 (.force 17 49 (.force 9 13 (.force 25 29 (.force 42 63 (.force 12 6 (.fork 51 34 38))))))),
    (0x8000000020000, .force 1 2 (.force 48 18 (.force 16 32 (.force 9 13 (.force 12 6 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43))))))))),
    (0x400000000, .force 1 2 (.force 49 17 (.force 48 18 (.force 50 51 (.force 16 32 (.force 9 13 (.force 12 6 (.force 24 36 (.force 20 28 (.force 23 22 (.fork 63 42 43)))))))))))]
    [1, 48] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_8020002010002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_8020002011000,
     True.intro⟩

public theorem win_200029_22004000010 : Winning 29 0x200029 0x22004000010 :=
  nodePacked 33 1 false
    [(0x2000402022006, .force 15 10 (.force 11 7 (.force 48 18 (.force 63 42 (.force 58 53 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xfef0fdd0b998d7c0, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0xc000840050000, .force 1 2 (.force 9 13 (.force 12 6 (.force 63 42 (.force 29 46 (.fork 17 25 49)))))),
    (0x1000100400000, .force 15 10 (.force 1 2 (.force 13 9 (.force 17 49 (.force 51 34 (.force 25 29 (.fork 12 14 38)))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_24802010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_124002010000,
     True.intro⟩

public theorem win_200029_22004001000 : Winning 29 0x200029 0x22004001000 :=
  nodePacked 33 1 false
    [(0xa100000000002, .force 48 18 (.force 32 16 (.force 35 34 (.force 63 42 (.force 43 23 (.force 47 39 (.fork 15 10 31))))))),
    (0x44000b0004, .force 15 10 (.force 11 7 (.force 48 18 (.force 63 42 (.force 58 53 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))))),
    (0xfef4ed90bb90e7d0, .force 48 18 (.force 32 16 (.force 1 2 (.force 34 35 (.fork 17 49 51))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 25 29 (.force 63 42 (.force 43 23 (.force 35 32 (.force 47 39 (.fork 15 10 31))))))))),
    (0x140400000, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 48))))),
    (0x1000800000000, .force 15 10 (.force 1 2 (.force 17 49 (.force 51 34 (.force 11 7 (.force 25 29 (.force 27 39 (.force 43 59 (.fork 63 23 42)))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_1024802000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220209_1124002000000,
     True.intro⟩

public theorem win_200029_22200040000 : Winning 29 0x200029 0x22200040000 :=
  nodePacked 45 1 false
    [(0x100000000003356, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4008c80, .force 1 2 (.force 13 9 (.force 29 61 (.force 63 42 (.force 12 46 (.force 25 17 (.force 38 51 (.fork 4 8 55)))))))),
    (0xfeffddddfbdb4000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_40000070000 : Winning 29 0x200029 0x40000070000 :=
  nodePacked 19 1 false
    [(0x7226220432402206, .force 51 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x8dd9d9fbcd90ddd0, .force 1 2 (.force 41 61 (.force 9 13 (.force 25 57 (.fork 22 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000b0000 : Winning 29 0x200029 0x400000b0000 :=
  nodePacked 18 1 false
    [(0xfbdefbddfbd07bd6, .force 37 53 (.force 15 10 (.fork 48 26 33))),
    (0x400000004008400, .force 1 2 (.force 33 48 (.force 41 61 (.fork 37 45 53)))),
    (0x21002200000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_400000e0000 : Winning 29 0x200029 0x400000e0000 :=
  nodePacked 16 1 false
    [(0xffdefbde7bd07fd6, .force 37 53 (.force 48 32 (.fork 26 15 31))),
    (0x21002184008000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
