module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002c00002_e0000002008 : Winning 28 0x2002c00002 0xe0000002008 :=
  nodePacked 40 0 false
    [(0xff0ff01ffd0fcd05, .force 21 20 (.force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0xf000c0000012f0, .force 19 28 (.force 31 27 (.force 21 20 (.force 16 26 (.fork 17 18 29))))),
    (0x300000, .force 7 52 (.force 19 28 (.force 27 31 (.force 39 55 (.force 15 51 (.fork 26 24 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002c00002_200001010000c : Winning 28 0x2002c00002 0x200001010000c :=
  nodePacked 5 0 false
    [(0xddddfddfec0eddd1, .force 9 13 (.force 21 53 (.fork 41 57 61))),
    (0x20000002200, .force 7 52 (.force 21 53 (.force 55 39 (.fork 4 6 38)))),
    (0x200000, .force 7 52 (.force 4 6 (.force 39 55 (.force 38 36 (.force 12 51 (.force 0 8 (.force 13 9 (.fork 15 10 14)))))))),
    (0x20000000000000, .force 7 52 (.force 4 6 (.force 9 13 (.force 55 39 (.force 21 38 (.fork 41 57 61)))))),
    (0x2200000000000000, .force 7 52 (.force 4 6 (.force 9 13 (.force 55 39 (.fork 21 38 53)))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c00022_200001011000c,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c00022_200001110000c,
     True.intro⟩

public theorem win_2004008003_1000000600810 : Winning 28 0x2004008003 0x1000000600810 :=
  nodePacked 38 2 false
    [(0x10040202000444ec, .force 39 36 (.force 51 27 (.force 34 17 (.force 42 46 (.force 47 32 (.force 43 35 (.force 63 31 (.force 59 55 (.fork 25 8 12))))))))),
    (0xeffafd9dfb0b3300, .force 2 3 (.force 10 5 (.fork 14 6 50)))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004408101_1044400002004,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004408101_1444000002004,
     True.intro⟩

public theorem win_2004008021_1000008210400 : Winning 28 0x2004008021 0x1000008210400 :=
  nodePacked 3 1 false
    [(0xeeeeddddb39e7356, .force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30)))),
    (0x80, .force 1 2 (.force 13 9 (.force 14 12 (.force 38 50 (.force 49 25 (.force 17 33 (.force 34 51 (.force 46 42 (.force 30 62 (.force 22 18 (.fork 60 41 45))))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 30 18 (.fork 60 41 45))))))),
    (0x1110220240400000, .force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008021_100000a010400 : Winning 28 0x2004008021 0x100000a010400 :=
  nodePacked 22 1 false
    [(0xefeeddddb1b07356, .force 30 18 (.force 7 52 (.force 60 45 (.fork 3 11 41)))),
    (0x10020200020888, .force 21 53 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x10002000400c0000, .force 21 53 (.force 63 42 (.force 23 20 (.force 3 43 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008024_5040000400400 : Winning 28 0x2004008024 0x5040000400400 :=
  nodePacked 51 0 false
    [(0xfff0fb0ff0bf0bdb, .force 27 39 (.force 25 24 (.force 13 49 (.fork 12 14 38)))),
    (0x2005003007000, .force 21 53 (.force 31 16 (.force 63 47 (.force 59 55 (.force 27 39 (.force 43 11 (.fork 23 3 19))))))),
    (0x8008000000, .force 21 53 (.force 31 16 (.force 63 47 (.force 55 59 (.force 38 4 (.force 25 12 (.force 17 29 (.force 0 34 (.force 13 49 (.fork 1 3 9))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008028_7004000004000 : Winning 28 0x2004008028 0x7004000004000 :=
  nodePacked 51 0 false
    [(0xefe0cd97bbbb3757, .force 7 11 (.force 22 52 (.force 60 41 (.fork 30 18 45)))),
    (0x1010320840440880, .force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008028_d004000004000 : Winning 28 0x2004008028 0xd004000004000 :=
  nodePacked 49 0 false
    [(0x8420840180211401, .force 25 13 (.force 11 7 (.force 41 56 (.force 45 33 (.fork 60 22 30))))),
    (0x7bd07b9e79de2bd6, .force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c018008_1840100200001,
     True.intro⟩

public theorem win_2004008088_1004010400800 : Winning 28 0x2004008088 0x1004010400800 :=
  nodePacked 6 0 false
    [(0x1, .force 5 4 (.force 21 53 (.force 12 9 (.force 13 14 (.force 25 49 (.force 29 17 (.force 63 46 (.fork 31 16 47)))))))),
    (0x4000040000007706, .force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))),
    (0x10, .force 12 9 (.force 14 13 (.force 10 2 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 0 5 21))))))),
    (0xbffefb9fe9b70000, .force 12 9 (.force 14 13 (.force 10 2 (.fork 5 0 4))))]
    [5, 19, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c8_1004010400820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c8_1004010480800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c8_1004012400800,
     True.intro⟩

public theorem win_2004008088_1020000200804 : Winning 28 0x2004008088 0x1020000200804 :=
  nodePacked 38 0 false
    [(0xcc0afd9ff99f0031, .force 22 52 (.force 6 54 (.force 12 9 (.fork 14 13 50)))),
    (0x1374000002406740, .force 39 36 (.force 51 27 (.force 35 19 (.force 23 55 (.fork 43 47 63))))),
    (0x80000000001000, .force 22 52 (.force 54 6 (.force 30 18 (.force 60 45 (.force 51 57 (.fork 39 27 36))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208088_1024800080800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208088_1124000080800,
     True.intro⟩

public theorem win_2004008088_1024010000800 : Winning 28 0x2004008088 0x1024010000800 :=
  nodePacked 12 0 false
    [(0x200000002000671, .force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 63 29 (.force 47 31 (.fork 45 44 60))))))),
    (0x6006, .force 6 9 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42)))))),
    (0xfdfeed97e9ff0100, .force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009088_1024810000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009088_1124010000800,
     True.intro⟩

public theorem win_20040080a0_1000080210001 : Winning 28 0x20040080a0 0x1000080210001 :=
  nodePacked 32 1 false
    [(0x300022004004080a, .force 6 4 (.force 42 47 (.force 10 58 (.force 2 14 (.fork 22 52 62))))),
    (0x4feed9de3b9a7754, .force 3 11 (.force 22 52 (.force 60 41 (.fork 30 18 45)))),
    (0x8010000000400000, .force 42 47 (.force 3 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 2 58))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004018c00_1840100200001,
     True.intro⟩

public theorem win_20040080a0_1000080440008 : Winning 28 0x20040080a0 0x1000080440008 :=
  nodePacked 33 0 false
    [(0x59dcdddd79994d15, .force 41 45 (.force 21 53 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0xa620200000220002, .force 0 10 (.force 4 6 (.force 12 8 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27))))))),
    (0x2000002003240, .force 41 45 (.force 10 0 (.force 42 58 (.force 32 47 (.force 35 34 (.force 40 43 (.fork 44 36 38)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004048c00_1820200400008,
     True.intro⟩

public theorem win_20040080a0_1000080700000 : Winning 28 0x20040080a0 0x1000080700000 :=
  nodePacked 23 0 false
    [(0x7776771761077747, .force 3 11 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))),
    (0x880088081a080808, .force 0 10 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 4 6 8)))))),
    (0x8800c000000010, .force 10 0 (.force 42 58 (.force 11 3 (.force 8 9 (.force 25 59 (.force 24 27 (.fork 56 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080a0_1000180200001 : Winning 28 0x20040080a0 0x1000180200001 :=
  nodePacked 16 1 false
    [(0x6eeed9de3b9a7756, .force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))),
    (0x808, .force 6 4 (.force 22 52 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0x1110220040440000, .force 3 11 (.force 6 4 (.force 12 9 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040180a0_1040180200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040180a0_8001000180200001,
     True.intro⟩

public theorem win_20040080a0_1020002000600 : Winning 28 0x20040080a0 0x1020002000600 :=
  nodePacked 57 0 false
    [(0xeca6dd8db9ab7007, .force 22 52 (.force 6 4 (.force 30 18 (.force 60 45 (.fork 54 38 51))))),
    (0x8200240040008, .force 21 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))),
    (0x4000000050, .force 53 21 (.force 61 49 (.force 22 52 (.force 30 18 (.force 60 45 (.force 51 54 (.force 39 27 (.force 55 23 (.fork 63 59 62))))))))),
    (0x100, .force 11 3 (.force 21 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))),
    (0x1010001000100000, .force 21 53 (.force 31 16 (.force 63 47 (.force 4 6 (.force 55 38 (.force 51 59 (.fork 39 23 27))))))),
    (0x400000, .force 21 53 (.force 31 16 (.force 63 47 (.force 0 42 (.force 4 6 (.force 38 55 (.force 14 50 (.fork 12 8 13)))))))),
    (0x140000000000000, .force 21 53 (.force 52 22 (.force 4 6 (.force 38 55 (.fork 36 20 39)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c108800_1008000e00080,
     True.intro⟩

public theorem win_20040080a0_1040080200001 : Winning 28 0x20040080a0 0x1040080200001 :=
  nodePacked 63 1 false
    [(0x6eeed9de3b9a7756, .force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))),
    (0x20000000808, .force 22 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))))),
    (0x1110200040440000, .force 3 11 (.force 23 43 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 51 25 27)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c009800_b004002002000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c009800_d004002002000,
     True.intro⟩

public theorem win_20040080a0_111020000000800 : Winning 28 0x20040080a0 0x111020000000800 :=
  nodePacked 60 0 false
    [(0x408d0080010701, .force 30 45 (.force 4 6 (.force 22 18 (.force 21 53 (.force 55 38 (.fork 23 20 39)))))),
    (0x6e0e70df7bde705e, .force 0 10 (.force 21 53 (.force 63 42 (.fork 31 16 47)))),
    (0x80a0000000200000, .force 30 45 (.force 22 18 (.force 6 4 (.force 10 0 (.force 2 14 (.fork 42 58 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080a0_201020002000400 : Winning 28 0x20040080a0 0x201020002000400 :=
  nodePacked 9 0 false
    [(0xfdfefddff9ff0111, .force 3 11 (.force 12 6 (.fork 13 1 14))),
    (0x784e, .force 21 53 (.force 22 52 (.force 18 30 (.force 23 20 (.force 31 16 (.force 27 19 (.fork 39 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080a0_421000080200000 : Winning 28 0x20040080a0 0x421000080200000 :=
  nodePacked 63 0 false
    [(0x6a0edddf3b9b7757, .force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))),
    (0x808, .force 10 0 (.force 22 52 (.force 6 4 (.force 2 14 (.force 62 42 (.force 60 61 (.fork 30 18 45))))))),
    (0x11d0220040440000, .force 3 11 (.force 0 10 (.force 1 2 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040080a0_8001000080200001 : Winning 28 0x20040080a0 0x8001000080200001 :=
  nodePacked 42 1 false
    [(0x6aced9de3b9a7756, .force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))),
    (0x10808, .force 32 47 (.force 6 4 (.force 22 52 (.force 2 62 (.fork 10 14 58))))),
    (0x1110220040440000, .force 3 11 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 2 58))))),
    (0x20000000000000, .force 58 10 (.force 22 52 (.force 30 18 (.force 60 45 (.fork 3 11 41)))))]
    [32, 58] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208c00_8001840000010001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208c00_8021840000000001,
     True.intro⟩

public theorem win_20040080a0_8401000080200000 : Winning 28 0x20040080a0 0x8401000080200000 :=
  nodePacked 53 0 false
    [(0x6aced9df3b9b7756, .force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45)))),
    (0x1110260040440008, .force 0 10 (.force 4 6 (.force 12 8 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27))))))),
    (0x800, .force 22 52 (.force 6 4 (.force 38 54 (.force 30 18 (.force 14 50 (.force 62 46 (.fork 2 10 42)))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200d008800_9001002003000,
     True.intro⟩

public theorem win_2004008480_1004000200030 : Winning 28 0x2004008480 0x1004000200030 :=
  nodePacked 55 0 false
    [(0xcf6ecd87bb8b7345, .force 3 11 (.force 22 52 (.force 60 41 (.fork 30 18 45)))),
    (0x301032184054080a, .force 42 58 (.force 47 32 (.force 63 31 (.force 51 59 (.fork 39 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008480_1004000404040 : Winning 28 0x2004008480 0x1004000404040 :=
  nodePacked 54 0 false
    [(0x80800180b00031, .force 11 3 (.force 42 58 (.force 41 56 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))),
    (0x7b3e7b9e7b0f3b0e, .force 0 5 (.force 42 58 (.force 63 21 (.fork 47 31 32)))),
    (0x8400040000000000, .force 11 3 (.force 41 56 (.force 9 8 (.force 5 0 (.force 1 13 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008480_41000000404040 : Winning 28 0x2004008480 0x41000000404040 :=
  nodePacked 38 0 false
    [(0xc424840180200021, .force 11 3 (.force 9 8 (.force 41 56 (.force 44 35 (.force 39 36 (.force 51 27 (.fork 25 12 57))))))),
    (0x3b9a7b9e7b9f3b1e, .force 0 5 (.force 42 58 (.force 47 32 (.fork 63 21 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004009080_111020000000800 : Winning 28 0x2004009080 0x111020000000800 :=
  nodePacked 60 0 false
    [(0xece2fd0ff1ff057f, .force 14 13 (.force 38 50 (.force 51 25 (.fork 39 27 36)))),
    (0x20c00d00a000200, .force 44 28 (.force 45 30 (.force 46 47 (.force 13 14 (.fork 29 61 63))))),
    (0x6000, .force 30 45 (.force 22 18 (.force 28 44 (.force 25 19 (.force 27 24 (.fork 51 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004048001_1020240000020 : Winning 28 0x2004048001 0x1020240000020 :=
  nodePacked 38 1 false
    [(0xfff2fd0db0fb0fde, .force 39 36 (.force 14 50 (.force 51 27 (.fork 12 13 25)))),
    (0x800900b001000, .force 50 14 (.force 2 34 (.force 3 1 (.force 7 11 (.force 22 52 (.force 54 6 (.fork 62 42 58))))))),
    (0x4000000006000, .force 39 36 (.force 51 27 (.force 12 25 (.force 4 8 (.force 21 55 (.force 42 63 (.fork 34 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004048001_1020240000400 : Winning 28 0x2004048001 0x1020240000400 :=
  nodePacked 38 1 false
    [(0xfff2fd0db0fb0bfe, .force 39 36 (.force 14 50 (.force 51 27 (.fork 12 13 25)))),
    (0x800900b003000, .force 50 14 (.force 2 34 (.force 3 1 (.force 7 11 (.force 22 52 (.force 54 6 (.fork 62 42 58))))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 12 25 (.force 4 8 (.force 34 17 (.force 21 55 (.fork 42 46 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004048001_1020240200000 : Winning 28 0x2004048001 0x1020240200000 :=
  nodePacked 25 1 false
    [(0xdff4fd0db0d90ffc, .force 27 24 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0x2000000007000, .force 10 5 (.force 42 58 (.force 47 32 (.force 59 8 (.force 63 31 (.force 51 55 (.fork 27 24 39))))))),
    (0x8009009020000, .force 10 5 (.force 42 58 (.force 8 59 (.force 12 4 (.fork 13 14 49))))),
    (0x4000000000, .force 13 49 (.force 12 14 (.force 10 5 (.force 42 58 (.fork 8 4 59)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2005408001_1005008200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2005408001_81005008200000,
     True.intro⟩

public theorem win_2004048001_10202c0000000 : Winning 28 0x2004048001 0x10202c0000000 :=
  nodePacked 25 1 false
    [(0x800d009020002, .force 10 5 (.force 42 58 (.force 8 59 (.force 12 4 (.fork 13 14 49))))),
    (0xfff4fd0d00f90ffc, .force 27 24 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0x2000000007000, .force 10 5 (.force 42 58 (.force 63 21 (.force 59 8 (.force 51 55 (.fork 27 24 39))))))]
    [28, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2005408001_1005088080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2005408001_1005088800000,
     True.intro⟩

public theorem win_2004048001_8001020240000000 : Winning 28 0x2004048001 0x8001020240000000 :=
  nodePacked 38 1 false
    [(0x3bdab999bbfb3bda, .force 10 5 (.force 50 14 (.force 34 2 (.fork 42 46 58)))),
    (0x4000440400000424, .force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27)))),
    (0x4000000004000, .force 10 5 (.force 39 36 (.force 51 27 (.force 34 17 (.fork 42 46 58)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2206008001_8401200000440000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2206008001_8021200000440000,
     True.intro⟩

public theorem win_200404c000_1204240000000 : Winning 28 0x200404c000 0x1204240000000 :=
  nodePacked 21 0 false
    [(0x8420840000000421, .force 16 31 (.force 17 19 (.force 13 12 (.fork 25 29 49)))),
    (0x7bde5b9d3bda3bde, .force 5 53 (.force 0 10 (.force 31 16 (.fork 63 42 47)))),
    (0x80010000, .force 5 53 (.force 0 10 (.force 13 12 (.force 1 9 (.force 3 2 (.force 11 7 (.fork 41 56 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200003_b480000 : Winning 28 0x2004200003 0xb480000 :=
  nodePacked 28 2 false
    [(0xffdeffdf60177bdc, .force 5 53 (.fork 15 10 48)),
    (0x20000000000420, .force 48 15 (.fork 16 31 32)),
    (0x1000000808000, .force 31 16 (.force 29 30 (.force 61 41 (.force 5 53 (.fork 13 9 45)))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004280011_d2440000,
     True.intro⟩

public theorem win_2004200003_1b400000 : Winning 28 0x2004200003 0x1b400000 :=
  nodePacked 19 2 false
    [(0xfffeffde00967ffc, .force 16 31 (.fork 48 15 32)),
    (0x10001e0008000, .force 3 2 (.force 41 61 (.force 51 35 (.force 17 34 (.fork 33 45 49)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004280003_1b410000,
     True.intro⟩

public theorem win_2004200003_2040002002100 : Winning 28 0x2004200003 0x2040002002100 :=
  nodePacked 59 2 false
    [(0xf7fcfbde79de5efc, .force 16 31 (.fork 48 15 32)),
    (0x1000180018000, .force 3 2 (.force 53 5 (.force 41 61 (.force 11 56 (.force 43 27 (.force 23 63 (.fork 22 20 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200003_802040002002000 : Winning 28 0x2004200003 0x802040002002000 :=
  nodePacked 8 2 false
    [(0xf7fcfbde79de5efc, .force 16 31 (.fork 48 15 32)),
    (0x1000180018000, .force 12 4 (.force 3 2 (.force 41 61 (.force 11 56 (.fork 9 6 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200021_20044000008400 : Winning 28 0x2004200021 0x20044000008400 :=
  nodePacked 34 1 false
    [(0x3f977b1b40806b9a, .force 17 51 (.force 16 31 (.force 19 18 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))),
    (0x40480080395c1044, .force 16 31 (.force 32 48 (.force 33 35 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))),
    (0x10000, .force 17 51 (.force 25 29 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.force 22 30 (.force 7 52 (.force 4 6 (.force 20 23 (.force 12 8 (.force 60 40 (.fork 28 19 44))))))))))))),
    (0x2020000, .force 16 31 (.force 32 48 (.force 33 35 (.force 41 45 (.force 1 61 (.force 3 2 (.force 22 60 (.force 30 18 (.force 7 52 (.force 56 11 (.force 6 4 (.fork 9 12 13)))))))))))),
    (0x8000800080000000, .force 17 51 (.force 25 29 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.force 19 16 (.fork 22 28 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200021_20044000010400 : Winning 28 0x2004200021 0x20044000010400 :=
  nodePacked 41 1 false
    [(0x2000000000000002, .force 45 33 (.force 15 48 (.force 60 30 (.force 20 40 (.fork 22 3 23))))),
    (0xdfdd9999d9d0d9dc, .force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))),
    (0x22002220e2200, .force 15 48 (.force 11 56 (.force 3 7 (.fork 1 2 61))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2006440008_e0240000080,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2006440008_70240000080,
     True.intro⟩

public theorem win_2004200021_20044080000400 : Winning 28 0x2004200021 0x20044080000400 :=
  nodePacked 34 1 false
    [(0x3202220a0000200a, .force 48 15 (.force 16 32 (.force 17 51 (.force 25 29 (.force 19 18 (.force 28 22 (.fork 24 20 27))))))),
    (0x60050004, .force 51 17 (.force 48 15 (.force 49 50 (.force 25 13 (.force 24 27 (.force 12 36 (.force 8 4 (.force 56 40 (.force 41 11 (.force 57 9 (.fork 60 52 54))))))))))),
    (0x4ddc59901bda5bd0, .force 48 15 (.force 32 16 (.force 33 35 (.force 41 45 (.force 1 61 (.fork 3 2 18)))))),
    (0x8001800100008000, .force 17 51 (.force 25 29 (.force 49 13 (.force 1 33 (.force 2 3 (.force 18 50 (.force 19 16 (.fork 22 28 30))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200021_20044100000400 : Winning 28 0x2004200021 0x20044100000400 :=
  nodePacked 34 1 false
    [(0xbf97fb9a0080fb9a, .force 17 51 (.force 25 29 (.force 16 31 (.force 19 18 (.force 28 22 (.fork 24 20 27)))))),
    (0x4040000051500044, .force 48 15 (.force 17 51 (.force 25 29 (.force 49 13 (.force 33 1 (.force 18 3 (.fork 16 19 31))))))),
    (0xaa090000, .force 51 17 (.force 48 15 (.force 50 49 (.force 18 2 (.force 22 30 (.force 20 23 (.force 52 7 (.fork 60 40 56)))))))),
    (0x40000, .force 17 51 (.force 16 31 (.force 25 29 (.force 49 13 (.force 1 33 (.force 3 2 (.force 15 48 (.force 11 7 (.fork 41 56 61)))))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004440208_20242000840,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004440208_20242001800,
     True.intro⟩

public theorem win_2004200021_20044400000400 : Winning 28 0x2004200021 0x20044400000400 :=
  nodePacked 46 1 false
    [(0xffdebb9a7bde7bde, .force 16 31 (.fork 48 15 32)),
    (0x100000000, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.force 30 28 (.force 60 45 (.fork 62 14 61)))))))]
    [15, 16, 31, 48] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2407001000_1445008000000,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2407001000_445008002000,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2407001000_2445008000000,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2407001000_445008008000,
     True.intro⟩

public theorem win_2004200021_200e0000000400 : Winning 28 0x2004200021 0x200e0000000400 :=
  nodePacked 40 1 false
    [(0xffdef0de7bde7bde, .force 16 31 (.fork 48 15 32)),
    (0x1000100008000, .force 20 60 (.force 22 23 (.force 52 7 (.force 4 36 (.force 8 12 (.force 24 56 (.fork 16 28 31))))))),
    (0x80010000, .force 20 60 (.force 22 23 (.force 52 7 (.force 4 36 (.force 12 8 (.force 15 48 (.force 14 13 (.fork 38 50 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200021_21044000000400 : Winning 28 0x2004200021 0x21044000000400 :=
  nodePacked 25 1 false
    [(0x200e220200002202, .force 16 31 (.force 24 27 (.force 28 20 (.force 17 29 (.fork 19 18 22))))),
    (0x5bd09999d9ddd9dc, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))),
    (0x20000, .force 13 49 (.force 1 9 (.force 3 2 (.force 16 31 (.force 24 27 (.force 20 28 (.force 60 40 (.fork 22 23 41)))))))),
    (0x20000000, .force 13 49 (.force 1 9 (.force 3 2 (.force 27 24 (.force 31 16 (.force 23 19 (.force 63 43 (.force 15 47 (.force 11 7 (.fork 41 56 61))))))))))]
    [34, 46, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600021_21070000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600021_210e0000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600021_421060000000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600021_8021060000000400,
     True.intro⟩

public theorem win_2004200081_b0020000000800 : Winning 28 0x2004200081 0xb0020000000800 :=
  nodePacked 54 1 false
    [(0xff0efdde7bde777e, .force 16 31 (.fork 48 15 32)),
    (0x1000180018000, .force 42 63 (.force 58 10 (.force 62 50 (.force 22 2 (.force 20 23 (.force 60 40 (.force 51 57 (.force 34 17 (.fork 38 6 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208800_1020000002022 : Winning 28 0x2004208800 0x1020000002022 :=
  nodePacked 9 0 false
    [(0x7bfe79de7bde50dc, .force 10 8 (.force 31 16 (.force 42 58 (.fork 63 0 47)))),
    (0x400840100010500, .force 7 3 (.force 22 52 (.force 23 20 (.force 39 55 (.force 27 51 (.force 19 31 (.fork 25 24 28))))))),
    (0x8000000080000000, .force 3 7 (.force 8 10 (.force 12 6 (.force 4 0 (.force 38 55 (.force 39 36 (.fork 51 25 27)))))))]
    [0] (by decide +kernel)
    ⟨moveForcesPacked 3 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208a08_10200000020a3),
     True.intro⟩

public theorem win_2004208800_1040000c00004 : Winning 28 0x2004208800 0x1040000c00004 :=
  nodePacked 62 0 false
    [(0x8000800180010001, .force 41 56 (.force 33 45 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53)))))),
    (0x3110020000000002, .force 3 7 (.force 5 53 (.force 10 0 (.force 9 8 (.force 12 6 (.force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27))))))))),
    (0xeee79de7b1e77f8, .force 31 16 (.force 63 47 (.force 61 60 (.fork 41 1 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208800_1220020002000 : Winning 28 0x2004208800 0x1220020002000 :=
  nodePacked 61 0 false
    [(0x8400840080010401, .force 7 3 (.force 22 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))),
    (0x5bde59df5bde53de, .force 5 53 (.force 31 16 (.force 0 10 (.fork 63 42 47)))),
    (0x20000000000020, .force 7 3 (.force 22 52 (.force 23 20 (.force 31 16 (.force 27 19 (.fork 39 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208800_2001220000002000 : Winning 28 0x2004208800 0x2001220000002000 :=
  nodePacked 29 0 false
    [(0x11100003d0450089, .force 5 53 (.force 25 17 (.force 27 24 (.force 51 39 (.force 12 38 (.force 59 43 (.fork 63 46 55))))))),
    (0xceeedddc0b9a5776, .force 7 3 (.force 22 52 (.force 31 16 (.fork 30 18 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004208800_4001040000c00000 : Winning 28 0x2004208800 0x4001040000c00000 :=
  nodePacked 2 0 false
    [(0x8000000000000089, .force 53 5 (.force 41 56 (.force 61 1 (.force 49 57 (.force 13 25 (.fork 45 29 33)))))),
    (0x3110020000000002, .force 5 53 (.force 10 0 (.force 6 14 (.fork 7 3 4)))),
    (0xeeef9dffb1f7770, .force 41 56 (.force 1 61 (.fork 3 0 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_40102000120 : Winning 28 0x2004220001 0x40102000120 :=
  nodePacked 59 1 false
    [(0x7770bb90f9dd0ece, .force 51 34 (.force 48 15 (.force 50 49 (.force 38 14 (.fork 55 4 63))))),
    (0x8088000400000010, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 15 48 (.force 3 11 (.force 1 2 (.fork 41 60 61)))))))),
    (0x7404a0000f000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 51 34 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_40102000500 : Winning 28 0x2004220001 0x40102000500 :=
  nodePacked 59 1 false
    [(0x7356fbdaf9dd70de, .force 48 15 (.force 53 5 (.force 63 58 (.fork 51 34 55)))),
    (0x4a0000400000020, .force 16 31 (.force 18 19 (.force 48 15 (.force 33 3 (.force 1 49 (.fork 41 45 61)))))),
    (0x8009000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.force 5 53 (.fork 4 6 38))))))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2806001200_135000004000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2806001200_125100004000,
     True.intro⟩

public theorem win_2004220001_4010a000100 : Winning 28 0x2004220001 0x4010a000100 :=
  nodePacked 59 1 false
    [(0xf7defbdef1dd7ade, .force 5 53 (.fork 15 10 48)),
    (0x20000000000420, .force 15 48 (.force 31 16 (.force 63 47 (.fork 51 34 55)))),
    (0x1000000008000, .force 51 34 (.force 55 63 (.force 38 4 (.force 39 36 (.force 53 5 (.force 52 54 (.fork 7 22 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_4010a008000 : Winning 28 0x2004220001 0x4010a008000 :=
  nodePacked 38 1 false
    [(0xf70fea0ef10d7e0e, .force 39 36 (.force 55 4 (.force 53 5 (.force 52 54 (.fork 7 22 23))))),
    (0xf00000005000f0, .force 16 31 (.force 34 51 (.force 39 36 (.force 50 14 (.fork 18 2 19))))),
    (0x119000800000, .force 51 34 (.force 50 14 (.force 49 48 (.force 53 5 (.force 61 57 (.fork 1 33 41))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400048_1025800000800,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400048_1125000000800,
     True.intro⟩

public theorem win_2004220001_104010a000000 : Winning 28 0x2004220001 0x104010a000000 :=
  nodePacked 41 1 false
    [(0x2002200200000002, .force 16 31 (.force 5 53 (.force 15 10 (.force 11 56 (.force 3 7 (.force 19 18 (.fork 51 34 35))))))),
    (0xd7fcd9dcf1ddfefc, .force 1 61 (.fork 33 45 49))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2006c00008_20020000208802,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2006c00008_2020020000208800,
     True.intro⟩

public theorem win_2004220001_20040102000100 : Winning 28 0x2004220001 0x20040102000100 :=
  nodePacked 59 1 false
    [(0x7350bb90f9dd3eee, .force 51 34 (.force 55 63 (.force 38 4 (.force 50 14 (.fork 48 15 49))))),
    (0x48e404e00004010, .force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.force 48 15 (.force 60 56 (.fork 20 23 40))))))),
    (0x8001000000008000, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 34 51 (.force 50 2 (.force 38 14 (.fork 39 36 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_400040102000100 : Winning 28 0x2004220001 0x400040102000100 :=
  nodePacked 59 1 false
    [(0x73defbdef9dd7ade, .force 5 53 (.fork 15 10 48)),
    (0x8020000000000420, .force 51 34 (.force 48 15 (.force 49 50 (.force 33 1 (.force 18 3 (.fork 16 19 31)))))),
    (0x1000000008000, .force 51 34 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.fork 55 39 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_800040102000020 : Winning 28 0x2004220001 0x800040102000020 :=
  nodePacked 8 1 false
    [(0xf770fb90f9dd0ece, .force 48 15 (.force 4 12 (.force 38 55 (.force 51 34 (.fork 50 14 49))))),
    (0x82004000005010, .force 16 31 (.force 18 19 (.force 48 15 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))),
    (0xd000e0000a000, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 12 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_800040102000400 : Winning 28 0x2004220001 0x800040102000400 :=
  nodePacked 8 1 false
    [(0xf770fb90f9dd0aee, .force 48 15 (.force 4 12 (.force 38 55 (.force 51 34 (.fork 50 14 49))))),
    (0x82004000007010, .force 16 31 (.force 18 19 (.force 48 15 (.force 3 33 (.force 2 1 (.fork 34 50 51)))))),
    (0xd000e00008000, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.fork 4 6 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_80004010a000000 : Winning 28 0x2004220001 0x80004010a000000 :=
  nodePacked 8 1 false
    [(0xf7def3def1dd72de, .force 5 53 (.fork 15 10 48)),
    (0x20000000000420, .force 4 12 (.force 38 55 (.force 51 34 (.force 50 14 (.fork 48 15 49))))),
    (0x1000000008000, .force 4 12 (.force 5 53 (.force 7 6 (.force 16 31 (.force 22 52 (.fork 18 19 30))))))]
    [11, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220101_80004010a000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220101_8000c010a000000,
     True.intro⟩

public theorem win_2004220001_820040102000000 : Winning 28 0x2004220001 0x820040102000000 :=
  nodePacked 8 1 false
    [(0xd550bb90f9dd0eee, .force 48 15 (.force 4 12 (.force 51 34 (.force 50 49 (.fork 38 14 55))))),
    (0x8004000001010, .force 15 48 (.force 10 5 (.force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49)))))),
    (0x2287400e0000e000, .force 4 12 (.force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.fork 20 23 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220001_c00040102000000 : Winning 28 0x2004220001 0xc00040102000000 :=
  nodePacked 8 1 false
    [(0x70defbdef9dd7ade, .force 5 53 (.fork 15 10 48)),
    (0x8021000000008420, .force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.force 4 12 (.fork 20 23 36))))))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220101_d00040102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220101_e00040102000000,
     True.intro⟩

public theorem win_2004220008_20002400201 : Winning 28 0x2004220008 0x20002400201 :=
  nodePacked 57 1 false
    [(0x2022000200002422, .force 16 31 (.force 19 18 (.force 51 35 (.force 15 48 (.force 39 27 (.force 38 36 (.force 55 4 (.fork 7 11 23)))))))),
    (0xdddcfddde99159d4, .force 48 15 (.force 33 18 (.force 49 1 (.fork 53 5 61)))),
    (0x1000000000000, .force 53 5 (.force 61 49 (.force 16 31 (.force 19 18 (.force 51 35 (.force 60 54 (.force 63 62 (.force 55 59 (.force 23 43 (.force 39 7 (.fork 38 4 36)))))))))))]
    [15, 18, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004521000_1000004022208000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004521000_1000005022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004521000_1000004022200010,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004521000_1080004022200000,
     True.intro⟩

public theorem win_2004220008_20002408001 : Winning 28 0x2004220008 0x20002408001 :=
  nodePacked 38 1 false
    [(0x7d47750769006c46, .force 5 53 (.force 16 31 (.force 19 18 (.force 35 51 (.force 39 36 (.force 55 4 (.force 23 7 (.fork 43 47 63)))))))),
    (0x10089000900080, .force 16 31 (.force 19 18 (.force 51 35 (.force 50 14 (.force 48 49 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))),
    (0x1100, .force 4 55 (.force 5 53 (.force 16 31 (.force 19 18 (.force 35 51 (.force 6 7 (.force 39 36 (.force 14 50 (.force 47 43 (.force 42 32 (.fork 10 2 58))))))))))),
    (0x800880050000, .force 50 14 (.force 39 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 51 59 (.force 48 49 (.fork 53 5 58)))))))),
    (0x28000000000000, .force 39 36 (.force 50 14 (.force 16 31 (.force 55 4 (.force 23 7 (.force 43 63 (.force 47 35 (.force 42 32 (.force 34 46 (.fork 18 2 19))))))))))]
    [4, 5, 9, 19, 28, 55, 57, 63] (by decide +kernel)
    ⟨moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 5 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006442041_3044040280008)),
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1044000240008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1044400200008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1044000200018,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_81044000200008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1044010200008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1444000200008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400041_1001044000200008,
     True.intro⟩

public theorem win_2004220008_20002440001 : Winning 28 0x2004220008 0x20002440001 :=
  nodePacked 19 1 false
    [(0xfdf6ed1671107df6, .force 31 16 (.force 27 23 (.force 51 35 (.fork 15 39 48)))),
    (0x8000, .force 31 16 (.force 23 27 (.force 43 63 (.force 35 51 (.force 39 47 (.force 38 36 (.fork 55 4 7))))))),
    (0x188810000, .force 48 15 (.force 51 35 (.force 50 49 (.force 38 14 (.force 55 4 (.force 63 59 (.fork 53 5 58))))))),
    (0x810c800000000, .force 31 16 (.force 23 27 (.force 63 43 (.fork 15 47 48))))]
    [9, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042a0008_20002440201,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042b0008_1020082440001),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042a0008_200020002440001,
     True.intro⟩

end TicTacToe.Qubic
