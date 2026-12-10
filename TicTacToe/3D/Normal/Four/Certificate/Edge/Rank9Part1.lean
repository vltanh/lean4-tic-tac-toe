module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20ec11002_100100001114000d : Winning 24 0x20ec11002 0x100100001114000d :=
  nodePacked 40 4 false
    [(0xeeeafef96002eff0, .fork 31 19 21),
    (0x80280000, .force 49 17 (.force 13 37 (.force 51 38 (.fork 15 14 39))))]
    [34, 50, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1466410018_90100010e1101,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1466410018_1090000010e1101,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1466410018_b0000010e1101,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1466410018_d0000010e1101,
     True.intro⟩

public theorem win_21240c00b_a062000082204 : Winning 24 0x21240c00b 0xa062000082204 :=
  nodePacked 47 4 false
    [(0x77000dd0db71df0, .force 31 63 (.force 30 29 (.force 46 62 (.fork 45 44 60)))),
    (0xa0000000, .force 48 18 (.force 16 32 (.force 20 24 (.force 23 21 (.force 43 63 (.force 39 35 (.fork 7 11 55))))))),
    (0x40000000, .force 48 18 (.force 16 32 (.force 20 24 (.force 21 23 (.force 10 5 (.force 29 17 (.fork 31 26 63))))))),
    (0xf880700000000000, .force 48 18 (.force 16 32 (.force 20 24 (.force 21 23 (.force 10 5 (.force 29 17 (.fork 31 26 30)))))))]
    [40, 43, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10884201189_101464000010c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10884201189_101064400010c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10884201189_1101064000010c10,
     moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1024881009181_1110101006200a10),
     True.intro⟩

public theorem win_21e401048_1026081080a00 : Winning 24 0x21e401048 0x1026081080a00 :=
  nodePacked 42 0 false
    [(0x3bdee90560b7a1b3, .force 10 58 (.fork 2 14 62)),
    (0x4000000000000004, .force 8 59 (.force 0 4 (.force 21 63 (.force 20 23 (.fork 60 40 44))))),
    (0x8420000000004400, .force 8 59 (.force 2 62 (.fork 0 1 4))),
    (0x800000000, .force 44 60 (.force 2 62 (.fork 10 14 58)))]
    [36, 39, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14084648021_1000262040090404,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14084648021_1000062240090404,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_14084648021_1000862040090404,
     True.intro⟩

public theorem win_22200912a_2022222000202001 : Winning 24 0x22200912a 0x2022222000202001 :=
  nodePacked 57 2 false
    [(0xd5ddd9dddddf4404, .force 42 59 (.force 6 9 (.fork 7 4 11))),
    (0xad0, .force 38 51 (.force 42 59 (.fork 46 34 63))),
    (0x800040000000000, .force 63 46 (.force 6 9 (.fork 7 4 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22200c829_2000260004002680 : Winning 24 0x22200c829 0x2000260004002680 :=
  nodePacked 58 1 false
    [(0x2000080000006, .force 21 17 (.force 48 18 (.fork 53 37 63))),
    (0xdbfdd0fd59dc1150, .force 17 21 (.fork 1 2 49)),
    (0x230000, .force 1 2 (.force 48 18 (.force 63 53 (.force 31 47 (.force 46 12 (.fork 30 28 62))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_101c24008000d_4008c0c04440002,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_101c24008000d_8c0c04440402,
     True.intro⟩

public theorem win_22200c829_2000270000002680 : Winning 24 0x22200c829 0x2000270000002680 :=
  nodePacked 43 1 false
    [(0xd9dcd0ddd9d91156, .force 21 17 (.force 37 53 (.fork 48 18 26))),
    (0x223002000260000, .force 1 2 (.force 23 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_500084812d_10040044500452,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_500084812d_410000044500452,
     True.intro⟩

public theorem win_22200c829_20002e0000002680 : Winning 24 0x22200c829 0x20002e0000002680 :=
  nodePacked 40 1 false
    [(0x2000000000006, .force 21 17 (.force 48 18 (.fork 37 26 53))),
    (0xdbfdd0fdd9dd1150, .force 17 21 (.fork 1 2 49)),
    (0x220000, .force 1 2 (.force 20 60 (.force 48 18 (.force 26 37 (.force 24 27 (.fork 16 28 32))))))]
    [26, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400c0d821_8044c0040024c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1400c0d821_48044c0000024c0,
     True.intro⟩

public theorem win_22200c829_2400260000002680 : Winning 24 0x22200c829 0x2400260000002680 :=
  nodePacked 26 1 false
    [(0xdbded0ddd9dd1156, .force 21 17 (.fork 37 48 53)),
    (0x21002000220000, .force 1 2 (.force 27 24 (.force 38 50 (.fork 51 12 39))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600c829_2400270000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600c829_24002e0000002680,
     True.intro⟩

public theorem win_22460a208_8200222082880000 : Winning 24 0x22460a208 0x8200222082880000 :=
  nodePacked 27 0 false
    [(0x7dffdddd51170db7, .fork 12 6 14),
    (0x5040, .fork 18 30 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_22460a208_820022208a800000 : Winning 24 0x22460a208 0x820022208a800000 :=
  nodePacked 19 0 false
    [(0x7dffdddd51170db7, .fork 12 6 14),
    (0x5040, .fork 18 30 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_22468a008_800022208a800200 : Winning 24 0x22468a008 0x800022208a800200 :=
  nodePacked 57 0 false
    [(0x7dfedddd11135df7, .fork 18 30 48),
    (0x1000040040000, .force 14 12 (.force 51 35 (.force 38 50 (.fork 54 6 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22468a008_820022208a800000 : Winning 24 0x22468a008 0x820022208a800000 :=
  nodePacked 9 0 false
    [(0x7dffdddd51170db7, .fork 12 6 14),
    (0x5040, .fork 18 30 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_226009822_2022222000242000 : Winning 24 0x226009822 0x2022222000242000 :=
  nodePacked 57 0 false
    [(0x48d, .force 27 24 (.fork 51 38 39)),
    (0xddddddddd9db4350, .force 0 10 (.fork 3 2 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_226581001_1011000011070008 : Winning 24 0x226581001 0x1011000011070008 :=
  nodePacked 56 1 false
    [(0x6eeebbfdc800eff6, .force 21 23 (.fork 63 42 46)),
    (0x8000440000a00000, .force 4 8 (.force 41 11 (.force 9 57 (.force 37 45 (.force 13 49 (.force 5 1 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226581001_1101000011070008 : Winning 24 0x226581001 0x1101000011070008 :=
  nodePacked 52 1 false
    [(0x66eebbfdc880eee6, .force 8 4 (.force 63 46 (.fork 42 21 59))),
    (0x8800440000200010, .force 37 7 (.force 13 49 (.fork 45 41 61)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_200100060921c_e0028020e2,
     True.intro⟩

public theorem win_22c60a008_8000222082880200 : Winning 24 0x22c60a008 0x8000222082880200 :=
  nodePacked 57 0 false
    [(0x7dfedddd11135df7, .fork 18 30 48),
    (0x1000040040000, .force 14 12 (.force 38 50 (.force 54 6 (.fork 51 39 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c60a008_8200222082880000 : Winning 24 0x22c60a008 0x8200222082880000 :=
  nodePacked 9 0 false
    [(0x7dffdddd51170db7, .fork 12 6 14),
    (0x5040, .fork 18 30 48)]
    [] (by decide +kernel)
    True.intro

public theorem win_242408229_28222000201402 : Winning 24 0x242408229 0x28222000201402 :=
  nodePacked 61 2 false
    [(0xdfd6ddddb99b69d4, .fork 18 26 48),
    (0x1000004040000, .force 11 7 (.force 28 19 (.force 31 29 (.force 63 47 (.force 43 23 (.force 59 27 (.force 42 8 (.fork 62 2 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24e203200_7000222021008000 : Winning 24 0x24e203200 0x7000222021008000 :=
  nodePacked 63 0 false
    [(0xfffdddd00024dff, .force 22 18 (.force 31 16 (.fork 19 23 28))),
    (0x90dd0000, .force 3 6 (.force 1 5 (.fork 0 2 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24e203200_b000222021008000 : Winning 24 0x24e203200 0xb000222021008000 :=
  nodePacked 62 0 false
    [(0xfff5ddd00024dff, .force 22 18 (.force 31 16 (.fork 19 23 28))),
    (0x10dd0000, .force 3 6 (.force 14 46 (.fork 38 50 51))),
    (0x800000000000, .force 31 16 (.force 38 51 (.fork 14 46 50)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1000850221103_80000074d0018,
     True.intro⟩

public theorem win_266280081_9000008078808 : Winning 24 0x266280081 0x9000008078808 :=
  nodePacked 39 1 false
    [(0xf7f0f77d01907776, .fork 28 22 31),
    (0x90400000, .force 55 23 (.force 4 38 (.force 63 42 (.fork 12 8 46))))]
    [43, 49, 50, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1466410018_90100010e1101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1466410018_d0000010e1101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1466410018_b0000010e1101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1466410018_1090000010e1101,
     True.intro⟩

public theorem win_266280081_b000000078808 : Winning 24 0x266280081 0xb000000078808 :=
  nodePacked 50 1 false
    [(0xfff0ffed00406776, .force 27 24 (.fork 31 23 28)),
    (0x1091901000, .force 14 38 (.force 62 46 (.force 58 54 (.fork 42 10 63))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_101e010c00012_101010100010104d,
     True.intro⟩

public theorem win_266280081_d000000078808 : Winning 24 0x266280081 0xd000000078808 :=
  nodePacked 49 1 false
    [(0xfff0ffe900906772, .force 27 24 (.fork 28 22 31)),
    (0x1091401000, .force 13 37 (.force 61 45 (.force 41 1 (.fork 57 9 53))))]
    [2, 27, 34] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_10a001e100104_110011010100100b,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_10a001e100104_110011000100120b,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_10a001e100104_110011100100100b,
     True.intro⟩

public theorem win_2826a8040_b002034040008 : Winning 24 0x2826a8040 0xb002034040008 :=
  nodePacked 50 0 false
    [(0xfff0ffdd41017fb7, .fork 23 20 27),
    (0x8900000, .force 63 47 (.force 54 38 (.force 62 58 (.fork 42 0 2))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c6220081_90000200d8808 : Winning 24 0x2c6220081 0x90000200d8808 :=
  nodePacked 35 1 false
    [(0x2002, .force 27 24 (.force 32 34 (.force 42 63 (.force 37 47 (.force 5 53 (.force 58 10 (.force 4 6 (.fork 8 12 59)))))))),
    (0x84000000000004, .force 49 1 (.force 42 63 (.force 59 8 (.force 37 13 (.fork 32 34 47))))),
    (0x7350335011504770, .force 32 34 (.force 42 63 (.force 37 47 (.fork 49 1 13)))),
    (0x1000, .force 34 32 (.force 42 63 (.force 46 38 (.force 14 62 (.force 49 1 (.force 37 13 (.force 22 52 (.force 23 20 (.force 45 41 (.force 47 44 (.fork 39 43 55))))))))))),
    (0xcc8500800000, .force 27 24 (.force 49 1 (.force 37 13 (.force 5 53 (.force 4 6 (.force 38 55 (.fork 41 44 45))))))),
    (0x2000000000, .force 34 32 (.force 42 63 (.force 46 38 (.force 59 8 (.force 62 14 (.force 22 2 (.force 23 20 (.force 39 55 (.force 43 47 (.force 41 40 (.fork 1 49 61))))))))))),
    (0x8c20000000000000, .force 32 34 (.force 49 1 (.force 37 13 (.force 22 52 (.force 23 20 (.force 47 42 (.fork 39 43 55)))))))]
    [27, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440018_90000410b1101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440018_d0000400b1101,
     True.intro⟩

public theorem win_2c6220801_90000200d8088 : Winning 24 0x2c6220801 0x90000200d8088 :=
  nodePacked 35 1 false
    [(0x111022a000002002, .force 27 24 (.force 59 43 (.fork 42 8 63))),
    (0xeee4dd5511d05774, .force 49 1 (.force 41 56 (.fork 37 13 45)))]
    [27, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440108_90000410b1011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440108_d0000400b1011,
     True.intro⟩

public theorem win_30220a00d_72000021222 : Winning 24 0x30220a00d 0x72000021222 :=
  nodePacked 43 4 false
    [(0xfffef0dcfdd84dd0, .fork 48 16 18),
    (0x1000000050000, .force 35 34 (.force 39 47 (.fork 51 19 27)))]
    [] (by decide +kernel)
    True.intro

public theorem win_30220a00d_e2000021222 : Winning 24 0x30220a00d 0xe2000021222 :=
  nodePacked 40 4 false
    [(0xfffef0dcfdd84dd0, .fork 48 16 18),
    (0x1000000050000, .force 20 60 (.force 22 23 (.force 35 34 (.fork 19 28 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_30240c00b_872000022204 : Winning 24 0x30240c00b 0x872000022204 :=
  nodePacked 43 4 false
    [(0xfffe70dcfdb81df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_30240c00b_8e2000022204 : Winning 24 0x30240c00b 0x8e2000022204 :=
  nodePacked 40 4 false
    [(0xfffe7054fdb81df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51)),
    (0x8000000000, .force 35 34 (.fork 48 16 18))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1502409811_d460001001c0,
     True.intro⟩

public theorem win_30240c00b_2872000002204 : Winning 24 0x30240c00b 0x2872000002204 :=
  nodePacked 43 4 false
    [(0xfffc70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_30240c00b_28e2000002204 : Winning 24 0x30240c00b 0x28e2000002204 :=
  nodePacked 40 4 false
    [(0xfffc7054fdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51)),
    (0x8000000000, .force 35 34 (.fork 48 16 18))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1502409811_10d460000001c0,
     True.intro⟩

public theorem win_30240c00b_4000872000002204 : Winning 24 0x30240c00b 0x4000872000002204 :=
  nodePacked 43 4 false
    [(0xbffe70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_30240c00b_40008e2000002204 : Winning 24 0x30240c00b 0x40008e2000002204 :=
  nodePacked 40 4 false
    [(0xbffe7054fdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51)),
    (0x8000000000, .force 35 34 (.fork 48 16 18))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1502409811_800d460000001c0,
     True.intro⟩

public theorem win_30600b003_2000222020214020 : Winning 24 0x30600b003 0x2000222020214020 :=
  nodePacked 53 2 false
    [(0xdfd5dd98d9dc0fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_306280484_1000400078809 : Winning 24 0x306280484 0x1000400078809 :=
  nodePacked 51 1 false
    [(0xfff2ffb8f9d02132, .force 14 6 (.fork 38 12 50)),
    (0x4004000005240, .force 42 58 (.fork 22 28 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_3062a000a_3022020018021 : Winning 24 0x3062a000a 0x3022020018021 :=
  nodePacked 10 2 false
    [(0xfff0fdd0d9d47bd4, .fork 35 34 51),
    (0xc00000000, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x4000000000000, .force 51 35 (.force 27 24 (.force 23 31 (.fork 22 20 28))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3062a040a_b022020018021,
     True.intro⟩

public theorem win_3062a000a_3022020018401 : Winning 24 0x3062a000a 0x3022020018401 :=
  nodePacked 5 2 false
    [(0xfff0fdd0d9d47bd4, .fork 35 34 51),
    (0x4000400000000, .force 51 35 (.force 9 13 (.fork 12 6 38))),
    (0x800000000, .force 27 24 (.force 23 31 (.fork 22 20 28)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3062a002a_b022020018401,
     True.intro⟩

public theorem win_3062a000a_b022020018001 : Winning 24 0x3062a000a 0xb022020018001 :=
  nodePacked 50 2 false
    [(0x10cc00040004, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0xfff0ed1081907bd0, .force 34 35 (.force 18 2 (.fork 22 28 30))),
    (0x400000, .force 27 24 (.force 23 31 (.force 38 14 (.force 34 35 (.force 42 46 (.force 59 8 (.fork 43 11 63))))))),
    (0x50000000, .force 34 35 (.force 2 18 (.force 38 14 (.force 42 46 (.force 62 22 (.fork 58 10 54))))))]
    [5, 10, 27] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000603a34_102022000200808b,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000603a34_102002004200808b,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_2000603a34_102002000210808b,
     True.intro⟩

public theorem win_326009003_2000222000212820 : Winning 24 0x326009003 0x2000222000212820 :=
  nodePacked 53 2 false
    [(0xdfd5dd98d9dc47dc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_326009003_2000222000216020 : Winning 24 0x326009003 0x2000222000216020 :=
  nodePacked 53 2 false
    [(0xdfd5dd98d9dc0fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_354481002_100040305000d : Winning 24 0x354481002 0x100040305000d :=
  nodePacked 50 4 false
    [(0x3ff2bfb808b0aff0, .force 29 31 (.force 14 38 (.fork 46 62 63))),
    (0x404000004000, .force 29 31 (.force 60 44 (.force 45 15 (.force 61 13 (.fork 41 21 37))))),
    (0xc0080000a0000000, .force 17 49 (.force 60 44 (.force 15 45 (.fork 14 13 38))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_10045c1820001_c0000147d0000,
     True.intro⟩

public theorem win_506208821_8847080000500 : Winning 24 0x506208821 0x8847080000500 :=
  nodePacked 39 1 false
    [(0x2300030001002202, .force 3 7 (.force 48 16 (.fork 33 18 35))),
    (0xdcf7780a78df50dc, .force 41 56 (.force 1 61 (.fork 9 13 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_506208821_884e080000500 : Winning 24 0x506208821 0x884e080000500 :=
  nodePacked 36 1 false
    [(0xfff6730270de62de, .force 48 16 (.fork 24 12 27)),
    (0x1080009011000, .force 35 33 (.force 3 7 (.force 1 2 (.fork 41 56 61))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1506208821_884e880000500,
     True.intro⟩

public theorem win_506285008_d020080430001 : Winning 24 0x506285008 0xd020080430001 :=
  nodePacked 49 1 false
    [(0xfff0fdda79940ff6, .fork 13 15 37),
    (0x200000a000, .force 27 24 (.force 33 35 (.force 6 9 (.force 10 2 (.force 42 58 (.force 59 8 (.force 43 11 (.force 63 23 (.fork 46 29 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_507009005_847008004108 : Winning 24 0x507009005 0x847008004108 :=
  nodePacked 39 1 false
    [(0xfff67b0250d42ef2, .force 17 51 (.force 21 29 (.fork 16 31 48))),
    (0x10000, .force 5 10 (.force 18 50 (.force 17 51 (.force 30 22 (.force 29 21 (.force 28 31 (.fork 60 44 45))))))),
    (0x90008a02a0000, .force 18 50 (.force 30 22 (.force 60 45 (.force 20 40 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50aa40028_d0000000b8401 : Winning 24 0x50aa40028 0xd0000000b8401 :=
  nodePacked 49 1 false
    [(0xffd0ffdaf5505bd6, .fork 37 13 53),
    (0x20002000002000, .force 26 24 (.fork 22 20 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_50aa40408_90000040b8021 : Winning 24 0x50aa40408 0x90000040b8021 :=
  nodePacked 37 1 false
    [(0xeff2ddd0b1007bd2, .force 50 2 (.force 33 35 (.force 41 45 (.fork 22 20 60)))),
    (0x1004220a40500004, .force 49 13 (.force 42 47 (.force 59 8 (.fork 43 11 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_50aa40408_d0000000b8021 : Winning 24 0x50aa40408 0xd0000000b8021 :=
  nodePacked 49 1 false
    [(0xfff0ffeaa0006bd6, .force 26 24 (.fork 22 20 30)),
    (0x1000001000, .force 22 20 (.fork 26 24 30)),
    (0x55500000, .force 37 13 (.force 35 33 (.force 47 42 (.fork 43 39 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_536440008_90000400b1011 : Winning 24 0x536440008 0x90000400b1011 :=
  nodePacked 8 1 false
    [(0x7772bbaa88b0aee2, .force 50 2 (.force 42 59 (.fork 38 14 46))),
    (0x8880445000004004, .force 24 27 (.force 56 40 (.fork 41 11 60)))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_536440108_90000410b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_536440108_d0000400b1011,
     True.intro⟩

public theorem win_536440008_90000400b1101 : Winning 24 0x536440008 0x90000400b1101 :=
  nodePacked 4 1 false
    [(0x12000000000002, .force 50 2 (.force 41 60 (.force 56 11 (.force 38 14 (.fork 35 33 44))))),
    (0x4004, .force 24 27 (.force 35 33 (.force 41 60 (.force 38 44 (.force 6 54 (.force 57 9 (.force 7 5 (.fork 11 15 56)))))))),
    (0xeca0cca088a02ee0, .force 35 33 (.force 41 60 (.force 38 44 (.fork 50 2 14)))),
    (0x8000, .force 33 35 (.force 41 60 (.force 45 37 (.force 13 61 (.force 50 2 (.force 38 14 (.force 21 55 (.force 20 23 (.force 46 42 (.force 44 47 (.fork 36 40 52))))))))))),
    (0x331a00100000, .force 24 27 (.force 50 2 (.force 38 14 (.force 6 54 (.force 7 5 (.force 37 52 (.fork 42 46 47))))))),
    (0x4000000000, .force 33 35 (.force 41 60 (.force 45 37 (.force 56 11 (.force 61 13 (.force 21 1 (.force 20 23 (.force 36 52 (.force 40 44 (.force 42 43 (.fork 2 50 62))))))))))),
    (0x1340000000000000, .force 35 33 (.force 50 2 (.force 38 14 (.force 21 55 (.force 20 23 (.force 44 41 (.fork 36 40 52)))))))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_536440018_90000410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_536440018_d0000400b1101,
     True.intro⟩

public theorem win_536440008_90000410b1001 : Winning 24 0x536440008 0x90000410b1001 :=
  nodePacked 36 1 false
    [(0x1102130a00100002, .force 50 2 (.force 38 14 (.force 37 39 (.fork 42 46 47)))),
    (0xeef0eca088a0eee4, .force 35 33 (.force 44 40 (.fork 41 38 60))),
    (0x4000000000, .force 40 44 (.force 41 60 (.force 42 43 (.fork 2 50 62))))]
    [4, 8, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440008_90000410b1011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440008_90000410b1101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1536440008_d0000410b1001,
     True.intro⟩

public theorem win_536440008_d0000400b1001 : Winning 24 0x536440008 0xd0000400b1001 :=
  nodePacked 49 1 false
    [(0xeff0ddc088b00ee6, .force 33 35 (.force 37 13 (.fork 41 45 60))),
    (0x3a00002000, .force 24 27 (.force 41 60 (.force 56 11 (.force 57 9 (.force 59 58 (.fork 8 40 42)))))),
    (0xc000, .force 33 35 (.force 41 60 (.force 45 37 (.force 57 9 (.fork 61 13 53))))),
    (0x1000220000000000, .force 24 27 (.force 37 13 (.force 42 47 (.force 10 58 (.force 8 59 (.force 11 9 (.fork 7 15 52)))))))]
    [4, 8, 24] (by decide +kernel)
    ⟨transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1000a34810009_2000201027e0000,
     transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1000a34810009_201027e0200,
     transportedSparse sym53 (by decide +kernel) (by decide +kernel) win_1000a34810009_201027e0002,
     True.intro⟩

public theorem win_544009045_4044444000414000 : Winning 24 0x544009045 0x4044444000414000 :=
  nodePacked 58 1 false
    [(0x20a, .force 5 10 (.fork 4 7 8)),
    (0xbbbbbbbabbbe2db0, .fork 3 1 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_544408049_1064800044404 : Winning 24 0x544408049 0x1064800044404 :=
  nodePacked 44 1 false
    [(0xeffec080bbab3bb2, .force 60 45 (.fork 40 20 36)),
    (0x1000203000100000, .force 7 11 (.force 4 5 (.fork 12 8 9))),
    (0x80200000000, .force 40 36 (.fork 60 20 45))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_600026d082_1000202012079,
     True.intro⟩

public theorem win_544408049_1074000044404 : Winning 24 0x544408049 0x1074000044404 :=
  nodePacked 43 1 false
    [(0xfff6d090bbb13bb2, .force 35 33 (.fork 51 17 19)),
    (0x82022000a0000, .force 7 11 (.force 4 5 (.fork 12 8 9)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_501440881c_10001020001054c1,
     True.intro⟩

public theorem win_544408049_10e4000044404 : Winning 24 0x544408049 0x10e4000044404 :=
  nodePacked 40 1 false
    [(0xeffec0b2bbab3bb2, .fork 60 20 45),
    (0x1000100000100000, .force 35 33 (.fork 51 17 19)),
    (0x200800000000, .force 44 36 (.force 12 9 (.fork 60 20 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_54440c009_1064800040444 : Winning 24 0x54440c009 0x1064800040444 :=
  nodePacked 44 1 false
    [(0xaffe00b2bbbb3bb2, .force 46 62 (.fork 45 47 60)),
    (0x4000e80000000000, .force 40 36 (.force 12 13 (.fork 60 20 28))),
    (0x1000000000000000, .force 12 13 (.force 46 62 (.force 63 29 (.fork 47 31 45))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym148 (by decide +kernel) (by decide +kernel) win_600026d042_10002020120b9,
     True.intro⟩

public theorem win_54440c009_1074000040444 : Winning 24 0x54440c009 0x1074000040444 :=
  nodePacked 43 1 false
    [(0xfff6d090bbb13bb2, .force 35 33 (.fork 51 17 19)),
    (0x82022000a0000, .force 46 62 (.force 63 23 (.fork 12 13 29)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_5014408c18_10001020001050c5,
     True.intro⟩

public theorem win_54440c009_10e4000040444 : Winning 24 0x54440c009 0x10e4000040444 :=
  nodePacked 40 1 false
    [(0xeffed090bbab3bb2, .force 35 33 (.fork 60 20 45)),
    (0x1000202000100000, .force 51 17 (.fork 35 19 33)),
    (0xa00000000, .force 44 36 (.fork 60 20 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_546009005_4000444000414140 : Winning 24 0x546009005 0x4000444000414140 :=
  nodePacked 54 1 false
    [(0xbfbebb8ab0be2eba, .force 24 27 (.fork 48 36 37)),
    (0x1003009000000, .force 60 45 (.fork 51 17 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_546009005_4040444000414100 : Winning 24 0x546009005 0x4040444000414100 :=
  nodePacked 6 1 false
    [(0x40000000000020a, .force 50 18 (.force 24 27 (.fork 48 36 37))),
    (0xbbbbbbbab9be2cb0, .fork 3 1 9)]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_546009045_4044444000414100,
     True.intro⟩

public theorem win_1206401148_102e810000a00 : Winning 24 0x1206401148 0x102e810000a00 :=
  nodePacked 44 0 false
    [(0xf6f66404e0bf64b7, .force 24 27 (.fork 40 32 56)),
    (0x108010109008000, .force 0 4 (.force 2 1 (.force 10 14 (.fork 42 58 59)))),
    (0x800000000000000, .force 0 4 (.force 2 1 (.force 10 14 (.fork 42 58 62))))]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a0640120c_1726000084040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1a0640120c_1b26000084040,
     True.intro⟩

public theorem win_1206401148_112e010000a00 : Winning 24 0x1206401148 0x112e010000a00 :=
  nodePacked 35 0 false
    [(0xb3fee105e1bfa0b3, .force 42 59 (.force 2 62 (.fork 10 14 58))),
    (0x4c000c0008004404, .force 0 4 (.force 51 19 (.fork 34 17 32)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
