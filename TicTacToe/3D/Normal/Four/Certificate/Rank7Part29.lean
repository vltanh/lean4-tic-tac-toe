module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_5004282001_12002013400000 : Winning 26 0x5004282001 0x12002013400000 :=
  nodePacked 7 1 false
    [(0xff6dff0f6006df6e, .force 55 4 (.force 23 39 (.fork 31 16 27))),
    (0x80000000100010, .force 16 31 (.force 17 18 (.force 42 63 (.fork 34 46 51)))),
    (0x8088800000, .force 14 50 (.force 12 15 (.fork 4 8 55)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5004282081_12002013410000,
     True.intro⟩

public theorem win_5006400082_1000000010101d : Winning 26 0x5006400082 0x1000000010101d :=
  nodePacked 8 5 false
    [(0xefedfe0da9a00c20, .force 18 30 (.force 37 39 (.force 49 13 (.force 17 33 (.fork 19 16 28))))),
    (0x10200, .force 6 54 (.force 24 27 (.force 40 56 (.force 42 59 (.force 32 44 (.fork 37 39 47)))))),
    (0x200a2500ee000, .force 24 27 (.force 40 56 (.force 42 59 (.force 44 32 (.fork 41 35 43)))))]
    [6, 40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400182_1000000010105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400182_1001000010101d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5006400182_101000000010101d,
     True.intro⟩

public theorem win_5006400082_1001000010001d : Winning 26 0x5006400082 0x1001000010001d :=
  nodePacked 60 5 false
    [(0xefe7eea3e9a5ef60, .force 12 51 (.fork 28 19 44)),
    (0x8100c100a0000, .force 37 39 (.force 15 48 (.fork 30 18 45)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1040406204080_400020004880d,
     True.intro⟩

public theorem win_5006400082_101000000010001d : Winning 26 0x5006400082 0x101000000010001d :=
  nodePacked 40 5 false
    [(0xeee6feaff0afee60, .force 24 27 (.fork 12 48 51)),
    (0x9000100, .force 12 51 (.force 14 50 (.force 15 13 (.fork 37 39 48)))),
    (0x8000000000000, .force 24 27 (.force 8 56 (.force 48 12 (.fork 37 15 39))))]
    [12, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400082_101000000010101d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400082_101100000010001d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400082_111000000010001d,
     True.intro⟩

public theorem win_5008241001_80000047480000 : Winning 26 0x5008241001 0x80000047480000 :=
  nodePacked 28 1 false
    [(0xee6feeafa083eeee, .force 60 44 (.force 20 40 (.fork 4 8 52))),
    (0x1110110000100110, .force 42 63 (.force 34 46 (.force 51 17 (.fork 39 15 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008241001_80000057400000 : Winning 26 0x5008241001 0x80000057400000 :=
  nodePacked 19 1 false
    [(0x3777bbab0080affe, .force 42 63 (.force 34 46 (.fork 17 16 51))),
    (0x4800400420024000, .force 31 23 (.force 39 37 (.force 15 51 (.fork 63 42 47)))),
    (0x8000000100000, .force 16 17 (.force 32 48 (.force 37 39 (.fork 42 47 63)))),
    (0x8000040000000000, .force 16 17 (.force 32 48 (.force 40 44 (.force 20 60 (.fork 4 8 52)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50082c1001_80000057410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50082c1001_800000d7400000,
     True.intro⟩

public theorem win_50082c1000_57410000 : Winning 26 0x50082c1000 0x57410000 :=
  nodePacked 20 0 false
    [(0xff6fffaf0082efef, .fork 4 52 55),
    (0x80000000000010, .force 31 23 (.force 39 37 (.force 15 51 (.force 63 47 (.force 46 29 (.fork 42 0 34)))))),
    (0x20000000, .force 31 23 (.fork 4 52 55)),
    (0x10000000000000, .force 4 55 (.force 0 8 (.force 37 39 (.force 40 60 (.force 32 44 (.fork 42 47 63))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50083c1000_d7410000,
     True.intro⟩

public theorem win_50082c1000_d7400000 : Winning 26 0x50082c1000 0xd7400000 :=
  nodePacked 29 0 false
    [(0x40000000101, .force 39 37 (.force 55 4 (.force 63 46 (.fork 51 15 59)))),
    (0x3f7fbbaf0082aeee, .force 4 55 (.force 63 46 (.fork 0 8 42))),
    (0x80000000100010, .force 16 17 (.force 37 39 (.force 53 5 (.force 63 46 (.force 48 58 (.fork 0 32 42)))))),
    (0xc000400000004000, .force 4 55 (.force 0 8 (.force 16 17 (.force 20 52 (.force 32 48 (.fork 40 44 60))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50282c1000_d7410000,
     True.intro⟩

public theorem win_5008431000_b7200000 : Winning 26 0x5008431000 0xb7200000 :=
  nodePacked 30 0 false
    [(0xedb7eda70090edb7, .force 6 54 (.force 3 9 (.force 19 18 (.force 35 51 (.fork 41 44 60))))),
    (0x12400200000c0248, .force 37 39 (.force 52 7 (.force 4 20 (.force 0 8 (.force 34 51 (.force 42 46 (.fork 32 47 48))))))),
    (0x8100800000000, .force 6 54 (.force 3 9 (.force 18 19 (.force 33 48 (.force 37 39 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5008431000_e7200000 : Winning 26 0x5008431000 0xe7200000 :=
  nodePacked 28 0 false
    [(0xefbfedaf009cedb7, .force 6 54 (.force 60 44 (.fork 3 9 41))),
    (0x1040120000000248, .force 37 39 (.force 52 7 (.force 4 20 (.force 0 8 (.force 32 48 (.force 34 51 (.fork 42 46 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014200081_10002003482000 : Winning 26 0x5014200081 0x10002003482000 :=
  nodePacked 49 1 false
    [(0xffe07b8e60169f7e, .force 16 31 (.force 48 32 (.fork 50 14 51))),
    (0x40000004000, .force 16 31 (.force 4 55 (.force 32 48 (.force 44 40 (.fork 12 8 60))))),
    (0xd800188810000, .force 4 55 (.force 5 6 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5014200081_12002003480000 : Winning 26 0x5014200081 0x12002003480000 :=
  nodePacked 13 1 false
    [(0x7be0fb8fe8970b5e, .force 14 50 (.force 15 12 (.force 10 5 (.fork 42 58 63)))),
    (0x8400040000008420, .force 16 31 (.force 4 55 (.force 32 48 (.force 44 40 (.fork 12 8 60))))),
    (0xd000000005000, .force 4 55 (.force 5 6 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_5032081000_8110b00400000 : Winning 26 0x5032081000 0x8110b00400000 :=
  nodePacked 34 0 false
    [(0x7ff7aaa0cdb7efff, .fork 46 42 63),
    (0x8000440000000000, .force 31 30 (.force 27 23 (.fork 24 26 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_5032081000_8110d00400000 : Winning 26 0x5032081000 0x8110d00400000 :=
  nodePacked 33 0 false
    [(0xfff2eea08800effb, .force 17 21 (.force 16 18 (.fork 24 20 48))),
    (0x5000045b50004, .force 37 39 (.force 45 41 (.fork 13 49 61)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5232081000_8110d00420000,
     True.intro⟩

public theorem win_5084401008_800800b880000 : Winning 26 0x5084401008 0x800800b880000 :=
  nodePacked 15 0 false
    [(0xff73ff2f70370f77, .fork 14 13 50),
    (0x84000000006000, .force 7 11 (.fork 6 9 54))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5084409008_800800b880080,
     True.intro⟩

public theorem win_5092800001_45710000 : Winning 26 0x5092800001 0x45710000 :=
  nodePacked 18 1 false
    [(0x80808000a, .force 51 12 (.force 34 17 (.force 50 2 (.force 49 48 (.fork 37 13 39))))),
    (0x4000400021004, .force 27 19 (.force 39 37 (.force 15 51 (.force 7 55 (.force 63 47 (.fork 3 11 43)))))),
    (0xfff3ffa32000eff0, .force 51 12 (.force 34 17 (.force 2 50 (.force 19 27 (.fork 3 1 35)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_5092840001_8000045710000,
     True.intro⟩

public theorem win_5092800001_8000005710000 : Winning 26 0x5092800001 0x8000005710000 :=
  nodePacked 42 1 false
    [(0x7777bbab080aeeee, .force 8 59 (.force 12 4 (.force 46 34 (.fork 29 30 63)))),
    (0x8880000020001110, .force 34 46 (.force 37 39 (.force 32 47 (.force 35 33 (.fork 44 40 41))))),
    (0x400400040000, .force 30 29 (.force 8 59 (.force 12 4 (.force 44 60 (.force 40 32 (.fork 41 35 43))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_21904c08000_10008ce400000000,
     True.intro⟩

public theorem win_5404402008_904000100d000 : Winning 26 0x5404402008 0x904000100d000 :=
  nodePacked 50 0 false
    [(0xfff27b0ababb0ff3, .force 39 37 (.fork 18 2 30)),
    (0x100040000, .force 54 6 (.force 58 62 (.force 41 60 (.force 56 11 (.force 57 59 (.force 25 9 (.fork 37 39 49))))))),
    (0x802040000000, .force 2 18 (.force 1 0 (.force 5 9 (.force 6 54 (.force 4 7 (.force 21 55 (.fork 20 23 52)))))))]
    [2, 39] (by decide +kernel)
    ⟨transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_1000816500040_1008000000291208,
     transportedSparse sym136 (by decide +kernel) (by decide +kernel) win_1000816500040_1048000000281208,
     True.intro⟩

public theorem win_6002244004_4000440044400400 : Winning 26 0x6002244004 0x4000440044400400 :=
  nodePacked 58 0 false
    [(0xbbf5bb9fb99b0bfb, .force 13 49 (.fork 12 15 51)),
    (0x1000, .force 50 34 (.force 49 13 (.force 53 5 (.fork 48 51 63)))),
    (0x200000000a000, .force 51 12 (.force 34 50 (.fork 17 0 29))),
    (0x8000000000000, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002258000_8000044420021 : Winning 26 0x6002258000 0x8000044420021 :=
  nodePacked 34 1 false
    [(0xaff72000b9883fde, .force 36 39 (.force 42 46 (.force 32 47 (.force 44 40 (.fork 35 33 41))))),
    (0x1000000000004000, .force 39 36 (.force 55 4 (.force 7 23 (.force 3 11 (.force 33 48 (.force 35 32 (.fork 41 44 45))))))),
    (0x9000100000, .force 13 49 (.force 12 14 (.force 46 42 (.force 29 63 (.force 45 61 (.force 44 47 (.fork 41 33 35))))))),
    (0x4000df0b00000000, .force 4 55 (.force 36 39 (.force 20 52 (.force 24 28 (.force 12 48 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002601002_1008120810000008 : Winning 26 0x6002601002 0x1008120810000008 :=
  nodePacked 19 0 false
    [(0xedb5ed95cd95cff5, .force 49 13 (.fork 17 29 33)),
    (0x202000220022000, .force 54 6 (.force 53 5 (.fork 52 7 55)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6002681002_1048120810000008,
     True.intro⟩

public theorem win_6002612000_700000400d000 : Winning 26 0x6002612000 0x700000400d000 :=
  nodePacked 51 0 false
    [(0xeff0ef8fc8900fff, .force 19 28 (.fork 17 18 29)),
    (0x10001000310e0000, .force 36 39 (.force 20 23 (.fork 4 52 55)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_1000204109009_1000222040440080,
     True.intro⟩

public theorem win_6006200101_70000019020 : Winning 26 0x6006200101 0x70000019020 :=
  nodePacked 43 1 false
    [(0x7774b08bc0cc460e, .force 13 49 (.force 55 4 (.force 27 24 (.force 17 29 (.force 51 34 (.fork 59 11 63)))))),
    (0x8800000181008d0, .force 14 50 (.force 17 29 (.force 34 51 (.force 39 36 (.force 35 47 (.force 49 13 (.fork 33 1 32))))))),
    (0x2000000002000, .force 14 50 (.force 55 4 (.force 17 29 (.force 27 24 (.force 59 11 (.fork 51 34 63)))))),
    (0x400420020000, .force 27 24 (.force 55 4 (.force 59 11 (.force 63 51 (.force 23 3 (.force 7 39 (.fork 22 20 52))))))),
    (0x1001001000000, .force 17 29 (.force 51 34 (.force 55 4 (.force 63 59 (.force 3 23 (.force 1 2 (.fork 49 13 33))))))),
    (0x8008000000000000, .force 14 50 (.force 27 24 (.force 11 59 (.force 10 9 (.force 6 2 (.force 22 54 (.force 7 52 (.force 55 4 (.fork 23 20 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006200101_e0000019020 : Winning 26 0x6006200101 0xe0000019020 :=
  nodePacked 40 1 false
    [(0xfefdf09ff0de4ede, .force 13 49 (.fork 24 27 56)),
    (0x102000009002000, .force 14 50 (.force 4 55 (.force 20 60 (.fork 36 39 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006500800_40070000089000 : Winning 26 0x6006500800 0x40070000089000 :=
  nodePacked 43 0 false
    [(0xf7bdf09ff0a747ff, .force 13 49 (.fork 27 24 59)),
    (0x802000009002000, .force 14 50 (.force 7 52 (.force 23 21 (.fork 39 36 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006500800_400e0000089000 : Winning 26 0x6006500800 0x400e0000089000 :=
  nodePacked 40 0 false
    [(0xffaff00ff9a7076f, .force 52 7 (.fork 36 4 39)),
    (0x10001000004090, .force 13 49 (.force 24 27 (.force 16 28 (.fork 21 23 31)))),
    (0x8000002000, .force 14 50 (.force 52 7 (.force 4 36 (.fork 21 23 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014418000_1001000142100001 : Winning 26 0x6014418000 0x1001000142100001 :=
  nodePacked 40 1 false
    [(0xef0efe9e298e7f0e, .force 52 7 (.force 21 31 (.force 54 6 (.fork 53 5 55)))),
    (0xa0000080200010, .force 14 50 (.force 12 13 (.force 6 54 (.force 3 9 (.fork 7 11 52))))),
    (0x40000000000060, .force 14 50 (.force 39 36 (.force 31 21 (.force 63 47 (.force 51 27 (.force 55 59 (.fork 7 23 52))))))),
    (0x80, .force 14 50 (.force 12 13 (.force 6 54 (.force 10 2 (.force 3 9 (.force 31 21 (.force 63 47 (.force 43 23 (.fork 42 41 58)))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_6902241000_b041200080008,
     True.intro⟩

public theorem win_6014418000_1011000142000001 : Winning 26 0x6014418000 0x1011000142000001 :=
  nodePacked 56 1 false
    [(0xeeeeff0e280e7ffe, .force 20 24 (.force 36 39 (.fork 21 23 31))),
    (0x9081a00000, .force 14 50 (.force 12 13 (.force 6 54 (.force 11 41 (.fork 3 7 9)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1002004604804_4000004b0c8,
     True.intro⟩

public theorem win_6014680000_8000042011048 : Winning 26 0x6014680000 0x8000042011048 :=
  nodePacked 9 0 false
    [(0xff67ff0fa906ed27, .force 7 52 (.force 23 20 (.fork 39 36 55))),
    (0x80008000900090, .force 5 53 (.force 1 13 (.force 15 48 (.force 41 61 (.force 11 56 (.fork 10 0 8)))))),
    (0x10001000000000, .force 5 53 (.force 1 13 (.force 14 50 (.force 41 61 (.force 11 56 (.force 10 8 (.fork 15 0 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018008208_400000064c0080 : Winning 26 0x6018008208 0x400000064c0080 :=
  nodePacked 30 0 false
    [(0xffb7ff0fa1b07d77, .fork 39 36 51),
    (0x8009000000000, .force 60 45 (.fork 12 6 44))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6058008208_400000064d0080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6058008208_400000064e0080,
     True.intro⟩

public theorem win_6018008208_40000046480080 : Winning 26 0x6018008208 0x40000046480080 :=
  nodePacked 18 0 false
    [(0xffb7ff0fa1b37d77, .fork 39 36 51),
    (0x8009000000000, .force 33 48 (.force 41 45 (.force 44 35 (.fork 12 6 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6021400018_8021401000001040 : Winning 26 0x6021400018 0x8021401000001040 :=
  nodePacked 58 0 false
    [(0x7306bf8fcc00efa7, .force 21 55 (.force 25 17 (.force 28 19 (.fork 20 16 23)))),
    (0x8480000129f0000, .force 41 60 (.force 44 35 (.force 45 33 (.force 61 13 (.fork 21 1 55))))),
    (0x200000, .force 60 41 (.force 7 52 (.force 15 11 (.force 30 45 (.force 28 31 (.force 26 18 (.fork 25 19 27))))))),
    (0x80000000000000, .force 41 60 (.force 45 33 (.force 61 13 (.force 21 1 (.force 20 23 (.force 28 16 (.fork 25 17 19)))))))]
    [52] (by decide +kernel)
    ⟨moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_1062820808040_8000c80204001208),
     True.intro⟩

public theorem win_6021400018_8401401000001040 : Winning 26 0x6021400018 0x8401401000001040 :=
  nodePacked 53 0 false
    [(0x7b5ebf8fde9fef87, .fork 21 5 55),
    (0x80000000200020, .force 60 41 (.force 7 52 (.force 15 11 (.force 30 45 (.force 28 31 (.force 25 19 (.fork 26 18 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024009001_1460002002100 : Winning 26 0x6024009001 0x1460002002100 :=
  nodePacked 59 1 false
    [(0x7156309f59de40ce, .force 5 10 (.force 21 53 (.force 31 16 (.force 55 4 (.fork 63 47 51))))),
    (0x8000800080210010, .force 14 50 (.force 10 5 (.force 6 2 (.force 22 54 (.force 7 52 (.fork 3 9 11)))))),
    (0x420000000000c20, .force 39 36 (.force 50 14 (.force 51 27 (.force 34 17 (.force 63 55 (.force 31 47 (.force 30 28 (.fork 18 2 22)))))))),
    (0x88000000000000, .force 5 10 (.force 21 53 (.force 31 16 (.force 30 28 (.force 60 45 (.force 22 18 (.fork 20 23 40)))))))]
    [9, 40, 43, 57] (by decide +kernel)
    ⟨transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082001021_8000004710410,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082001021_8000004650410,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082001021_8000044610410,
     transportedSparse sym98 (by decide +kernel) (by decide +kernel) win_1044082001021_8000004e10410,
     True.intro⟩

public theorem win_6024009001_1460002002200 : Winning 26 0x6024009001 0x1460002002200 :=
  nodePacked 57 1 false
    [(0x715eb09fd9df40ce, .force 5 10 (.force 21 53 (.fork 4 8 55))),
    (0x84a0000000200c10, .force 39 36 (.force 51 27 (.force 60 54 (.force 30 45 (.fork 28 31 44))))),
    (0x800000000000000, .force 8 4 (.force 39 36 (.force 51 27 (.force 60 54 (.force 30 45 (.fork 28 31 44))))))]
    [5, 8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1042004821001_4401718000,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1042004821001_4400718010,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1042004821001_4400718040,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1042004821001_40004400718000,
     True.intro⟩

public theorem win_6024009001_1470002002000 : Winning 26 0x6024009001 0x1470002002000 :=
  nodePacked 43 1 false
    [(0x715eb09fd9df48ce, .force 5 10 (.force 21 53 (.fork 4 8 55))),
    (0x430, .force 39 36 (.force 35 47 (.force 50 14 (.force 51 27 (.force 3 19 (.force 34 17 (.fork 2 1 18))))))),
    (0x8ca0000000200000, .force 8 4 (.force 14 50 (.force 10 5 (.force 9 11 (.fork 6 2 3)))))]
    [8, 9, 57] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14042201009_8040004540104,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14042201009_8040004540500,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14042201009_408040004540100,
     True.intro⟩

public theorem win_6024009001_14e0002002000 : Winning 26 0x6024009001 0x14e0002002000 :=
  nodePacked 40 1 false
    [(0xe5fe009f09ef4cfe, .force 60 20 (.force 28 44 (.fork 30 31 45))),
    (0x1800b000d0100000, .force 8 4 (.force 14 50 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [8, 9, 57] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14002241009_8040044500104,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14002241009_8040044500500,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_14002241009_408040044500100,
     True.intro⟩

public theorem win_6024009001_201460002002000 : Winning 26 0x6024009001 0x201460002002000 :=
  nodePacked 9 1 false
    [(0xfdfeb09fd9ff40ce, .force 8 4 (.fork 10 5 11)),
    (0xc30, .force 39 36 (.force 3 6 (.force 51 27 (.force 2 1 (.force 34 17 (.fork 50 14 18))))))]
    [8, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024009201_201460002002100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024009201_201470002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024009201_2014e0002002000,
     True.intro⟩

public theorem win_6024400202_2202020002220000 : Winning 26 0x6024400202 0x2202020002220000 :=
  nodePacked 53 0 false
    [(0xdd0dfd9fd99dfd3d, .force 52 7 (.fork 54 6 55)),
    (0xd00000000000c0, .force 13 5 (.force 14 50 (.fork 15 12 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024400202_2220020002220000 : Winning 26 0x6024400202 0x2220020002220000 :=
  nodePacked 49 0 false
    [(0xddd0fd9fd99d3dfd, .force 48 15 (.fork 50 14 51)),
    (0xd00000000c000, .force 5 13 (.force 7 52 (.fork 6 4 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_20222000e : Winning 26 0x6024480001 0x20222000e :=
  nodePacked 49 4 false
    [(0xdff0fd9dd9953770, .force 48 15 (.fork 50 14 51)),
    (0x880, .force 50 14 (.fork 48 15 51)),
    (0xc00000000c000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28))))),
    (0x1000000000000, .force 18 30 (.force 7 52 (.force 39 36 (.force 23 55 (.force 50 14 (.force 27 31 (.force 15 51 (.force 5 10 (.fork 6 4 54)))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000808429001_8008000080b80008,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1000808429001_8080080b80008,
     True.intro⟩

public theorem win_6024480001_2000222000e : Winning 26 0x6024480001 0x2000222000e :=
  nodePacked 61 4 false
    [(0xcdfcdd9d99915dd0, .force 15 48 (.force 45 13 (.fork 30 18 60))),
    (0x1000000008020, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28))))),
    (0x1000200040042000, .force 6 54 (.force 7 52 (.force 5 4 (.fork 15 10 48))))]
    [9, 33, 49, 57] (by decide +kernel)
    ⟨transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1014030008009_d000540400001000,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1014030008009_9000d40400001000,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1014030008009_9000740400001000,
     transportedSparse sym119 (by decide +kernel) (by decide +kernel) win_1014030008009_b000540400001000,
     True.intro⟩

public theorem win_6024480001_4000222010c : Winning 26 0x6024480001 0x4000222010c :=
  nodePacked 59 1 false
    [(0xf70ffb0f0101fe62, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28))))),
    (0xf0008098900090, .force 14 50 (.force 15 48 (.force 13 12 (.force 45 61 (.fork 30 18 60))))),
    (0x1040040000, .force 54 6 (.force 52 7 (.force 55 53 (.force 51 63 (.force 57 60 (.force 58 56 (.fork 50 14 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_40002224108 : Winning 26 0x6024480001 0x40002224108 :=
  nodePacked 59 1 false
    [(0xf7aefb9dd9913006, .force 15 48 (.force 6 54 (.force 5 10 (.fork 7 4 52)))),
    (0x500000000004f0, .force 30 18 (.force 31 28 (.force 27 23 (.force 39 36 (.fork 15 48 51))))),
    (0x200040a00, .force 7 52 (.force 6 54 (.force 5 4 (.fork 15 10 48)))),
    (0x1000000008000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_200000222000e : Winning 26 0x6024480001 0x200000222000e :=
  nodePacked 33 4 false
    [(0xcff0dd9999917ff0, .force 15 48 (.force 30 18 (.fork 45 41 60))),
    (0x2001000000008000, .force 41 45 (.force 35 44 (.force 32 34 (.force 39 36 (.fork 47 42 43))))),
    (0x100c200440040000, .force 6 54 (.force 7 52 (.force 5 4 (.fork 15 10 48))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6224480001_202000222000e,
     True.intro⟩

public theorem win_6024480001_4040002220108 : Winning 26 0x6024480001 0x4040002220108 :=
  nodePacked 59 1 false
    [(0xb30afb8fd9857a06, .force 7 52 (.force 6 54 (.force 5 4 (.fork 15 10 48)))),
    (0x44500000000004f0, .force 39 36 (.force 30 18 (.force 31 28 (.force 27 23 (.fork 15 48 51))))),
    (0x1000000008000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28))))),
    (0xa0001000100000, .force 15 48 (.force 6 54 (.force 5 10 (.fork 7 4 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_80004000222000c : Winning 26 0x6024480001 0x80004000222000c :=
  nodePacked 8 1 false
    [(0xf7affb9fd995ee02, .force 4 12 (.force 6 54 (.fork 7 5 52))),
    (0x500000000010f0, .force 30 18 (.force 31 28 (.force 27 23 (.force 39 36 (.fork 15 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_800040002224008 : Winning 26 0x6024480001 0x800040002224008 :=
  nodePacked 8 1 false
    [(0xf70ffb9fd995ae06, .force 6 54 (.force 7 52 (.fork 4 5 12))),
    (0xf00000000010f0, .force 30 18 (.force 31 28 (.force 27 23 (.force 39 36 (.fork 15 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_804040002220008 : Winning 26 0x6024480001 0x804040002220008 :=
  nodePacked 8 1 false
    [(0xf7abfb9fd995ee06, .force 7 52 (.force 4 12 (.fork 6 5 54))),
    (0x500000000010f0, .force 30 18 (.force 31 28 (.force 27 23 (.force 39 36 (.fork 15 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024480001_200000000222000e : Winning 26 0x6024480001 0x200000000222000e :=
  nodePacked 41 4 false
    [(0x52000000040470, .force 33 45 (.force 48 15 (.force 32 16 (.fork 35 34 44)))),
    (0x1000000008080, .force 33 45 (.force 35 44 (.force 32 34 (.force 39 36 (.fork 47 42 43))))),
    (0xdfacfd9dd9917b00, .force 6 54 (.force 15 48 (.force 5 10 (.fork 7 4 52))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26016800001_80001000701110,
     True.intro⟩

public theorem win_6024480002_40222000d : Winning 26 0x6024480002 0x40222000d :=
  nodePacked 51 4 false
    [(0x7ff0fb9bd9953bb0, .force 50 14 (.fork 48 15 49)),
    (0x6000000004440, .force 18 30 (.force 39 36 (.fork 15 27 48))),
    (0x1000000008000, .force 39 36 (.force 7 52 (.force 23 55 (.force 31 27 (.fork 30 18 28)))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080423000_8000c40022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080423000_8000c00022208001,
     True.intro⟩

public theorem win_6024480002_4000222000d : Winning 26 0x6024480002 0x4000222000d :=
  nodePacked 63 4 false
    [(0x77f6bb0bd8956ef0, .force 12 46 (.force 36 39 (.fork 48 15 24))),
    (0x409001001000, .force 30 18 (.force 31 28 (.fork 15 47 48))),
    (0x1000000008000, .force 46 12 (.force 14 50 (.fork 30 18 62)))]
    [8, 34, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080422001_8800840022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080422001_8000c40022208000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080422001_8000840022209000,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_26080422001_8000840022208100,
     True.intro⟩

public theorem win_6024480002_800000222000d : Winning 26 0x6024480002 0x800000222000d :=
  nodePacked 34 4 false
    [(0x3ff0bb999991bff0, .force 14 50 (.force 30 18 (.fork 46 42 62))),
    (0xc007000040044000, .force 42 46 (.force 32 47 (.force 36 39 (.force 44 40 (.fork 35 33 41))))),
    (0x400200000000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6242210004_102000444000b,
     True.intro⟩

public theorem win_6024480002_800000000222000d : Winning 26 0x6024480002 0x800000000222000d :=
  nodePacked 42 4 false
    [(0x7ffe000059117ff0, .force 34 46 (.force 32 47 (.force 35 33 (.force 36 39 (.fork 44 40 41))))),
    (0x1f30b00008000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.fork 30 18 28))))),
    (0x8000040000, .force 7 52 (.force 6 54 (.force 10 58 (.force 5 4 (.force 13 9 (.force 47 32 (.force 45 61 (.fork 46 34 44)))))))),
    (0x1080000000, .force 7 52 (.force 15 48 (.force 34 46 (.force 32 47 (.force 30 18 (.force 33 35 (.fork 45 41 60)))))))]
    [23, 34, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_26008610100_8000007021011,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_26008610100_8001007001011,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_26008610100_8000407001011,
     True.intro⟩

public theorem win_6024480004_4000000042224008 : Winning 26 0x6024480004 0x4000000042224008 :=
  nodePacked 46 0 false
    [(0x8400040400003641, .force 39 36 (.force 7 52 (.force 23 55 (.force 27 31 (.fork 15 48 51))))),
    (0x3bd6bb9b999509b2, .force 42 34 (.force 58 10 (.force 63 12 (.fork 48 15 53)))),
    (0x21000000008000, .force 39 36 (.force 42 34 (.force 47 32 (.force 35 43 (.fork 44 41 45)))))]
    [51] (by decide +kernel)
    ⟨moveForcesPacked 42 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym140 (by decide +kernel) (by decide +kernel) win_14086700800_e0011818008),
     True.intro⟩

public theorem win_6024481000_1000002260048 : Winning 26 0x6024481000 0x1000002260048 :=
  nodePacked 33 0 false
    [(0xdff0dd99d9910733, .force 14 50 (.force 13 15 (.fork 45 41 61))),
    (0x200e00000000e884, .force 41 45 (.force 35 44 (.force 34 32 (.fork 46 42 63)))),
    (0x220400000000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.force 30 28 (.force 46 63 (.fork 14 50 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024488000_1000002264008 : Winning 26 0x6024488000 0x1000002264008 :=
  nodePacked 33 0 false
    [(0xee06ff0d50012f67, .force 7 52 (.force 39 36 (.force 23 55 (.fork 27 31 51)))),
    (0x11f0000089901090, .force 41 45 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43))))),
    (0x9000000000, .force 6 54 (.force 45 41 (.force 30 60 (.force 31 28 (.force 47 63 (.force 42 32 (.fork 46 34 44))))))),
    (0x8000000000000, .force 39 36 (.force 41 45 (.force 35 44 (.force 47 43 (.fork 32 34 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6102281000_9041800040008 : Winning 26 0x6102281000 0x9041800040008 :=
  nodePacked 33 0 false
    [(0xfff4fb84ddd1cff5, .force 49 13 (.fork 17 1 29)),
    (0x20022002, .force 5 53 (.force 4 55 (.force 7 6 (.fork 22 28 52))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_6114508000_1011010042010001,
     True.intro⟩

public theorem win_6102281000_9041a00000008 : Winning 26 0x6102281000 0x9041a00000008 :=
  nodePacked 18 0 false
    [(0xfff4fb84ddd0cff7, .force 49 13 (.fork 17 16 29)),
    (0x20032000, .force 53 5 (.force 55 4 (.force 22 28 (.fork 52 7 54))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_61022c1000_b041a00000008,
     True.intro⟩

public theorem win_6102281000_b041800000008 : Winning 26 0x6102281000 0xb041800000008 :=
  nodePacked 50 0 false
    [(0xfff0fb8459d0aff7, .force 17 29 (.force 26 14 (.fork 16 18 31))),
    (0xa4034000, .force 53 5 (.force 22 28 (.force 54 6 (.fork 52 7 55))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1002004602804_4000004d288,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1002004602804_4000004d0c8,
     True.intro⟩

public theorem win_6183400000_1010014110001 : Winning 26 0x6183400000 0x1010014110001 :=
  nodePacked 60 1 false
    [(0xedb6fe9e68aeefbe, .force 54 6 (.fork 51 12 57)),
    (0x248000000001040, .force 41 3 (.force 33 45 (.fork 35 34 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6183400000_1001000014110001 : Winning 26 0x6183400000 0x1001000014110001 :=
  nodePacked 40 1 false
    [(0xefeeee0e68aeef7e, .force 52 7 (.fork 36 39 44)),
    (0x10000000000080, .force 56 8 (.fork 36 39 44)),
    (0x1000, .force 44 36 (.force 42 47 (.fork 8 56 59))),
    (0x109000000000, .force 12 51 (.force 42 47 (.fork 8 56 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6192800000_45710000 : Winning 26 0x6192800000 0x45710000 :=
  nodePacked 18 0 false
    [(0x1100119000000101, .force 12 51 (.force 13 49 (.force 15 14 (.fork 47 42 63)))),
    (0xeef7ee0e280aeefe, .force 36 39 (.force 44 40 (.fork 12 51 60))),
    (0x8000000001000, .force 47 42 (.force 63 15 (.force 43 3 (.fork 39 35 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6204481000_1000002260048 : Winning 26 0x6204481000 0x1000002260048 :=
  nodePacked 29 0 false
    [(0xdff0dd99d9910733, .force 14 50 (.force 13 15 (.fork 45 41 61))),
    (0x200e00000000e884, .force 41 45 (.force 35 44 (.force 34 32 (.fork 46 42 63)))),
    (0x220400000000, .force 7 52 (.force 39 36 (.force 23 55 (.force 31 27 (.force 30 28 (.force 46 63 (.fork 14 50 62)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
