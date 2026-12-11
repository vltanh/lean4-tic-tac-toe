module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_221009_8008022000000002 : Winning 28 0x221009 0x8008022000000002 :=
  nodePacked 55 2 false
    [(0x7f77dd9dffddeee4, .fork 4 8 38),
    (0x100, .force 25 29 (.force 6 9 (.force 38 4 (.force 22 54 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x4000000000, .force 25 29 (.force 8 4 (.force 9 6 (.force 10 11 (.force 42 59 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 24 27 36)))))))))]
    [4, 33, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204600088_8008022000840000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204600088_8088022000800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204600088_8808022000800000,
     True.intro⟩

public theorem win_221009_8021400000000004 : Winning 28 0x221009 0x8021400000000004 :=
  nodePacked 58 1 false
    [(0x7bd6bfbbddddeff2, .force 25 29 (.fork 51 34 38)),
    (0x22000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 26 42 (.force 16 31 (.force 19 18 (.fork 51 34 35))))))),
    (0x8004400000000, .force 25 29 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 42 26 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8088400020000000 : Winning 28 0x221009 0x8088400020000000 :=
  nodePacked 59 1 false
    [(0x3200020400000006, .force 8 4 (.force 42 25 (.force 9 6 (.force 10 11 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 19 33)))))))),
    (0x400440020003f0, .force 1 2 (.force 41 61 (.force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.fork 37 15 45))))))),
    (0x4537b9bbddddec00, .force 8 4 (.force 25 42 (.force 9 6 (.force 41 57 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8088400200000000 : Winning 28 0x221009 0x8088400200000000 :=
  nodePacked 59 1 false
    [(0x7777bbfdddddeee6, .force 25 29 (.fork 8 4 42)),
    (0x40000000110, .force 25 29 (.force 9 6 (.force 41 57 (.fork 1 2 61)))),
    (0x22000000, .force 9 6 (.force 1 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8401400000000004 : Winning 28 0x221009 0x8401400000000004 :=
  nodePacked 53 1 false
    [(0x7bd6bfbbddddeff2, .force 25 29 (.fork 51 34 38)),
    (0x8004422000000, .force 5 37 (.force 4 8 (.fork 6 7 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8808400020000000 : Winning 28 0x221009 0x8808400020000000 :=
  nodePacked 55 1 false
    [(0x7777bfbfdfddeee6, .fork 4 8 38),
    (0x4000000110, .force 1 2 (.force 9 6 (.force 5 13 (.force 53 37 (.force 49 33 (.fork 61 41 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8808400200000000 : Winning 28 0x221009 0x8808400200000000 :=
  nodePacked 55 1 false
    [(0x7777bfbdffddeee6, .fork 4 8 38),
    (0x4000000110, .force 25 29 (.force 1 2 (.force 9 6 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221011_8008c00000000100 : Winning 28 0x221011 0x8008c00000000100 :=
  nodePacked 15 1 false
    [(0xc0c00880eea, .force 13 14 (.force 25 29 (.force 37 49 (.force 48 26 (.force 36 24 (.fork 38 39 55)))))),
    (0x7f7703b3ff550004, .force 55 38 (.force 5 10 (.force 6 7 (.force 9 3 (.fork 13 1 14))))),
    (0x4000006000, .force 5 10 (.force 6 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.fork 3 9 33)))))))]
    [44, 45, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229011_8008d00000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229011_8008e00000000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229011_8088c00000000100,
     True.intro⟩

public theorem win_221101_406000018 : Winning 28 0x221101 0x406000018 :=
  nodePacked 24 1 false
    [(0xeefefceae88ce6e6, .force 40 56 (.force 48 36 (.force 20 60 (.fork 16 28 32)))),
    (0x20000000800, .force 48 36 (.force 16 32 (.force 20 28 (.fork 40 56 60)))),
    (0x1000100010000, .force 63 42 (.force 46 29 (.force 40 56 (.force 60 20 (.force 44 28 (.force 62 61 (.force 30 14 (.fork 45 15 47)))))))),
    (0x100000, .force 36 48 (.force 40 56 (.force 44 32 (.force 60 28 (.force 63 42 (.force 46 29 (.force 62 61 (.force 30 14 (.fork 45 15 47))))))))),
    (0x400000, .force 36 48 (.force 40 56 (.force 44 32 (.fork 60 20 28)))),
    (0x10000000, .force 36 48 (.force 40 56 (.force 44 32 (.force 60 20 (.force 63 42 (.force 46 29 (.force 62 61 (.force 30 14 (.fork 45 15 47))))))))),
    (0x1100010000000000, .force 42 63 (.force 48 36 (.force 32 16 (.force 37 47 (.force 5 53 (.force 15 10 (.force 13 14 (.force 1 9 (.force 33 49 (.fork 41 45 61))))))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_221301_1020402000050,
     True.intro⟩

public theorem win_222009_222002002000000 : Winning 28 0x222009 0x222002002000000 :=
  nodePacked 61 1 false
    [(0x2, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0x204, .force 41 1 (.force 63 42 (.fork 60 22 62))),
    (0xddddfddffdddddf0, .fork 1 2 41)]
    [41] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20442000c_9000d00000001,
     True.intro⟩

public theorem win_224003_b048 : Winning 28 0x224003 0xb048 :=
  nodePacked 9 2 false
    [(0xddffddffdddd0534, .force 41 61 (.fork 25 29 57)),
    (0x2000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 61 41 (.force 53 57 (.fork 63 42 58)))))),
    (0x2200220020000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 50 26 (.fork 49 33 48))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224203_b0c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224203_b848,
     True.intro⟩

public theorem win_224003_b088 : Winning 28 0x224003 0xb088 :=
  nodePacked 11 2 false
    [(0xdef0ddb9dbd90534, .force 41 61 (.force 26 56 (.force 49 33 (.force 50 38 (.fork 51 34 48))))),
    (0x107004604040000, .force 41 61 (.force 42 63 (.force 43 40 (.force 59 27 (.fork 25 8 29))))),
    (0x2000220020000000, .force 51 34 (.force 63 42 (.force 55 59 (.force 38 4 (.force 50 26 (.fork 49 33 48)))))),
    (0x8000000000000, .force 33 49 (.force 41 61 (.force 26 56 (.force 42 63 (.force 10 58 (.force 9 8 (.fork 25 29 57)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224803_b0c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224803_b288,
     True.intro⟩

public theorem win_224003_b208 : Winning 28 0x224003 0xb208 :=
  nodePacked 6 2 false
    [(0x4, .force 25 29 (.force 49 33 (.force 51 34 (.force 61 41 (.force 53 57 (.force 63 42 (.fork 48 50 58))))))),
    (0x7ff2bb11b1910030, .force 2 10 (.force 34 51 (.force 50 18 (.force 38 26 (.fork 42 46 63))))),
    (0xc008080500, .force 25 29 (.force 49 33 (.force 51 34 (.force 48 50 (.force 61 41 (.force 53 57 (.fork 63 42 58))))))),
    (0x5002246040000, .force 2 10 (.force 42 63 (.force 22 62 (.force 34 51 (.fork 38 46 54))))),
    (0x8000440000400000, .force 2 10 (.force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 50 18 26))))))),
    (0x400000000, .force 2 10 (.force 42 63 (.force 22 62 (.force 38 54 (.force 4 55 (.force 7 5 (.force 49 33 (.force 52 37 (.fork 20 23 36))))))))),
    (0x8000800000000, .force 2 10 (.force 33 49 (.force 42 63 (.force 22 62 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224043_b288,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224043_ba08,
     True.intro⟩

public theorem win_224003_b808 : Winning 28 0x224003 0xb808 :=
  nodePacked 7 2 false
    [(0x6000020000000004, .force 49 33 (.force 51 34 (.force 63 42 (.force 55 59 (.force 23 39 (.force 38 4 (.fork 50 26 48))))))),
    (0x1990b9b0fbd90130, .force 49 33 (.force 63 42 (.force 51 34 (.force 48 50 (.force 53 58 (.fork 61 41 57)))))),
    (0x667000b04040400, .force 63 42 (.force 51 34 (.force 55 59 (.force 23 39 (.force 20 22 (.force 60 40 (.fork 61 41 62))))))),
    (0x8000440400000000, .force 29 25 (.force 41 61 (.force 33 49 (.force 37 45 (.force 52 22 (.force 53 5 (.force 55 54 (.force 38 4 (.fork 39 23 36))))))))),
    (0x8004000000000, .force 25 29 (.force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 22 52 (.force 20 23 (.force 60 40 (.fork 63 42 62)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224083_b848,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_224083_ba08,
     True.intro⟩

public theorem win_224009_4008400040000004 : Winning 28 0x224009 0x4008400040000004 :=
  nodePacked 22 1 false
    [(0x3ff7b3ffbf0dbff2, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 29 25 (.force 41 60 (.force 61 1 (.force 45 13 (.force 37 33 (.force 5 53 (.force 7 52 (.fork 15 10 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228003_8000020002040200 : Winning 28 0x228003 0x8000020002040200 :=
  nodePacked 57 2 false
    [(0x5dddddddfdd970dc, .force 5 10 (.force 53 37 (.fork 49 33 61))),
    (0x2022202200000d20, .force 51 34 (.force 27 39 (.force 60 54 (.force 20 40 (.force 23 22 (.force 19 31 (.fork 3 2 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228003_8200020002040000 : Winning 28 0x228003 0x8200020002040000 :=
  nodePacked 9 2 false
    [(0x7dfffdfffdd959dc, .fork 5 10 13),
    (0x2020, .force 3 2 (.force 11 7 (.force 8 10 (.fork 12 4 6)))),
    (0x400, .force 13 5 (.force 12 14 (.fork 3 2 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228003_b000000002040000 : Winning 28 0x228003 0xb000000002040000 :=
  nodePacked 62 2 false
    [(0x3bdc, .force 5 10 (.force 37 53 (.force 49 33 (.force 48 26 (.fork 51 34 50))))),
    (0x420, .force 49 33 (.force 51 34 (.force 2 3 (.force 48 50 (.force 26 37 (.fork 16 31 32)))))),
    (0xffbfffbfdd94000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x4000400000000, .force 2 3 (.force 5 10 (.force 9 13 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 22 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_1022004000800 : Winning 28 0x228009 0x1022004000800 :=
  nodePacked 56 1 false
    [(0x76769989d8dd67e6, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880401023001010, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 51 27 34))))),
    (0x8004400000000, .force 29 25 (.force 10 5 (.force 2 1 (.force 14 6 (.force 63 42 (.fork 12 13 46)))))),
    (0x8000040000000000, .force 25 29 (.force 10 5 (.force 2 1 (.force 14 6 (.force 51 34 (.fork 12 13 38))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206401100_1101020000040008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206401100_1011020000040008,
     True.intro⟩

public theorem win_228009_1022204000000 : Winning 28 0x228009 0x1022204000000 :=
  nodePacked 45 1 false
    [(0x2200000023007266, .force 63 42 (.force 47 31 (.force 43 23 (.force 51 34 (.fork 35 19 39))))),
    (0xdcfeddddd0dd0590, .force 1 2 (.force 29 25 (.force 13 61 (.force 9 5 (.fork 12 6 14))))),
    (0x100000008000000, .force 11 7 (.force 10 5 (.force 8 9 (.force 25 29 (.fork 42 59 63)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009008_1000222000400080,
     True.intro⟩

public theorem win_228009_1222004000000 : Winning 28 0x228009 0x1222004000000 :=
  nodePacked 33 1 false
    [(0x102000000000006, .force 11 7 (.force 51 34 (.force 27 39 (.force 43 59 (.fork 63 23 42))))),
    (0xfefcddddfbdd77f0, .fork 1 2 49)]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200228009_1222004000800,
     True.intro⟩

public theorem win_228009_8000102001002 : Winning 28 0x228009 0x8000102001002 :=
  nodePacked 38 2 false
    [(0xff77ffbefddd6004, .force 7 11 (.force 5 10 (.fork 4 6 55))),
    (0x80000000000890, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x760, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8004102000002 : Winning 28 0x228009 0x8004102000002 :=
  nodePacked 12 2 false
    [(0xfff7ffbefddd6004, .force 7 11 (.force 5 10 (.fork 4 6 8))),
    (0xbd0, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x420, .force 63 42 (.force 23 43 (.force 22 20 (.force 46 29 (.force 47 31 (.force 44 45 (.fork 60 28 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000000020801002 : Winning 28 0x228009 0x8000000020801002 :=
  nodePacked 46 2 false
    [(0x7bdebbdcdb506bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 19 32))))),
    (0x40000000420, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0x4210023040d0000, .force 7 11 (.force 5 10 (.force 4 6 (.force 38 55 (.fork 34 42 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8000000620001000 : Winning 28 0x228009 0x8000000620001000 :=
  nodePacked 46 1 false
    [(0x6b0ebcd0df0d6056, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4f0010000d00720, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x80, .force 2 1 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))),
    (0x1002000000800, .force 10 5 (.force 2 1 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41))))))),
    (0x1000020000000000, .force 5 10 (.force 37 53 (.force 7 11 (.force 4 6 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244009001_1e00000040008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_244009001_1700000040008,
     True.intro⟩

public theorem win_228009_8000000700001000 : Winning 28 0x228009 0x8000000700001000 :=
  nodePacked 35 1 false
    [(0x7752bf9059d06bd2, .force 19 51 (.force 16 18 (.force 26 31 (.force 5 10 (.fork 37 48 53))))),
    (0x80c0040860d0004, .force 7 11 (.force 5 10 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xa1402000000420, .force 29 25 (.force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 19 18 51)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100441009_1000000e40008000,
     True.intro⟩

public theorem win_228009_8000000e00001000 : Winning 28 0x228009 0x8000000e00001000 :=
  nodePacked 32 1 false
    [(0x7fdebfd0dbdc6bd6, .force 5 10 (.force 37 53 (.fork 48 16 26))),
    (0x420, .force 48 16 (.force 1 2 (.force 11 7 (.force 26 37 (.fork 41 56 61))))),
    (0x21402004010000, .force 29 25 (.force 5 10 (.force 1 2 (.force 13 9 (.fork 61 41 45)))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100228009_8000000e20001000,
     True.intro⟩

public theorem win_228009_8021000200040000 : Winning 28 0x228009 0x8021000200040000 :=
  nodePacked 58 1 false
    [(0xff2, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 31 16 (.fork 19 23 35)))))),
    (0x5004, .force 11 7 (.force 10 5 (.force 8 9 (.force 42 26 (.fork 25 29 59))))),
    (0x7bdefffdffd92000, .force 2 1 (.force 11 7 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228009_8401000200040000 : Winning 28 0x228009 0x8401000200040000 :=
  nodePacked 53 1 false
    [(0x7bdeffddffd97bd6, .fork 5 10 37),
    (0x2000000420, .force 1 2 (.force 41 61 (.force 60 22 (.force 25 29 (.force 57 9 (.fork 51 34 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_22200000006 : Winning 28 0x228081 0x22200000006 :=
  nodePacked 45 3 false
    [(0x5dff99dddddd0938, .force 29 25 (.force 13 61 (.force 12 14 (.fork 63 42 46)))),
    (0xa200440022007640, .force 60 30 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 20 22 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_22200000012 : Winning 28 0x228081 0x22200000012 :=
  nodePacked 45 2 false
    [(0x5dff99dddddd0d6c, .force 29 25 (.force 13 61 (.force 12 14 (.fork 63 42 46)))),
    (0xa200440022007200, .force 60 30 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 20 22 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_22200000042 : Winning 28 0x228081 0x22200000042 :=
  nodePacked 45 2 false
    [(0x7777d95077557f3c, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8888048d88880000, .force 11 3 (.force 29 25 (.force 13 61 (.force 12 14 (.force 8 4 (.fork 10 5 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_22200000402 : Winning 28 0x228081 0x22200000402 :=
  nodePacked 45 2 false
    [(0xa200440022007244, .force 60 30 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 20 22 40))))),
    (0x5dff99dddddd0938, .force 29 25 (.force 13 61 (.force 12 14 (.fork 63 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_22200004002 : Winning 28 0x228081 0x22200004002 :=
  nodePacked 45 2 false
    [(0x7fff00955ddd2f7c, .force 63 42 (.force 47 31 (.force 46 44 (.fork 29 12 25)))),
    (0x104880001000, .force 29 25 (.force 60 30 (.force 63 42 (.fork 61 13 62)))),
    (0x8000cd0022000000, .force 5 10 (.force 51 34 (.force 39 27 (.force 55 23 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_222000000006 : Winning 28 0x228081 0x222000000006 :=
  nodePacked 33 3 false
    [(0x101000804010808, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0xfef6ddd1fbd07770, .force 3 11 (.force 18 48 (.force 19 16 (.fork 51 34 35)))),
    (0x80004000c0000, .force 10 5 (.force 11 3 (.force 25 29 (.force 42 63 (.fork 8 9 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_222000000012 : Winning 28 0x228081 0x222000000012 :=
  nodePacked 33 2 false
    [(0xfef6ddd1fbd07764, .force 3 11 (.force 18 48 (.force 19 16 (.fork 51 34 35)))),
    (0x1010008040d0808, .force 51 34 (.force 39 27 (.force 63 42 (.fork 55 23 59)))),
    (0x8000400000000, .force 3 11 (.force 18 48 (.force 16 19 (.force 63 42 (.fork 31 26 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_222000000042 : Winning 28 0x228081 0x222000000042 :=
  nodePacked 33 2 false
    [(0x7777d95977557f3c, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8880048088880000, .force 3 11 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x8000400000000, .force 3 11 (.force 18 48 (.force 16 19 (.force 63 42 (.fork 31 26 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_222000000402 : Winning 28 0x228081 0x222000000402 :=
  nodePacked 33 2 false
    [(0x7777d95977557b7c, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8880048088880000, .force 3 11 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x8000400000000, .force 3 11 (.force 18 48 (.force 16 19 (.force 63 42 (.fork 31 26 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_222000004002 : Winning 28 0x228081 0x222000004002 :=
  nodePacked 33 2 false
    [(0x7777d95977553f7c, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x8880048088880000, .force 3 11 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x8000400000000, .force 3 11 (.force 18 48 (.force 16 19 (.force 63 42 (.fork 31 26 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228081_8088008000800000 : Winning 28 0x228081 0x8088008000800000 :=
  nodePacked 59 1 false
    [(0x7777b37fdd5d6056, .force 25 29 (.force 10 5 (.force 8 42 (.fork 11 3 9)))),
    (0x4c0022001520, .force 3 11 (.force 1 2 (.force 41 61 (.force 33 49 (.force 48 18 (.fork 37 26 45)))))),
    (0xa00, .force 5 10 (.force 25 29 (.force 4 6 (.fork 8 12 42))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_224208800_2000222002002000,
     True.intro⟩

public theorem win_229001_1024800000010 : Winning 28 0x229001 0x1024800000010 :=
  nodePacked 44 1 false
    [(0x7ffe00b75fdd6fee, .force 63 42 (.force 46 29 (.fork 47 31 45))),
    (0x8000ed00a0000000, .force 13 14 (.force 5 10 (.force 1 9 (.force 49 33 (.fork 37 25 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_1024800002000 : Winning 28 0x229001 0x1024800002000 :=
  nodePacked 44 1 false
    [(0x7ffea0b3dddd4ffe, .force 63 42 (.fork 29 25 46)),
    (0x22000000, .force 34 51 (.force 63 42 (.force 47 31 (.force 45 46 (.fork 60 28 30))))),
    (0x90400000000, .force 28 60 (.force 29 25 (.force 31 30 (.fork 63 42 46)))),
    (0x40000000000, .force 28 60 (.force 29 25 (.force 31 30 (.fork 63 46 47)))),
    (0x400000000000, .force 28 60 (.force 29 25 (.force 31 30 (.fork 63 42 47)))),
    (0x8000000000000000, .force 60 28 (.force 25 29 (.force 5 10 (.force 8 4 (.force 40 20 (.force 24 56 (.force 51 34 (.fork 27 26 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_1124000000010 : Winning 28 0x229001 0x1124000000010 :=
  nodePacked 35 1 false
    [(0x77f6203377dd67ee, .force 51 34 (.force 39 27 (.force 47 43 (.fork 63 31 42)))),
    (0x8808cd8488000800, .force 5 10 (.force 13 14 (.force 25 29 (.fork 37 49 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_1124000002000 : Winning 28 0x229001 0x1124000002000 :=
  nodePacked 35 1 false
    [(0x7ffea0b3dddd4ffe, .force 63 42 (.fork 29 25 46)),
    (0x8000090022000000, .force 5 10 (.force 4 8 (.force 6 7 (.force 51 34 (.fork 3 9 19))))),
    (0x440400000000, .force 5 10 (.force 4 8 (.force 7 6 (.force 25 29 (.force 37 53 (.force 22 52 (.force 19 28 (.fork 3 11 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_8000d00002000000 : Winning 28 0x229001 0x8000d00002000000 :=
  nodePacked 45 1 false
    [(0x2000000006a4e, .force 8 4 (.force 34 51 (.force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 33 35 41))))))),
    (0x2000000530, .force 13 14 (.force 61 29 (.force 1 41 (.force 49 33 (.force 57 53 (.force 51 34 (.fork 60 30 54))))))),
    (0x7ffd0fdffddd0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_8000d00080000000 : Winning 28 0x229001 0x8000d00080000000 :=
  nodePacked 45 1 false
    [(0x7f770fbb7ddd6eee, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x88004402000110, .force 13 14 (.force 5 10 (.force 61 29 (.fork 1 9 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_8000e00002000000 : Winning 28 0x229001 0x8000e00002000000 :=
  nodePacked 44 1 false
    [(0x7bde0acef0dc6bde, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 36 24 40))))),
    (0x420, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x42105310d010000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_229001_8000e00080000000 : Winning 28 0x229001 0x8000e00080000000 :=
  nodePacked 44 1 false
    [(0x7ff70bbb5ddd6ffe, .force 51 34 (.fork 25 29 38)),
    (0x8044422000000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a001_2004004004002 : Winning 28 0x22a001 0x2004004004002 :=
  nodePacked 50 2 false
    [(0xdd14bbf00950ffc, .force 29 25 (.force 45 61 (.force 30 60 (.force 31 28 (.fork 63 42 47))))),
    (0x22003000bb081000, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 54 62 (.force 55 52 (.fork 51 34 59))))))),
    (0x5020000040400000, .force 29 25 (.force 10 5 (.force 51 34 (.force 27 39 (.force 63 42 (.force 46 12 (.force 47 31 (.fork 45 44 61)))))))),
    (0x840000000000, .force 29 25 (.force 45 61 (.force 60 30 (.force 20 40 (.force 22 23 (.force 41 3 (.force 37 33 (.fork 5 10 53)))))))),
    (0x8000000000000, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 62 54 (.force 60 61 (.force 20 40 (.force 47 31 (.force 45 30 (.force 46 44 (.fork 29 12 25))))))))))),
    (0x8000000000000000, .force 29 25 (.force 5 10 (.force 51 34 (.force 27 39 (.force 45 61 (.force 60 30 (.force 20 40 (.force 22 23 (.force 57 54 (.force 37 53 (.fork 41 3 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22a001_2044400000002 : Winning 28 0x22a001 0x2044400000002 :=
  nodePacked 46 2 false
    [(0x77fdbbbbdddd0efc, .force 29 25 (.fork 12 14 63)),
    (0x8800000020000100, .force 5 10 (.force 37 53 (.force 14 12 (.force 30 62 (.force 60 45 (.force 20 40 (.force 22 23 (.fork 26 18 48)))))))),
    (0x2005000, .force 5 10 (.force 37 53 (.force 26 48 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 6 4 (.force 3 11 (.force 60 41 (.fork 20 23 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_230401_400440404000000 : Winning 28 0x230401 0x400440404000000 :=
  nodePacked 38 1 false
    [(0xfb77bbbbd9dceaee, .force 4 55 (.force 25 29 (.fork 12 8 51))),
    (0x80000022000010, .force 18 19 (.force 48 32 (.force 33 3 (.force 1 49 (.force 5 15 (.force 37 53 (.fork 41 45 61))))))),
    (0x8000000001100, .force 19 18 (.force 5 15 (.force 4 55 (.force 6 7 (.force 22 54 (.fork 25 28 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8000800088080000 : Winning 28 0x238001 0x8000800088080000 :=
  nodePacked 23 1 false
    [(0x7fde7fde73547bde, .force 5 10 (.force 37 53 (.fork 48 26 32))),
    (0x21002104000420, .force 25 29 (.force 51 34 (.force 12 38 (.force 20 22 (.force 60 40 (.fork 28 24 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8000802180000000 : Winning 28 0x238001 0x8000802180000000 :=
  nodePacked 42 1 false
    [(0x77f77b000ddc6eee, .force 51 34 (.force 25 29 (.force 12 38 (.fork 8 4 59)))),
    (0x80800de40000110, .force 10 5 (.force 19 18 (.force 26 58 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))),
    (0x32001000, .force 10 5 (.force 26 58 (.force 18 19 (.force 34 51 (.force 50 2 (.fork 38 14 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8000840180000000 : Winning 28 0x238001 0x8000840180000000 :=
  nodePacked 37 1 false
    [(0x7fdf7bde7fdc7bde, .fork 5 10 53),
    (0x20000000000420, .force 25 29 (.force 13 49 (.force 12 14 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8001000282000000 : Winning 28 0x238001 0x8001000282000000 :=
  nodePacked 3 1 false
    [(0x7bd6fff17dd07ff6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 5 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_238009_8021000282000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_238009_8401000282000000,
     True.intro⟩

public theorem win_238001_8021002004000000 : Winning 28 0x238001 0x8021002004000000 :=
  nodePacked 58 1 false
    [(0x7bd2bf5901006ff2, .force 25 29 (.force 19 18 (.force 22 28 (.force 23 20 (.force 51 34 (.fork 27 31 39)))))),
    (0xc, .force 25 29 (.force 18 19 (.force 10 5 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 57 41 (.force 56 59 (.force 60 54 (.fork 40 20 24))))))))))),
    (0x400000001000, .force 19 18 (.force 10 5 (.force 51 34 (.force 27 39 (.force 23 31 (.force 22 20 (.fork 25 28 29))))))),
    (0x2d8dc0000, .force 25 29 (.force 10 5 (.force 51 34 (.force 12 38 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))))),
    (0x8022000000, .force 19 18 (.force 10 5 (.force 51 34 (.force 3 35 (.force 11 7 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))))),
    (0xc000400000000, .force 25 29 (.force 19 18 (.force 22 28 (.force 20 23 (.force 10 5 (.force 60 40 (.force 3 41 (.force 11 7 (.force 9 8 (.force 2 1 (.fork 6 12 14)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8401800080000000 : Winning 28 0x238001 0x8401800080000000 :=
  nodePacked 53 1 false
    [(0x7bde7fdf7fdc7bde, .fork 5 10 37),
    (0x2000000420, .force 25 29 (.force 19 18 (.force 28 22 (.force 24 20 (.force 51 34 (.fork 27 26 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_8808800080000000 : Winning 28 0x238001 0x8808800080000000 :=
  nodePacked 55 1 false
    [(0x77567fde7bdc7bde, .force 5 10 (.force 48 32 (.fork 37 26 53))),
    (0x1000100000420, .force 19 18 (.force 25 29 (.force 28 22 (.force 20 24 (.force 4 38 (.force 12 8 (.fork 60 40 44))))))),
    (0x20002004000000, .force 18 19 (.force 4 38 (.force 5 10 (.force 7 6 (.force 3 11 (.fork 48 32 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_b000800080000000 : Winning 28 0x238001 0xb000800080000000 :=
  nodePacked 62 1 false
    [(0xfde7fde7bdc7bde, .force 5 10 (.force 48 32 (.fork 37 26 53))),
    (0x20000004000420, .force 18 19 (.force 51 34 (.force 48 32 (.force 49 50 (.fork 33 1 3))))),
    (0x1002100000000, .force 19 18 (.force 25 29 (.force 28 22 (.force 24 20 (.force 51 34 (.fork 27 26 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_238001_d000800080000000 : Winning 28 0x238001 0xd000800080000000 :=
  nodePacked 61 1 false
    [(0xfde7fde7bdc7bde, .force 5 10 (.force 48 32 (.fork 37 26 53))),
    (0x21002104000420, .force 19 18 (.force 51 34 (.force 1 41 (.fork 3 2 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240051_4044404000 : Winning 28 0x240051 0x4044404000 :=
  nodePacked 50 1 false
    [(0x1f02, .force 34 2 (.force 51 17 (.force 48 49 (.force 33 3 (.fork 32 16 35))))),
    (0x40000000c, .force 5 7 (.force 37 53 (.force 8 12 (.force 42 63 (.force 32 47 (.force 48 16 (.force 49 51 (.fork 25 13 59)))))))),
    (0xbffbbfbbbb9ba0a0, .force 12 8 (.force 3 9 (.fork 2 1 34)))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_254041_444004004400000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_254041_4044004004400000,
     True.intro⟩

public theorem win_240051_4004044400000 : Winning 28 0x240051 0x4004044400000 :=
  nodePacked 14 1 false
    [(0xffebff9fbb9b3b0a, .force 5 7 (.fork 10 2 15)),
    (0x404, .force 7 5 (.force 12 8 (.force 15 13 (.fork 3 9 11)))),
    (0x100020000080a0, .force 12 8 (.force 3 9 (.fork 2 1 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_241009_1011000400010000 : Winning 28 0x241009 0x1011000400010000 :=
  nodePacked 56 1 false
    [(0xe6e6, .force 4 8 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x110, .force 1 2 (.force 41 61 (.force 26 11 (.force 22 30 (.force 63 42 (.fork 23 20 43)))))),
    (0xeeeefffbffda0800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_241009_1101000400010000 : Winning 28 0x241009 0x1101000400010000 :=
  nodePacked 52 1 false
    [(0x6eeef2ebfe0aeee6, .force 4 8 (.force 20 36 (.force 23 22 (.fork 63 42 43)))),
    (0x110, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 7 22 (.fork 15 10 11)))))),
    (0x80000d1001d00000, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
