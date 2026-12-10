module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_224008_4804004000000 : Winning 29 0x224008 0x4804004000000 :=
  nodePacked 41 0 false
    [(0xddf95d9dd9dd9dd5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 19 28 (.force 51 35 (.force 0 34 (.force 23 20 (.fork 63 42 43))))))),
    (0x202202222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_5004004000000 : Winning 29 0x224008 0x5004004000000 :=
  nodePacked 51 0 false
    [(0x440400000005, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xe460000000000002, .force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.force 0 34 (.fork 60 40 41)))))),
    (0xb92b89bfb0d3ff0, .force 0 34 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000030000d00000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 12 9 (.force 8 4 (.fork 42 59 63)))))))]
    [15, 37] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000000001,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_10a008008_8000842000200000,
     True.intro⟩

public theorem win_224008_6004004000000 : Winning 29 0x224008 0x6004004000000 :=
  nodePacked 51 0 false
    [(0x440400000007, .force 19 35 (.force 25 29 (.force 22 28 (.force 23 20 (.force 63 43 (.force 55 59 (.force 39 7 (.fork 27 15 31)))))))),
    (0xbb1b8bbfb0dbff0, .force 0 34 (.force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))),
    (0xc440010000900000, .force 19 35 (.force 25 29 (.force 22 28 (.force 41 60 (.force 0 34 (.fork 1 2 61)))))),
    (0x3000020000400000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 42 63 (.force 8 59 (.fork 12 4 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_c004004000000 : Winning 29 0x224008 0xc004004000000 :=
  nodePacked 12 0 false
    [(0x400000e45, .force 15 13 (.force 29 25 (.force 46 63 (.force 30 62 (.force 28 31 (.fork 60 44 45)))))),
    (0xfff0ffbbfbd90102, .force 6 9 (.force 10 2 (.force 15 13 (.force 5 0 (.fork 7 4 11))))),
    (0x4a0b0, .force 6 9 (.force 2 10 (.force 29 25 (.force 63 46 (.fork 0 1 42)))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225008_d004004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_225008_e004004000000,
     True.intro⟩

public theorem win_224008_14004004000000 : Winning 29 0x224008 0x14004004000000 :=
  nodePacked 41 0 false
    [(0xddc9fd9dd9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_24004004000000 : Winning 29 0x224008 0x24004004000000 :=
  nodePacked 41 0 false
    [(0xddd9dd9dd9dd9dd5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x202202222002220, .force 61 1 (.force 60 22 (.force 63 62 (.force 42 0 (.fork 43 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_44004004000000 : Winning 29 0x224008 0x44004004000000 :=
  nodePacked 22 0 false
    [(0x1000c0800900805, .force 41 60 (.force 25 29 (.force 19 28 (.force 1 61 (.force 33 49 (.fork 18 16 48)))))),
    (0xabbe1b7fb0db7f2, .force 23 20 (.force 63 43 (.force 60 41 (.force 42 0 (.fork 62 2 61))))),
    (0x2000120000000000, .force 23 20 (.force 29 25 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 46 12 30)))))),
    (0x9000000000000000, .force 25 29 (.force 19 28 (.force 18 16 (.force 51 35 (.force 0 34 (.force 1 2 (.fork 33 48 49)))))))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000b00000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000700000008,
     True.intro⟩

public theorem win_224008_84004004000000 : Winning 29 0x224008 0x84004004000000 :=
  nodePacked 41 0 false
    [(0xdd59fd9dd9dd9dd5, .force 25 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x222002222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_104004004000000 : Winning 29 0x224008 0x104004004000000 :=
  nodePacked 41 0 false
    [(0xd0f9dd9dd9dd9dd5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0xe02202222002220, .force 22 60 (.force 23 20 (.force 63 43 (.force 1 61 (.fork 0 2 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_204004004000000 : Winning 29 0x224008 0x204004004000000 :=
  nodePacked 0 1 false
    [(0x20000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 11 10 (.fork 15 7 13))))))),
    (0x9bbf8bffb0dbff0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf440050000d00000, .force 1 2 (.force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_404004004000000 : Winning 29 0x224008 0x404004004000000 :=
  nodePacked 22 0 false
    [(0x3000020000000007, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 15 13 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))))),
    (0xbbbf0bffb0dbbf0, .force 41 60 (.force 23 20 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x8000090000900000, .force 41 60 (.force 25 29 (.force 19 28 (.force 51 35 (.force 0 34 (.fork 1 2 61))))))]
    [10, 42, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000a00080008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_9000a00000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000b00000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000e00000008,
     True.intro⟩

public theorem win_224008_804004004000000 : Winning 29 0x224008 0x804004004000000 :=
  nodePacked 41 0 false
    [(0xd0f9dd9dd9dd9dd5, .force 1 61 (.force 25 29 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2000000000000002, .force 25 29 (.force 22 60 (.force 23 20 (.force 19 28 (.force 63 43 (.force 51 35 (.fork 0 34 42))))))),
    (0x702202222002220, .force 22 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_1004004004000000 : Winning 29 0x224008 0x1004004004000000 :=
  nodePacked 0 1 false
    [(0x3020600040006, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 13 (.force 11 7 (.fork 9 6 10))))))),
    (0xeff0a9b0fbd0bff0, .force 51 34 (.force 19 35 (.force 1 2 (.force 18 16 (.fork 33 48 49))))),
    (0x8540900090000, .force 1 2 (.force 25 29 (.force 41 61 (.force 49 33 (.force 13 37 (.fork 9 5 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_2004004004000000 : Winning 29 0x224008 0x2004004004000000 :=
  nodePacked 0 1 false
    [(0x6, .force 25 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35)))))),
    (0xdff0a9b0fbd0bff0, .force 51 34 (.force 19 35 (.force 1 2 (.force 18 16 (.fork 33 48 49))))),
    (0xb100f000d0000, .force 2 1 (.force 6 10 (.force 12 9 (.force 29 25 (.fork 63 42 46))))),
    (0x460000000000, .force 1 2 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_224008_4004004004000000 : Winning 29 0x224008 0x4004004004000000 :=
  nodePacked 22 0 false
    [(0xd0000900005, .force 41 60 (.force 25 29 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61)))))),
    (0xa000000000000002, .force 20 23 (.force 25 29 (.force 19 28 (.force 60 41 (.force 0 40 (.fork 51 34 35)))))),
    (0xbbbf0bffb0dbff0, .force 23 20 (.force 63 43 (.force 41 60 (.force 1 61 (.fork 0 2 42))))),
    (0x1000020000000000, .force 23 20 (.force 29 25 (.force 63 43 (.force 12 46 (.force 13 15 (.force 9 6 (.force 1 5 (.fork 0 2 42))))))))]
    [54, 58] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000700000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_243001_1000e00000008,
     True.intro⟩

public theorem win_224008_8004004004000000 : Winning 29 0x224008 0x8004004004000000 :=
  nodePacked 51 0 false
    [(0x700040005, .force 19 35 (.force 25 29 (.force 22 28 (.force 41 60 (.force 9 57 (.force 12 6 (.force 13 15 (.fork 1 5 61)))))))),
    (0x423002000018002, .force 25 29 (.force 19 35 (.force 22 28 (.force 0 34 (.force 20 23 (.fork 60 40 41)))))),
    (0x7bd0ed90fbd03ff0, .force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 0 2 34))))),
    (0x120800080000, .force 25 29 (.force 0 34 (.force 2 1 (.force 6 10 (.force 12 9 (.force 13 15 (.force 37 49 (.force 5 53 (.fork 4 7 8)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_78 : Winning 29 0x228001 0x78 :=
  nodePacked 7 1 false
    [(0x7777bb3bf75d6d06, .force 51 34 (.force 39 27 (.force 63 42 (.fork 55 23 59)))),
    (0x8880440000800000, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0x800c408000000, .force 29 25 (.force 63 42 (.force 31 47 (.force 26 16 (.force 30 28 (.force 22 18 (.fork 37 48 52)))))))]
    [9, 12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228081_278,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228081_1078,
     True.intro⟩

public theorem win_228001_b8 : Winning 29 0x228001 0xb8 :=
  nodePacked 6 1 false
    [(0xff76ff5a005c7f06, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0xa188010000, .force 34 51 (.force 42 63 (.force 38 46 (.force 22 54 (.force 2 62 (.force 14 10 (.fork 50 18 26))))))),
    (0x88000404800000, .force 63 42 (.force 31 47 (.force 29 25 (.force 30 28 (.force 45 60 (.force 13 61 (.fork 12 14 46))))))),
    (0x1000073000000, .force 51 34 (.force 27 39 (.force 63 42 (.force 31 47 (.force 16 26 (.fork 19 18 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_870 : Winning 29 0x228001 0x870 :=
  nodePacked 7 1 false
    [(0x7777b33bf75d770e, .force 51 34 (.force 39 27 (.force 63 42 (.fork 55 23 59)))),
    (0x88804c4000800000, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x8008408000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.force 30 18 (.fork 29 25 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8b0 : Winning 29 0x228001 0x8b0 :=
  nodePacked 6 1 false
    [(0xff76ff5a005c770e, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x8100a1dd810000, .force 25 29 (.force 51 34 (.force 12 38 (.force 14 13 (.force 2 10 (.fork 3 1 9)))))),
    (0x22000000, .force 63 42 (.force 31 47 (.force 16 26 (.force 19 18 (.force 27 23 (.fork 51 34 39)))))),
    (0x8000400000000, .force 25 29 (.force 63 42 (.force 31 47 (.force 16 26 (.force 19 18 (.force 22 28 (.fork 23 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_5208 : Winning 29 0x228001 0x5208 :=
  nodePacked 6 1 false
    [(0x7fde7bde7bdc2096, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x40000000d20, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.fork 16 31 32)))))),
    (0x21802184010000, .force 5 10 (.force 4 7 (.force 38 55 (.force 42 63 (.fork 34 46 51))))),
    (0x8000000000000000, .force 5 10 (.force 4 7 (.force 29 25 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 27 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_5240 : Winning 29 0x228001 0x5240 :=
  nodePacked 3 1 false
    [(0x7777f37bf75d2032, .force 7 11 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 63 42 43))))),
    (0x8000400000004, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x88800c8008800d80, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_b0000002 : Winning 29 0x228001 0xb0000002 :=
  nodePacked 30 2 false
    [(0x7fde3bde0bdc6bdc, .force 5 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x21802104010420, .force 42 63 (.force 34 51 (.force 46 38 (.force 60 45 (.force 20 40 (.force 22 23 (.fork 62 2 14))))))),
    (0x8000440000001000, .force 5 10 (.force 37 53 (.force 34 51 (.force 60 45 (.force 20 40 (.force 22 23 (.fork 26 18 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_e0000002 : Winning 29 0x228001 0xe0000002 :=
  nodePacked 28 2 false
    [(0x7bde7bde0b987bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002004000420, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.force 25 12 (.force 22 19 (.force 23 20 (.fork 39 7 27)))))))),
    (0x8401840100450000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 12 25 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_220040008 : Winning 29 0x228001 0x220040008 :=
  nodePacked 48 1 false
    [(0xffdeffdddbd97bd6, .force 5 10 (.fork 37 26 53)),
    (0x20002000000420, .force 16 32 (.force 31 26 (.fork 63 42 47))),
    (0x4000000, .force 5 10 (.force 53 37 (.fork 63 42 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_402010002 : Winning 29 0x228001 0x402010002 :=
  nodePacked 60 2 false
    [(0x8909ccc8ec0c7354, .force 20 40 (.force 22 23 (.force 5 10 (.force 37 53 (.force 7 52 (.fork 3 11 41)))))),
    (0x6646321311000808, .force 5 10 (.force 37 53 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 56 26)))))),
    (0x80000000c004a0, .force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.fork 61 13 62)))))),
    (0x30012000100000, .force 30 45 (.force 63 42 (.force 62 61 (.force 46 14 (.force 29 12 (.fork 31 28 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_420010002 : Winning 29 0x228001 0x420010002 :=
  nodePacked 38 2 false
    [(0x2025202004047e24, .force 63 42 (.force 47 31 (.force 55 4 (.force 51 59 (.force 39 27 (.force 43 35 (.fork 23 3 7))))))),
    (0xdf5adf9bdbd800c8, .force 5 10 (.force 4 55 (.force 12 8 (.force 14 13 (.force 26 50 (.fork 37 48 53)))))),
    (0x80000000000110, .force 5 10 (.force 37 53 (.force 39 36 (.force 51 27 (.force 12 25 (.force 26 48 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_2000000070 : Winning 29 0x228001 0x2000000070 :=
  nodePacked 7 1 false
    [(0x7777fb5b77557f0e, .force 51 34 (.force 39 27 (.force 55 23 (.fork 63 42 59)))),
    (0x888008488880000, .force 3 11 (.force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))),
    (0x8000040000000000, .force 34 51 (.force 3 11 (.force 2 1 (.force 18 50 (.force 16 19 (.fork 48 32 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_4002010002 : Winning 29 0x228001 0x4002010002 :=
  nodePacked 12 2 false
    [(0xeec, .force 8 4 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))))),
    (0x110, .force 5 10 (.force 34 51 (.force 37 53 (.force 42 63 (.force 32 47 (.force 33 35 (.force 41 45 (.force 48 26 (.force 3 18 (.force 22 60 (.fork 7 11 52))))))))))),
    (0x6000, .force 5 10 (.force 51 34 (.force 27 39 (.force 63 42 (.force 46 29 (.force 4 8 (.force 59 55 (.force 11 43 (.fork 7 3 6))))))))),
    (0xffffffbffddc0000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_100010005000 : Winning 29 0x228001 0x100010005000 :=
  nodePacked 60 1 false
    [(0x7f78bbf8d950efe, .force 29 25 (.force 63 42 (.force 45 30 (.fork 61 13 62)))),
    (0x6808604062482100, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47))))),
    (0x8000040000000000, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_200020006000 : Winning 29 0x228001 0x200020006000 :=
  nodePacked 61 1 false
    [(0x20000000006, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0xdddddddddfdd1b98, .force 5 10 (.force 53 37 (.force 49 57 (.fork 1 33 41)))),
    (0x222002200000460, .force 63 42 (.force 60 62 (.force 20 40 (.force 22 23 (.fork 41 1 3)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_200060002000 : Winning 29 0x228001 0x200060002000 :=
  nodePacked 61 1 false
    [(0xd0004f0000d0400e, .force 5 10 (.force 51 34 (.force 37 53 (.force 39 27 (.force 38 36 (.force 12 25 (.fork 4 8 55))))))),
    (0xfff90ff0f0d1ff0, .force 63 42 (.force 60 62 (.force 20 40 (.force 22 23 (.fork 41 1 3)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20240000c_2000000022022,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20240000c_2000000022202,
     True.intro⟩

public theorem win_228001_200070000000 : Winning 29 0x228001 0x200070000000 :=
  nodePacked 31 1 false
    [(0x5fff5bff0fdd5ffe, .fork 63 42 47),
    (0x8000840000000000, .force 5 10 (.force 37 53 (.fork 26 16 48)))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_240020c_2000000022022,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_240020c_2000200002022,
     True.intro⟩

public theorem win_228001_2000e0000000 : Winning 29 0x228001 0x2000e0000000 :=
  nodePacked 28 1 false
    [(0x5bde5bde0b985bde, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x20002000000420, .force 51 34 (.force 39 27 (.force 63 42 (.force 55 59 (.force 23 7 (.force 22 20 (.force 25 19 (.fork 38 4 12)))))))),
    (0x8401840104450000, .force 51 34 (.force 39 27 (.force 5 10 (.force 37 53 (.force 38 36 (.force 4 55 (.fork 12 8 25)))))))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_388001_8088800080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_388001_80008088800000,
     True.intro⟩

public theorem win_228001_400040005000 : Winning 29 0x228001 0x400040005000 :=
  nodePacked 62 1 false
    [(0x3bde3bcf1adc2b9a, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000000000464, .force 25 29 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 51 34 39)))))),
    (0x1002080010000, .force 29 25 (.force 5 10 (.force 63 42 (.force 61 60 (.force 13 45 (.fork 1 9 41)))))),
    (0x400001021000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x800004000000, .force 25 29 (.force 63 42 (.force 61 60 (.force 1 41 (.force 49 33 (.force 53 57 (.fork 5 10 37))))))),
    (0x40000000000, .force 29 25 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 63 47 (.force 61 60 (.force 1 41 (.fork 13 9 45))))))))),
    (0x8000000000000000, .force 29 25 (.force 5 10 (.force 51 34 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.fork 49 1 50)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_800070000000 : Winning 29 0x228001 0x800070000000 :=
  nodePacked 31 1 false
    [(0xffde7fdf0bdc7bde, .force 5 10 (.force 37 53 (.fork 26 16 48))),
    (0x4010420, .force 63 42 (.force 51 34 (.force 27 39 (.force 59 55 (.force 43 11 (.fork 23 3 19)))))),
    (0x21002000000000, .force 26 16 (.force 10 5 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000b0000000 : Winning 29 0x228001 0x8000b0000000 :=
  nodePacked 30 1 false
    [(0xb00077000050000e, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))),
    (0xfff08de0f0d7ff0, .force 63 42 (.force 60 45 (.force 61 62 (.force 41 1 (.force 22 3 (.fork 20 23 40)))))),
    (0x4000002100800000, .force 42 63 (.force 60 45 (.force 40 20 (.force 41 43 (.force 3 22 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000e0000000 : Winning 29 0x228001 0x8000e0000000 :=
  nodePacked 28 1 false
    [(0xfbde7bde00007bde, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 20 24 (.force 22 23 (.fork 19 18 25))))))),
    (0x20000000000420, .force 51 34 (.force 39 27 (.force 63 42 (.force 55 59 (.force 23 7 (.force 22 20 (.force 25 19 (.fork 38 4 12)))))))),
    (0x401040105550000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))),
    (0x2000880000, .force 10 5 (.force 42 63 (.force 26 58 (.force 51 34 (.force 27 39 (.force 25 24 (.force 8 59 (.fork 12 4 38)))))))),
    (0xa000000, .force 5 10 (.force 37 53 (.force 34 51 (.force 48 26 (.force 32 16 (.force 33 35 (.force 1 49 (.fork 3 2 18))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1000220000008 : Winning 29 0x228001 0x1000220000008 :=
  nodePacked 18 1 false
    [(0x7ffe7bdc5bd07ff6, .force 63 42 (.force 31 47 (.fork 16 19 26))),
    (0x840084090000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.fork 12 8 25))))))),
    (0x2100000000, .force 16 19 (.force 31 26 (.fork 63 42 47))),
    (0x8000000000000000, .force 16 19 (.force 26 31 (.force 30 22 (.force 51 34 (.force 27 39 (.force 60 45 (.force 20 40 (.fork 24 25 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1000220040000 : Winning 29 0x228001 0x1000220040000 :=
  nodePacked 3 1 false
    [(0x5ff6, .force 63 42 (.force 23 43 (.force 31 47 (.force 27 19 (.fork 51 34 39))))),
    (0xfffefffddfd92000, .force 11 7 (.force 2 1 (.force 10 5 (.force 9 8 (.fork 6 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000011002 : Winning 29 0x228001 0x8000000011002 :=
  nodePacked 38 2 false
    [(0xa0000000000664, .force 29 25 (.force 63 42 (.force 31 47 (.force 30 28 (.force 60 45 (.force 62 61 (.force 20 40 (.force 22 23 (.force 26 18 (.fork 14 46 50)))))))))),
    (0x1000b000100098, .force 10 5 (.force 42 63 (.force 26 58 (.force 14 50 (.force 46 34 (.force 62 30 (.fork 2 6 22))))))),
    (0x7747ff0fff8c2900, .force 5 10 (.force 4 55 (.force 7 6 (.force 37 53 (.force 52 22 (.fork 36 20 39)))))),
    (0x8800000000004000, .force 5 10 (.force 29 25 (.force 37 53 (.force 39 36 (.force 48 26 (.force 55 4 (.force 7 23 (.force 3 11 (.force 33 18 (.force 41 45 (.fork 22 52 60))))))))))),
    (0x400000, .force 5 10 (.force 4 55 (.force 7 6 (.force 3 11 (.force 37 53 (.force 39 36 (.force 63 42 (.force 43 23 (.fork 47 31 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_800000008000a : Winning 29 0x228001 0x800000008000a :=
  nodePacked 35 2 false
    [(0x7bd67bd77bd47bd4, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x421002004010420, .force 29 25 (.force 63 42 (.force 12 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x8000800080000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 25 29 (.force 13 49 (.force 12 14 (.force 36 24 (.force 38 39 (.fork 4 8 55))))))))),
    (0x40000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 12 14 (.force 4 8 (.force 38 55 (.force 36 39 (.fork 48 24 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000002005000 : Winning 29 0x228001 0x8000002005000 :=
  nodePacked 38 1 false
    [(0x77d67b9e79dc2a9a, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x20800000000144, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x420, .force 4 55 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 36 39 (.force 20 52 (.force 60 40 (.force 30 45 (.fork 22 18 23)))))))))),
    (0x1040184010000, .force 5 10 (.force 4 55 (.force 37 53 (.force 36 39 (.force 52 20 (.fork 7 6 22)))))),
    (0x2000000000, .force 5 10 (.force 4 55 (.force 6 7 (.force 22 54 (.force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))))))),
    (0x8800000000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.force 7 11 (.fork 4 6 55))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000002010002 : Winning 29 0x228001 0x8000002010002 :=
  nodePacked 3 2 false
    [(0x73777037f15c6004, .force 7 11 (.force 63 42 (.force 5 10 (.force 23 43 (.force 55 39 (.fork 4 6 38)))))),
    (0x800990, .force 42 63 (.force 5 10 (.force 37 53 (.force 32 47 (.force 48 26 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22))))))))),
    (0x80008000000660, .force 7 11 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8c008f080c000000, .force 5 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [12, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8000002011002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8004002010002,
     True.intro⟩

public theorem win_228001_8000020010002 : Winning 29 0x228001 0x8000020010002 :=
  nodePacked 22 2 false
    [(0xff47ff0fce0c7b0c, .force 23 20 (.force 5 10 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x9000d0110000d0, .force 5 10 (.force 20 23 (.force 37 53 (.force 26 48 (.force 60 40 (.fork 30 18 45)))))),
    (0x20000000000420, .force 20 23 (.force 60 40 (.force 3 41 (.force 7 11 (.force 37 52 (.force 26 48 (.fork 30 18 45))))))),
    (0x2000900000, .force 42 63 (.force 2 62 (.force 10 5 (.force 14 6 (.force 26 58 (.force 18 30 (.fork 50 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000088080000 : Winning 29 0x228001 0x8000088080000 :=
  nodePacked 23 1 false
    [(0x38000b0000500806, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x47f7f0f7770577f0, .force 22 20 (.force 63 42 (.force 3 43 (.force 1 2 (.fork 41 60 61))))),
    (0x8000040000000000, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_541008_1000011010001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_541008_1000111010000,
     True.intro⟩

public theorem win_228001_8000088800000 : Winning 29 0x228001 0x8000088800000 :=
  nodePacked 19 1 false
    [(0xffd6ffde73507bde, .force 5 10 (.force 16 18 (.force 37 53 (.fork 48 26 32)))),
    (0x21002000000420, .force 16 18 (.force 25 29 (.force 28 22 (.force 20 24 (.force 42 63 (.force 60 40 (.force 12 44 (.fork 8 4 59)))))))),
    (0x104050000, .force 25 29 (.force 5 10 (.force 37 53 (.force 13 49 (.force 12 14 (.force 8 4 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000800080002 : Winning 29 0x228001 0x8000800080002 :=
  nodePacked 3 2 false
    [(0x7bd67bd6fbd47bd4, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002100000420, .force 11 7 (.force 25 29 (.force 63 42 (.force 43 23 (.force 27 59 (.force 26 24 (.fork 31 16 47))))))),
    (0x8000840004010000, .force 5 10 (.force 7 11 (.force 4 6 (.force 25 29 (.force 37 53 (.force 13 49 (.fork 12 8 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1000000010005000 : Winning 29 0x228001 0x1000000010005000 :=
  nodePacked 44 1 false
    [(0xbfeabde4bdc2bde, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x6401002124010420, .force 63 42 (.force 51 34 (.force 27 39 (.force 59 55 (.force 43 11 (.force 23 3 (.fork 31 19 47))))))),
    (0x8000440080000000, .force 5 10 (.force 29 25 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 41 35 (.force 33 45 (.fork 1 49 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1000100000005000 : Winning 29 0x228001 0x1000100000005000 :=
  nodePacked 28 1 false
    [(0x2ff72bfb0ddd2ffe, .force 51 34 (.force 29 25 (.force 31 30 (.fork 63 42 47)))),
    (0x40084004e2000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000840000000000, .force 5 10 (.force 29 25 (.force 31 30 (.force 26 16 (.fork 37 48 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1048000040000000 : Winning 29 0x228001 0x1048000040000000 :=
  nodePacked 57 1 false
    [(0x6d967bde3bdc7bde, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002000000420, .force 25 29 (.force 41 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8000840184010000, .force 5 10 (.force 53 37 (.force 61 49 (.force 41 1 (.fork 25 9 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1048200000000000 : Winning 29 0x228001 0x1048200000000000 :=
  nodePacked 57 1 false
    [(0x6d960bde7bdc7bde, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002000000420, .force 25 29 (.force 41 9 (.force 42 63 (.force 43 40 (.force 59 8 (.force 11 27 (.fork 56 26 58))))))),
    (0x8000d40184010000, .force 25 29 (.force 41 9 (.force 61 1 (.force 53 49 (.fork 5 10 37)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1208000040000000 : Winning 29 0x228001 0x1208000040000000 :=
  nodePacked 54 1 false
    [(0x6d967bde3bdc7bde, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 29 25 (.force 63 42 (.force 31 47 (.force 26 16 (.force 12 46 (.force 14 13 (.force 38 50 (.fork 4 8 55)))))))),
    (0x21802184010000, .force 29 25 (.force 10 5 (.force 63 42 (.force 12 46 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8000040000000000, .force 25 29 (.force 5 10 (.force 53 37 (.force 55 52 (.force 4 38 (.force 12 8 (.force 13 14 (.force 9 1 (.fork 6 3 7)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_1208200000000000 : Winning 29 0x228001 0x1208200000000000 :=
  nodePacked 54 1 false
    [(0x49945bdefbdc7bde, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 29 25 (.force 63 42 (.force 31 47 (.force 30 28 (.force 26 16 (.force 22 18 (.force 38 6 (.force 4 55 (.fork 12 8 46))))))))),
    (0x2423002104010000, .force 10 5 (.force 29 25 (.force 63 42 (.force 12 46 (.force 8 4 (.force 9 11 (.force 6 3 (.fork 14 2 13)))))))),
    (0x8000840000000000, .force 5 10 (.force 53 37 (.force 55 52 (.force 4 38 (.force 12 8 (.force 13 14 (.force 9 1 (.fork 6 3 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_2000000020006000 : Winning 29 0x228001 0x2000000020006000 :=
  nodePacked 45 1 false
    [(0x5fde5bde5bdc1bde, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x21802104010420, .force 60 30 (.force 20 40 (.force 22 23 (.force 3 41 (.force 42 63 (.fork 2 1 62)))))),
    (0x80000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000040000000000, .force 5 10 (.force 37 53 (.force 41 33 (.force 34 51 (.force 60 30 (.force 20 40 (.fork 22 3 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_2000200060000000 : Winning 29 0x228001 0x2000200060000000 :=
  nodePacked 13 1 false
    [(0x9f779fbb0ddd0eee, .force 12 14 (.force 4 8 (.force 38 55 (.fork 51 25 34)))),
    (0x4088404402005110, .force 5 10 (.force 37 53 (.force 26 48 (.force 63 42 (.fork 31 16 47)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a001_2000200070000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22a001_20002000e0000000,
     True.intro⟩

public theorem win_228001_4000000040005000 : Winning 29 0x228001 0x4000000040005000 :=
  nodePacked 46 1 false
    [(0x3ff7bbbbbddd2ffe, .force 34 51 (.fork 42 38 63)),
    (0x8004402000000, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8000040000000000, .force 25 29 (.force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.fork 16 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_4000400000005000 : Winning 29 0x228001 0x4000400000005000 :=
  nodePacked 30 1 false
    [(0x2ff72bbf0d952ffe, .force 29 25 (.force 31 28 (.fork 63 42 47))),
    (0x1008104012480000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xa0000000, .force 63 42 (.force 5 10 (.force 37 53 (.force 26 48 (.force 22 18 (.force 20 23 (.fork 60 40 45))))))),
    (0x8000840000000000, .force 29 25 (.force 31 28 (.force 26 16 (.force 37 48 (.fork 5 10 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_4000400040001000 : Winning 29 0x228001 0x4000400040001000 :=
  nodePacked 14 1 false
    [(0x3bde3bcf1adc2bde, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x21001021000420, .force 63 42 (.force 31 47 (.force 26 16 (.force 38 50 (.force 55 4 (.fork 51 34 59)))))),
    (0x8400000000010000, .force 29 25 (.force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.fork 26 48 50))))))),
    (0x842084000000, .force 10 5 (.force 2 6 (.force 3 1 (.force 34 51 (.force 18 50 (.force 16 19 (.fork 48 32 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000080800008 : Winning 29 0x228001 0x8000000080800008 :=
  nodePacked 43 1 false
    [(0x7777b33b05556666, .force 51 34 (.force 27 39 (.force 59 11 (.force 25 29 (.force 8 42 (.fork 12 4 38)))))),
    (0x800044000000910, .force 51 34 (.force 5 10 (.force 27 39 (.force 25 29 (.force 26 24 (.fork 37 48 53)))))),
    (0x400072001080, .force 5 10 (.force 34 51 (.force 37 53 (.force 48 26 (.force 32 16 (.force 35 33 (.fork 47 39 42))))))),
    (0x88008400000000, .force 5 10 (.force 29 25 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 40 (.force 1 61 (.fork 33 45 49)))))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c008001_10000000d0008,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c008001_1000000070008,
     True.intro⟩

public theorem win_228001_8000000080880000 : Winning 29 0x228001 0x8000000080880000 :=
  nodePacked 27 1 false
    [(0x7ff7f77b77557ff6, .fork 51 34 39),
    (0x8008400000000, .force 5 10 (.force 25 29 (.force 26 24 (.fork 37 48 53))))]
    [3, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1441008_1000000010110001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1441008_1000010010110000,
     True.intro⟩

public theorem win_228001_8000000088080000 : Winning 29 0x228001 0x8000000088080000 :=
  nodePacked 23 1 false
    [(0x7b4eff0f77057b0e, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x9000d0005000d0, .force 25 29 (.force 51 34 (.force 5 10 (.force 37 53 (.force 49 13 (.fork 48 26 50)))))),
    (0x420, .force 25 29 (.force 51 34 (.force 12 38 (.force 13 14 (.force 4 8 (.force 37 49 (.force 20 22 (.force 36 52 (.fork 48 24 26))))))))),
    (0x421002000000000, .force 5 10 (.force 22 20 (.force 25 29 (.force 51 34 (.force 12 38 (.force 4 8 (.force 6 7 (.force 9 3 (.fork 13 1 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000088800000 : Winning 29 0x228001 0x8000000088800000 :=
  nodePacked 19 1 false
    [(0x7fdef7de73507bd6, .force 5 10 (.force 16 18 (.force 37 53 (.fork 48 26 32)))),
    (0x20002004000420, .force 18 16 (.force 51 34 (.force 3 35 (.force 1 2 (.fork 33 48 49))))),
    (0x1000100050000, .force 51 34 (.force 5 10 (.force 25 29 (.force 12 38 (.force 13 14 (.fork 37 49 53))))))]
    [3, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a8001_8000000088800008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a8001_8000080088800000,
     True.intro⟩

public theorem win_228001_800000008a000000 : Winning 29 0x228001 0x800000008a000000 :=
  nodePacked 19 1 false
    [(0x7fdeffde70d07bde, .force 5 10 (.force 16 18 (.force 37 53 (.fork 48 26 32)))),
    (0x2100000420, .force 18 16 (.force 51 34 (.force 3 35 (.force 33 48 (.fork 1 2 49))))),
    (0x21000000050000, .force 51 34 (.force 3 35 (.force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))))]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a8001_800000008b000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a8001_800000008e000000,
     True.intro⟩

end TicTacToe.Qubic
