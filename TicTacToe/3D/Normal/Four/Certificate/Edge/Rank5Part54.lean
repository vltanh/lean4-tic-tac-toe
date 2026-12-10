module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006410000_e00a0000000 : Winning 28 0x2006410000 0xe00a0000000 :=
  nodePacked 40 0 false
    [(0xfffff0df4026ffff, .force 28 19 (.fork 24 20 27)),
    (0x19880000, .force 30 18 (.force 48 15 (.force 0 32 (.force 52 7 (.fork 60 20 56))))),
    (0x100000, .force 52 7 (.force 24 27 (.force 56 8 (.fork 48 15 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410000_840000280001 : Winning 28 0x2006410000 0x840000280001 :=
  nodePacked 63 1 false
    [(0x7ff07b1ff0960ffe, .force 27 24 (.force 13 49 (.force 15 48 (.force 12 14 (.fork 51 38 39))))),
    (0xe00c009007000, .force 30 18 (.force 7 52 (.force 15 48 (.force 3 11 (.fork 60 41 45))))),
    (0x8000, .force 49 13 (.force 52 7 (.force 24 27 (.force 20 28 (.force 36 4 (.force 12 48 (.fork 38 39 51))))))),
    (0x1000000000000, .force 52 7 (.force 30 18 (.force 24 27 (.force 20 28 (.force 36 4 (.force 38 39 (.force 14 50 (.force 46 62 (.fork 12 29 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006410000_840180008000 : Winning 28 0x2006410000 0x840180008000 :=
  nodePacked 63 0 false
    [(0xcef08ce60260cef, .force 28 19 (.fork 24 20 27)),
    (0x7310731009907310, .force 19 28 (.fork 18 17 30))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2086400001_1840100090000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2086400001_1840100090000,
     True.intro⟩

public theorem win_2006410000_20040000200021 : Winning 28 0x2006410000 0x20040000200021 :=
  nodePacked 63 1 false
    [(0xccf88cf899008ce, .force 19 28 (.fork 18 17 30)),
    (0x7310731060067310, .force 28 19 (.fork 24 20 27)),
    (0x80400, .force 15 48 (.force 27 24 (.force 51 39 (.force 13 49 (.fork 12 14 38))))),
    (0x10000000, .force 15 48 (.force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2086400001_8021040000200020,
     True.intro⟩

public theorem win_2006410000_8000840000280000 : Winning 28 0x2006410000 0x8000840000280000 :=
  nodePacked 0 1 false
    [(0x7ffe7bde79967ffe, .fork 48 15 32),
    (0x180000000, .force 15 48 (.force 13 49 (.force 12 14 (.force 27 24 (.fork 51 38 39))))),
    (0x1000000000000, .force 24 27 (.force 20 28 (.force 40 60 (.force 8 56 (.force 52 7 (.fork 4 12 36))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006410001_8000840000288000,
     True.intro⟩

public theorem win_2006410000_8020040000200020 : Winning 28 0x2006410000 0x8020040000200020 :=
  nodePacked 0 1 false
    [(0x7fdefbdef99e7fde, .fork 48 15 32),
    (0x100008000, .force 24 27 (.fork 28 19 20))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006410001_8021040000200020,
     True.intro⟩

public theorem win_2006420000_400240204 : Winning 28 0x2006420000 0x400240204 :=
  nodePacked 50 0 false
    [(0xfff0ffdbf9995dfb, .force 48 15 (.fork 49 13 51)),
    (0xb00000000a000, .force 27 24 (.force 19 28 (.force 23 31 (.force 38 14 (.force 7 52 (.fork 39 36 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_408a80000 : Winning 28 0x2006420000 0x408a80000 :=
  nodePacked 31 0 false
    [(0xdffcfdd931115dd5, .force 49 13 (.force 18 30 (.force 33 1 (.fork 48 3 15)))),
    (0x2020200002002, .force 52 7 (.force 48 15 (.force 60 56 (.force 30 18 (.force 28 29 (.force 12 44 (.force 36 24 (.fork 38 39 51)))))))),
    (0x8, .force 49 13 (.force 33 1 (.force 30 18 (.force 15 48 (.fork 45 41 60))))),
    (0x1000000000220, .force 13 49 (.force 30 18 (.force 29 28 (.force 45 61 (.force 60 15 (.fork 41 3 33)))))),
    (0x8000, .force 49 13 (.force 18 30 (.force 33 1 (.force 3 48 (.fork 41 45 60))))),
    (0x2000000040040000, .force 49 13 (.force 52 7 (.force 48 15 (.force 60 56 (.force 33 1 (.fork 41 3 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_488280000 : Winning 28 0x2006420000 0x488280000 :=
  nodePacked 23 0 false
    [(0xdffcfdd901115dd5, .force 18 30 (.force 49 13 (.force 33 1 (.fork 48 3 15)))),
    (0x2002000230002222, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x20040000008, .force 7 52 (.force 13 49 (.force 39 55 (.force 38 36 (.force 14 50 (.fork 12 15 51)))))),
    (0x1000000048000, .force 49 13 (.force 33 1 (.force 41 45 (.force 60 3 (.force 7 52 (.force 39 55 (.force 38 36 (.force 54 6 (.fork 51 12 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_4000240018 : Winning 28 0x2006420000 0x4000240018 :=
  nodePacked 55 0 false
    [(0xff6eff0d6001ff67, .force 27 24 (.force 7 52 (.force 23 39 (.fork 19 28 31)))),
    (0x10000000000080, .force 49 13 (.force 27 24 (.force 19 28 (.force 31 23 (.force 33 1 (.force 15 48 (.force 63 47 (.fork 51 39 59)))))))),
    (0x9299980000, .force 48 15 (.force 49 13 (.force 51 50 (.force 63 59 (.force 53 58 (.fork 52 7 54))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_2008020008208000,
     True.intro⟩

public theorem win_2006420000_4010200018 : Winning 28 0x2006420000 0x4010200018 :=
  nodePacked 55 0 false
    [(0x7f66f70fe00c7f67, .force 27 24 (.force 7 52 (.force 39 23 (.fork 15 48 51)))),
    (0x8018089009910080, .force 49 13 (.force 30 18 (.force 33 1 (.force 15 48 (.fork 45 41 60))))),
    (0x1000000008000, .force 27 24 (.force 18 30 (.force 7 52 (.force 23 39 (.fork 19 16 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_1004000240008 : Winning 28 0x2006420000 0x1004000240008 :=
  nodePacked 33 0 false
    [(0xff7cff9df999dfe5, .fork 49 1 13),
    (0x2000000002002, .force 7 52 (.force 24 27 (.force 41 45 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206420000_1004000240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206420000_81004000240008,
     True.intro⟩

public theorem win_2006420000_4000400240200 : Winning 28 0x2006420000 0x4000400240200 :=
  nodePacked 2 0 false
    [(0xfff0ff09f0990df3, .force 13 49 (.force 27 24 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0x300020000a008, .force 42 62 (.force 58 10 (.force 27 24 (.force 59 8 (.force 11 43 (.fork 56 41 57)))))),
    (0x800d009005000, .force 7 52 (.force 49 13 (.force 1 33 (.force 3 0 (.fork 15 11 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8000000249000 : Winning 28 0x2006420000 0x8000000249000 :=
  nodePacked 38 0 false
    [(0x6f666f0f00000f7f, .force 19 28 (.force 7 52 (.force 27 24 (.force 23 31 (.fork 39 36 55))))),
    (0x8090108090980080, .force 27 24 (.force 49 13 (.force 14 50 (.force 33 1 (.force 41 45 (.force 11 56 (.force 9 57 (.force 8 10 (.fork 59 42 43))))))))),
    (0x2000, .force 14 50 (.force 7 52 (.force 39 36 (.force 23 55 (.force 54 6 (.force 19 28 (.fork 27 24 31))))))),
    (0x800060014000, .force 13 49 (.force 7 52 (.force 39 36 (.force 23 55 (.force 54 6 (.force 19 28 (.fork 27 24 31))))))),
    (0x1001001000000, .force 19 28 (.force 49 13 (.force 14 50 (.force 33 1 (.force 54 6 (.force 52 7 (.force 53 55 (.force 41 45 (.fork 57 9 61))))))))),
    (0x8000000, .force 39 36 (.force 49 13 (.force 14 50 (.force 33 1 (.force 7 52 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42))))))))),
    (0x1000000000000000, .force 49 13 (.force 14 50 (.force 33 1 (.force 39 36 (.force 54 6 (.force 52 7 (.force 53 55 (.force 57 61 (.fork 41 9 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8000000340800 : Winning 28 0x2006420000 0x8000000340800 :=
  nodePacked 60 0 false
    [(0xeee6ffdff9897777, .force 52 7 (.fork 48 15 56)),
    (0x8, .force 49 13 (.force 33 1 (.force 15 48 (.fork 45 30 41)))),
    (0x111000000008080, .force 49 13 (.force 33 1 (.fork 41 3 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8000000a40800 : Winning 28 0x2006420000 0x8000000a40800 :=
  nodePacked 60 0 false
    [(0xee66ff5ff9197777, .force 52 7 (.fork 48 15 56)),
    (0x8, .force 49 13 (.force 33 1 (.force 15 48 (.fork 45 30 41)))),
    (0x191008000008080, .force 49 13 (.force 33 1 (.fork 41 3 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8000001240002 : Winning 28 0x2006420000 0x8000001240002 :=
  nodePacked 42 0 false
    [(0x1b90f9cdf8990bb1, .force 2 62 (.force 10 58 (.force 15 48 (.force 14 6 (.fork 13 12 49))))),
    (0xc02600120000704c, .force 48 15 (.force 59 8 (.force 58 10 (.force 56 57 (.fork 52 7 60))))),
    (0x440000000000400, .force 7 52 (.force 62 2 (.force 47 32 (.force 15 48 (.force 3 11 (.force 63 31 (.fork 60 41 61))))))),
    (0x8000, .force 49 13 (.force 59 8 (.force 58 10 (.force 56 57 (.force 52 7 (.force 60 48 (.fork 41 3 11))))))),
    (0x1000000000000, .force 19 28 (.force 10 58 (.force 8 59 (.force 11 9 (.force 7 52 (.force 3 15 (.fork 41 56 60)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_24004600020_2002802041,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_24004600020_2002000802041,
     True.intro⟩

public theorem win_2006420000_8000400240004 : Winning 28 0x2006420000 0x8000400240004 :=
  nodePacked 50 0 false
    [(0xfff0ff99f9990ff3, .force 15 48 (.force 13 49 (.fork 14 12 38))),
    (0x1000000009008, .force 49 13 (.force 27 24 (.force 19 28 (.force 23 31 (.force 7 52 (.force 39 55 (.fork 38 14 36))))))),
    (0x2004200006000, .force 52 7 (.force 48 15 (.force 60 56 (.force 28 19 (.force 12 44 (.fork 24 27 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8004000240010 : Winning 28 0x2006420000 0x8004000240010 :=
  nodePacked 55 0 false
    [(0xff67ff0f6001ff6f, .force 27 24 (.force 7 52 (.force 23 39 (.fork 19 28 31)))),
    (0x10000000000080, .force 49 13 (.force 48 15 (.force 27 24 (.force 33 1 (.force 41 45 (.force 11 56 (.force 59 43 (.force 9 57 (.fork 8 10 42))))))))),
    (0x9099980000, .force 49 13 (.force 52 7 (.force 53 54 (.force 57 61 (.force 41 9 (.fork 33 1 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8020001200002 : Winning 28 0x2006420000 0x8020001200002 :=
  nodePacked 61 0 false
    [(0xdff7fddfa890fffd, .force 18 30 (.fork 19 16 28)),
    (0x500d0000, .force 49 13 (.force 53 57 (.force 48 15 (.force 63 58 (.force 60 62 (.fork 52 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8020011010000 : Winning 28 0x2006420000 0x8020011010000 :=
  nodePacked 20 0 false
    [(0xfff7fddfc80cffff, .fork 21 23 29),
    (0x20a00000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.force 49 13 (.force 1 33 (.force 0 2 (.fork 60 40 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8020020048000 : Winning 28 0x2006420000 0x8020020048000 :=
  nodePacked 39 0 false
    [(0x7707fd5f40317f7f, .force 27 24 (.force 7 52 (.force 23 55 (.fork 19 28 31)))),
    (0x10000000000080, .force 28 19 (.force 24 27 (.force 16 20 (.force 36 38 (.force 48 12 (.force 32 0 (.force 42 47 (.force 8 59 (.fork 40 44 56))))))))),
    (0x8820000099080000, .force 38 36 (.force 7 52 (.force 55 23 (.force 6 54 (.fork 4 5 21))))),
    (0x800000, .force 52 7 (.force 28 19 (.force 36 38 (.force 20 4 (.fork 24 16 27))))),
    (0xc0000000000000, .force 52 7 (.force 28 19 (.force 24 27 (.force 20 16 (.fork 36 4 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8020080200002 : Winning 28 0x2006420000 0x8020080200002 :=
  nodePacked 61 0 false
    [(0xdff7fddf0990fffd, .force 19 28 (.fork 18 16 30)),
    (0x700d0000, .force 49 13 (.force 53 57 (.force 52 7 (.force 48 15 (.force 63 58 (.fork 60 56 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8040000240001 : Winning 28 0x2006420000 0x8040000240001 :=
  nodePacked 63 1 false
    [(0x7ff67bdf60007ffe, .force 27 24 (.force 19 28 (.force 31 23 (.fork 15 47 48)))),
    (0x1000000008000, .force 49 13 (.force 19 28 (.force 33 1 (.force 41 45 (.force 27 24 (.force 23 31 (.fork 3 43 60))))))),
    (0x800099990000, .force 7 52 (.force 49 13 (.force 33 1 (.force 41 45 (.force 11 56 (.fork 3 15 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8040020048000 : Winning 28 0x2006420000 0x8040020048000 :=
  nodePacked 21 0 false
    [(0xfff7fbdf40007fff, .force 27 24 (.force 19 28 (.fork 31 16 23))),
    (0x91990000, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006620000_8040028048000,
     True.intro⟩

public theorem win_2006420000_8040030008000 : Winning 28 0x2006420000 0x8040030008000 :=
  nodePacked 31 0 false
    [(0x8000008040040001, .force 27 24 (.force 23 19 (.fork 21 16 20))),
    (0x7ff7fb5f01907ffe, .force 16 21 (.fork 18 19 30)),
    (0x290000, .force 49 13 (.force 18 30 (.force 33 1 (.force 3 48 (.fork 41 45 60)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c10000_1040010140008,
     True.intro⟩

public theorem win_2006420000_8040070000000 : Winning 28 0x2006420000 0x8040070000000 :=
  nodePacked 31 0 false
    [(0xfff7fbdf0000ffff, .force 27 24 (.force 19 23 (.fork 16 18 21))),
    (0x9bd0000, .force 15 48 (.force 49 13 (.force 33 1 (.force 7 52 (.force 3 11 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_9000010200100 : Winning 28 0x2006420000 0x9000010200100 :=
  nodePacked 38 0 false
    [(0x8064000040040001, .force 49 13 (.force 33 1 (.force 39 36 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43))))))),
    (0x3b92fb9ba999baba, .force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34))))),
    (0x4400040400004444, .force 18 30 (.force 19 16 (.force 7 52 (.force 39 36 (.force 23 55 (.fork 27 24 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_9000040200800 : Winning 28 0x2006420000 0x9000040200800 :=
  nodePacked 38 0 false
    [(0xff60ff07a0047707, .force 36 39 (.force 52 7 (.force 20 4 (.force 28 19 (.fork 24 16 27))))),
    (0x940000189900d8, .force 49 13 (.force 33 1 (.force 39 36 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43))))))),
    (0x2009800008020, .force 50 14 (.force 19 28 (.force 18 16 (.force 2 34 (.force 7 52 (.force 54 6 (.fork 62 42 58))))))),
    (0x1000000, .force 19 28 (.force 50 14 (.force 49 13 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 16 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_9020020040000 : Winning 28 0x2006420000 0x9020020040000 :=
  nodePacked 3 0 false
    [(0x6660f5cf00206777, .force 19 28 (.force 7 52 (.force 11 15 (.force 27 24 (.force 43 59 (.fork 23 31 63)))))),
    (0x10100010d1988080, .force 49 13 (.force 1 33 (.force 2 0 (.force 42 62 (.force 10 58 (.force 8 59 (.force 9 11 (.fork 6 12 14)))))))),
    (0x8080000000000800, .force 7 52 (.force 24 27 (.force 28 19 (.force 20 16 (.force 49 13 (.force 1 33 (.force 0 2 (.force 60 40 (.force 12 44 (.force 4 8 (.fork 6 5 9))))))))))),
    (0x800000008011000, .force 7 52 (.force 15 11 (.force 49 13 (.force 1 33 (.force 0 2 (.force 5 10 (.force 21 53 (.force 23 20 (.fork 63 42 43))))))))),
    (0x100080000000000, .force 19 28 (.force 27 24 (.force 31 23 (.force 16 21 (.force 49 13 (.force 1 33 (.force 2 0 (.force 42 62 (.force 47 32 (.force 15 63 (.fork 7 11 52))))))))))),
    (0x4000000000000, .force 49 13 (.force 19 28 (.force 27 24 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420008_b020020040000,
     True.intro⟩

public theorem win_2006420000_9040020040000 : Winning 28 0x2006420000 0x9040020040000 :=
  nodePacked 3 0 false
    [(0xcff4d9ddd9b9ddd5, .force 49 13 (.force 33 1 (.fork 41 45 60))),
    (0x2000220200002222, .force 19 28 (.force 27 24 (.force 7 52 (.force 11 15 (.force 43 59 (.fork 23 31 63)))))),
    (0x1000000000000000, .force 24 27 (.force 28 19 (.force 20 16 (.force 49 13 (.force 1 33 (.force 0 2 (.force 52 7 (.force 4 36 (.force 8 12 (.force 56 40 (.force 41 11 (.fork 21 23 61))))))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420008_b040020040000,
     True.intro⟩

public theorem win_2006420000_90400a0000000 : Winning 28 0x2006420000 0x90400a0000000 :=
  nodePacked 60 0 false
    [(0xcff4d9dd09b95ddd, .force 49 13 (.force 30 18 (.force 33 1 (.fork 45 15 41)))),
    (0x2000000210002222, .force 30 18 (.force 3 41 (.force 7 52 (.fork 15 11 45)))),
    (0x40048000, .force 28 19 (.force 49 13 (.force 33 1 (.fork 41 3 45)))),
    (0x20000000000, .force 28 19 (.force 12 44 (.force 30 18 (.force 15 45 (.fork 13 14 49))))),
    (0x200000000000, .force 41 3 (.force 57 9 (.force 49 13 (.force 61 53 (.fork 1 21 33)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c01000_40000118088,
     True.intro⟩

public theorem win_2006420000_c000000240004 : Winning 28 0x2006420000 0xc000000240004 :=
  nodePacked 34 0 false
    [(0x82104b30083231, .force 48 15 (.force 27 24 (.force 52 7 (.force 56 60 (.force 11 41 (.force 59 43 (.force 42 8 (.fork 58 10 57)))))))),
    (0x300022000000000a, .force 48 15 (.force 19 28 (.force 49 13 (.force 7 52 (.force 27 24 (.force 23 31 (.force 39 55 (.force 38 36 (.force 42 46 (.force 59 8 (.force 43 11 (.fork 47 32 35)))))))))))),
    (0xcf71cd90c991cdc0, .force 49 13 (.force 28 19 (.force 33 1 (.force 35 32 (.force 41 45 (.force 44 38 (.fork 60 3 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_c000400240000 : Winning 28 0x2006420000 0xc000400240000 :=
  nodePacked 2 0 false
    [(0x100000020000a00b, .force 7 52 (.force 27 24 (.force 42 62 (.force 58 10 (.force 59 8 (.force 11 43 (.fork 56 41 57))))))),
    (0xeee0ffd9f9995770, .force 7 52 (.force 15 48 (.force 49 13 (.force 3 11 (.fork 1 0 33))))),
    (0x110000000000880, .force 13 49 (.force 48 15 (.force 28 19 (.force 42 62 (.force 32 47 (.force 16 0 (.fork 24 20 27))))))),
    (0x1000000000000, .force 49 13 (.force 1 33 (.force 3 0 (.force 7 52 (.force 11 15 (.fork 41 56 60)))))),
    (0x2000000000000, .force 48 15 (.force 7 52 (.force 28 19 (.force 42 62 (.force 32 47 (.force 16 0 (.fork 24 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_18020000200002 : Winning 28 0x2006420000 0x18020000200002 :=
  nodePacked 61 0 false
    [(0xdfe7fddfa990fffd, .force 19 28 (.fork 18 16 30)),
    (0x10090000, .force 30 18 (.force 13 49 (.force 45 29 (.fork 15 48 60)))),
    (0x40040000, .force 49 13 (.force 53 57 (.force 48 15 (.force 63 58 (.force 60 62 (.force 28 19 (.force 12 44 (.fork 24 27 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_80004000240008 : Winning 28 0x2006420000 0x80004000240008 :=
  nodePacked 4 0 false
    [(0xff6eff0df0096767, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15)))),
    (0x10000000009080, .force 19 28 (.force 27 24 (.force 49 13 (.force 33 1 (.force 41 45 (.force 9 57 (.force 11 56 (.force 8 10 (.fork 59 42 43))))))))),
    (0x9009100800, .force 7 52 (.force 5 6 (.force 13 49 (.force 9 1 (.force 41 57 (.force 15 48 (.force 33 45 (.force 0 10 (.fork 12 8 14))))))))),
    (0x200800000, .force 48 15 (.force 24 27 (.force 36 12 (.fork 52 7 20))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420010_81004000240008,
     True.intro⟩

public theorem win_2006420000_80004010200008 : Winning 28 0x2006420000 0x80004010200008 :=
  nodePacked 4 0 false
    [(0xff6eff0fe00d6767, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15)))),
    (0x10009009901880, .force 15 48 (.force 49 13 (.force 30 18 (.force 33 1 (.fork 45 41 60))))),
    (0x1000000008000, .force 7 52 (.force 24 27 (.force 49 13 (.force 33 1 (.force 41 45 (.force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_88004000240000 : Winning 28 0x2006420000 0x88004000240000 :=
  nodePacked 4 0 false
    [(0x7766ff0ff0096f6f, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15)))),
    (0x10009009900080, .force 49 13 (.force 33 1 (.force 41 45 (.force 9 57 (.force 11 56 (.force 8 10 (.force 12 0 (.fork 3 6 60)))))))),
    (0x1000000009000, .force 28 19 (.force 52 7 (.force 20 36 (.fork 24 16 27))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420010_888004000240000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420010_8088004000240000,
     True.intro⟩

public theorem win_2006420000_108000000340000 : Winning 28 0x2006420000 0x108000000340000 :=
  nodePacked 60 0 false
    [(0xeef5ddddf989ddd5, .force 49 13 (.force 33 1 (.fork 41 3 45))),
    (0x2220200002222, .force 48 15 (.force 28 19 (.force 12 44 (.fork 24 27 36)))),
    (0x8, .force 49 13 (.force 33 1 (.force 15 48 (.fork 45 30 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_108000000a40000 : Winning 28 0x2006420000 0x108000000a40000 :=
  nodePacked 60 0 false
    [(0xeef5ddddf919ddd5, .force 49 13 (.force 33 1 (.fork 41 3 45))),
    (0x2220200002222, .force 48 15 (.force 28 19 (.force 12 44 (.fork 24 27 36)))),
    (0x8, .force 49 13 (.force 33 1 (.force 15 48 (.fork 45 30 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_248000000240000 : Winning 28 0x2006420000 0x248000000240000 :=
  nodePacked 60 0 false
    [(0xeca6ffdff9997f7f, .force 52 7 (.fork 48 15 56)),
    (0x111000000008080, .force 49 13 (.force 33 1 (.fork 41 3 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_888000000240000 : Winning 28 0x2006420000 0x888000000240000 :=
  nodePacked 63 0 false
    [(0x77767f1f60007f6f, .force 27 24 (.force 19 28 (.force 31 23 (.fork 15 47 48)))),
    (0x1808099918080, .force 49 13 (.force 33 1 (.force 41 45 (.force 60 3 (.force 61 62 (.fork 57 9 53)))))),
    (0x80000, .force 49 13 (.force 52 7 (.force 48 15 (.force 60 56 (.force 61 62 (.fork 53 57 58))))))]
    [4, 38] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00001_200000000820000e,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00001_2000820000e,
     True.intro⟩

public theorem win_2006420000_888000020040000 : Winning 28 0x2006420000 0x888000020040000 :=
  nodePacked 63 0 false
    [(0x840080210001, .force 49 13 (.force 52 7 (.force 48 15 (.force 53 58 (.force 56 60 (.force 27 24 (.force 33 1 (.fork 41 11 45)))))))),
    (0x77507bdd59987bd6, .force 15 48 (.force 31 47 (.force 21 16 (.force 0 42 (.fork 5 10 53))))),
    (0x27000200000428, .force 27 24 (.force 19 28 (.force 31 23 (.force 47 15 (.force 42 32 (.fork 21 0 16))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00001_100000810000e,
     True.intro⟩

public theorem win_2006420000_1208000000240000 : Winning 28 0x2006420000 0x1208000000240000 :=
  nodePacked 54 0 false
    [(0xed24ef0f0000cf3f, .force 49 13 (.force 27 24 (.force 19 28 (.force 23 31 (.force 38 6 (.force 39 36 (.fork 7 52 55))))))),
    (0xc000000040, .force 49 13 (.force 27 24 (.force 19 28 (.force 31 23 (.force 15 48 (.force 47 63 (.force 42 32 (.force 62 2 (.fork 58 10 50))))))))),
    (0x90000000800080, .force 49 13 (.force 27 24 (.force 33 1 (.force 41 45 (.force 38 6 (.force 39 36 (.force 35 44 (.force 47 43 (.fork 32 34 42))))))))),
    (0x3000040003000, .force 52 7 (.force 53 55 (.force 28 19 (.force 24 27 (.force 20 16 (.force 38 6 (.fork 36 4 39))))))),
    (0x1010b9190000, .force 49 13 (.force 52 7 (.force 53 55 (.force 38 6 (.force 50 14 (.force 58 62 (.fork 48 15 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_2008000001200002 : Winning 28 0x2006420000 0x2008000001200002 :=
  nodePacked 41 0 false
    [(0xdff7fddfa890fffd, .force 18 30 (.fork 19 16 28)),
    (0x500d0000, .force 56 11 (.force 52 7 (.fork 48 15 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_2008020001200000 : Winning 28 0x2006420000 0x2008020001200000 :=
  nodePacked 1 0 false
    [(0xdff5fdddf89ddffd, .fork 49 13 33),
    (0x2000200002000, .force 18 30 (.fork 19 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_2008020080200000 : Winning 28 0x2006420000 0x2008020080200000 :=
  nodePacked 1 0 false
    [(0xdff5fddd799ddffd, .fork 49 13 33),
    (0x2000200002000, .force 18 30 (.fork 19 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_2018020000200000 : Winning 28 0x2006420000 0x2018020000200000 :=
  nodePacked 1 0 false
    [(0xdfe5fdddf99ddffd, .fork 49 13 33),
    (0x2000200002000, .force 18 30 (.fork 19 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006420000_8001000001081000 : Winning 28 0x2006420000 0x8001000001081000 :=
  nodePacked 36 0 false
    [(0x200001, .force 13 49 (.force 18 30 (.force 38 39 (.force 50 14 (.force 2 34 (.force 54 6 (.fork 62 42 58))))))),
    (0x7bcebfcfd805ee0e, .force 52 7 (.force 20 4 (.fork 21 23 29))),
    (0x104000009001f0, .force 29 21 (.force 13 49 (.force 30 18 (.force 45 61 (.force 60 15 (.fork 41 3 33))))))]
    [29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206500000_8001000010840008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206500000_8021000010040008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206500000_8401000010040008,
     True.intro⟩

public theorem win_2006420000_8001000020081000 : Winning 28 0x2006420000 0x8001000020081000 :=
  nodePacked 46 0 false
    [(0xb7091001a003, .force 52 7 (.force 30 18 (.force 14 62 (.force 38 50 (.force 54 6 (.force 36 39 (.force 4 20 (.fork 55 21 53)))))))),
    (0x4000000040040004, .force 52 7 (.force 49 13 (.force 33 1 (.force 45 41 (.force 47 44 (.force 42 32 (.force 38 34 (.force 54 6 (.force 36 39 (.force 4 20 (.fork 55 21 53))))))))))),
    (0xbdc088488900dd8, .force 49 13 (.force 30 18 (.force 33 1 (.force 45 41 (.force 47 44 (.force 42 32 (.fork 62 2 14))))))),
    (0x2002005000200220, .force 24 27 (.force 30 18 (.force 62 14 (.force 42 2 (.force 47 32 (.force 8 59 (.force 45 44 (.force 40 56 (.fork 41 33 43))))))))),
    (0x1000000000000000, .force 24 27 (.force 52 7 (.force 30 18 (.force 62 14 (.force 42 2 (.force 34 38 (.force 32 47 (.force 33 35 (.fork 49 1 13)))))))))]
    [14, 24, 33, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2426400000_c000010028001,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2426400000_8000018028001,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2426400000_8200010028001,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2426400000_8000010028021,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2426400000_8000010028401,
     True.intro⟩

public theorem win_2006420000_8003000000081000 : Winning 28 0x2006420000 0x8003000000081000 :=
  nodePacked 50 0 false
    [(0x7b48bf0fd8050f6f, .force 52 7 (.force 38 14 (.force 36 39 (.force 4 20 (.fork 21 29 55))))),
    (0x1000004010, .force 24 27 (.force 52 7 (.force 18 30 (.force 2 34 (.force 62 42 (.force 54 58 (.force 53 55 (.fork 21 5 29)))))))),
    (0x1040800090a080, .force 29 21 (.force 18 30 (.force 2 34 (.force 42 62 (.force 14 38 (.fork 10 6 58)))))),
    (0x80004000200000, .force 18 30 (.force 2 34 (.force 42 62 (.force 59 8 (.force 58 10 (.force 56 57 (.force 47 32 (.force 11 41 (.fork 27 24 43)))))))))]
    [24, 29, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00800_1000000040088081,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00800_1000000000188081,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00800_10000000000880a1,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00800_1000000000088481,
     True.intro⟩

public theorem win_2006420000_8008000000240001 : Winning 28 0x2006420000 0x8008000000240001 :=
  nodePacked 42 1 false
    [(0x76e6f2dff0196666, .force 59 8 (.force 27 24 (.force 11 43 (.force 7 52 (.fork 15 3 48))))),
    (0x110090009800998, .force 2 62 (.force 10 58 (.force 13 49 (.force 14 6 (.fork 15 12 48))))),
    (0x1000, .force 49 13 (.force 19 28 (.force 33 1 (.force 58 10 (.force 41 45 (.force 56 11 (.fork 59 8 57))))))),
    (0x1000000008000, .force 59 8 (.force 27 24 (.force 11 43 (.force 56 41 (.fork 58 10 57)))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_24004600020_1002000018041,
     True.intro⟩

public theorem win_2006420000_8008040000240000 : Winning 28 0x2006420000 0x8008040000240000 :=
  nodePacked 0 1 false
    [(0x7776fb5660007ff6, .force 24 27 (.force 28 19 (.force 16 20 (.fork 48 15 32)))),
    (0x8, .force 48 15 (.force 49 13 (.force 33 1 (.force 16 32 (.force 41 45 (.force 9 57 (.force 11 56 (.force 8 10 (.force 12 4 (.fork 24 27 36)))))))))),
    (0x1000000008000, .force 7 52 (.force 19 28 (.force 49 13 (.force 33 1 (.force 41 45 (.force 56 11 (.force 60 3 (.force 40 20 (.fork 24 8 27))))))))),
    (0x8999990000, .force 7 52 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 15 11 48)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420001_8088040000240000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006420001_8808040000240000,
     True.intro⟩

public theorem win_2006420000_8021000000081000 : Winning 28 0x2006420000 0x8021000000081000 :=
  nodePacked 58 0 false
    [(0x2b020a0008000b11, .force 30 18 (.force 42 10 (.force 62 2 (.force 50 54 (.fork 14 38 46))))),
    (0x50dcb1cfd0b5e0ee, .force 42 10 (.force 59 8 (.force 56 57 (.force 11 41 (.fork 27 24 43))))),
    (0x400000000400, .force 29 21 (.force 49 13 (.force 33 1 (.force 41 45 (.force 56 11 (.fork 57 9 59)))))),
    (0x41000000000, .force 24 27 (.force 49 13 (.force 52 7 (.force 33 1 (.force 41 45 (.force 56 11 (.fork 57 9 59)))))))]
    [24, 29] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00400_1000000040088021,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00400_1000000000188021,
     True.intro⟩

public theorem win_2006420000_8088000000240000 : Winning 28 0x2006420000 0x8088000000240000 :=
  nodePacked 59 0 false
    [(0x6037f19ff099f0ef, .force 42 8 (.force 58 10 (.force 56 57 (.force 27 24 (.fork 11 41 43))))),
    (0x1040080009000500, .force 49 13 (.force 33 1 (.force 41 45 (.force 56 11 (.fork 57 9 58))))),
    (0x700020000000a00, .force 42 8 (.force 32 47 (.force 24 27 (.force 28 19 (.force 16 20 (.fork 48 0 15))))))]
    [4, 38, 42] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00004_200000000820000b,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00004_2000820000b,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00004_4000820000b,
     True.intro⟩

public theorem win_2006420000_8401000000081000 : Winning 28 0x2006420000 0x8401000000081000 :=
  nodePacked 53 0 false
    [(0x7bdebfdf5015efdf, .force 24 27 (.fork 21 5 29)),
    (0x200020, .force 49 13 (.force 57 61 (.force 52 7 (.force 54 55 (.force 41 9 (.force 1 33 (.fork 60 3 51))))))),
    (0x400088800000, .force 29 21 (.force 49 13 (.force 33 1 (.force 41 45 (.fork 57 9 61)))))]
    [24, 29] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00020_1000000040088401,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00020_1000000000188401,
     True.intro⟩

public theorem win_2006420000_8808000000240000 : Winning 28 0x2006420000 0x8808000000240000 :=
  nodePacked 55 0 false
    [(0x7767fb5f6011ff7e, .force 27 24 (.force 7 52 (.force 23 39 (.fork 19 28 31)))),
    (0x8099880000, .force 49 13 (.force 33 1 (.force 41 45 (.force 15 48 (.force 11 56 (.fork 3 7 60)))))),
    (0x10000000000000, .force 49 13 (.force 27 24 (.force 19 28 (.force 23 31 (.force 33 1 (.force 41 45 (.force 15 48 (.force 7 39 (.fork 11 3 56)))))))))]
    [0, 7, 42] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_800000000820000d,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_200000820000d,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_4000820000d,
     True.intro⟩

public theorem win_2006420000_8808000020040000 : Winning 28 0x2006420000 0x8808000020040000 :=
  nodePacked 55 0 false
    [(0x7767bf5f4031ef7f, .force 27 24 (.force 7 52 (.force 23 39 (.fork 19 28 31)))),
    (0x10000000000080, .force 49 13 (.force 28 19 (.force 24 27 (.force 20 16 (.force 33 1 (.force 45 41 (.force 15 48 (.force 60 30 (.force 0 40 (.force 5 10 (.fork 21 23 53))))))))))),
    (0x8099080000, .force 52 7 (.force 53 54 (.force 21 5 (.force 4 38 (.fork 20 23 36))))),
    (0x800000, .force 52 7 (.force 54 53 (.force 38 6 (.force 4 21 (.fork 36 20 39)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_100000000810000d,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006c00002_1000810000d,
     True.intro⟩

public theorem win_2006480000_24010200002 : Winning 28 0x2006480000 0x24010200002 :=
  nodePacked 61 0 false
    [(0xcf7ccd9589915fed, .force 30 18 (.force 13 49 (.force 45 29 (.fork 15 48 60)))),
    (0x2200260062000, .force 27 24 (.force 15 48 (.force 51 39 (.force 7 52 (.fork 3 11 35))))),
    (0x1000000000000, .force 52 7 (.force 30 18 (.force 13 49 (.force 45 29 (.force 60 15 (.force 62 63 (.force 46 14 (.force 42 2 (.fork 47 32 44))))))))),
    (0x1000000000000000, .force 27 24 (.force 23 31 (.force 15 48 (.force 39 51 (.fork 7 52 55)))))]
    [4, 15, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480010_2080024010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480010_81024010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480010_80024810200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480010_80124010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480010_80024010200002,
     True.intro⟩

public theorem win_2006480000_24010200010 : Winning 28 0x2006480000 0x24010200010 :=
  nodePacked 55 0 false
    [(0xdf6fed076007ff6d, .force 7 52 (.force 23 39 (.fork 27 24 31))),
    (0x10009009900080, .force 49 13 (.force 48 15 (.force 51 50 (.force 18 30 (.fork 3 33 35))))),
    (0x80000000, .force 27 24 (.force 7 52 (.force 39 23 (.fork 15 48 51))))]
    [1, 35, 44, 61] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480002_2080024010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480002_2000024810200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480002_2000124010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480002_2000024010200010,
     True.intro⟩

public theorem win_2006480000_24010208000 : Winning 28 0x2006480000 0x24010208000 :=
  nodePacked 51 0 false
    [(0x1007200400067005, .force 27 24 (.force 7 52 (.force 23 31 (.force 55 39 (.force 63 59 (.fork 3 35 43)))))),
    (0xcf70cd9309900fe8, .force 49 13 (.force 50 48 (.force 18 30 (.force 34 2 (.fork 17 0 16))))),
    (0x80010000, .force 49 13 (.force 48 50 (.force 52 7 (.force 30 18 (.force 56 60 (.force 24 27 (.force 12 36 (.force 8 40 (.force 42 59 (.force 58 10 (.force 63 53 (.force 46 29 (.fork 62 2 14))))))))))))),
    (0x100020000000, .force 35 3 (.force 49 13 (.force 50 48 (.force 27 24 (.force 31 23 (.force 18 30 (.force 34 2 (.fork 17 0 16)))))))),
    (0x40000000, .force 49 13 (.force 48 50 (.force 52 7 (.force 60 56 (.force 57 54 (.force 61 53 (.force 62 63 (.force 27 24 (.force 31 23 (.force 42 2 (.force 32 47 (.force 16 0 (.force 18 17 (.fork 3 33 35))))))))))))))]
    [1, 4, 35, 55, 61] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480008_81024010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480008_2001024010200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480008_1024810200000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480008_1024010200002,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2006480008_1024010200010,
     True.intro⟩

public theorem win_2006480000_24810200000 : Winning 28 0x2006480000 0x24810200000 :=
  nodePacked 44 0 false
    [(0x118059508800fe5, .force 49 13 (.force 48 15 (.force 18 30 (.force 17 16 (.fork 33 1 3))))),
    (0xce66e80200066008, .force 7 52 (.force 15 48 (.force 27 24 (.force 23 31 (.fork 39 55 51))))),
    (0x1000000040110000, .force 52 7 (.force 48 15 (.force 24 27 (.force 36 12 (.force 40 32 (.force 8 56 (.force 42 59 (.force 62 2 (.force 58 10 (.force 54 50 (.fork 53 55 63))))))))))),
    (0xa1001000, .force 13 49 (.force 15 48 (.force 30 18 (.force 45 60 (.force 46 47 (.force 62 14 (.force 42 2 (.force 8 59 (.force 10 58 (.force 9 11 (.fork 5 1 0)))))))))))]
    [1, 55, 4, 61, 15, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816400000_124000280010,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2816400000_124000280010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816400000_124000280002,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2816400000_124000280002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816400000_124000288000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_2816400000_124000288000,
     True.intro⟩

public theorem win_2006480000_124010200000 : Winning 28 0x2006480000 0x124010200000 :=
  nodePacked 35 0 false
    [(0x10051701174fe5, .force 49 13 (.force 51 3 (.fork 48 15 50))),
    (0xcf66e880e8802000, .force 7 52 (.force 3 51 (.fork 15 48 11))),
    (0x8, .force 7 52 (.force 15 48 (.force 27 24 (.force 23 31 (.fork 39 51 55))))),
    (0x8000000000000, .force 49 13 (.force 48 15 (.force 18 30 (.force 17 16 (.fork 33 3 1))))),
    (0x8000, .force 3 51 (.force 18 30 (.force 33 48 (.force 49 13 (.fork 17 1 16))))),
    (0x1000000000000, .force 51 3 (.force 27 24 (.force 39 15 (.force 7 52 (.fork 23 55 31)))))]
    [1, 55, 4, 61, 12, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806480000_124010200002,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2806480000_124010200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806480000_124010200010,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2806480000_124010200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806480000_124010201000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2806480000_124010201000,
     True.intro⟩

public theorem win_200a401000_4c401000000 : Winning 28 0x200a401000 0x4c401000000 :=
  nodePacked 46 0 false
    [(0x80080000b0bb0001, .force 13 49 (.force 15 14 (.force 7 52 (.force 3 11 (.force 41 60 (.fork 9 6 57)))))),
    (0x7ff7bb1b4404effe, .force 29 63 (.force 21 17 (.force 23 20 (.fork 19 28 31))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
