module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6024200004_4000440002400100 : Winning 27 0x6024200004 0x4000440002400100 :=
  nodePacked 59 0 false
    [(0x464000000000461, .force 15 48 (.force 39 36 (.force 51 27 (.fork 55 4 63)))),
    (0xb39abb9fc9973a9a, .force 14 50 (.force 5 53 (.force 10 6 (.fork 15 0 48)))),
    (0x1000000008000, .force 14 50 (.force 4 55 (.force 5 53 (.fork 6 7 10))))]
    [14, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_2410c402000_284a802000000,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_2410c402000_284a002000100,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_2410c402000_80284a002000000,
     True.intro⟩

public theorem win_6024200004_4000440002404000 : Winning 27 0x6024200004 0x4000440002404000 :=
  nodePacked 30 0 false
    [(0xb7ffbb9f0996befb, .fork 31 16 28),
    (0x80010000, .force 15 48 (.force 45 60 (.force 41 33 (.fork 61 1 13)))),
    (0x80000, .force 28 31 (.force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33)))))]
    [8, 28, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062400002_2000220004202800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062400002_2000220084202000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6062400002_2100220004202000,
     True.intro⟩

public theorem win_6024200004_4000440002480000 : Winning 27 0x6024200004 0x4000440002480000 :=
  nodePacked 28 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 4 55 (.force 6 10 (.fork 5 7 53)))),
    (0x4e40000000044f0, .force 30 31 (.force 15 48 (.force 45 60 (.force 61 13 (.fork 41 1 33)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034200004_4000440002480100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034200004_4800440002480000,
     True.intro⟩

public theorem win_6024200004_4000440012400000 : Winning 27 0x6024200004 0x4000440012400000 :=
  nodePacked 19 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 4 55 (.force 6 10 (.fork 5 7 53)))),
    (0x4e40000000004f0, .force 15 48 (.force 31 16 (.force 27 23 (.fork 39 36 51))))]
    [8, 14, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280004_4000440012400100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280004_4000440012404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024280004_4800440012400000,
     True.intro⟩

public theorem win_6024200004_4800440002400000 : Winning 27 0x6024200004 0x4800440002400000 :=
  nodePacked 8 0 false
    [(0xb31bbb9fc997ba0b, .force 14 50 (.force 5 53 (.force 6 10 (.fork 4 7 55)))),
    (0x80000000000010, .force 14 50 (.force 5 53 (.force 10 6 (.fork 15 0 48)))),
    (0x4640000000004e0, .force 4 55 (.force 0 12 (.force 16 31 (.fork 48 15 32))))]
    [14, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024200104_4800440002404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024200104_4800440002480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024200104_4800440012400000,
     True.intro⟩

public theorem win_6024200200_8000000200022022 : Winning 27 0x6024200200 0x8000000200022022 :=
  nodePacked 49 0 false
    [(0x7ff0ff9ddbdd0ddd, .force 50 14 (.fork 48 15 51)),
    (0xd00000000d000, .force 31 16 (.force 30 28 (.force 39 36 (.force 55 4 (.force 7 23 (.fork 22 18 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200200_8002000000022022 : Winning 27 0x6024200200 0x8002000000022022 :=
  nodePacked 33 0 false
    [(0x7ffcff9d08805dd5, .force 31 16 (.force 30 28 (.force 18 22 (.fork 48 3 15)))),
    (0x10000d35d8008, .force 39 36 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024200200_8200020082008000 : Winning 27 0x6024200200 0x8200020082008000 :=
  nodePacked 47 0 false
    [(0x10d8009000c004d1, .force 5 53 (.force 13 1 (.force 42 32 (.force 46 34 (.fork 45 44 61))))),
    (0x6d077d0f591f790e, .force 53 5 (.force 39 36 (.force 55 4 (.force 52 54 (.fork 7 22 23))))),
    (0x20000000000020, .force 14 50 (.force 42 32 (.force 46 34 (.force 62 30 (.force 45 44 (.force 2 22 (.fork 10 6 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6024800004_27a0000 : Winning 27 0x6024800004 0x27a0000 :=
  nodePacked 28 0 false
    [(0xbbbbbb9b0900bbbb, .force 14 50 (.force 10 6 (.force 30 31 (.force 42 58 (.fork 46 34 62))))),
    (0x4444440400004440, .force 15 48 (.force 39 36 (.force 7 55 (.force 3 11 (.force 31 30 (.fork 63 43 47)))))),
    (0xc0000000, .force 14 50 (.force 6 10 (.force 15 48 (.force 12 13 (.force 63 46 (.fork 3 9 43))))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034800004_27b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6034800004_27e0000,
     True.intro⟩

public theorem win_6024800004_12720000 : Winning 27 0x6024800004 0x12720000 :=
  nodePacked 19 0 false
    [(0xfff6ff0f40047ffb, .force 15 48 (.force 27 31 (.fork 39 36 51))),
    (0x8000088008000, .force 36 39 (.force 50 14 (.force 34 18 (.force 42 46 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))),
    (0x1009000000000, .force 14 50 (.force 10 6 (.force 31 27 (.force 42 58 (.force 46 34 (.force 47 32 (.fork 63 12 15)))))))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024880004_12730000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6024880004_13720000,
     True.intro⟩

public theorem win_6124200000_8021000002010020 : Winning 27 0x6124200000 0x8021000002010020 :=
  nodePacked 58 0 false
    [(0x7bde7b9ed9defbdf, .fork 42 10 47),
    (0x840000000400, .force 4 55 (.force 36 39 (.force 52 20 (.force 50 14 (.force 54 62 (.fork 22 6 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6124200000_8401000002010020 : Winning 27 0x6124200000 0x8401000002010020 :=
  nodePacked 53 0 false
    [(0x3b0aff0ec916ff0f, .force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36)))),
    (0x40d4000010c800d0, .force 47 42 (.force 36 39 (.force 44 40 (.force 41 35 (.fork 45 33 46))))),
    (0x9000000000, .force 14 50 (.force 42 47 (.force 46 34 (.force 62 30 (.force 55 4 (.force 52 54 (.fork 22 2 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6204202000_20002040222 : Winning 27 0x6204202000 0x20002040222 :=
  nodePacked 57 0 false
    [(0xfdfafd9df9db0ddd, .force 15 48 (.fork 14 12 50)),
    (0x1000000009000, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 59 56 (.fork 51 60 63))))))))),
    (0x4000000004000, .force 16 31 (.force 36 39 (.force 48 15 (.force 12 24 (.force 0 32 (.fork 4 8 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6214200000_200024c0008 : Winning 27 0x6214200000 0x200024c0008 :=
  nodePacked 60 0 false
    [(0xedf2ed95e9900df7, .force 12 44 (.force 15 48 (.fork 14 13 50))),
    (0x510000002f000, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52))))]
    [9, 16, 35, 51, 57] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400064a000_3002207000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400064a000_3002206000002,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400064a000_7002206000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400064a000_b002206000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2400064a000_300220e000000,
     True.intro⟩

public theorem win_6214200000_200024c0200 : Winning 27 0x6214200000 0x200024c0200 :=
  nodePacked 57 0 false
    [(0xed6ffd0d6002fde7, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90009089900010, .force 53 5 (.force 49 61 (.force 50 14 (.fork 48 15 51))))]
    [3, 16, 60] (by decide +kernel)
    ⟨transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_24004c20100_88000c0022200000,
     transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_24004c20100_8000c0022200800,
     transportedSparse sym131 (by decide +kernel) (by decide +kernel) win_24004c20100_8000c0022200001,
     True.intro⟩

public theorem win_6214200000_200024d0000 : Winning 27 0x6214200000 0x200024d0000 :=
  nodePacked 17 0 false
    [(0xedf0fd9de9903df5, .force 48 15 (.force 49 1 (.fork 50 14 51))),
    (0x6000000004002, .force 5 53 (.force 15 48 (.force 0 10 (.force 39 36 (.fork 51 27 34))))),
    (0x1000000008000, .force 1 49 (.force 50 14 (.force 53 5 (.force 55 4 (.force 54 52 (.force 58 62 (.force 42 10 (.force 0 63 (.fork 34 46 51))))))))),
    (0x8000000000000, .force 1 49 (.force 48 15 (.force 50 14 (.force 53 5 (.force 55 4 (.force 54 52 (.fork 58 62 63)))))))]
    [3, 9, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220000_200024d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220000_200024d0200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220000_2000200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214220000_10000200024d0000,
     True.intro⟩

public theorem win_6214200000_2000200024c0000 : Winning 27 0x6214200000 0x2000200024c0000 :=
  nodePacked 9 0 false
    [(0xed6ffd0d6002fde7, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90009089900010, .force 5 53 (.force 13 1 (.force 14 50 (.fork 15 12 48))))]
    [3, 16, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200200_2000200024c0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200200_2000200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200200_12000200024c0000,
     True.intro⟩

public theorem win_6214200000_10000200024c0000 : Winning 27 0x6214200000 0x10000200024c0000 :=
  nodePacked 3 0 false
    [(0xed6ffd0d6002fde7, .force 16 31 (.force 4 55 (.force 20 24 (.fork 36 39 52)))),
    (0x90000000000010, .force 16 31 (.force 24 20 (.force 36 39 (.fork 48 12 15)))),
    (0x9089900000, .force 4 55 (.force 5 53 (.force 7 6 (.fork 15 11 48))))]
    [9, 16, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200008_10000200024c0200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200008_10000200024d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6214200008_12000200024c0000,
     True.intro⟩

public theorem win_6224200000_8002000000020222 : Winning 27 0x6224200000 0x8002000000020222 :=
  nodePacked 13 0 false
    [(0x5ffddd9ddbdddddd, .fork 45 41 61),
    (0x2000220000000000, .force 14 50 (.fork 15 12 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_6224200000_8002000000022022 : Winning 27 0x6224200000 0x8002000000022022 :=
  nodePacked 9 0 false
    [(0x7ffcff9d08805dd5, .force 31 16 (.force 30 28 (.force 18 22 (.fork 48 3 15)))),
    (0x10000d35d8008, .force 39 36 (.force 41 45 (.force 35 44 (.force 32 34 (.fork 47 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6242400000_1200000041048 : Winning 27 0x6242400000 0x1200000041048 :=
  nodePacked 9 0 false
    [(0xfff4df850010cdb5, .force 28 19 (.force 29 31 (.force 17 21 (.fork 49 1 13)))),
    (0xa0000acab2002, .force 41 57 (.force 35 44 (.force 32 34 (.force 47 42 (.fork 39 36 43))))),
    (0x811000000, .force 36 39 (.force 13 49 (.force 5 1 (.force 21 53 (.force 4 55 (.fork 20 23 52))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6242400200_1201000041048,
     True.intro⟩

public theorem win_6242400000_1201000041008 : Winning 27 0x6242400000 0x1201000041008 :=
  nodePacked 24 0 false
    [(0xffe6df850082eda7, .force 28 19 (.force 16 20 (.force 26 27 (.fork 31 21 29)))),
    (0x1800080c110010, .force 49 13 (.force 17 1 (.force 29 21 (.fork 28 19 31)))),
    (0xb0280200, .force 6 54 (.force 26 27 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6243400000_1201000041048,
     True.intro⟩

public theorem win_14004600800_1008040000120001 : Winning 27 0x14004600800 0x1008040000120001 :=
  nodePacked 34 1 false
    [(0xedb3fabbbb89b7fa, .force 50 14 (.fork 18 2 30)),
    (0x4000040044004, .force 4 55 (.force 41 56 (.force 44 35 (.force 36 32 (.force 37 39 (.force 5 53 (.fork 6 7 54))))))),
    (0x200000000000000, .force 54 6 (.force 50 14 (.fork 18 2 30)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14404600800_1048040000120001,
     True.intro⟩

public theorem win_14004600800_1008040400100001 : Winning 27 0x14004600800 0x1008040400100001 :=
  nodePacked 17 1 false
    [(0xedb7fabb3b80f7fe, .force 16 31 (.fork 18 19 30)),
    (0x2000000c00d0000, .force 54 6 (.force 25 29 (.force 56 41 (.fork 24 8 27))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004620800_1048040400100001,
     True.intro⟩

public theorem win_14004600800_1048000002100001 : Winning 27 0x14004600800 0x1048000002100001 :=
  nodePacked 57 1 false
    [(0x6037f8bbf88df0fe, .force 56 41 (.force 58 59 (.force 10 42 (.fork 8 9 24)))),
    (0x8c80040001000700, .force 41 56 (.force 44 35 (.force 61 1 (.force 36 32 (.force 37 39 (.fork 53 5 49)))))),
    (0x100020000000000, .force 14 50 (.force 30 18 (.force 62 46 (.force 4 55 (.force 2 42 (.force 6 10 (.force 7 5 (.force 15 3 (.fork 37 48 52)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_26048210000_1048208000408000,
     transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_26048210000_1048208002008000,
     True.intro⟩

public theorem win_14004600800_1048040000100001 : Winning 27 0x14004600800 0x1048040000100001 :=
  nodePacked 57 1 false
    [(0xe0b7f0bbf08de6ee, .force 56 41 (.force 24 8 (.force 27 25 (.fork 59 43 58)))),
    (0xc0008000b001110, .force 41 56 (.force 61 1 (.force 44 35 (.force 53 49 (.force 37 5 (.fork 36 32 39)))))),
    (0x100020000000000, .force 31 16 (.force 30 18 (.force 28 29 (.force 55 4 (.force 19 25 (.force 23 27 (.force 7 39 (.force 15 3 (.fork 37 48 52)))))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_26048210000_1048208002008000,
     transportedSparse sym109 (by decide +kernel) (by decide +kernel) win_26048210000_1048208000408000,
     True.intro⟩

public theorem win_14004600800_1240000002100001 : Winning 27 0x14004600800 0x1240000002100001 :=
  nodePacked 51 1 false
    [(0x6026f0bff18ff7ee, .force 41 56 (.force 43 42 (.force 59 27 (.fork 55 4 63)))),
    (0x89900c0008000010, .force 18 30 (.force 50 14 (.force 48 49 (.force 3 33 (.fork 15 7 37))))),
    (0x401000000000000, .force 55 4 (.force 59 63 (.force 43 27 (.fork 41 42 56))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_14804608000_1000222040100001,
     True.intro⟩

public theorem win_14006200080_800e2100000000 : Winning 27 0x14006200080 0x800e2100000000 :=
  nodePacked 47 0 false
    [(0x8008400400009001, .force 17 29 (.force 24 27 (.force 16 31 (.force 19 18 (.fork 28 20 22))))),
    (0x7f77109859dc6f7e, .force 29 17 (.force 12 51 (.force 63 46 (.fork 31 15 16)))),
    (0xa0030000, .force 12 51 (.force 14 50 (.force 15 13 (.force 3 11 (.force 6 9 (.force 5 4 (.fork 10 0 2)))))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_16082400800_5000e0004080000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_16082400800_1000e0004080400,
     True.intro⟩

public theorem win_14006200080_800e2200000000 : Winning 27 0x14006200080 0x800e2200000000 :=
  nodePacked 45 0 false
    [(0xdf71509cd9dd0f7d, .force 29 17 (.force 14 50 (.force 13 61 (.fork 12 15 51)))),
    (0x200e00000000f002, .force 24 27 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22))))),
    (0x20020000, .force 31 16 (.force 27 24 (.force 51 12 (.force 15 39 (.force 19 23 (.fork 3 11 35))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_16082400400_5000e0004080000,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_16082400400_4000e0004080800,
     True.intro⟩

public theorem win_14006200080_802e2000000000 : Winning 27 0x14006200080 0x802e2000000000 :=
  nodePacked 33 0 false
    [(0xdf70509cd9dd8f7d, .force 17 29 (.force 49 1 (.force 50 14 (.fork 51 12 48)))),
    (0x200f000000007002, .force 27 24 (.force 31 16 (.force 19 23 (.force 29 17 (.fork 28 22 30))))),
    (0x20020000, .force 12 51 (.force 14 50 (.force 24 27 (.force 48 36 (.force 3 18 (.fork 15 11 13))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14206200080_802e2100000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14206200080_80ae2000000000,
     True.intro⟩

public theorem win_14006200080_808e2000000000 : Winning 27 0x14006200080 0x808e2000000000 :=
  nodePacked 32 0 false
    [(0xf7760004f0dfe77f, .force 24 27 (.force 36 44 (.fork 12 48 51))),
    (0x800501009000800, .force 16 31 (.force 50 14 (.force 48 0 (.fork 51 12 49)))),
    (0x9000000001000, .force 27 24 (.force 29 17 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))]
    [33, 35, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14106200080_808e2200000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14106200080_808e2800000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14106200080_808ea000000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14106200080_80ae2000000000,
     True.intro⟩

public theorem win_14006200200_e0000400044 : Winning 27 0x14006200200 0xe0000400044 :=
  nodePacked 62 0 false
    [(0xaffbb0bb0998bdb3, .force 14 50 (.force 31 16 (.force 30 46 (.fork 29 17 28)))),
    (0x44004f0070000, .force 24 27 (.force 8 56 (.force 4 55 (.fork 12 0 51))))]
    [3, 14, 60] (by decide +kernel)
    ⟨transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_24004c20100_88000c0022200000,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_24004c20100_8000c0022200800,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_24004c20100_8000c0022200001,
     True.intro⟩

public theorem win_14006200200_e0000400048 : Winning 27 0x14006200200 0xe0000400048 :=
  nodePacked 60 0 false
    [(0x2ff7e0b70914edb3, .force 31 16 (.force 12 51 (.force 28 44 (.fork 29 17 30)))),
    (0x81008f00b1000, .force 4 55 (.force 20 0 (.force 24 27 (.force 52 36 (.fork 56 8 48)))))]
    [2, 23, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24000648400_401042304000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24000648400_421042204000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24000648400_401842204000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_24000648400_8401042204000000,
     True.intro⟩

public theorem win_14006200200_e0008000840 : Winning 27 0x14006200200 0xe0008000840 :=
  nodePacked 59 0 false
    [(0x7777f0bff1dfe5af, .force 51 12 (.fork 55 4 63)),
    (0x80000000000010, .force 14 50 (.force 29 17 (.force 12 51 (.force 63 46 (.force 15 13 (.fork 31 16 47)))))),
    (0x8008000000001000, .force 4 55 (.force 17 29 (.force 16 31 (.force 19 18 (.force 28 22 (.force 20 24 (.force 36 52 (.force 32 44 (.fork 0 48 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006200200_8000e0008000040 : Winning 27 0x14006200200 0x8000e0008000040 :=
  nodePacked 11 0 false
    [(0x8008000000001001, .force 8 10 (.force 14 50 (.force 16 31 (.force 17 29 (.force 19 18 (.force 24 56 (.fork 28 20 22))))))),
    (0x7777f0bff1dfa0aa, .force 4 55 (.force 8 10 (.fork 12 0 51))),
    (0x80000000004514, .force 16 31 (.force 17 29 (.force 51 12 (.force 0 34 (.force 20 60 (.force 22 23 (.fork 19 18 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006200200_10000e0000400040 : Winning 27 0x14006200200 0x10000e0000400040 :=
  nodePacked 3 0 false
    [(0xaff7f0b70990edb3, .force 16 31 (.force 17 29 (.force 19 18 (.fork 51 12 35)))),
    (0x8000000001000, .force 24 27 (.force 8 56 (.force 11 10 (.force 55 4 (.force 7 15 (.force 39 23 (.force 37 36 (.force 5 53 (.fork 13 1 49))))))))),
    (0x8f00f0000, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006200208_10000e0000400044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006200208_50000e0000400040,
     True.intro⟩

public theorem win_14006200200_40000e0000400040 : Winning 27 0x14006200200 0x40000e0000400040 :=
  nodePacked 2 0 false
    [(0x988000009001911, .force 16 31 (.force 50 14 (.force 18 34 (.fork 17 19 29)))),
    (0xa677f0bff09fe4a2, .force 4 55 (.force 24 27 (.force 8 56 (.fork 12 0 51))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006200204_40000e0000400048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006200204_50000e0000400040,
     True.intro⟩

public theorem win_23804200000_44701000000 : Winning 27 0x23804200000 0x44701000000 :=
  nodePacked 46 0 false
    [(0xeeee9980ba0f7767, .force 48 15 (.force 56 11 (.force 52 60 (.force 20 4 (.fork 22 7 23))))),
    (0x1111000000000888, .force 53 5 (.force 61 1 (.force 49 57 (.force 13 25 (.force 29 45 (.force 12 63 (.force 14 15 (.force 30 62 (.fork 31 16 28))))))))),
    (0x200040d00010, .force 53 5 (.force 56 11 (.force 48 15 (.force 63 58 (.force 61 1 (.fork 60 52 62)))))),
    (0x8000, .force 53 5 (.force 56 11 (.force 61 1 (.force 49 57 (.force 31 16 (.force 13 25 (.force 29 45 (.force 12 63 (.force 28 30 (.force 60 44 (.force 48 52 (.force 51 50 (.fork 3 19 22)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_23804200000_404701000000 : Winning 27 0x23804200000 0x404701000000 :=
  nodePacked 42 0 false
    [(0x8001000000008001, .force 58 10 (.force 56 11 (.force 57 59 (.force 61 1 (.fork 53 5 49))))),
    (0x7bdeb980fadf7bde, .force 48 15 (.force 53 5 (.fork 58 10 63))),
    (0x420000000000420, .force 43 40 (.force 47 39 (.force 31 16 (.fork 63 0 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000648000_1002204010001 : Winning 27 0x24000648000 0x1002204010001 :=
  nodePacked 32 1 false
    [(0xef0efd9cfb9a7706, .force 4 55 (.force 6 54 (.force 7 5 (.fork 3 11 60)))),
    (0x10f00000000008f8, .force 44 35 (.force 40 36 (.force 42 43 (.force 2 62 (.fork 34 46 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000648000_1002204020002 : Winning 27 0x24000648000 0x1002204020002 :=
  nodePacked 49 0 false
    [(0xef6cfd0dfb097765, .force 55 4 (.force 23 20 (.force 7 39 (.fork 3 11 60)))),
    (0x1000000000000008, .force 35 44 (.force 55 4 (.force 23 20 (.force 39 7 (.force 27 51 (.force 47 43 (.fork 31 19 63))))))),
    (0x90009000900890, .force 54 6 (.force 60 3 (.force 51 57 (.force 44 35 (.fork 12 25 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000648000_1002205001000 : Winning 27 0x24000648000 0x1002205001000 :=
  nodePacked 36 0 false
    [(0xff6efd8df00b6fef, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 44 35 (.force 32 40 (.force 60 3 (.force 45 30 (.force 47 46 (.force 61 1 (.fork 63 31 62)))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24203208000_1003004440008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_24203208000_1003044040008,
     True.intro⟩

public theorem win_24000648000_1002206002000 : Winning 27 0x24000648000 0x1002206002000 :=
  nodePacked 49 0 false
    [(0xee6cfd1df00b5767, .force 3 60 (.force 55 4 (.force 7 11 (.fork 23 20 39)))),
    (0x1000000000000008, .force 54 6 (.force 61 1 (.force 53 57 (.fork 55 4 52)))),
    (0x190008000900890, .force 60 3 (.force 54 6 (.force 57 51 (.fork 61 1 53))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24100648000_401842204000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24100648000_1842204000400,
     True.intro⟩

public theorem win_24000648000_1002207000000 : Winning 27 0x24000648000 0x1002207000000 :=
  nodePacked 27 0 false
    [(0xee2cfd8df09b4707, .force 4 55 (.force 3 60 (.force 7 11 (.fork 6 5 54)))),
    (0x11d00000000008f8, .force 35 44 (.force 39 51 (.force 23 20 (.force 47 43 (.fork 31 19 63)))))]
    [12, 13, 36, 49] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000648400_8401042204000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000648400_401842204000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000648400_421042204000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000648400_401042304000000,
     True.intro⟩

public theorem win_24000648000_100220d000000 : Winning 27 0x24000648000 0x100220d000000 :=
  nodePacked 25 0 false
    [(0xfffefd8dc0906fff, .force 17 29 (.fork 19 16 28)),
    (0x10300b0000, .force 12 51 (.force 6 54 (.fork 3 9 60)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24002648000_100220d001000,
     True.intro⟩

public theorem win_24000648000_100220e000000 : Winning 27 0x24000648000 0x100220e000000 :=
  nodePacked 24 0 false
    [(0xef0cfd9df09b5707, .force 4 55 (.force 6 54 (.force 7 5 (.fork 3 11 60)))),
    (0x1000000000000008, .force 1 61 (.force 4 55 (.force 6 54 (.force 5 7 (.force 0 10 (.force 12 8 (.fork 13 9 14))))))),
    (0xf00000000008f0, .force 20 23 (.force 28 16 (.force 44 35 (.fork 60 3 12))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24001648000_100220e002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24001648000_300220e000000,
     True.intro⟩

public theorem win_24000648000_1002304000001 : Winning 27 0x24000648000 0x1002304000001 :=
  nodePacked 16 1 false
    [(0xef0e7990fb9a7706, .force 4 55 (.force 6 54 (.force 7 5 (.fork 3 11 60)))),
    (0x10f00004000008f8, .force 35 44 (.force 20 23 (.force 28 24 (.fork 19 17 25))))]
    [35, 42, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000658000_1002b04000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000658000_1042304000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000658000_1802304000001,
     True.intro⟩

public theorem win_24000648000_1002304010000 : Winning 27 0x24000648000 0x1002304010000 :=
  nodePacked 0 1 false
    [(0xeffe6884fb0a7ff6, .force 35 44 (.force 20 23 (.fork 60 3 40))),
    (0x1000911000900008, .force 42 63 (.force 34 46 (.fork 2 50 62)))]
    [35, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000648001_1002b04010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000648001_1042304010000,
     True.intro⟩

public theorem win_24000648000_1002b04000000 : Winning 27 0x24000648000 0x1002b04000000 :=
  nodePacked 34 0 false
    [(0xbffab990fb9a7ffa, .force 42 46 (.fork 2 50 62)),
    (0x4004400000000004, .force 3 60 (.force 55 4 (.force 7 11 (.fork 23 20 39))))]
    [0, 16, 42] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000668000_b002204000002,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000668000_7002204000002,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24000668000_3002206000002,
     True.intro⟩

public theorem win_24000648000_1003204001000 : Winning 27 0x24000648000 0x1003204001000 :=
  nodePacked 24 0 false
    [(0xee2eed8dea9b6707, .force 3 60 (.force 4 55 (.force 7 11 (.fork 6 5 54)))),
    (0x100100010000808, .force 4 55 (.force 6 54 (.force 5 7 (.force 0 10 (.force 42 63 (.force 2 62 (.fork 34 46 50))))))),
    (0x10d00000000000f0, .force 20 23 (.force 28 16 (.force 25 19 (.force 29 17 (.force 31 30 (.force 44 35 (.force 47 63 (.force 45 46 (.fork 61 1 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000648000_1003205000000 : Winning 27 0x24000648000 0x1003205000000 :=
  nodePacked 12 0 false
    [(0xefbefd8df09b6db7, .force 6 54 (.fork 3 9 60)),
    (0x1040000008000248, .force 25 51 (.force 17 29 (.fork 19 16 28)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24000649000_1003207000000,
     True.intro⟩

public theorem win_24000648000_1042304000000 : Winning 27 0x24000648000 0x1042304000000 :=
  nodePacked 47 0 false
    [(0xf00000048000000a, .force 35 44 (.force 55 4 (.force 39 43 (.fork 23 7 20)))),
    (0xbfe79907b9a7bf4, .force 63 31 (.force 60 3 (.fork 61 1 62)))]
    [0, 10, 16, 35, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2400064a000_b002206000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2400064a000_300220e000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2400064a000_7002206000000,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2400064a000_3002206000002,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2400064a000_3002207000000,
     True.intro⟩

public theorem win_24004200021_400042100000402 : Winning 27 0x24004200021 0x400042100000402 :=
  nodePacked 47 2 false
    [(0x3b18799e79de0acc, .force 14 50 (.force 31 16 (.force 15 63 (.force 12 13 (.fork 4 8 55))))),
    (0x40e4000000001110, .force 11 56 (.force 35 44 (.force 43 39 (.force 31 16 (.force 63 15 (.force 23 3 (.fork 27 19 59))))))),
    (0x800300008201e000, .force 4 55 (.force 6 7 (.force 22 54 (.force 3 60 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004200021_400842000000402 : Winning 27 0x24004200021 0x400842000000402 :=
  nodePacked 32 2 false
    [(0xfbfe799e7bdefbdc, .fork 16 31 48),
    (0x1000080010000, .force 44 35 (.force 4 55 (.force 8 12 (.force 56 11 (.fork 40 24 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004200021_480042100000400 : Winning 27 0x24004200021 0x480042100000400 :=
  nodePacked 47 1 false
    [(0x6000000000007202, .force 35 44 (.force 43 39 (.force 11 56 (.force 31 16 (.force 63 15 (.force 23 3 (.fork 27 19 59))))))),
    (0x1b3b799e7bde00dc, .force 14 50 (.force 1 61 (.force 13 9 (.force 31 16 (.fork 15 12 63))))),
    (0x8044000080018900, .force 1 61 (.force 3 2 (.force 9 13 (.force 25 57 (.fork 12 6 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004200021_480842000000400 : Winning 27 0x24004200021 0x480842000000400 :=
  nodePacked 32 1 false
    [(0xfb7e799e7bdefbde, .fork 16 31 48),
    (0x1000080010000, .force 1 61 (.force 2 3 (.force 35 44 (.force 50 14 (.fork 34 18 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600002_2008002880000008 : Winning 27 0x24004600002 0x2008002880000008 :=
  nodePacked 19 0 false
    [(0xdff7fd970990fff5, .force 18 30 (.force 17 16 (.fork 25 28 29))),
    (0x72070000, .force 4 55 (.force 6 54 (.force 5 7 (.force 13 9 (.force 14 50 (.force 15 12 (.fork 10 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600020_2002802041 : Winning 27 0x24004600020 0x2002802041 :=
  nodePacked 49 1 false
    [(0x20002002e00d0002, .force 50 14 (.force 48 51 (.force 56 11 (.fork 60 3 52)))),
    (0xdffddd9d1910df9c, .force 18 30 (.force 1 61 (.force 17 33 (.fork 16 19 31)))),
    (0x20000, .force 3 60 (.force 18 30 (.force 48 33 (.fork 50 14 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600020_202200000111 : Winning 27 0x24004600020 0x202200000111 :=
  nodePacked 12 1 false
    [(0xefffcd90eb9feec6, .force 44 35 (.fork 60 3 28)),
    (0x1000100d10000008, .force 14 50 (.force 1 61 (.fork 13 9 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600020_202200001011 : Winning 27 0x24004600020 0x202200001011 :=
  nodePacked 8 1 false
    [(0xfeffdc9d6a0ee6ce, .force 16 31 (.force 56 11 (.force 24 40 (.fork 20 23 28)))),
    (0x100010091910800, .force 6 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600020_1002000018041 : Winning 27 0x24004600020 0x1002000018041 :=
  nodePacked 32 1 false
    [(0xff6eec86fb0e7f8e, .force 4 55 (.force 44 35 (.force 36 40 (.fork 20 23 52)))),
    (0x90111800900010, .force 14 50 (.force 30 18 (.force 61 1 (.force 62 46 (.fork 60 3 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600020_2002000802041 : Winning 27 0x24004600020 0x2002000802041 :=
  nodePacked 25 1 false
    [(0xfffdfd9f0910df9e, .force 18 30 (.force 16 31 (.fork 19 17 28))),
    (0xf00f0000, .force 3 60 (.force 11 56 (.force 15 7 (.force 27 24 (.fork 51 12 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208108_80004002001011 : Winning 27 0x1000400208108 0x80004002001011 :=
  nodePacked 51 1 false
    [(0xff76ffb0fdd36ee6, .force 33 18 (.fork 35 19 32)),
    (0xb000c0000, .force 50 49 (.force 7 11 (.force 37 26 (.force 22 52 (.force 53 5 (.force 63 58 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000400208108_88004000001011 : Winning 27 0x1000400208108 0x88004000001011 :=
  nodePacked 25 1 false
    [(0x7776bf9959d06ee6, .force 17 29 (.force 18 33 (.force 16 19 (.fork 26 31 37)))),
    (0x80004002a00f0000, .force 59 42 (.force 26 37 (.force 27 24 (.fork 11 7 43)))),
    (0x2004000000, .force 17 29 (.force 33 18 (.force 1 49 (.force 32 35 (.force 41 61 (.force 11 7 (.fork 9 10 57)))))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000402208108_888004000001011,
     True.intro⟩

end TicTacToe.Qubic
