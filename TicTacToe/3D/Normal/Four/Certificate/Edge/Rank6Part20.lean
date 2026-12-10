module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_210029008_1020000022200020 : Winning 27 0x210029008 0x1020000022200020 :=
  nodePacked 37 0 false
    [(0xefdeffddc9d96fd7, .fork 48 18 26),
    (0x1000004040000, .force 1 49 (.force 6 9 (.force 14 13 (.fork 2 0 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210409001_1011000004040008 : Winning 27 0x210409001 0x1011000004040008 :=
  nodePacked 56 1 false
    [(0x6002c00036002, .force 4 8 (.force 5 10 (.force 6 7 (.force 38 54 (.fork 25 19 51))))),
    (0xeee0ff91e9b00ff4, .force 13 14 (.force 25 19 (.force 49 37 (.force 17 1 (.fork 51 34 38))))),
    (0x8004002080000, .force 14 13 (.force 10 5 (.force 2 6 (.force 42 62 (.force 63 21 (.force 31 47 (.fork 29 30 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_210409001_1101000004040008 : Winning 27 0x210409001 0x1101000004040008 :=
  nodePacked 52 1 false
    [(0xeee8fd9de9b30776, .force 37 7 (.force 13 14 (.fork 25 19 49))),
    (0x2000000080, .force 14 13 (.force 10 5 (.force 6 2 (.force 38 54 (.fork 25 19 51))))),
    (0x6004002086000, .force 7 37 (.force 5 10 (.fork 4 6 8)))]
    [11, 41] (by decide +kernel)
    ⟨transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2820601200_1240124002000000,
     transportedSparse sym54 (by decide +kernel) (by decide +kernel) win_2820601200_1208124002000000,
     True.intro⟩

public theorem win_216001002_2000222000200020 : Winning 27 0x216001002 0x2000222000200020 :=
  nodePacked 53 0 false
    [(0xdfddddddc000cfdd, .force 24 27 (.force 16 20 (.force 17 49 (.fork 19 18 22)))),
    (0xdd0000, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0x2000009020000, .force 22 19 (.force 18 30 (.force 3 48 (.force 6 9 (.fork 38 51 54)))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048280011_17450000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2048280011_17540000,
     True.intro⟩

public theorem win_216001002_2000222000202000 : Winning 27 0x216001002 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0xdfdfdddd0993cfdd, .force 22 19 (.fork 30 18 31)),
    (0xc04c0000, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_236001002_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_236001002_2020222000202000,
     True.intro⟩

public theorem win_216001002_2000222020200000 : Winning 27 0x216001002 0x2000222020200000 :=
  nodePacked 13 0 false
    [(0xdff3dd9dc9df0ddd, .force 5 9 (.force 38 51 (.fork 14 15 50))),
    (0xc00400000c200, .force 17 49 (.force 24 27 (.force 16 20 (.fork 19 18 22))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216003002_2000222020200020,
     True.intro⟩

public theorem win_216001002_2020222000200000 : Winning 27 0x216001002 0x2020222000200000 :=
  nodePacked 5 0 false
    [(0xddd1dd9de9df0ddd, .force 13 9 (.force 38 51 (.fork 14 15 50))),
    (0x20000000000c200, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xc004000000000, .force 22 19 (.force 18 30 (.force 3 48 (.fork 9 6 13))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216001022_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216001022_2022222000200000,
     True.intro⟩

public theorem win_216001020_20222000200002 : Winning 27 0x216001020 0x20222000200002 :=
  nodePacked 61 0 false
    [(0xdfdedd0d2013efd5, .force 24 27 (.force 48 36 (.force 22 19 (.fork 18 3 30)))),
    (0x1009009800008, .force 60 44 (.force 22 19 (.force 30 18 (.force 63 62 (.fork 29 31 46))))),
    (0x40c04c0000, .force 24 27 (.force 20 16 (.force 36 48 (.force 4 52 (.force 7 6 (.force 0 8 (.fork 60 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_216001020_2020222000200000 : Winning 27 0x216001020 0x2020222000200000 :=
  nodePacked 1 0 false
    [(0xddd1dd9de9df0ddd, .force 13 9 (.force 38 51 (.fork 14 15 50))),
    (0x20000000000c200, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xc004000000000, .force 22 19 (.force 18 30 (.force 3 48 (.fork 9 6 13))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216001022_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_216001022_2022222000200000,
     True.intro⟩

public theorem win_220001029_20002002222000 : Winning 27 0x220001029 0x20002002222000 :=
  nodePacked 49 1 false
    [(0x220002000000c646, .force 48 18 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))),
    (0xddddfddddddd0990, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220001029_22002002220000 : Winning 27 0x220001029 0x22002002220000 :=
  nodePacked 13 1 false
    [(0xddddffdddddd0bd6, .fork 15 10 14),
    (0x20000000000c400, .force 61 45 (.fork 9 1 6))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220003029_2022002002220000,
     True.intro⟩

public theorem win_220003009_2002002220020 : Winning 27 0x220003009 0x2002002220020 :=
  nodePacked 53 1 false
    [(0x7bdcbfddddd9cfd6, .force 63 46 (.fork 48 18 58)),
    (0x8401400000040000, .force 6 9 (.force 2 1 (.fork 14 10 15)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220003009_22002002220000 : Winning 27 0x220003009 0x22002002220000 :=
  nodePacked 5 1 false
    [(0xddddffdddddd0bd6, .fork 15 10 14),
    (0x20000000000c400, .force 61 45 (.fork 9 1 6))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220003029_2022002002220000,
     True.intro⟩

public theorem win_220008019_80004002221000 : Winning 27 0x220008019 0x80004002221000 :=
  nodePacked 51 1 false
    [(0xff77ffbddddd6306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 35 19 (.force 32 34 (.fork 48 16 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220009009_8004002220010 : Winning 27 0x220009009 0x8004002220010 :=
  nodePacked 55 1 false
    [(0x6666, .force 7 11 (.force 63 46 (.fork 23 39 43))),
    (0xff77ffbddddd0980, .force 5 10 (.force 1 2 (.fork 13 9 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220018009_26e0000 : Winning 27 0x220018009 0x26e0000 :=
  nodePacked 28 1 false
    [(0xefffdefd04007ff6, .force 30 31 (.force 60 45 (.fork 20 24 40))),
    (0x800000, .force 20 24 (.force 60 40 (.fork 30 31 45))),
    (0x1000210089000000, .force 1 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [20, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_230018009_27e0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_230018009_426e0000,
     True.intro⟩

public theorem win_220018009_122e0000 : Winning 27 0x220018009 0x122e0000 :=
  nodePacked 22 1 false
    [(0xffeeffdcc9907776, .force 7 11 (.force 37 52 (.fork 48 26 32))),
    (0x11002104000880, .force 1 2 (.force 5 10 (.force 60 41 (.force 45 30 (.fork 13 9 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_22600c0 : Winning 27 0x220088009 0x22600c0 :=
  nodePacked 12 1 false
    [(0x77ff33fd55516e26, .force 4 8 (.force 63 46 (.force 23 43 (.fork 31 27 47)))),
    (0x8800cc0088800110, .force 5 10 (.force 2 1 (.force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_2260480 : Winning 27 0x220088009 0x2260480 :=
  nodePacked 12 1 false
    [(0x7fff37fd55516b76, .force 63 46 (.force 23 43 (.fork 31 27 47))),
    (0x8000c80088800000, .force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_6270000 : Winning 27 0x220088009 0x6270000 :=
  nodePacked 31 1 false
    [(0xfff7ff7511007ff6, .force 27 23 (.fork 51 35 39)),
    (0x8008800100000, .force 63 47 (.fork 23 27 43)),
    (0xc00000, .force 30 28 (.force 1 2 (.force 5 10 (.force 45 60 (.fork 13 9 61)))))]
    [27, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0088009_e270000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0088009_46270000,
     True.intro⟩

public theorem win_220088009_82270000 : Winning 27 0x220088009 0x82270000 :=
  nodePacked 26 1 false
    [(0xfefedddd59d07776, .force 11 7 (.force 37 48 (.fork 41 45 56))),
    (0x100220000000880, .force 37 48 (.force 10 5 (.force 42 58 (.force 32 47 (.fork 35 34 51))))),
    (0x1002000000000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_802260040 : Winning 27 0x220088009 0x802260040 :=
  nodePacked 12 1 false
    [(0x7fff377555516fb6, .force 63 46 (.force 23 43 (.fork 31 27 47))),
    (0x8000c88088800000, .force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_802260400 : Winning 27 0x220088009 0x802260400 :=
  nodePacked 12 1 false
    [(0x7fff377555516bf6, .force 63 46 (.force 23 43 (.fork 31 27 47))),
    (0x8000c88088800000, .force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_8000002260040 : Winning 27 0x220088009 0x8000002260040 :=
  nodePacked 12 1 false
    [(0x7ff737fd55516fb6, .force 63 46 (.force 23 43 (.fork 31 27 47))),
    (0x8000c80088800000, .force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220088009_8000002260400 : Winning 27 0x220088009 0x8000002260400 :=
  nodePacked 12 1 false
    [(0x7ff737fd55516bf6, .force 63 46 (.force 23 43 (.fork 31 27 47))),
    (0x8000c80088800000, .force 13 14 (.force 45 61 (.force 41 37 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220208081_2000222002002000 : Winning 27 0x220208081 0x2000222002002000 :=
  nodePacked 49 1 false
    [(0x2080e, .force 5 10 (.force 63 42 (.force 12 46 (.fork 4 6 8)))),
    (0xddfddddddddd5570, .force 1 17 (.fork 3 2 11))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c0c202_145d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2000c0c202_154d,
     True.intro⟩

public theorem win_220400209_20002320002 : Winning 27 0x220400209 0x20002320002 :=
  nodePacked 61 2 false
    [(0xadb4, .force 18 48 (.force 12 6 (.force 63 46 (.force 60 62 (.force 28 44 (.fork 30 26 31)))))),
    (0x5040, .force 45 13 (.force 18 48 (.force 30 26 (.force 15 60 (.force 11 7 (.fork 10 5 8)))))),
    (0xdfffddfddd8d0000, .force 13 45 (.force 12 6 (.force 15 14 (.force 11 7 (.fork 8 4 10))))),
    (0x200000000000, .force 18 48 (.force 30 26 (.force 12 6 (.force 63 46 (.force 60 62 (.fork 28 31 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222001808_2000222000202000 : Winning 27 0x222001808 0x2000222000202000 :=
  nodePacked 1 0 false
    [(0x4755, .force 48 18 (.force 49 17 (.fork 51 38 50))),
    (0xdfdfdddddddf8080, .force 0 2 (.force 9 6 (.fork 8 4 10)))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200180a_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200180a_2020222000202000,
     True.intro⟩

public theorem win_222008011_2000222000202000 : Winning 27 0x222008011 0x2000222000202000 :=
  nodePacked 1 2 false
    [(0x4ccc, .force 12 8 (.force 17 49 (.fork 51 34 38))),
    (0xdfffdddddddf1300, .force 5 10 (.force 3 2 (.fork 7 6 11)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222008013_2000222000202020,
     True.intro⟩

public theorem win_222009001_722000000200 : Winning 27 0x222009001 0x722000000200 :=
  nodePacked 47 1 false
    [(0x7fff09955ddd6dfe, .force 63 31 (.fork 21 17 42)),
    (0x8000040880220000, .force 38 51 (.force 8 4 (.force 14 13 (.force 26 50 (.force 24 27 (.force 40 56 (.force 48 36 (.force 16 32 (.fork 20 28 60)))))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_280a210001_800800008088000a,
     True.intro⟩

public theorem win_222009001_722000002000 : Winning 27 0x222009001 0x722000002000 :=
  nodePacked 47 1 false
    [(0x7fff09955ddd4ffe, .force 63 31 (.fork 21 17 42)),
    (0x220000, .force 8 4 (.force 59 42 (.force 63 31 (.fork 51 38 55)))),
    (0x8000040880000000, .force 38 51 (.force 4 8 (.fork 21 17 55)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_280a210001_80080000808a0008,
     True.intro⟩

public theorem win_222009001_e22000000200 : Winning 27 0x222009001 0xe22000000200 :=
  nodePacked 44 1 false
    [(0x2028004400220022, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0xdfd70998dddd6ddc, .force 17 21 (.fork 51 34 38))]
    [32, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800c08009_88e100000040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800c08009_8ce000000040,
     True.intro⟩

public theorem win_222009001_e22000002000 : Winning 27 0x222009001 0xe22000002000 :=
  nodePacked 44 1 false
    [(0x2028004400220022, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0xdfd70998dddd4fdc, .force 17 21 (.fork 51 34 38))]
    [32, 42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800c08009_88e100000080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800c08009_8ce000000080,
     True.intro⟩

public theorem win_222009008_1000222000400080 : Winning 27 0x222009008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xefcddddddd0d0d15, .force 13 14 (.force 17 21 (.force 1 49 (.fork 9 5 6)))),
    (0x22000000326222, .force 63 46 (.force 47 31 (.force 51 38 (.force 35 19 (.fork 39 27 43))))),
    (0x800040, .force 21 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009080_222004002800 : Winning 27 0x222009080 0x222004002800 :=
  nodePacked 56 0 false
    [(0x767385155177077f, .force 51 38 (.force 39 27 (.force 55 23 (.fork 63 46 59)))),
    (0x4588888884000, .force 21 17 (.force 38 51 (.force 4 55 (.force 5 6 (.fork 0 8 10))))),
    (0x4000000000, .force 21 17 (.force 63 46 (.force 42 0 (.force 59 8 (.force 58 57 (.force 48 53 (.force 3 18 (.force 23 43 (.fork 55 39 51))))))))),
    (0x888000000000000, .force 21 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 5 6 10))))),
    (0x8000000000000000, .force 17 21 (.force 51 38 (.force 0 34 (.force 4 8 (.fork 5 6 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009080_100222000002800 : Winning 27 0x222009080 0x100222000002800 :=
  nodePacked 26 0 false
    [(0xfef7dc1dd0ff467f, .force 27 24 (.fork 51 38 39)),
    (0x801c009000100, .force 21 17 (.force 63 46 (.fork 31 16 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_224208800_2000222002002000 : Winning 27 0x224208800 0x2000222002002000 :=
  nodePacked 49 0 false
    [(0xddecdddd08825577, .force 31 16 (.force 3 7 (.force 30 28 (.fork 18 22 48)))),
    (0x10000000400088, .force 31 16 (.force 63 47 (.force 46 12 (.force 42 0 (.force 38 34 (.force 14 50 (.fork 30 28 62))))))),
    (0x10000d11d0000, .force 1 17 (.force 3 7 (.force 0 2 (.force 42 63 (.fork 10 5 58)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2001c1a000_ae280000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2001c1a000_8e2a0000,
     True.intro⟩

public theorem win_226401000_1011000000240008 : Winning 27 0x226401000 0x1011000000240008 :=
  nodePacked 56 0 false
    [(0x2c00070009100f03, .force 28 19 (.force 31 30 (.force 63 46 (.force 15 47 (.force 14 13 (.fork 38 50 51)))))),
    (0xc2eef8fdd08be0f4, .force 11 41 (.force 24 27 (.force 8 40 (.force 42 59 (.fork 10 9 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_226401000_1101000000240008 : Winning 27 0x226401000 0x1101000000240008 :=
  nodePacked 52 0 false
    [(0xceecddddd99b4775, .force 37 7 (.force 45 41 (.fork 13 49 61))),
    (0x222200000a882, .force 38 51 (.force 50 14 (.force 54 6 (.force 46 63 (.force 42 34 (.fork 58 10 62)))))),
    (0x2000000000000000, .force 28 19 (.force 30 31 (.force 46 63 (.force 62 14 (.force 42 2 (.fork 38 34 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240001089_1000200000448100 : Winning 27 0x240001089 0x1000200000448100 :=
  nodePacked 63 1 false
    [(0x6000400020006646, .force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.fork 35 19 32))))),
    (0xfff9ffd9fbb0830, .force 46 29 (.force 14 62 (.force 2 1 (.fork 6 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240001809_1000220000008012 : Winning 27 0x240001809 0x1000220000008012 :=
  nodePacked 21 2 false
    [(0xcffeddec0aca47e4, .force 48 18 (.force 16 32 (.force 31 26 (.force 28 29 (.fork 24 20 36))))),
    (0x20000011b1112000, .force 9 6 (.force 10 8 (.force 18 48 (.force 26 22 (.fork 42 58 63))))),
    (0x1000004040000, .force 9 6 (.force 8 10 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240001809_1000220000048040 : Winning 27 0x240001809 0x1000220000048040 :=
  nodePacked 63 1 false
    [(0x6000440020606006, .force 43 23 (.force 59 27 (.force 51 55 (.force 34 17 (.fork 35 19 32))))),
    (0xfff99fd9f9b07b0, .force 46 29 (.force 62 14 (.force 2 1 (.fork 42 21 22))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240001809_1001222000008000 : Winning 27 0x240001809 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0xeeeeddddbbff60a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 2 1 (.force 18 22 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001809_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001809_1101222000008000,
     True.intro⟩

public theorem win_240003009_1001222000008000 : Winning 27 0x240003009 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 22 18 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))),
    (0xeeeeddddbbff4d90, .force 1 2 (.fork 9 5 6)),
    (0x260, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 22)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244003009_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244003009_1101222000008000,
     True.intro⟩

public theorem win_240019001_1001000004440008 : Winning 27 0x240019001 0x1001000004440008 :=
  nodePacked 41 1 false
    [(0x4eea1d9d0bba0f76, .force 13 14 (.force 45 37 (.force 29 61 (.force 63 46 (.fork 31 28 47))))),
    (0xa000c000b0000080, .force 13 14 (.force 5 10 (.force 9 1 (.force 37 45 (.fork 25 49 57))))),
    (0x4206000006000, .force 8 4 (.force 10 5 (.force 9 11 (.force 25 57 (.force 42 59 (.force 43 40 (.force 21 63 (.force 17 29 (.fork 1 49 61)))))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_180c001009_b00e000008000,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_180c001009_d00e000008000,
     True.intro⟩

public theorem win_240401041_1000222004008000 : Winning 27 0x240401041 0x1000222004008000 :=
  nodePacked 48 1 false
    [(0xeefeddddbbbb65b6, .fork 3 9 18),
    (0x40208, .force 32 16 (.force 34 35 (.force 38 54 (.fork 51 17 25))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_245001009_1010222000408000,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_245001009_1000222000408080,
     True.intro⟩

public theorem win_242600001_1011000000050008 : Winning 27 0x242600001 0x1011000000050008 :=
  nodePacked 56 1 false
    [(0x6662bbb99d98efe2, .force 17 29 (.force 63 42 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x4404420020004, .force 19 28 (.force 42 63 (.force 8 59 (.force 24 40 (.force 27 26 (.fork 23 20 31)))))),
    (0x880000000001010, .force 42 63 (.force 62 2 (.force 17 29 (.force 46 14 (.fork 34 38 51))))),
    (0x40000000000, .force 28 19 (.force 17 29 (.force 1 49 (.force 41 61 (.force 26 11 (.force 24 27 (.force 8 40 (.force 12 4 (.fork 51 34 38))))))))),
    (0x8000000000000, .force 17 29 (.force 49 1 (.force 37 13 (.force 42 63 (.force 59 8 (.force 57 58 (.fork 53 5 61))))))),
    (0x8000000000000000, .force 28 19 (.force 17 29 (.force 1 49 (.force 51 34 (.force 12 38 (.force 8 4 (.force 24 40 (.force 26 27 (.fork 41 11 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600001_1101000000050008 : Winning 27 0x242600001 0x1101000000050008 :=
  nodePacked 52 1 false
    [(0x2002020022082, .force 19 28 (.force 20 23 (.force 4 36 (.force 12 8 (.fork 38 51 55))))),
    (0xeeecffdd9d98df74, .force 17 29 (.force 49 1 (.fork 37 7 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600040_1000001041208 : Winning 27 0x242600040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 38 54 (.force 4 55 (.fork 20 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600040_1001000041208 : Winning 27 0x242600040 0x1001000041208 :=
  nodePacked 24 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 26 27 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600080_1011000080040008 : Winning 27 0x242600080 0x1011000080040008 :=
  nodePacked 56 0 false
    [(0x8000e000900031, .force 19 28 (.force 17 29 (.force 1 49 (.force 41 61 (.force 26 11 (.force 24 27 (.force 57 9 (.force 59 58 (.fork 8 40 42))))))))),
    (0x2, .force 29 17 (.force 23 20 (.force 55 39 (.force 4 38 (.force 5 6 (.force 37 53 (.force 13 49 (.fork 45 41 61)))))))),
    (0x20020004, .force 23 20 (.force 55 39 (.force 4 38 (.force 5 6 (.force 37 53 (.force 41 45 (.force 1 61 (.fork 13 9 49)))))))),
    (0x40, .force 17 29 (.force 19 28 (.force 1 49 (.force 41 61 (.force 26 11 (.force 24 27 (.force 8 40 (.force 59 42 (.fork 57 9 58))))))))),
    (0xce4cde0d1d09df00, .force 17 29 (.force 23 20 (.force 49 1 (.force 55 39 (.force 4 38 (.force 37 13 (.fork 5 6 53))))))),
    (0x2000, .force 17 29 (.force 28 19 (.force 23 20 (.force 1 49 (.force 55 39 (.force 4 38 (.force 5 6 (.force 37 53 (.fork 41 45 61))))))))),
    (0x11000000000, .force 17 29 (.force 49 1 (.force 37 13 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0x2000200000000000, .force 17 29 (.force 23 20 (.force 49 1 (.force 55 39 (.force 4 38 (.force 5 6 (.fork 37 13 53))))))),
    (0x2000000000000, .force 17 29 (.force 23 20 (.force 55 39 (.force 4 38 (.force 5 6 (.force 37 53 (.force 41 45 (.force 9 57 (.force 61 1 (.force 11 26 (.force 8 10 (.force 0 12 (.fork 42 59 63))))))))))))),
    (0x20000000000000, .force 17 29 (.force 28 19 (.force 23 20 (.force 1 49 (.force 55 39 (.force 4 38 (.force 5 6 (.force 9 13 (.fork 41 57 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600200_1000001041048 : Winning 27 0x242600200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfffeffed0c90edb7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 20 23 (.force 41 57 (.force 37 45 (.fork 52 4 7))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242600200_1001000041048 : Winning 27 0x242600200 0x1001000041048 :=
  nodePacked 24 0 false
    [(0x7ffef7edac02edb7, .force 20 23 (.fork 28 16 19)),
    (0x8000080010990000, .force 41 57 (.force 1 61 (.fork 17 29 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242601000_1011000010040008 : Winning 27 0x242601000 0x1011000010040008 :=
  nodePacked 56 0 false
    [(0x111, .force 20 23 (.force 29 17 (.force 63 46 (.force 51 38 (.force 59 55 (.force 57 58 (.force 41 9 (.force 45 37 (.fork 61 1 13))))))))),
    (0x6e66bbb98d90eee6, .force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))),
    (0x8080000000090000, .force 17 29 (.force 1 49 (.force 51 38 (.force 0 34 (.force 8 4 (.force 24 40 (.force 26 27 (.fork 41 11 61)))))))),
    (0x20000, .force 38 51 (.force 4 55 (.force 0 8 (.force 63 42 (.force 46 29 (.force 14 62 (.force 15 13 (.force 5 10 (.fork 6 7 54))))))))),
    (0x20000000, .force 20 23 (.force 38 51 (.force 4 55 (.force 8 0 (.force 24 40 (.force 26 27 (.force 41 11 (.force 57 9 (.fork 59 42 58))))))))),
    (0x404400000000, .force 23 20 (.force 17 29 (.force 1 49 (.force 41 61 (.force 57 9 (.force 26 11 (.force 24 27 (.force 59 58 (.fork 8 40 42))))))))),
    (0x40000000000, .force 20 23 (.force 17 29 (.force 1 49 (.force 41 61 (.force 26 11 (.force 24 27 (.force 8 40 (.force 4 0 (.fork 38 51 55))))))))),
    (0x8000000000000, .force 29 17 (.force 63 46 (.force 0 42 (.force 8 4 (.force 24 40 (.force 26 27 (.force 41 11 (.force 45 37 (.fork 61 1 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242601000_1011400000040008 : Winning 27 0x242601000 0x1011400000040008 :=
  nodePacked 56 0 false
    [(0xeeeebffd0d90eff7, .force 29 17 (.fork 28 19 31)),
    (0x90090000, .force 17 29 (.force 51 38 (.force 0 34 (.force 42 63 (.fork 8 4 59))))),
    (0x20020000, .force 19 28 (.force 38 51 (.force 4 55 (.force 23 20 (.force 27 31 (.force 24 26 (.fork 8 0 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242601000_1101000010040008 : Winning 27 0x242601000 0x1101000010040008 :=
  nodePacked 52 0 false
    [(0xeeecffdd8d994775, .force 17 29 (.force 37 7 (.fork 49 1 13))),
    (0x200202002a882, .force 20 23 (.force 4 36 (.fork 38 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242601000_1101400000040008 : Winning 27 0x242601000 0x1101400000040008 :=
  nodePacked 52 0 false
    [(0xeeeebffd0d90eff7, .force 29 17 (.fork 28 19 31)),
    (0xb00b0000, .force 20 23 (.force 4 36 (.fork 38 51 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_242610000_1000000061048 : Winning 27 0x242610000 0x1000000061048 :=
  nodePacked 9 0 false
    [(0x7ffef7edac00edb7, .force 20 23 (.fork 28 19 24)),
    (0x8000080010980000, .force 41 57 (.force 1 61 (.force 37 45 (.fork 13 5 49))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610200_1000001061048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610200_1001000061048,
     True.intro⟩

public theorem win_242610000_1000000061208 : Winning 27 0x242610000 0x1000000061208 :=
  nodePacked 6 0 false
    [(0xfff6ffe50890edb7, .force 28 19 (.fork 31 26 29)),
    (0x80008b4080000, .force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610040_1000001061208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242610040_1001000061208,
     True.intro⟩

public theorem win_242610000_1000001061008 : Winning 27 0x242610000 0x1000001061008 :=
  nodePacked 36 0 false
    [(0xfff6ffe50890edb7, .force 28 19 (.fork 31 26 29)),
    (0x80008b4080000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 41 45 (.force 9 57 (.fork 1 13 61)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120a610000_1000001141208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120a610000_1000001141048,
     True.intro⟩

public theorem win_242610000_1000010061008 : Winning 27 0x242610000 0x1000010061008 :=
  nodePacked 60 0 false
    [(0xe000c400a4000005, .force 23 20 (.force 45 15 (.force 37 41 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))))),
    (0xffe0bed08984db2, .force 31 26 (.force 15 45 (.force 63 47 (.force 62 61 (.fork 42 0 2))))),
    (0x30000000a000, .force 26 31 (.force 20 23 (.force 0 40 (.force 63 42 (.force 62 61 (.force 14 46 (.force 38 50 (.force 55 4 (.force 51 59 (.fork 54 6 57))))))))))]
    [6, 9, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246288000_8401000080060008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246288000_8021000080060008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246288000_8001000080860008,
     transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246288000_8001080080060008,
     True.intro⟩

public theorem win_242610000_1001000061008 : Winning 27 0x242610000 0x1001000061008 :=
  nodePacked 24 0 false
    [(0xfffeffedac08edb7, .fork 20 23 28),
    (0x10900000, .fork 26 27 31)]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243610000_1001000061048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_243610000_1001000061208,
     True.intro⟩

public theorem win_242610000_8001000000860008 : Winning 27 0x242610000 0x8001000000860008 :=
  nodePacked 43 0 false
    [(0x7bdef7dd09107ff7, .force 31 26 (.fork 28 19 29)),
    (0x2000008000, .force 28 19 (.fork 31 26 29)),
    (0x30080000, .force 26 31 (.force 27 24 (.force 11 59 (.force 41 56 (.force 57 9 (.force 61 1 (.force 37 45 (.fork 49 13 53))))))))]
    [26, 31, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_121c600000_1000003141008,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_121c600000_10000011c1008,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_121c600000_1000001141048,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_121c600000_1000001141208,
     True.intro⟩

public theorem win_242610000_8021000000060008 : Winning 27 0x242610000 0x8021000000060008 :=
  nodePacked 58 0 false
    [(0x7bd6f7f5ac00fff7, .force 28 19 (.fork 20 23 24)),
    (0x10180000, .force 26 31 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54))))),
    (0x8080801000000, .force 23 20 (.force 19 28 (.fork 31 26 27)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_246280040_1000001061208,
     True.intro⟩

end TicTacToe.Qubic
