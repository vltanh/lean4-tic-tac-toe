module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_289008_9002004000400 : Winning 28 0x289008 0x9002004000400 :=
  nodePacked 63 0 false
    [(0x7bf073df73576bf7, .force 23 43 (.fork 31 27 47)),
    (0x880088800000, .force 29 46 (.force 25 17 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x400000000000000, .force 42 0 (.force 31 47 (.fork 23 27 43)))]
    [42, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002608040_8001044000010001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002608040_8000444000010001,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002608040_8000044400010001,
     True.intro⟩

public theorem win_289008_9002004002000 : Winning 28 0x289008 0x9002004002000 :=
  nodePacked 25 0 false
    [(0xedf0fddfe9974db7, .force 9 6 (.force 22 28 (.fork 41 57 60))),
    (0x1200020010400240, .force 29 17 (.force 63 46 (.force 23 43 (.fork 31 27 47))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289008_b002004002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2289008_d002004002000,
     True.intro⟩

public theorem win_289008_b002004000000 : Winning 28 0x289008 0xb002004000000 :=
  nodePacked 50 0 false
    [(0x500030901, .force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 22 60 (.fork 25 28 57)))))),
    (0x200000002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13))))),
    (0x4004, .force 6 9 (.force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.fork 31 27 47)))))))),
    (0xfff0ffd8fbd40010, .force 13 14 (.force 9 6 (.force 5 1 (.force 10 0 (.fork 11 7 8)))))]
    [5, 6, 7, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222010000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222000010008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222000100008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222080000008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222000080008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_204601020_1000222040000008,
     True.intro⟩

public theorem win_289008_d002004000000 : Winning 28 0x289008 0xd002004000000 :=
  nodePacked 49 0 false
    [(0x500070007, .force 7 11 (.force 6 9 (.force 4 5 (.force 13 14 (.force 38 55 (.force 22 54 (.force 28 25 (.fork 60 41 44)))))))),
    (0x90, .force 14 13 (.force 6 9 (.force 2 10 (.force 1 0 (.force 17 33 (.force 25 29 (.force 22 28 (.fork 41 60 61)))))))),
    (0xfff0ffdafbd00100, .force 14 13 (.force 6 9 (.force 10 2 (.force 5 0 (.fork 7 4 11))))),
    (0x800, .force 6 9 (.force 14 13 (.force 10 2 (.force 5 0 (.force 4 7 (.force 38 55 (.force 22 54 (.force 28 25 (.fork 60 41 44)))))))))]
    [5, 6, 9, 10, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206400201_1222000018000,
     moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_246400201_1222010048000),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206400201_1222000088000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206400201_1222080008000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206400201_1222000048000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_206400201_1222040008000,
     True.intro⟩

public theorem win_28a020_12510000 : Winning 28 0x28a020 0x12510000 :=
  nodePacked 24 0 false
    [(0xffdeffcfe8860fdf, .force 12 14 (.force 37 53 (.fork 48 26 36))),
    (0x5000, .force 0 10 (.force 1 9 (.force 63 42 (.force 31 47 (.force 23 27 (.fork 3 2 43)))))),
    (0x21003004000000, .force 9 1 (.force 0 10 (.force 12 14 (.force 6 3 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28a020_13410000 : Winning 28 0x28a020 0x13410000 :=
  nodePacked 20 0 false
    [(0x1000020000000001, .force 9 1 (.force 12 14 (.force 3 6 (.force 11 7 (.force 37 53 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0x52da, .force 0 10 (.force 60 40 (.force 45 30 (.force 63 42 (.fork 61 29 62))))),
    (0xeffffdffe0860804, .force 9 1 (.force 0 10 (.force 12 14 (.force 6 3 (.fork 4 7 8))))),
    (0x500, .force 9 1 (.force 12 14 (.force 6 3 (.force 4 7 (.force 36 52 (.force 37 53 (.fork 38 39 55)))))))]
    [26, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38a020_17410000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_38a020_1b410000,
     True.intro⟩

public theorem win_28a020_13500000 : Winning 28 0x28a020 0x13500000 :=
  nodePacked 16 0 false
    [(0xffdeffdf08865fdf, .force 26 31 (.fork 37 48 53)),
    (0x210020e0000000, .force 0 10 (.force 1 9 (.force 3 2 (.force 51 35 (.fork 17 18 34)))))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29a020_17500000,
     True.intro⟩

public theorem win_28a020_16440000 : Winning 28 0x28a020 0x16440000 :=
  nodePacked 30 0 false
    [(0xcddddddda0935ddd, .force 1 9 (.force 41 61 (.force 37 53 (.fork 45 33 60)))),
    (0x202, .force 60 45 (.force 14 12 (.force 62 46 (.force 63 61 (.fork 0 10 42))))),
    (0x3222222200000000, .force 9 1 (.force 12 14 (.force 0 10 (.force 4 8 (.fork 6 3 7)))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a2408_d031,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a2408_d121,
     True.intro⟩

public theorem win_28a020_17400000 : Winning 28 0x28a020 0x17400000 :=
  nodePacked 27 0 false
    [(0x8000840080800401, .force 51 39 (.force 9 1 (.force 12 14 (.fork 3 6 35)))),
    (0x7fff7bff20025bde, .force 31 23 (.force 63 47 (.fork 0 10 42)))]
    [16, 18, 20, 30] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_514401_4404044004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_514401_404444004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_514401_444044004000000,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_514401_404044404000000,
     True.intro⟩

public theorem win_28a020_1b400000 : Winning 28 0x28a020 0x1b400000 :=
  nodePacked 26 0 false
    [(0xffdeffdf00965fdf, .force 16 31 (.fork 37 48 53)),
    (0x210020e0000000, .force 9 1 (.force 12 14 (.force 0 10 (.force 4 8 (.fork 6 3 7)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20a1408_8171,
     True.intro⟩

public theorem win_28a020_1e400000 : Winning 28 0x28a020 0x1e400000 :=
  nodePacked 24 0 false
    [(0x401, .force 37 53 (.force 9 1 (.force 12 14 (.force 36 48 (.force 38 39 (.force 4 55 (.fork 6 3 7))))))),
    (0x40000000000b4a, .force 53 37 (.force 12 14 (.force 48 36 (.force 63 58 (.fork 0 10 42))))),
    (0xffbbffbfa0930014, .force 9 1 (.force 12 14 (.force 3 6 (.force 10 0 (.fork 11 7 8))))),
    (0x4004000005080, .force 0 10 (.force 1 9 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.force 34 35 (.fork 17 49 51)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128a020_1e440000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_128a020_5e400000,
     True.intro⟩

public theorem win_28a020_56400000 : Winning 28 0x28a020 0x56400000 :=
  nodePacked 18 0 false
    [(0xdddddddd00905ddd, .force 1 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 17 16 49))))),
    (0x202, .force 0 10 (.force 16 17 (.force 32 48 (.force 37 53 (.fork 42 47 63))))),
    (0x2222222200030000, .force 9 1 (.force 12 14 (.force 3 6 (.force 10 0 (.fork 11 7 8)))))]
    [24, 27, 29, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ca020_57400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ca020_5e400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ca020_76400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2ca020_d6400000,
     True.intro⟩

public theorem win_28b000_12404200 : Winning 28 0x28b000 0x12404200 :=
  nodePacked 0 1 false
    [(0x79eef9de6996095e, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x411000000000420, .force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26)))))),
    (0x2100000080, .force 10 5 (.force 42 63 (.force 4 8 (.force 26 58 (.force 16 31 (.force 17 18 (.force 34 51 (.fork 38 46 55)))))))),
    (0x84010000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 3 (.force 32 33 (.force 37 47 (.fork 5 10 53))))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 27 23 (.force 39 51 (.force 38 36 (.fork 4 8 55)))))))),
    (0x8000000000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 17 (.force 3 33 (.force 4 8 (.force 11 7 (.force 38 55 (.fork 36 24 39))))))))))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_20012404200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_200000012404200,
     True.intro⟩

public theorem win_28b000_2012404000 : Winning 28 0x28b000 0x2012404000 :=
  nodePacked 42 0 false
    [(0x76e, .force 63 0 (.force 31 47 (.force 27 23 (.force 46 29 (.force 38 34 (.force 55 4 (.fork 51 39 59))))))),
    (0x10, .force 63 0 (.force 31 47 (.force 23 27 (.force 29 46 (.force 43 3 (.force 41 40 (.fork 61 1 45))))))),
    (0x7feffbdfed970800, .force 0 63 (.force 5 10 (.force 9 1 (.force 4 8 (.fork 6 3 7)))))]
    [0, 7, 52, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004081101_40012408010,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004081101_40012400014,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004081101_4000040012400010,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2004081101_1040012400010,
     True.intro⟩

public theorem win_28b000_20012404000 : Winning 28 0x28b000 0x20012404000 :=
  nodePacked 0 1 false
    [(0x472, .force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26)))))),
    (0x4, .force 4 8 (.force 5 10 (.force 6 7 (.fork 9 1 3)))),
    (0x800040000000180, .force 5 10 (.force 9 1 (.force 37 53 (.force 26 48 (.force 16 31 (.force 17 18 (.force 51 34 (.fork 3 6 35)))))))),
    (0xe5fff9ffed970800, .force 4 8 (.force 5 10 (.force 9 1 (.fork 6 3 7))))]
    [3, 9, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_20012404008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_20012404200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_200020012404000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28b001_1000020012404000,
     True.intro⟩

public theorem win_28b000_8000012404000 : Winning 28 0x28b000 0x8000012404000 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 31 47 (.force 23 27 (.force 3 43 (.force 26 16 (.force 9 6 (.force 5 1 (.fork 37 48 53))))))),
    (0x7bc67bde68860b7e, .force 31 47 (.force 26 16 (.force 48 37 (.force 58 53 (.fork 42 0 10))))),
    (0x400000004000480, .force 29 46 (.force 61 45 (.force 1 41 (.force 9 5 (.force 0 42 (.fork 3 2 6)))))),
    (0x31802181110000, .force 0 42 (.force 5 10 (.force 9 1 (.force 6 3 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28b000_800000012404000 : Winning 28 0x28b000 0x800000012404000 :=
  nodePacked 0 1 false
    [(0x10000200000003de, .force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37))))),
    (0x420, .force 8 4 (.force 63 42 (.force 31 47 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 16 18 26))))))),
    (0xe7fff9ffed970800, .force 5 10 (.force 9 1 (.force 6 3 (.fork 4 7 8)))),
    (0x40000000000, .force 8 4 (.force 5 10 (.force 1 9 (.force 37 53 (.force 26 48 (.force 41 61 (.force 11 56 (.fork 3 2 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_290108_1000001001011 : Winning 28 0x290108 0x1000001001011 :=
  nodePacked 36 1 false
    [(0x7ffebfcf00006ee6, .force 17 18 (.force 25 29 (.force 31 26 (.force 23 27 (.fork 22 20 28))))),
    (0x2050508000, .force 17 18 (.force 51 35 (.force 25 29 (.force 59 42 (.force 63 55 (.force 23 43 (.fork 31 26 27))))))),
    (0x8000000000800000, .force 18 17 (.force 51 35 (.force 26 31 (.force 22 30 (.force 60 41 (.force 54 57 (.force 38 6 (.force 50 14 (.force 2 34 (.fork 62 42 58)))))))))),
    (0x2000000, .force 18 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 44 32 (.fork 35 38 51))))))))),
    (0x8c000000, .force 17 18 (.force 51 35 (.force 25 29 (.force 59 42 (.force 63 55 (.force 23 43 (.fork 22 20 28))))))),
    (0x400020000000, .force 18 17 (.force 51 35 (.force 26 31 (.force 22 30 (.force 28 25 (.force 23 20 (.force 60 41 (.force 57 54 (.force 63 43 (.force 59 55 (.force 58 56 (.force 42 10 (.fork 62 2 61)))))))))))))]
    [17, 18] (by decide +kernel)
    ⟨moveForcesPacked 51 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_10024b002_1000200014029),
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_100243002_1000200010209,
     True.intro⟩

public theorem win_290108_1001000001011 : Winning 28 0x290108 0x1001000001011 :=
  nodePacked 24 1 false
    [(0xffeeffef50c0eee6, .force 17 18 (.force 26 31 (.fork 25 27 29))),
    (0x10000022060000, .force 20 28 (.force 23 22 (.fork 31 26 27))),
    (0x8c000000, .force 17 18 (.force 25 29 (.fork 28 20 22)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1290108_1001000101011,
     True.intro⟩

public theorem win_291001_1048004002000000 : Winning 28 0x291001 0x1048004002000000 :=
  nodePacked 57 1 false
    [(0xedb2ee0e6006afbe, .force 31 26 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 23 22 27))))),
    (0x119019904000, .force 26 31 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 15))))),
    (0x84000000, .force 17 18 (.force 8 4 (.force 48 32 (.force 24 36 (.force 63 42 (.force 58 53 (.fork 56 40 59))))))),
    (0x4002100000000, .force 26 31 (.force 18 17 (.force 22 30 (.force 20 23 (.force 4 8 (.force 36 52 (.fork 24 28 48))))))),
    (0x1000000000000, .force 17 18 (.force 31 26 (.force 8 4 (.force 63 42 (.force 15 47 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))))))]
    [6, 22] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100600448_8000842080000001,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100600448_8000842000008001,
     True.intro⟩

public theorem win_291001_1208004002000000 : Winning 28 0x291001 0x1208004002000000 :=
  nodePacked 54 1 false
    [(0x69b4790e79d649de, .force 26 31 (.force 48 32 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x840284000000a420, .force 31 26 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 23 22 27))))),
    (0x84000000, .force 18 17 (.force 48 32 (.force 24 36 (.force 20 28 (.force 23 22 (.force 3 33 (.fork 63 42 43))))))),
    (0x100b100000000, .force 18 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 42 63 (.force 62 2 (.fork 58 10 50)))))))]
    [9, 41] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104400068_1842080008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104400068_8001842000008000,
     True.intro⟩

public theorem win_2a8001_8000000088800008 : Winning 28 0x2a8001 0x8000000088800008 :=
  nodePacked 43 1 false
    [(0x7fdef7de73507bd6, .force 5 10 (.force 16 18 (.force 48 32 (.fork 37 26 53)))),
    (0x21002104050420, .force 25 29 (.force 28 22 (.force 51 34 (.force 12 38 (.force 14 13 (.force 8 4 (.force 42 59 (.force 40 41 (.fork 60 20 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8001_800000008b000000 : Winning 28 0x2a8001 0x800000008b000000 :=
  nodePacked 26 1 false
    [(0x7fdeffdf70d57bde, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 51 34 (.force 3 35 (.force 1 2 (.force 11 7 (.fork 41 56 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8001_800000008e000000 : Winning 28 0x2a8001 0x800000008e000000 :=
  nodePacked 24 1 false
    [(0x42a000e0000000e, .force 10 5 (.force 16 18 (.force 48 32 (.force 20 28 (.force 12 36 (.force 40 60 (.fork 8 4 56))))))),
    (0x7bd4fff170d07ff0, .force 18 16 (.force 51 34 (.force 3 35 (.force 33 48 (.fork 1 2 49))))),
    (0x1000000050000, .force 10 5 (.force 51 34 (.force 3 35 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a8001_8000080088800000 : Winning 28 0x2a8001 0x8000080088800000 :=
  nodePacked 3 1 false
    [(0x77f7f7f3775577f6, .fork 51 34 35),
    (0x808000c00000000, .force 11 7 (.force 1 2 (.force 18 16 (.fork 33 48 49))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a8009_8000080088800800,
     True.intro⟩

public theorem win_2c0108_800042002002000 : Winning 28 0x2c0108 0x800042002002000 :=
  nodePacked 49 0 false
    [(0xf7f07bd4fdd3def7, .force 51 35 (.fork 48 33 50)),
    (0xd000a00000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002020c8_2842002000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002020c8_802842002000000,
     True.intro⟩

public theorem win_2c0108_800042002010000 : Winning 28 0x2c0108 0x800042002010000 :=
  nodePacked 1 0 false
    [(0x5, .force 35 51 (.force 41 61 (.force 22 60 (.force 26 30 (.force 11 56 (.force 9 10 (.force 6 12 (.fork 38 44 54)))))))),
    (0xf7f059d0fdd2def0, .force 2 0 (.force 48 33 (.force 51 35 (.fork 50 34 49)))),
    (0xd220e00000000, .force 0 2 (.force 12 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c010a_800042002012000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c010a_800042102010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c010a_800842002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c010a_802042002010000,
     True.intro⟩

public theorem win_2c0108_800042002020000 : Winning 28 0x2c0108 0x800042002020000 :=
  nodePacked 41 0 false
    [(0xe7fd59de31005ef7, .force 22 60 (.force 26 30 (.force 31 16 (.fork 23 20 27)))),
    (0x10002000ccd18000, .force 51 35 (.force 1 61 (.force 2 0 (.force 48 33 (.fork 50 34 49)))))]
    [13, 32, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208040020a_80004004210020,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208040020a_4004214020,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208040020a_4004004210020,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_208040020a_4004210030,
     True.intro⟩

public theorem win_2c0108_800042102000000 : Winning 28 0x2c0108 0x800042102000000 :=
  nodePacked 47 0 false
    [(0x5220600000005, .force 16 17 (.force 31 26 (.force 15 63 (.force 27 23 (.fork 51 35 39))))),
    (0xf7f059d0fdd0def2, .force 17 16 (.force 51 35 (.force 34 0 (.force 48 33 (.fork 50 2 49))))),
    (0x8000800000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40)))))))]
    [13, 16, 17, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882008_2842002000100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882008_2842082000000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882008_284200a000000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104882008_802842002000000,
     True.intro⟩

public theorem win_2c0108_800842002000000 : Winning 28 0x2c0108 0x800842002000000 :=
  nodePacked 32 0 false
    [(0x30001, .force 33 48 (.fork 35 34 51)),
    (0xf7fc7bdcfdd0def6, .force 16 17 (.fork 48 0 33)),
    (0x1000200000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002001c8_802842002000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002001c8_800842002002000,
     True.intro⟩

public theorem win_2c0108_802042002000000 : Winning 28 0x2c0108 0x802042002000000 :=
  nodePacked 13 0 false
    [(0x8404c000012f5, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40))))))),
    (0x2, .force 17 16 (.force 51 35 (.force 0 34 (.force 12 4 (.force 15 14 (.force 9 6 (.fork 10 5 11))))))),
    (0xf7f53b90fdd0cc00, .force 17 16 (.force 51 35 (.force 0 34 (.force 12 4 (.force 9 6 (.fork 1 2 5))))))]
    [16, 17, 32, 33, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042002020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802842002000000,
     True.intro⟩

public theorem win_2c2008_2042002000100 : Winning 28 0x2c2008 0x2042002000100 :=
  nodePacked 59 0 false
    [(0x777570563102def7, .force 51 35 (.force 63 55 (.force 23 43 (.force 22 20 (.force 26 30 (.fork 31 16 27)))))),
    (0x84010000, .force 51 35 (.force 48 33 (.force 63 55 (.force 23 43 (.force 22 20 (.force 58 53 (.force 57 56 (.fork 60 41 54)))))))),
    (0x8000030040500000, .force 16 17 (.force 51 35 (.force 31 26 (.force 27 23 (.force 15 39 (.fork 11 7 43)))))),
    (0x88088808800000, .force 16 17 (.force 26 31 (.force 22 30 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 48 32 33)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202808300_8401080000040008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_202808300_8021080000040008,
     True.intro⟩

public theorem win_2c2008_2042002010000 : Winning 28 0x2c2008 0x2042002010000 :=
  nodePacked 1 0 false
    [(0xc5906996ed92cc95, .force 35 51 (.force 9 5 (.force 41 61 (.force 38 44 (.force 6 12 (.fork 22 54 60)))))),
    (0x4c104800001260, .force 41 61 (.force 22 60 (.force 23 20 (.force 26 30 (.force 11 56 (.force 27 31 (.fork 43 59 63))))))),
    (0x3220020000400000, .force 2 0 (.force 9 5 (.force 12 6 (.force 15 14 (.force 51 35 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59))))))))),
    (0x1000010000000, .force 0 2 (.force 5 9 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 22 30 60)))))))]
    [8, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c200a_2042002010100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c200a_2042102010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c200a_2842002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c200a_802042002010000,
     True.intro⟩

public theorem win_2c2008_2042002020000 : Winning 28 0x2c2008 0x2042002020000 :=
  nodePacked 41 0 false
    [(0x5dd59de31005ef5, .force 1 61 (.force 22 60 (.force 26 30 (.force 31 16 (.fork 23 20 27))))),
    (0xe220200000000002, .force 33 48 (.force 22 60 (.force 23 20 (.force 31 27 (.fork 26 16 30))))),
    (0x10000000ccd18000, .force 35 51 (.force 1 61 (.force 9 5 (.force 38 44 (.force 4 55 (.force 12 6 (.fork 0 2 8)))))))]
    [8, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_80004004230000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004004230000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004234000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004230010,
     True.intro⟩

public theorem win_2c2008_2042102000000 : Winning 28 0x2c2008 0x2042102000000 :=
  nodePacked 47 0 false
    [(0x73f47b5471505af5, .force 16 17 (.force 31 26 (.force 27 23 (.force 15 63 (.fork 51 35 39))))),
    (0x200030002, .force 35 51 (.force 43 39 (.force 23 63 (.force 27 31 (.force 22 20 (.force 26 30 (.force 41 60 (.fork 11 56 59)))))))),
    (0x401000008008400, .force 16 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 43 63 (.fork 35 39 51)))))),
    (0x8800800000, .force 16 17 (.force 31 26 (.force 15 63 (.force 11 7 (.force 12 14 (.force 9 6 (.force 5 1 (.force 33 48 (.fork 10 0 8))))))))),
    (0x84000000, .force 17 16 (.force 35 51 (.force 43 39 (.force 23 63 (.force 22 20 (.force 41 60 (.force 61 1 (.force 45 29 (.fork 44 38 46))))))))),
    (0x8000000000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 43 63 (.force 39 35 (.force 41 60 (.force 11 56 (.fork 7 15 55))))))))),
    (0x8000000000000000, .force 16 17 (.force 26 31 (.force 22 30 (.force 23 20 (.force 35 51 (.force 39 43 (.force 41 60 (.force 11 56 (.fork 7 15 55)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104880108_800842002002000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104880108_802842002000000,
     True.intro⟩

public theorem win_2c2008_2042202000000 : Winning 28 0x2c2008 0x2042202000000 :=
  nodePacked 41 0 false
    [(0x8000c00020005, .force 1 61 (.force 22 60 (.force 26 30 (.force 31 16 (.fork 23 20 27))))),
    (0x2000000000000002, .force 17 16 (.force 22 60 (.force 23 20 (.force 27 31 (.force 26 30 (.force 11 56 (.fork 43 59 63))))))),
    (0xd5d579d0fdd0def0, .force 51 35 (.force 17 16 (.force 1 61 (.fork 0 2 34)))),
    (0x220000000010000, .force 22 60 (.force 23 20 (.force 27 31 (.force 43 63 (.force 26 30 (.fork 11 56 59))))))]
    [8, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_80004004250000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004004250000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004254000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_28240000a_4004250010,
     True.intro⟩

public theorem win_2c2008_2842002000000 : Winning 28 0x2c2008 0x2842002000000 :=
  nodePacked 32 0 false
    [(0x30003, .force 33 48 (.fork 35 34 51)),
    (0xf7fc7bdcfdd0def4, .force 16 17 (.fork 48 0 33)),
    (0x1000200000000, .force 17 16 (.force 51 35 (.force 0 34 (.force 1 2 (.force 5 9 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 22 30 60))))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c2008_2842002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002c2008_802842002000000,
     True.intro⟩

public theorem win_2c2008_802042002000000 : Winning 28 0x2c2008 0x802042002000000 :=
  nodePacked 8 0 false
    [(0x8404c000012f5, .force 16 17 (.force 26 31 (.force 22 30 (.force 20 23 (.force 41 60 (.force 56 11 (.fork 24 28 40))))))),
    (0x2, .force 17 16 (.force 51 35 (.force 0 34 (.force 12 4 (.force 15 14 (.force 9 6 (.fork 10 5 11))))))),
    (0xf7f53b90fdd0cc00, .force 17 16 (.force 51 35 (.force 0 34 (.force 12 4 (.force 9 6 (.fork 1 2 5))))))]
    [16, 17, 32, 33, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042002020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802042202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c2108_802842002000000,
     True.intro⟩

public theorem win_341001_88b0000 : Winning 28 0x341001 0x88b0000 :=
  nodePacked 31 1 false
    [(0x6fffaaee0740effe, .force 60 40 (.force 28 44 (.force 29 30 (.fork 63 42 46)))),
    (0x8000540170000000, .force 4 8 (.force 36 52 (.force 48 24 (.force 3 33 (.force 1 2 (.force 41 61 (.fork 60 22 40))))))),
    (0x1000011000000000, .force 4 8 (.force 63 42 (.force 15 47 (.force 5 10 (.force 13 14 (.force 9 1 (.fork 6 3 7)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_808b0000 : Winning 28 0x341001 0x808b0000 :=
  nodePacked 27 1 false
    [(0xff07ff0f75006e6e, .force 4 8 (.force 36 52 (.force 38 55 (.force 39 37 (.fork 51 15 25))))),
    (0x10000002000110, .force 63 42 (.force 46 29 (.force 60 40 (.force 62 61 (.force 30 14 (.force 45 15 (.fork 44 28 47))))))),
    (0xe800f000408080, .force 8 4 (.force 40 60 (.force 24 56 (.force 25 26 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_d4400000 : Winning 28 0x341001 0xd4400000 :=
  nodePacked 29 1 false
    [(0x7fffbbff0983effe, .fork 63 42 46),
    (0x8000440000080000, .force 25 17 (.force 4 8 (.fork 38 51 55)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_602015_d448,
     True.intro⟩

public theorem win_341001_e4400000 : Winning 28 0x341001 0xe4400000 :=
  nodePacked 28 1 false
    [(0xefffeeff0b8beffe, .fork 60 40 44),
    (0x1000110000000000, .force 24 16 (.force 4 8 (.fork 36 48 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_20044400800 : Winning 28 0x341001 0x20044400800 :=
  nodePacked 56 1 false
    [(0xeefffcffba8be6e6, .force 8 4 (.fork 40 24 60)),
    (0x118, .force 60 40 (.force 48 52 (.force 16 32 (.fork 24 28 36)))),
    (0x10001000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_200201821_100222004008000,
     True.intro⟩

public theorem win_341001_100020002000a : Winning 28 0x341001 0x100020002000a :=
  nodePacked 49 2 false
    [(0x6ffce6fd2200eff4, .force 60 40 (.force 22 23 (.force 26 30 (.force 16 31 (.fork 28 24 44))))),
    (0x10001900ddc10000, .force 4 8 (.force 38 55 (.force 25 51 (.force 37 13 (.fork 36 39 52))))),
    (0x8000000000080000, .force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 22 23 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_1000700000008 : Winning 28 0x341001 0x1000700000008 :=
  nodePacked 35 1 false
    [(0xee7eecb0eecbeee6, .force 4 8 (.force 38 55 (.force 60 40 (.fork 44 28 41)))),
    (0x1180134000000110, .force 22 23 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x11000000, .force 4 8 (.force 38 55 (.force 41 44 (.force 40 60 (.fork 42 43 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_1000a00080008 : Winning 28 0x341001 0x1000a00080008 :=
  nodePacked 51 1 false
    [(0xff76ffb0fdc3eee6, .force 4 8 (.fork 38 25 55)),
    (0x80004102000110, .force 34 17 (.force 22 23 (.force 2 50 (.fork 42 62 63))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004280003_d2440000,
     True.intro⟩

public theorem win_341001_1000b00000008 : Winning 28 0x341001 0x1000b00000008 :=
  nodePacked 34 1 false
    [(0x82004002020112, .force 22 23 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 60 40 44))))),
    (0xff74ffb0fdc9eee4, .force 51 17 (.force 4 8 (.fork 38 25 55)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200c28008_9000d00000001,
     True.intro⟩

public theorem win_341001_1000e00000008 : Winning 28 0x341001 0x1000e00000008 :=
  nodePacked 32 1 false
    [(0xeee6eee0ffc3eee6, .force 4 8 (.force 36 52 (.fork 40 44 60))),
    (0x1110111000000110, .force 22 23 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100341001_1000e00080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100341001_9000e00000008,
     True.intro⟩

public theorem win_341001_3000200020008 : Winning 28 0x341001 0x3000200020008 :=
  nodePacked 1 2 false
    [(0xff0f0fdffc9eff4, .force 60 40 (.force 63 42 (.fork 61 41 62))),
    (0xf0000f0000000000, .force 4 8 (.force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.fork 22 7 23))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_341003_7000200020008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_341003_b000200020008,
     True.intro⟩

public theorem win_341001_9000a00000008 : Winning 28 0x341001 0x9000a00000008 :=
  nodePacked 19 1 false
    [(0x7ff0bbf0ddc0eff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x30000, .force 22 23 (.force 28 25 (.fork 60 40 44))),
    (0x8000440022000000, .force 16 17 (.force 28 24 (.fork 60 40 44)))]
    [32, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_9000b00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_9000e00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_b000a00000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3c1001_d000a00000008,
     True.intro⟩

public theorem win_341001_100000044400800 : Winning 28 0x341001 0x100000044400800 :=
  nodePacked 41 1 false
    [(0x6efff0ffbb8be7fe, .force 42 63 (.fork 40 43 60)),
    (0x1000010000000000, .force 1 61 (.force 3 2 (.force 48 33 (.force 24 36 (.fork 16 28 32))))),
    (0x80000c0000000000, .force 4 8 (.force 38 55 (.force 44 35 (.fork 60 28 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_341001_1001000200400008 : Winning 28 0x341001 0x1001000200400008 :=
  nodePacked 41 1 false
    [(0x2666b9bddd89eee2, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x88404020020004, .force 8 4 (.force 42 63 (.force 43 40 (.force 59 25 (.force 11 27 (.force 10 9 (.fork 26 56 58))))))),
    (0x800000000000110, .force 61 1 (.force 63 42 (.force 29 46 (.force 13 45 (.force 25 17 (.force 49 37 (.fork 57 9 53))))))),
    (0x2000000, .force 4 8 (.force 38 55 (.force 35 44 (.force 42 63 (.force 43 40 (.force 39 47 (.fork 36 37 52))))))),
    (0x4000040000000000, .force 4 8 (.force 52 36 (.force 61 1 (.force 38 55 (.force 25 51 (.force 57 9 (.force 49 53 (.force 13 37 (.fork 29 17 45))))))))),
    (0x8000000000000000, .force 4 8 (.force 38 55 (.force 44 35 (.force 51 25 (.force 34 17 (.force 50 2 (.force 26 14 (.force 36 52 (.force 56 11 (.force 40 32 (.fork 42 43 46)))))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_204201021_1002000048088,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_204201021_1002000048808,
     True.intro⟩

public theorem win_341001_1011000200000008 : Winning 28 0x341001 0x1011000200000008 :=
  nodePacked 56 1 false
    [(0xeeeefcfd0a0aeee6, .force 8 4 (.force 24 40 (.force 16 28 (.force 26 31 (.fork 22 23 30))))),
    (0x20000000110, .force 22 23 (.force 26 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x100f5810000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_200201821_1002000048088,
     True.intro⟩

public theorem win_341001_1101000200000008 : Winning 28 0x341001 0x1101000200000008 :=
  nodePacked 52 1 false
    [(0xeeeefdedff8beee6, .fork 4 8 36),
    (0x21000000110, .force 22 23 (.force 26 30 (.force 16 31 (.force 19 17 (.fork 28 24 25)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002010a1_1002000048808,
     True.intro⟩

public theorem win_341001_8001000200800008 : Winning 28 0x341001 0x8001000200800008 :=
  nodePacked 43 1 false
    [(0x88a46c400000092, .force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 22 30 (.fork 19 17 25)))))),
    (0x6354b039fd49ee64, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 40 41 60)))))),
    (0x2020000, .force 4 8 (.force 36 52 (.force 60 40 (.force 44 28 (.force 38 55 (.force 35 41 (.fork 39 37 47))))))),
    (0x1000010000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 50 2 (.force 14 26 (.force 15 13 (.force 5 10 (.force 7 6 (.force 52 36 (.fork 37 22 53)))))))))))]
    [8, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_244809000_8001080000042008,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_244809000_8401080000040008,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_244809000_8021080000040008,
     True.intro⟩

public theorem win_341001_8021000200000008 : Winning 28 0x341001 0x8021000200000008 :=
  nodePacked 58 1 false
    [(0x6adeeecc60006ef6, .force 23 22 (.force 60 40 (.force 28 44 (.force 16 24 (.force 31 26 (.fork 19 17 27)))))),
    (0x110011319d098000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 2 50 (.force 42 46 (.fork 22 23 62))))))),
    (0x2420000, .force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 10 42 (.force 15 5 (.force 14 13 (.force 2 6 (.fork 50 34 38)))))))))]
    [8, 23] (by decide +kernel)
    ⟨moveForcesPacked 22 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10440d100_800842002042000),
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_10440c100_800842002002000,
     True.intro⟩

public theorem win_341001_8401000200000008 : Winning 28 0x341001 0x8401000200000008 :=
  nodePacked 53 1 false
    [(0x7b0ef7adff4beee6, .force 4 8 (.force 52 36 (.fork 55 38 54))),
    (0xd0005000000110, .force 5 37 (.force 15 10 (.force 13 14 (.force 60 40 (.force 45 30 (.force 61 29 (.fork 1 9 41))))))),
    (0x80000000000, .force 23 22 (.force 4 8 (.force 52 36 (.fork 55 38 54))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_100602011_2842002000100,
     True.intro⟩

public theorem win_381001_b8800000 : Winning 28 0x381001 0xb8800000 :=
  nodePacked 30 1 false
    [(0xeeeeeeee0646eeee, .force 4 8 (.force 40 60 (.force 36 52 (.force 32 44 (.fork 48 16 24))))),
    (0x111101101010110, .force 60 40 (.force 63 42 (.force 62 61 (.force 14 46 (.fork 15 13 45))))),
    (0x1000010000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_381001_d8800000 : Winning 28 0x381001 0xd8800000 :=
  nodePacked 29 1 false
    [(0x7fffbbff0747effe, .fork 63 42 46),
    (0x8000440000000000, .force 25 17 (.force 4 8 (.fork 38 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_381001_e8800000 : Winning 28 0x381001 0xe8800000 :=
  nodePacked 28 1 false
    [(0xefffeeff0747effe, .fork 60 40 44),
    (0x1000110000000000, .force 24 16 (.force 4 8 (.fork 36 48 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_381001_80088800800 : Winning 28 0x381001 0x80088800800 :=
  nodePacked 59 1 false
    [(0x77fff3ff7547e6e6, .force 8 4 (.fork 42 25 63)),
    (0x118, .force 63 42 (.force 29 46 (.force 25 17 (.fork 51 38 55)))),
    (0x40002000000, .force 8 4 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20440c200_2002000022022,
     True.intro⟩

public theorem win_381001_8024800000008 : Winning 28 0x381001 0x8024800000008 :=
  nodePacked 44 1 false
    [(0xeff7ecb7efc7eff6, .fork 60 28 40),
    (0x10000000, .force 4 8 (.force 36 52 (.fork 40 32 60))),
    (0x1000010000000000, .force 22 23 (.force 8 4 (.force 25 28 (.fork 42 59 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_381001_8104800000008 : Winning 28 0x381001 0x8104800000008 :=
  nodePacked 41 1 false
    [(0xf000450400000002, .force 23 22 (.force 31 27 (.force 16 26 (.force 24 28 (.fork 48 32 36))))),
    (0xff7a8b3ffc7eff4, .force 61 1 (.force 63 42 (.fork 60 40 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_381001_9000800040008 : Winning 28 0x381001 0x9000800040008 :=
  nodePacked 33 1 false
    [(0x7ff0bbf5cd01eff6, .force 63 42 (.force 22 23 (.force 25 28 (.fork 29 17 46)))),
    (0x8000440032020000, .force 4 8 (.force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.fork 22 7 23)))))),
    (0xc00000, .force 60 40 (.force 44 28 (.force 63 42 (.force 46 29 (.force 62 61 (.force 30 14 (.fork 45 15 47)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200381001_b000800040008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200381001_d000800040008,
     True.intro⟩

end TicTacToe.Qubic
