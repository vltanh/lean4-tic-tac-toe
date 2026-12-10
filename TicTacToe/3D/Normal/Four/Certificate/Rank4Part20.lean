module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29001_4640000 : Winning 29 0x29001 0x4640000 :=
  nodePacked 30 1 false
    [(0x2fff8bff0b080ffa, .force 14 13 (.force 46 62 (.force 29 63 (.force 60 45 (.fork 28 31 44))))),
    (0xd000700030000004, .force 4 8 (.force 13 14 (.force 5 10 (.force 6 7 (.fork 9 1 3))))),
    (0x40000006000, .force 8 4 (.force 10 5 (.force 9 11 (.force 60 45 (.force 51 34 (.force 57 54 (.fork 25 38 41)))))))]
    [16, 20, 23, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1801009_e480000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1801009_e440000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1801009_4e400000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1801009_1e400000,
     True.intro⟩

public theorem win_29001_40640000 : Winning 29 0x29001 0x40640000 :=
  nodePacked 26 1 false
    [(0xfff3ff3bb0096ffa, .force 51 34 (.force 27 39 (.fork 25 24 38))),
    (0xc00c40b000004, .force 5 10 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1409008_22b00000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1409008_2b20000,
     True.intro⟩

public theorem win_29001_44240000 : Winning 29 0x29001 0x44240000 :=
  nodePacked 22 1 false
    [(0xfbb7fbbb3998600e, .force 5 10 (.force 4 8 (.force 6 7 (.force 38 54 (.fork 51 25 34))))),
    (0x400040000000b90, .force 51 34 (.force 38 25 (.force 6 54 (.force 10 5 (.fork 14 2 13))))),
    (0x460, .force 4 8 (.force 51 34 (.force 25 38 (.force 28 19 (.force 60 44 (.force 41 3 (.fork 57 9 54))))))),
    (0x48004402000000, .force 5 10 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249008_224a0000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249008_32420000,
     True.intro⟩

public theorem win_29001_200700000 : Winning 29 0x29001 0x200700000 :=
  nodePacked 23 1 false
    [(0xff77ff70f70d6a0e, .force 51 34 (.force 39 27 (.force 7 55 (.force 4 8 (.fork 5 6 10))))),
    (0x570, .force 14 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 26 50 (.fork 37 36 48)))))),
    (0x88008d08000080, .force 14 13 (.force 10 5 (.force 6 2 (.force 9 3 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_200e00000 : Winning 29 0x29001 0x200e00000 :=
  nodePacked 20 1 false
    [(0x20000200000066ee, .force 60 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x110, .force 5 10 (.force 13 14 (.force 9 1 (.force 60 40 (.force 51 34 (.force 57 54 (.fork 25 38 41))))))),
    (0xdffffdfdff0d0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_20200200002 : Winning 29 0x29001 0x20200200002 :=
  nodePacked 61 2 false
    [(0x100000004000fdc, .force 13 14 (.force 51 34 (.force 45 29 (.force 60 30 (.force 57 54 (.force 49 53 (.fork 25 37 38))))))),
    (0x4000000020, .force 51 34 (.force 13 14 (.force 45 29 (.force 60 30 (.force 57 54 (.force 49 53 (.force 37 25 (.fork 48 26 50)))))))),
    (0xa0000000002000, .force 4 8 (.force 51 34 (.force 25 38 (.force 27 39 (.force 24 26 (.force 36 48 (.force 20 52 (.force 60 40 (.fork 28 16 44))))))))),
    (0x4000, .force 10 5 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 42 58 (.fork 8 4 59))))))),
    (0xde5fdd9dfbdd0000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_202600004_d000000040008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_202600004_7000000040008,
     True.intro⟩

public theorem win_29001_22200200000 : Winning 29 0x29001 0x22200200000 :=
  nodePacked 45 1 false
    [(0xdfefddddff9d0004, .force 5 10 (.force 4 8 (.force 13 14 (.force 6 7 (.fork 9 1 3))))),
    (0x10000000406fd8, .force 60 30 (.force 28 44 (.force 20 40 (.force 24 16 (.force 51 34 (.force 27 39 (.fork 25 26 38)))))))]
    [1, 5, 61] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_220001009_222002002000,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_220001009_222002000200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_220001009_2222002000000,
     True.intro⟩

public theorem win_29001_220200200000 : Winning 29 0x29001 0x220200200000 :=
  nodePacked 37 1 false
    [(0xdff7dd00f5dd6ffc, .force 51 34 (.force 39 27 (.fork 38 25 36))),
    (0x800dd0a000000, .force 5 10 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009008_20020220002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009008_2000020020220000,
     True.intro⟩

public theorem win_29001_2000000200200002 : Winning 29 0x29001 0x2000000200200002 :=
  nodePacked 41 2 false
    [(0x20000000040fec, .force 13 14 (.force 51 34 (.force 27 39 (.force 25 38 (.force 26 24 (.fork 37 48 49)))))),
    (0x81002000006010, .force 51 34 (.force 39 27 (.force 38 25 (.force 35 44 (.force 3 19 (.force 22 60 (.fork 6 9 54))))))),
    (0xdf5efd9dffd90000, .force 10 5 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13))))),
    (0x4000000000, .force 5 10 (.force 4 8 (.force 7 6 (.force 11 3 (.force 26 56 (.force 51 34 (.force 27 39 (.force 24 25 (.fork 48 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_2000020200200000 : Winning 29 0x29001 0x2000020200200000 :=
  nodePacked 1 2 false
    [(0xdfffddddffdd09dc, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 3 2 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29003_2000022200200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29003_2000220200200000,
     True.intro⟩

public theorem win_29001_80000000b0000000 : Winning 29 0x29001 0x80000000b0000000 :=
  nodePacked 30 1 false
    [(0x67be, .force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.force 18 22 (.force 16 19 (.fork 48 32 37))))))),
    (0x40, .force 8 4 (.force 13 14 (.force 51 34 (.force 25 38 (.force 27 39 (.force 26 24 (.fork 37 48 49))))))),
    (0x7fffffff0ffd0800, .force 4 8 (.force 13 14 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_80000000d0000000 : Winning 29 0x29001 0x80000000d0000000 :=
  nodePacked 29 1 false
    [(0x7ff7ffbb0ddd6ffe, .force 51 34 (.fork 25 21 38)),
    (0x8004402200000, .force 8 4 (.force 14 13 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_80000000e0000000 : Winning 29 0x29001 0x80000000e0000000 :=
  nodePacked 28 1 false
    [(0x6eeeeeef0eec6eee, .force 4 8 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x1111111001110110, .force 5 10 (.force 13 14 (.force 9 1 (.force 51 34 (.force 25 38 (.force 19 22 (.fork 3 6 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_8021000080000000 : Winning 29 0x29001 0x8021000080000000 :=
  nodePacked 58 1 false
    [(0x63de, .force 10 5 (.force 26 42 (.force 51 34 (.force 27 39 (.fork 25 24 38))))),
    (0x420, .force 8 4 (.force 51 34 (.force 27 39 (.force 25 38 (.force 24 26 (.force 56 40 (.fork 59 42 57))))))),
    (0x7bdeffff7ffd0800, .force 13 14 (.force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29001_8401000080000000 : Winning 29 0x29001 0x8401000080000000 :=
  nodePacked 53 1 false
    [(0x7bd6fb9b59dd6bde, .force 5 10 (.force 21 37 (.force 51 34 (.fork 25 29 38)))),
    (0x420, .force 13 14 (.force 51 34 (.force 25 38 (.force 29 21 (.force 61 45 (.fork 49 37 57)))))),
    (0x8046426200000, .force 8 4 (.force 14 13 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200007_4000000000004408 : Winning 29 0x200007 0x4000000000004408 :=
  nodePacked 17 4 false
    [(0x8c88044404001010, .force 61 41 (.force 49 33 (.force 53 57 (.force 25 29 (.fork 37 5 13))))),
    (0x3377bbbb99ddabe0, .force 51 34 (.force 63 42 (.force 55 59 (.force 25 29 (.fork 38 4 12))))),
    (0x22000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 38 44 (.fork 42 46 63))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4044000400000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4404000400000008,
     True.intro⟩

public theorem win_200007_4000040000004008 : Winning 29 0x200007 0x4000040000004008 :=
  nodePacked 17 4 false
    [(0xddd99dd9ddd9dd0, .force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37))))),
    (0x22002200000020, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x9200020000000200, .force 51 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x2000, .force 33 49 (.force 51 34 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))))),
    (0x2000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 37 45 (.force 38 44 (.force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))))))))),
    (0x20000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2000200000000000, .force 49 33 (.force 51 34 (.force 48 50 (.force 32 16 (.force 25 29 (.force 38 12 (.force 55 4 (.force 63 59 (.force 53 58 (.force 54 52 (.fork 37 5 13)))))))))))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4044040000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4404040000000008,
     True.intro⟩

public theorem win_200007_4000040040000008 : Winning 29 0x200007 0x4000040040000008 :=
  nodePacked 17 4 false
    [(0xdfc39dc0dd99dd0, .force 49 33 (.force 25 29 (.force 41 61 (.force 13 37 (.fork 9 5 57))))),
    (0x3002300000020, .force 51 34 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 54 (.force 20 40 (.force 22 23 (.force 28 19 (.fork 12 38 44))))))))),
    (0x9200820000040200, .force 51 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 37 13 (.force 5 53 (.fork 15 10 26))))))),
    (0x30002000, .force 49 33 (.force 51 34 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 58 63 (.force 26 15 (.fork 16 31 32))))))))),
    (0x82000000, .force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 37 45 (.force 38 44 (.force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.fork 5 6 53))))))))))),
    (0x2000000000000000, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 15 10 (.fork 12 14 38)))))))]
    [14, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4044040000000008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200027_4440040000000008,
     True.intro⟩

public theorem win_20000b_804404 : Winning 29 0x20000b 0x804404 :=
  nodePacked 6 4 false
    [(0x4ffff0ffff0fbbb0, .force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))),
    (0x90000d0000500000, .force 9 12 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))),
    (0x2000020000000000, .force 12 9 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000101004 : Winning 29 0x20000b 0x2000101004 :=
  nodePacked 51 4 false
    [(0xfff0ffd1fdc0cff0, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000602072000, .force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000401004 : Winning 29 0x20000b 0x2000401004 :=
  nodePacked 51 4 false
    [(0xbfe4fbd0ff90ef70, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))),
    (0x800080000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 57 54 (.force 25 9 (.fork 17 29 34))))))),
    (0x4000000000000000, .force 42 63 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [7, 42, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_1000002480004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_1040002400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_1000012400004,
     True.intro⟩

public theorem win_20000b_20000011004 : Winning 29 0x20000b 0x20000011004 :=
  nodePacked 15 4 false
    [(0x37777177751e6670, .force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51)))))),
    (0xc888888888800080, .force 5 10 (.force 13 9 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))),
    (0x2000900, .force 5 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x40000400000, .force 5 10 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 51 34 (.fork 27 24 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_20002020004 : Winning 29 0x20000b 0x20002020004 :=
  nodePacked 48 4 false
    [(0x7dfed1d00908fdf0, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43)))))),
    (0xdb0010000, .force 18 33 (.force 63 42 (.force 53 58 (.force 37 5 (.force 26 15 (.force 22 30 (.fork 23 20 43))))))),
    (0x8000080040d40000, .force 16 32 (.force 26 31 (.force 15 37 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))),
    (0x200204000000, .force 32 16 (.force 42 63 (.force 37 47 (.force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))))),
    (0x40000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))))]
    [9, 37, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_22200000024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_22002000024,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_222000000024,
     True.intro⟩

public theorem win_20000b_22000001004 : Winning 29 0x20000b 0x22000001004 :=
  nodePacked 33 4 false
    [(0xfff4fd90fdd8cff0, .force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x2002000, .force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0x1000000010000, .force 63 42 (.force 17 49 (.force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 23 20 43))))))),
    (0x2000000020000, .force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.force 25 59 (.force 24 27 (.force 20 28 (.fork 40 56 60)))))))))))),
    (0x4d00000000, .force 17 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.force 23 20 (.fork 63 42 43))))))),
    (0x8000000000000, .force 17 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.force 8 9 (.fork 25 29 59))))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20020b_1020002000044,
     True.intro⟩

public theorem win_20000b_42000001004 : Winning 29 0x20000b 0x42000001004 :=
  nodePacked 51 4 false
    [(0xbff43b90ff90eff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000a00090000, .force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))),
    (0x404400060000, .force 19 35 (.force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.force 39 15 (.force 55 7 (.fork 63 43 59))))))))]
    [22, 32, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_1040002400004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_1040002000104,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_801040002000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20800b_4001040002000004,
     True.intro⟩

public theorem win_20000b_82000001004 : Winning 29 0x20000b 0x82000001004 :=
  nodePacked 51 4 false
    [(0xfff47750ffd0eff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3808700070000, .force 35 19 (.force 41 61 (.force 38 44 (.force 55 4 (.fork 63 42 59))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_1000002000001004 : Winning 29 0x20000b 0x1000002000001004 :=
  nodePacked 48 4 false
    [(0xeff4efd0efd0eff0, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x8000000090000, .force 33 18 (.force 61 41 (.force 63 42 (.force 53 58 (.fork 49 17 57))))),
    (0x2000600060000, .force 16 32 (.force 26 31 (.force 41 61 (.force 11 56 (.force 15 7 (.force 10 5 (.fork 42 58 63))))))),
    (0x900000000, .force 33 18 (.force 49 17 (.force 61 41 (.force 53 57 (.fork 63 42 58)))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_1011000002000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20100b_1101000002000004,
     True.intro⟩

public theorem win_20000b_2000000000028004 : Winning 29 0x20000b 0x2000000000028004 :=
  nodePacked 12 4 false
    [(0x110, .force 6 9 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 38 54 (.force 35 44 (.fork 51 19 25)))))))),
    (0x80080c3008000020, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000ec0, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))))),
    (0x5f77f30ff75d6000, .force 4 8 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0xc000800000, .force 8 4 (.force 9 6 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000002000024 : Winning 29 0x20000b 0x2000000002000024 :=
  nodePacked 51 4 false
    [(0xdff4fff0fdd0ffd0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000700070000, .force 63 42 (.force 43 23 (.force 59 55 (.force 27 11 (.force 39 15 (.fork 35 19 47)))))),
    (0x800080000, .force 42 63 (.force 34 17 (.force 38 46 (.force 4 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000000002020004 : Winning 29 0x20000b 0x2000000002020004 :=
  nodePacked 15 4 false
    [(0x3bd0, .force 10 5 (.force 42 63 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 7 11 (.force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))),
    (0xdffffffffddd4000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_2000002000001004 : Winning 29 0x20000b 0x2000002000001004 :=
  nodePacked 51 4 false
    [(0xdff4ffd0ffd0eff0, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x3000e000f0000, .force 63 42 (.force 23 43 (.force 22 20 (.force 55 59 (.force 38 4 (.force 54 6 (.fork 60 41 57))))))),
    (0x100000000, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000b_8000002000001004 : Winning 29 0x20000b 0x8000002000001004 :=
  nodePacked 17 4 false
    [(0x7ff0bfd0dfd0eff0, .force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))),
    (0x3000b00010000, .force 51 34 (.force 41 61 (.force 60 22 (.force 57 54 (.fork 25 9 29))))),
    (0x40000, .force 41 61 (.force 60 22 (.force 49 33 (.force 51 34 (.force 50 48 (.force 57 54 (.fork 25 9 29))))))),
    (0x4000000080000, .force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))),
    (0x400000000, .force 33 49 (.force 18 48 (.force 16 19 (.force 26 31 (.force 22 30 (.fork 41 60 61)))))),
    (0x400000000000, .force 29 25 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))),
    (0x8000000000000, .force 33 49 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.force 56 11 (.fork 60 22 52)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20002b_8021000002000004,
     True.intro⟩

public theorem win_200013_17000000000 : Winning 29 0x200013 0x17000000000 :=
  nodePacked 39 2 false
    [(0x8000080000c, .force 41 61 (.force 8 12 (.force 42 63 (.force 25 59 (.force 9 57 (.force 5 13 (.fork 10 11 15))))))),
    (0xfffe00eff0fffe0, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x7000020000500000, .force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 23 55 (.fork 63 42 43)))))),
    (0x8000040000000000, .force 3 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 23 55 (.force 22 20 (.fork 41 60 61)))))))]
    [32, 44] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220821_80000000808088,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_220821_80008000008088,
     True.intro⟩

public theorem win_200013_1e000000000 : Winning 29 0x200013 0x1e000000000 :=
  nodePacked 36 2 false
    [(0x10000000d0000c, .force 8 12 (.force 41 61 (.force 42 63 (.force 25 59 (.force 9 57 (.force 5 13 (.fork 10 11 15))))))),
    (0xcfeffc0fff0fffe0, .force 41 61 (.force 3 2 (.force 20 52 (.fork 22 23 60)))),
    (0x3000020000000000, .force 2 3 (.force 42 63 (.force 20 52 (.fork 22 23 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_2000000070000 : Winning 29 0x200013 0x2000000070000 :=
  nodePacked 19 2 false
    [(0x200000000000000c, .force 38 55 (.force 12 8 (.force 25 51 (.force 22 28 (.force 20 23 (.force 52 36 (.force 7 37 (.fork 6 5 54)))))))),
    (0xdd55edb7ffd0ffe0, .force 41 61 (.force 38 55 (.force 35 44 (.fork 3 2 51)))),
    (0x2a8124800000000, .force 2 3 (.force 8 12 (.force 42 63 (.force 22 62 (.fork 25 28 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_20000000b0000 : Winning 29 0x200013 0x20000000b0000 :=
  nodePacked 18 2 false
    [(0xc, .force 12 8 (.force 61 41 (.force 63 42 (.force 29 46 (.force 13 45 (.force 5 9 (.fork 15 10 14))))))),
    (0x4dddf1ffff00ffe0, .force 3 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb2200e0000d00000, .force 2 3 (.force 50 34 (.force 38 55 (.force 12 8 (.force 14 26 (.force 10 6 (.fork 15 5 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_20000000e0000 : Winning 29 0x200013 0x20000000e0000 :=
  nodePacked 16 2 false
    [(0x7bdcfbde73507fcc, .force 48 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x40100218c808020, .force 3 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8020040000000000, .force 38 55 (.force 26 31 (.force 12 8 (.force 48 32 (.force 36 24 (.fork 37 15 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_2000002022000 : Winning 29 0x200013 0x2000002022000 :=
  nodePacked 37 2 false
    [(0x220000000000034c, .force 53 5 (.force 55 38 (.force 52 54 (.force 22 7 (.fork 20 23 36))))),
    (0x200000000010a0, .force 3 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))),
    (0xddddffdffdddcc00, .force 3 2 (.force 5 53 (.force 6 7 (.fork 12 8 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_2002000022000 : Winning 29 0x200013 0x2002000022000 :=
  nodePacked 25 2 false
    [(0xff75ff9ffdddceec, .force 12 8 (.fork 38 51 55)),
    (0x88004000001100, .force 41 61 (.force 3 2 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_2002002020000 : Winning 29 0x200013 0x2002002020000 :=
  nodePacked 13 2 false
    [(0x4c, .force 12 8 (.force 15 14 (.fork 5 9 10))),
    (0x1320, .force 3 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xfffdffdffdddcc80, .force 9 5 (.force 3 2 (.fork 12 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_7000000020000 : Winning 29 0x200013 0x7000000020000 :=
  nodePacked 51 2 false
    [(0xff70ffbffdddeeec, .force 38 55 (.fork 12 8 25)),
    (0x80004002001100, .force 3 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_b000000020000 : Winning 29 0x200013 0xb000000020000 :=
  nodePacked 50 2 false
    [(0xc, .force 38 55 (.force 12 8 (.force 61 41 (.force 14 26 (.force 63 42 (.force 29 46 (.fork 13 15 45))))))),
    (0xdd0f1ffff0dffe0, .force 41 61 (.force 63 42 (.force 3 2 (.force 23 43 (.fork 22 20 60))))),
    (0x72200e0000d00000, .force 2 3 (.force 18 34 (.force 38 55 (.force 12 8 (.force 14 26 (.force 10 6 (.fork 15 5 13))))))),
    (0x8000000000000000, .force 3 2 (.force 41 61 (.force 12 8 (.force 6 9 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_e000000020000 : Winning 29 0x200013 0xe000000020000 :=
  nodePacked 48 2 false
    [(0x7bd0fb5e73dc7fcc, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0x842004a18c018020, .force 3 2 (.force 18 33 (.force 12 8 (.force 36 24 (.force 20 52 (.force 22 23 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_80020000000220 : Winning 29 0x200013 0x80020000000220 :=
  nodePacked 25 2 false
    [(0x7777f9fffddfeccc, .force 42 63 (.fork 8 12 59)),
    (0x8800040000001100, .force 3 2 (.force 17 29 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))),
    (0x8000000000000, .force 8 12 (.fork 42 59 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_200013_d0000000100000 : Winning 29 0x200013 0xd0000000100000 :=
  nodePacked 53 2 false
    [(0x200040ccec, .force 12 8 (.force 61 41 (.force 49 57 (.force 63 42 (.force 29 46 (.fork 17 25 33)))))),
    (0xff0fffdfff8f3300, .force 3 2 (.force 5 37 (.force 15 10 (.fork 7 6 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_780 : Winning 29 0x200019 0x780 :=
  nodePacked 11 1 false
    [(0x7377b3bbf15ff066, .force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))),
    (0xc8840440e800000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000c0000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b80 : Winning 29 0x200019 0xb80 :=
  nodePacked 10 1 false
    [(0x7bde7bde7bde7046, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))),
    (0x8421842184018020, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d80 : Winning 29 0x200019 0xd80 :=
  nodePacked 9 1 false
    [(0x5100030004500006, .force 42 63 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 6 25))))),
    (0x2efff8fffb0ff060, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000040000800000, .force 1 2 (.force 5 13 (.force 6 12 (.force 37 53 (.force 38 55 (.force 39 36 (.force 41 61 (.fork 22 54 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8700 : Winning 29 0x200019 0x8700 :=
  nodePacked 11 1 false
    [(0x7377b3bbf15f70e6, .force 55 38 (.force 63 42 (.force 43 23 (.fork 59 27 51)))),
    (0xc8840440e800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8b00 : Winning 29 0x200019 0x8b00 :=
  nodePacked 10 1 false
    [(0x6, .force 55 38 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 39 (.force 37 52 (.fork 5 6 53))))))),
    (0xffff0ffff8f70e0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x70000b0000500000, .force 38 55 (.force 2 1 (.force 14 6 (.force 26 50 (.fork 42 58 63))))),
    (0x8000040000000000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 12 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8d00 : Winning 29 0x200019 0x8d00 :=
  nodePacked 9 1 false
    [(0x6, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 6 25))))),
    (0x70e0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xffffffffffdf0000, .force 1 2 (.force 5 13 (.fork 6 7 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_b800 : Winning 29 0x200019 0xb800 :=
  nodePacked 14 1 false
    [(0x1000030000500006, .force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 42 46 63)))))))),
    (0xfffd0ffdf8f07e0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xe0002c0020000000, .force 2 1 (.force 6 10 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_d800 : Winning 29 0x200019 0xd800 :=
  nodePacked 13 1 false
    [(0x2000000020000006, .force 63 42 (.force 23 43 (.force 22 20 (.force 55 38 (.force 7 39 (.force 37 52 (.fork 5 6 53))))))),
    (0xfff38ff1f0f07e0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000c500c0d00000, .force 1 2 (.force 5 9 (.force 6 7 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 1 2 (.force 5 9 (.force 6 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_70002 : Winning 29 0x200019 0x70002 :=
  nodePacked 19 2 false
    [(0xff75ffb5fdd0eee4, .force 51 35 (.force 38 55 (.fork 12 8 25))),
    (0x2001100, .force 51 35 (.force 63 42 (.fork 55 38 59))),
    (0x88004800000000, .force 12 8 (.force 6 9 (.force 5 7 (.force 63 42 (.force 23 43 (.force 31 27 (.fork 15 10 47)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_272,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_2072,
     True.intro⟩

public theorem win_200019_b0002 : Winning 29 0x200019 0xb0002 :=
  nodePacked 18 2 false
    [(0xed0dfcbdfd00c084, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x80004002003760, .force 63 42 (.force 23 43 (.force 22 20 (.force 26 30 (.force 41 60 (.force 11 56 (.force 15 7 (.fork 48 33 37)))))))),
    (0x2030000800800, .force 33 48 (.force 38 55 (.force 12 8 (.force 51 25 (.force 42 63 (.force 34 46 (.force 2 50 (.force 22 62 (.fork 6 9 54))))))))),
    (0x1270000000500000, .force 55 38 (.force 12 8 (.force 6 9 (.force 63 42 (.force 23 43 (.fork 7 5 39))))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210049_2b2,
     True.intro⟩

public theorem win_200019_200030002 : Winning 29 0x200019 0x200030002 :=
  nodePacked 49 2 false
    [(0xf5ddf9ddfdd00004, .force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 13 25 (.fork 15 10 14)))))),
    (0x220000088e0, .force 55 38 (.force 63 42 (.force 51 59 (.force 48 50 (.force 53 58 (.force 54 52 (.fork 57 60 61))))))),
    (0xa20000002007300, .force 55 38 (.force 63 42 (.force 23 43 (.force 7 39 (.force 5 6 (.fork 15 10 11)))))),
    (0x40000000400, .force 38 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 37 13 (.force 53 5 (.fork 57 41 61)))))))]
    [18, 19] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211081_272,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211081_2072,
     True.intro⟩

public theorem win_200019_200070000 : Winning 29 0x200019 0x200070000 :=
  nodePacked 19 1 false
    [(0xff75ffb5fdd0eee4, .force 38 55 (.force 12 8 (.fork 51 25 35))),
    (0x8a004802001100, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_272,
     True.intro⟩

public theorem win_200019_2000b0000 : Winning 29 0x200019 0x2000b0000 :=
  nodePacked 18 1 false
    [(0x8000040000000004, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x7771bbb9dfd0efe0, .force 38 55 (.force 42 63 (.force 34 46 (.fork 2 1 50)))),
    (0x88e404420001000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210049_2b2,
     True.intro⟩

public theorem win_200019_800070000 : Winning 29 0x200019 0x800070000 :=
  nodePacked 19 1 false
    [(0x6, .force 38 55 (.force 12 8 (.force 6 9 (.force 25 51 (.fork 22 28 54))))),
    (0xdfe0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xfffffff7ffd02000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000b0000 : Winning 29 0x200019 0x8000b0000 :=
  nodePacked 18 1 false
    [(0x8000040000000006, .force 33 48 (.force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40))))))),
    (0x7f79bbb1ffd0ffe0, .force 2 1 (.force 34 50 (.force 38 55 (.fork 42 46 63)))),
    (0x86404600000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_6000100004 : Winning 29 0x200019 0x6000100004 :=
  nodePacked 41 1 false
    [(0x70500000004000c2, .force 8 12 (.force 42 63 (.force 25 59 (.force 9 57 (.force 40 43 (.force 56 24 (.fork 11 10 26))))))),
    (0xfaff90fff8fff20, .force 61 1 (.force 60 22 (.fork 63 42 62))),
    (0x8000040000000000, .force 22 60 (.force 12 8 (.force 9 6 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_28000000090008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000228001_28000800010008,
     True.intro⟩

public theorem win_200019_6000100100 : Winning 29 0x200019 0x6000100100 :=
  nodePacked 15 1 false
    [(0xffffff0fffcf7006, .force 5 10 (.fork 7 6 11)),
    (0x660, .force 1 2 (.force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.fork 63 42 47)))))),
    (0x880, .force 2 1 (.force 10 5 (.force 42 63 (.force 22 62 (.force 26 58 (.force 30 18 (.fork 60 41 45)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_7000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_e000100100,
     True.intro⟩

public theorem win_200019_6000101000 : Winning 29 0x200019 0x6000101000 :=
  nodePacked 51 1 false
    [(0x7000204064006, .force 35 19 (.force 63 42 (.force 59 55 (.force 43 23 (.force 27 11 (.fork 39 15 47)))))),
    (0xfff0ff00fbc1afe0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x900080000, .force 1 2 (.force 41 61 (.force 17 34 (.force 25 29 (.force 57 9 (.fork 60 22 54)))))),
    (0x400000000, .force 1 2 (.force 35 19 (.force 41 61 (.force 42 63 (.force 43 40 (.force 39 47 (.force 15 27 (.force 5 10 (.fork 7 6 11)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_1000007100000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_100000e100000,
     True.intro⟩

public theorem win_200019_7000100000 : Winning 29 0x200019 0x7000100000 :=
  nodePacked 39 1 false
    [(0x10000000005306, .force 63 42 (.force 23 43 (.force 7 55 (.force 5 6 (.fork 15 10 11))))),
    (0x400460, .force 63 42 (.force 43 23 (.force 47 35 (.force 15 31 (.force 27 51 (.fork 11 7 59)))))),
    (0x8880, .force 1 2 (.force 12 8 (.force 63 42 (.force 61 41 (.force 9 6 (.force 13 5 (.fork 29 45 46))))))),
    (0xffefff0fff8f2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
