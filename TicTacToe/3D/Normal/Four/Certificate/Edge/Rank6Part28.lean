module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002600840_4440000000008088 : Winning 27 0x2002600840 0x4440000000008088 :=
  nodePacked 50 0 false
    [(0xbbb3ff5f40007737, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x800809d9d0000, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x20020000, .force 19 28 (.force 49 13 (.force 51 48 (.force 38 12 (.force 14 26 (.force 53 5 (.force 10 2 (.force 9 8 (.fork 57 41 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_20004008428 : Winning 27 0x2002600a00 0x20004008428 :=
  nodePacked 0 1 false
    [(0x77ff71df600670d6, .force 42 63 (.force 19 28 (.force 23 20 (.force 59 8 (.fork 27 31 43))))),
    (0x8800000000000100, .force 7 52 (.force 13 49 (.force 17 29 (.force 23 20 (.force 39 55 (.force 51 34 (.fork 38 12 36))))))),
    (0x880099990000, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002600a01_60004008428,
     True.intro⟩

public theorem win_2002600a00_60004008408 : Winning 27 0x2002600a00 0x60004008408 :=
  nodePacked 58 0 false
    [(0xfbddf0dff99f51d5, .force 5 53 (.fork 13 1 49)),
    (0x2000000002002, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x20000000000000, .force 23 20 (.force 19 28 (.force 7 52 (.force 55 39 (.force 13 49 (.force 5 1 (.fork 4 6 38)))))))]
    [5, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2442604000_444024009000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2442604000_400444004009000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2442604000_444004009400,
     True.intro⟩

public theorem win_2002600a00_1020004048008 : Winning 27 0x2002600a00 0x1020004048008 :=
  nodePacked 33 0 false
    [(0xfffcfdddd99955f5, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 23 20 (.force 7 52 (.force 55 39 (.force 5 53 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_1020204008008 : Winning 27 0x2002600a00 0x1020204008008 :=
  nodePacked 18 0 false
    [(0xfffefdddc99075f7, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_2020004001110 : Winning 27 0x2002600a00 0x2020004001110 :=
  nodePacked 0 1 false
    [(0x223000000000e0a6, .force 17 29 (.force 19 28 (.force 16 18 (.force 32 48 (.fork 42 47 63))))),
    (0x8, .force 19 28 (.force 42 63 (.force 32 47 (.force 16 48 (.fork 17 18 29))))),
    (0xddcdfddff99f0440, .force 5 53 (.force 1 13 (.force 3 2 (.fork 7 15 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_10020004007000 : Winning 27 0x2002600a00 0x10020004007000 :=
  nodePacked 15 0 false
    [(0x20000000000531, .force 3 7 (.force 19 28 (.force 51 35 (.force 27 39 (.fork 23 20 31))))),
    (0xffcbfd9ff99f00ce, .force 10 8 (.fork 5 0 53))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608a00_10024004007000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608a00_14020004007000,
     True.intro⟩

public theorem win_2002600a00_1002000400b000 : Winning 27 0x2002600a00 0x1002000400b000 :=
  nodePacked 14 0 false
    [(0xe00040000000e5, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.fork 8 10 42))))),
    (0xff0ffd9ff99f000a, .force 5 53 (.force 10 8 (.force 6 2 (.force 4 7 (.fork 38 54 55))))),
    (0x10, .force 8 10 (.force 5 53 (.force 28 19 (.force 29 17 (.force 30 31 (.force 42 59 (.fork 62 2 46))))))),
    (0x400, .force 28 19 (.force 29 17 (.force 30 31 (.force 23 20 (.force 62 46 (.force 42 2 (.force 59 8 (.force 43 27 (.fork 63 0 3)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002604840_200400400808c,
     True.intro⟩

public theorem win_2002600a00_100020004007000 : Winning 27 0x2002600a00 0x100020004007000 :=
  nodePacked 15 0 false
    [(0xfeebfd9ff99f0577, .fork 7 3 52),
    (0x10000000000088, .force 5 53 (.fork 10 0 8))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608a00_100024004007000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608a00_104020004007000,
     True.intro⟩

public theorem win_2002600a00_10002000400b000 : Winning 27 0x2002600a00 0x10002000400b000 :=
  nodePacked 14 0 false
    [(0x300000000000f5, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.fork 8 10 42))))),
    (0xfecffcdff89f000a, .force 5 53 (.force 10 8 (.force 6 2 (.fork 7 4 52)))),
    (0x10001000500, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_10802000c008000 : Winning 27 0x2002600a00 0x10802000c008000 :=
  nodePacked 39 0 false
    [(0xfed5fd5ff19f55dd, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 23 20 (.fork 7 52 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_108028004008000 : Winning 27 0x2002600a00 0x108028004008000 :=
  nodePacked 27 0 false
    [(0xfed5fd5ff19f55dd, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 23 20 (.fork 19 28 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_222020004001000 : Winning 27 0x2002600a00 0x222020004001000 :=
  nodePacked 61 0 false
    [(0xcd00040000004545, .force 23 20 (.force 7 52 (.force 15 3 (.force 19 28 (.force 27 31 (.fork 39 51 55)))))),
    (0xddf9dff99fa0ba, .force 8 10 (.force 42 59 (.force 62 2 (.fork 63 0 60)))),
    (0x1000000000000000, .force 23 20 (.force 7 52 (.force 15 3 (.force 55 39 (.force 10 8 (.force 4 38 (.fork 5 0 6)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_400020004008408 : Winning 27 0x2002600a00 0x400020004008408 :=
  nodePacked 42 0 false
    [(0x7bdcf9dff99f51d5, .force 5 53 (.fork 13 1 49)),
    (0x8023000000002002, .force 19 28 (.force 23 20 (.force 59 8 (.fork 27 31 43)))),
    (0x20, .force 0 63 (.force 19 28 (.force 17 29 (.force 16 18 (.fork 32 47 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_810020004003000 : Winning 27 0x2002600a00 0x810020004003000 :=
  nodePacked 15 0 false
    [(0x20000000000531, .force 3 7 (.force 19 28 (.force 51 35 (.force 27 39 (.fork 23 20 31))))),
    (0xf7cffddff99f40ce, .force 10 8 (.fork 5 0 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_1000020040008088 : Winning 27 0x2002600a00 0x1000020040008088 :=
  nodePacked 45 0 false
    [(0xefdddddfbd9f5555, .force 13 49 (.fork 5 1 53)),
    (0x22000000002022, .force 23 20 (.force 19 28 (.force 31 27 (.force 17 29 (.fork 16 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_1000220000008088 : Winning 27 0x2002600a00 0x1000220000008088 :=
  nodePacked 30 0 false
    [(0xefffdddf0d957577, .force 29 17 (.fork 28 19 31)),
    (0xb00a0000, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600a00_2022020004001000 : Winning 27 0x2002600a00 0x2022020004001000 :=
  nodePacked 57 0 false
    [(0xc1dde1df0006e0ff, .force 23 20 (.force 19 28 (.force 27 31 (.force 8 10 (.fork 59 42 43))))),
    (0x800040000000500, .force 23 20 (.force 7 52 (.force 15 3 (.force 19 28 (.force 27 31 (.fork 39 51 55)))))),
    (0x1400180079990000, .force 7 52 (.force 15 3 (.force 8 10 (.force 42 59 (.force 47 32 (.fork 63 0 31)))))),
    (0x80000000, .force 23 20 (.force 7 52 (.force 3 15 (.force 63 43 (.force 42 0 (.fork 8 10 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608020_2000000000088b : Winning 27 0x2002608020 0x2000000000088b :=
  nodePacked 2 4 false
    [(0x27df72de64067750, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63))))),
    (0xd8008d0199990000, .force 13 49 (.force 14 12 (.force 6 10 (.force 38 54 (.fork 26 48 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608020_2000000000088d : Winning 27 0x2002608020 0x2000000000088d :=
  nodePacked 1 4 false
    [(0xffddffdffd9f5550, .fork 13 9 49),
    (0x2000000002200, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_400000088b : Winning 27 0x2002608040 0x400000088b :=
  nodePacked 2 4 false
    [(0xfffdff9ffd9f0030, .force 14 10 (.fork 13 12 49)),
    (0x2000000007700, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_400000088d : Winning 27 0x2002608040 0x400000088d :=
  nodePacked 1 4 false
    [(0xffddff9ffd9f5510, .force 5 53 (.fork 13 9 49)),
    (0x22000000002220, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4004004888 : Winning 27 0x2002608040 0x4004004888 :=
  nodePacked 50 0 false
    [(0xdcd9fd9dd99d1515, .force 53 5 (.force 17 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x2220000020020222, .force 49 13 (.force 19 28 (.force 51 48 (.force 27 39 (.fork 23 20 31))))),
    (0x2000200002000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 5 53 (.fork 0 10 42))))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26000381000_40012400111,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_26000381000_800000012400111,
     True.intro⟩

public theorem win_2002608040_4004006088 : Winning 27 0x2002608040 0x4004006088 :=
  nodePacked 50 0 false
    [(0x20000000000421, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.force 42 32 (.force 2 62 (.force 18 34 (.fork 17 16 29)))))))),
    (0x7fdb7b9f60061b16, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 5 53 (.fork 0 10 42)))))),
    (0x800099190000, .force 5 53 (.force 0 10 (.force 42 63 (.force 2 62 (.force 34 18 (.fork 17 29 51)))))),
    (0x8000040000800000, .force 17 29 (.force 19 28 (.force 18 16 (.force 34 2 (.force 0 51 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4004024088 : Winning 27 0x2002608040 0x4004024088 :=
  nodePacked 50 0 false
    [(0xfff0ff1d61011f37, .force 19 28 (.force 49 13 (.force 51 48 (.force 27 39 (.fork 23 20 31))))),
    (0xb008200042000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 5 53 (.fork 0 10 42)))))),
    (0x98980000, .force 49 13 (.force 51 48 (.force 53 5 (.force 57 61 (.force 60 54 (.force 45 30 (.fork 41 9 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4024004088 : Winning 27 0x2002608040 0x4024004088 :=
  nodePacked 50 0 false
    [(0xdff0df1d41031f37, .force 23 20 (.force 49 13 (.force 51 48 (.force 27 39 (.fork 19 28 31))))),
    (0xb000000002000, .force 23 20 (.force 19 28 (.force 31 27 (.force 63 47 (.force 5 53 (.fork 0 10 42)))))),
    (0x20002082981c0000, .force 5 53 (.force 0 10 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 49 13 51)))))),
    (0x800000, .force 49 13 (.force 5 53 (.force 0 10 (.force 48 51 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_21004000888 : Winning 27 0x2002608040 0x21004000888 :=
  nodePacked 56 0 false
    [(0xfeb5fd8ff99f0737, .force 13 49 (.force 12 14 (.fork 38 51 54))),
    (0x48004000005000, .force 29 17 (.force 13 49 (.force 45 61 (.force 30 60 (.fork 28 19 31))))),
    (0x2000000002000, .force 23 20 (.force 19 28 (.force 27 31 (.force 51 39 (.fork 38 12 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_24004000888 : Winning 27 0x2002608040 0x24004000888 :=
  nodePacked 56 0 false
    [(0x22000000003427, .force 29 17 (.force 28 19 (.force 31 30 (.force 47 63 (.force 42 32 (.force 8 59 (.force 24 40 (.fork 20 16 23)))))))),
    (0xfed9ed97f99f0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [14, 35, 44, 50] (by decide +kernel)
    ⟨transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_2842601000_1000124014004000,
     transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_2842601000_1100124014000000,
     transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_2842601000_1000124014000800,
     transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_2842601000_1004124014000000,
     True.intro⟩

public theorem win_2002608040_404400000888 : Winning 27 0x2002608040 0x404400000888 :=
  nodePacked 42 0 false
    [(0x8000800b80000001, .force 13 49 (.force 2 62 (.fork 14 10 12))),
    (0x7fff3b907d9f7736, .force 47 32 (.fork 63 0 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1004000040888 : Winning 27 0x2002608040 0x1004000040888 :=
  nodePacked 33 0 false
    [(0xfffcff9ddd995735, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 5 53 (.force 0 10 (.force 20 23 (.force 45 41 (.fork 60 30 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1004020040028 : Winning 27 0x2002608040 0x1004020040028 :=
  nodePacked 33 0 false
    [(0xdffcdd9ddd905f95, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x2002220000022002, .force 7 52 (.force 19 28 (.force 23 20 (.force 39 55 (.fork 27 31 51))))),
    (0x10000, .force 19 28 (.force 49 13 (.force 1 17 (.fork 41 45 61)))),
    (0x80000, .force 7 52 (.force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1004020040088 : Winning 27 0x2002608040 0x1004020040088 :=
  nodePacked 33 0 false
    [(0xdffcdd9ddd905f35, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x2000000002002, .force 5 53 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 45 30 41))))),
    (0x20002200000b0000, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1004200000888 : Winning 27 0x2002608040 0x1004200000888 :=
  nodePacked 18 0 false
    [(0xfffeff9dcd907737, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 5 53 (.force 0 10 (.force 20 23 (.force 30 26 (.fork 60 40 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1004220000028 : Winning 27 0x2002608040 0x1004220000028 :=
  nodePacked 18 0 false
    [(0xfffeff9d00027f97, .force 23 20 (.force 19 28 (.force 26 30 (.fork 31 16 27)))),
    (0x98990000, .force 13 49 (.force 14 12 (.force 2 10 (.force 30 26 (.fork 62 42 46))))),
    (0x45000000, .force 7 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 19 28 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4004004000888 : Winning 27 0x2002608040 0x4004004000888 :=
  nodePacked 14 0 false
    [(0xfef9fd9ff99f0737, .fork 13 12 49),
    (0x2000000003000, .force 5 53 (.fork 10 0 2))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002608a00_100024004007000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002608a00_104020004007000,
     True.intro⟩

public theorem win_2002608040_4004004002088 : Winning 27 0x2002608040 0x4004004002088 :=
  nodePacked 14 0 false
    [(0x20000000000425, .force 28 19 (.force 29 17 (.force 30 31 (.force 23 20 (.force 46 62 (.force 12 63 (.fork 60 44 45))))))),
    (0xffdbff9ff99f1b12, .force 5 53 (.fork 10 0 2))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4004004020088 : Winning 27 0x2002608040 0x4004004020088 :=
  nodePacked 14 0 false
    [(0xfff9ff9ff99d0f37, .fork 13 12 49),
    (0x2000000003000, .force 5 53 (.fork 10 0 2))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4004024000088 : Winning 27 0x2002608040 0x4004024000088 :=
  nodePacked 14 0 false
    [(0xfff9ff9fd99f0f37, .fork 13 12 49),
    (0x2000000003000, .force 5 53 (.fork 10 0 2))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_8004000001031 : Winning 27 0x2002608040 0x8004000001031 :=
  nodePacked 8 1 false
    [(0x6ff6af9f09906e8e, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48)))),
    (0x10015000f4050000, .force 7 52 (.force 11 3 (.force 10 9 (.force 42 59 (.fork 2 14 62))))),
    (0x8000000000080000, .force 7 52 (.force 3 11 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608140_8004000021031,
     True.intro⟩

public theorem win_2002608040_8004000001121 : Winning 27 0x2002608040 0x8004000001121 :=
  nodePacked 4 1 false
    [(0xffe7ff8bfd0d6e0e, .force 20 23 (.fork 52 7 36)),
    (0x10001400900080, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608050_8004000021121,
     True.intro⟩

public theorem win_2002608040_8004000021021 : Winning 27 0x2002608040 0x8004000021021 :=
  nodePacked 34 1 false
    [(0xfff0ff9a60046e8e, .force 20 23 (.force 26 48 (.force 24 27 (.fork 16 28 31)))),
    (0x6000199990000, .force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.fork 26 18 48))))),
    (0x1000004000000, .force 19 28 (.force 7 52 (.force 23 20 (.force 31 27 (.force 63 47 (.fork 3 11 43))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_8004000021031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_8004000021121,
     True.intro⟩

public theorem win_2002608040_8004000081088 : Winning 27 0x2002608040 0x8004000081088 :=
  nodePacked 35 0 false
    [(0x8400c40484010401, .force 13 49 (.force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x7bd63b9379966b16, .force 5 53 (.force 0 10 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000000020, .force 20 23 (.force 26 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45))))))),
    (0x1000000000000, .force 17 29 (.force 49 13 (.force 53 5 (.force 61 57 (.fork 1 33 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_18004000001011 : Winning 27 0x2002608040 0x18004000001011 :=
  nodePacked 8 1 false
    [(0xffe6ff9260006ea6, .force 20 23 (.force 28 19 (.force 24 16 (.fork 26 27 48)))),
    (0x1000d9d8d0008, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [17, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608140_18004000021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608140_18004000101011,
     True.intro⟩

public theorem win_2002608040_18004000001101 : Winning 27 0x2002608040 0x18004000001101 :=
  nodePacked 4 1 false
    [(0xffc7ff9bfd9d6e0e, .fork 5 7 53),
    (0x200004000000a0, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002608050_18004000021101,
     True.intro⟩

public theorem win_2002608040_18004000021001 : Winning 27 0x2002608040 0x18004000021001 :=
  nodePacked 34 1 false
    [(0xffe6ff8360046ea6, .force 20 23 (.force 28 19 (.force 16 24 (.fork 26 31 48)))),
    (0x898980008, .force 5 53 (.force 26 48 (.force 18 30 (.force 2 50 (.force 49 13 (.force 10 14 (.fork 42 58 62))))))),
    (0x1001010000, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.force 45 29 (.force 30 60 (.fork 26 18 48))))))),
    (0x1000004000000, .force 5 53 (.force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 3 43 (.fork 7 4 11)))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_18004000021011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402608040_18004000021101,
     True.intro⟩

public theorem win_2002608040_20004004004088 : Winning 27 0x2002608040 0x20004004004088 :=
  nodePacked 50 0 false
    [(0x7bd0ff1d61031f37, .force 19 28 (.force 49 13 (.force 51 48 (.force 27 39 (.fork 23 20 31))))),
    (0xa000008802000, .force 19 28 (.force 17 29 (.force 18 16 (.force 2 34 (.force 42 62 (.force 63 0 (.fork 47 31 32))))))),
    (0x40000, .force 19 28 (.force 23 20 (.force 27 31 (.force 51 39 (.fork 49 13 48))))),
    (0x90080000, .force 17 29 (.force 49 13 (.force 51 48 (.force 39 27 (.force 34 0 (.force 2 18 (.force 33 1 (.force 42 62 (.fork 32 35 47))))))))),
    (0x8401008200100000, .force 29 17 (.force 28 19 (.force 30 31 (.force 45 60 (.fork 13 49 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_20024880000200 : Winning 27 0x2002608040 0x20024880000200 :=
  nodePacked 44 0 false
    [(0xefd5ed9765170db7, .force 28 19 (.force 12 60 (.fork 13 14 49))),
    (0x100a000018887008, .force 29 17 (.force 7 52 (.force 5 4 (.force 0 10 (.force 42 63 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_20124080000200 : Winning 27 0x2002608040 0x20124080000200 :=
  nodePacked 35 0 false
    [(0xfe07ed9769977037, .force 7 52 (.force 3 11 (.fork 19 28 51))),
    (0x8000014080008, .force 7 52 (.force 5 4 (.force 10 0 (.force 13 49 (.fork 14 2 12))))),
    (0x1d0000000000d80, .force 26 48 (.force 27 24 (.force 51 39 (.fork 19 3 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_24004004000088 : Winning 27 0x2002608040 0x24004004000088 :=
  nodePacked 14 0 false
    [(0xffd9ff9ff99f0f37, .fork 13 12 49),
    (0x2000000003000, .force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4000000400008b : Winning 27 0x2002608040 0x4000000400008b :=
  nodePacked 2 4 false
    [(0xffbdffddf99d0b30, .force 13 49 (.fork 14 10 12)),
    (0x2000200027400, .force 19 28 (.force 23 20 (.force 31 27 (.force 42 62 (.fork 47 32 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4000000400008e : Winning 27 0x2002608040 0x4000000400008e :=
  nodePacked 0 4 false
    [(0xff9fffdff99f7b10, .fork 5 10 53),
    (0x20000000000420, .force 17 29 (.force 13 49 (.force 12 14 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_40020004000888 : Winning 27 0x2002608040 0x40020004000888 :=
  nodePacked 56 0 false
    [(0x22000000007427, .force 29 17 (.force 28 19 (.force 31 30 (.force 47 63 (.force 42 32 (.force 8 59 (.force 24 40 (.fork 20 16 23)))))))),
    (0xfe9dfddff99f0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_41000000040888 : Winning 27 0x2002608040 0x41000000040888 :=
  nodePacked 33 0 false
    [(0xffbcffdddd995735, .force 17 29 (.fork 49 1 13)),
    (0x2000020022002, .force 5 53 (.force 0 10 (.force 20 23 (.force 45 41 (.fork 60 30 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_41000020040088 : Winning 27 0x2002608040 0x41000020040088 :=
  nodePacked 33 0 false
    [(0xdfbcdddddd905f35, .force 49 13 (.force 1 17 (.fork 41 45 61))),
    (0x2000000002002, .force 5 53 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 45 30 41))))),
    (0x20002200000b0000, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_70004000010008 : Winning 27 0x2002608040 0x70004000010008 :=
  nodePacked 55 0 false
    [(0xed07ff0f64067f27, .force 23 20 (.force 39 7 (.force 27 51 (.fork 19 28 31)))),
    (0x1008009019900090, .force 29 17 (.force 13 49 (.force 61 45 (.force 14 12 (.force 10 2 (.force 1 41 (.fork 5 0 9))))))),
    (0x200000080080000, .force 23 20 (.force 39 7 (.force 26 48 (.fork 27 24 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_b0004000010008 : Winning 27 0x2002608040 0xb0004000010008 :=
  nodePacked 54 0 false
    [(0x8501009309900081, .force 13 49 (.force 28 19 (.force 12 14 (.force 60 44 (.force 45 30 (.fork 29 17 61)))))),
    (0x4804df0ca00a6f36, .force 26 48 (.force 27 24 (.force 51 39 (.force 60 57 (.fork 30 18 45))))),
    (0x1000, .force 28 19 (.force 26 48 (.force 49 13 (.force 17 29 (.force 30 18 (.force 33 1 (.fork 45 41 60))))))),
    (0x40000, .force 29 17 (.force 19 28 (.force 13 49 (.force 12 14 (.force 63 46 (.force 31 47 (.fork 23 20 27))))))),
    (0x1208000054000000, .force 29 17 (.force 13 49 (.force 61 45 (.force 14 12 (.force 10 2 (.force 1 41 (.fork 5 0 9))))))),
    (0x2002200000000000, .force 26 48 (.force 27 24 (.force 51 39 (.force 17 29 (.force 0 34 (.force 10 5 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_100001004000888 : Winning 27 0x2002608040 0x100001004000888 :=
  nodePacked 41 0 false
    [(0xdcddfdcff99f5515, .force 5 53 (.force 13 49 (.fork 9 1 57))),
    (0x2222000000002222, .force 45 33 (.force 30 60 (.force 28 19 (.fork 29 17 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_100004004000888 : Winning 27 0x2002608040 0x100004004000888 :=
  nodePacked 41 0 false
    [(0xdcd9fd9ff99f1515, .force 13 49 (.force 5 53 (.fork 9 1 57))),
    (0x2222000000002222, .force 45 33 (.force 30 60 (.force 28 19 (.fork 29 17 31))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5006600001_800042100001110,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_5006600001_800842000001110,
     True.intro⟩

public theorem win_2002608040_140000004000888 : Winning 27 0x2002608040 0x140000004000888 :=
  nodePacked 41 0 false
    [(0xdc9dfddff99f5015, .force 53 5 (.force 57 9 (.fork 61 1 49))),
    (0x2222000000002722, .force 28 19 (.force 29 17 (.force 30 31 (.fork 45 33 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1008000004080088 : Winning 27 0x2002608040 0x1008000004080088 :=
  nodePacked 35 0 false
    [(0x5000010005405, .force 49 13 (.force 53 5 (.force 38 54 (.force 57 61 (.fork 41 9 44))))),
    (0x2100000002002, .force 5 53 (.force 0 10 (.force 42 63 (.force 32 47 (.force 34 33 (.fork 38 46 54)))))),
    (0xed90efd7e9970b10, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53)))),
    (0x220000000000020, .force 54 38 (.force 13 49 (.force 14 12 (.force 2 10 (.force 42 62 (.force 47 32 (.fork 63 0 31)))))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802608040_1048000004080088,
     True.intro⟩

public theorem win_2002608040_1011004000000420 : Winning 27 0x2002608040 0x1011004000000420 :=
  nodePacked 56 0 false
    [(0xeeeeff9f08007b9f, .force 29 17 (.force 28 19 (.force 31 30 (.force 20 23 (.fork 16 24 26))))),
    (0xd1990000, .force 13 49 (.force 29 17 (.force 61 45 (.force 12 14 (.force 9 3 (.fork 41 1 57)))))),
    (0x24060000, .force 23 20 (.force 19 28 (.force 31 27 (.force 63 47 (.force 3 43 (.force 12 9 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_1048000004000088 : Winning 27 0x2002608040 0x1048000004000088 :=
  nodePacked 57 0 false
    [(0xcd90fdd7f9977d15, .force 53 5 (.force 61 49 (.fork 41 1 9))),
    (0x2027020800000222, .force 19 28 (.force 29 17 (.force 23 20 (.force 31 27 (.force 63 47 (.force 12 46 (.force 14 13 (.force 2 10 (.fork 42 0 62)))))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym36 (by decide +kernel) (by decide +kernel) win_2242601000_1011004010040008,
     True.intro⟩

public theorem win_2002608040_2000004004004088 : Winning 27 0x2002608040 0x2000004004004088 :=
  nodePacked 50 0 false
    [(0xdff0df1d41031f37, .force 49 13 (.force 19 28 (.force 51 48 (.force 27 39 (.fork 23 20 31))))),
    (0xb200020002000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 0 42 (.fork 5 10 53)))))),
    (0x82989c0000, .force 17 29 (.force 5 53 (.force 0 10 (.force 51 34 (.fork 49 13 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_2004004004000088 : Winning 27 0x2002608040 0x2004004004000088 :=
  nodePacked 14 0 false
    [(0xdff9ff9ff99f0f37, .fork 13 12 49),
    (0x2000000003000, .force 10 2 (.fork 5 0 53))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
