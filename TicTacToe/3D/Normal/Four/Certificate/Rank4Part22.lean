module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200019_e0010000000000 : Winning 29 0x200019 0xe0010000000000 :=
  nodePacked 52 1 false
    [(0x7f0fe0eeff0fffe6, .force 20 36 (.force 63 42 (.fork 23 22 43))),
    (0x80001e1100d00000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_100042100000000 : Winning 29 0x200019 0x100042100000000 :=
  nodePacked 47 1 false
    [(0x86, .force 12 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x80001000300f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf6ff7adefcdf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_100842000000000 : Winning 29 0x200019 0x100842000000000 :=
  nodePacked 32 1 false
    [(0xa088e000e0006, .force 48 16 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfef47350ffd0ffe0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0x1000000010000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_200042100000000 : Winning 29 0x200019 0x200042100000000 :=
  nodePacked 47 1 false
    [(0x20000000086, .force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 31 15 (.force 26 16 (.force 27 24 (.fork 23 19 43))))))))),
    (0x80000000200f760, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 55 38 (.force 39 7 (.fork 43 35 63))))))),
    (0xf5ff79defddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_200842000000000 : Winning 29 0x200019 0x200842000000000 :=
  nodePacked 32 1 false
    [(0x6, .force 12 8 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x80002000200f7e0, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49))))),
    (0xf5ff79defddf0800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_222004000000000 : Winning 29 0x200019 0x222004000000000 :=
  nodePacked 61 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 22 20 (.fork 60 41 62)))),
    (0xddddfdbfffdfffe0, .fork 1 2 41),
    (0x20000000000, .force 1 2 (.force 12 8 (.force 63 42 (.force 9 6 (.force 13 5 (.fork 29 45 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_880000008000002 : Winning 29 0x200019 0x880000008000002 :=
  nodePacked 11 2 false
    [(0x7777fffff7df4044, .force 8 12 (.force 10 9 (.fork 15 5 7))),
    (0x80000000084a0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33)))))))),
    (0x3300, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8880000008000002,
     True.intro⟩

public theorem win_200019_880000008000004 : Winning 29 0x200019 0x880000008000004 :=
  nodePacked 11 1 false
    [(0x7777fffff7df6042, .force 8 12 (.force 10 9 (.fork 15 5 7))),
    (0x80000000084a0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))))),
    (0x1300, .force 15 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8880000008000004,
     True.intro⟩

public theorem win_200019_880000008000800 : Winning 29 0x200019 0x880000008000800 :=
  nodePacked 43 1 false
    [(0x777ff3fff75ff7e6, .fork 63 23 42),
    (0x800000, .force 1 2 (.force 41 61 (.fork 42 40 63))),
    (0x40000000000, .force 1 2 (.force 41 61 (.force 22 60 (.fork 23 20 63))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400c008_7000000020002,
     True.intro⟩

public theorem win_200019_880080000000800 : Winning 29 0x200019 0x880080000000800 :=
  nodePacked 27 1 false
    [(0x4000200f7e0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0x7777f3fff5df0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x8000000000000, .force 63 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.force 25 28 (.force 29 17 (.fork 12 8 46)))))))))]
    [1, 2, 63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000400440100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000400440800000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000440440000000,
     True.intro⟩

public theorem win_200019_880080008000000 : Winning 29 0x200019 0x880080008000000 :=
  nodePacked 11 1 false
    [(0x7777f7fff7df6046, .force 8 12 (.force 10 9 (.fork 15 5 7))),
    (0x97a0, .force 1 2 (.force 41 61 (.force 22 60 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 18 30 33))))))),
    (0x8000000000000, .force 63 42 (.force 8 12 (.force 10 9 (.fork 15 5 7))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8880080008000000,
     True.intro⟩

public theorem win_200019_1048000000080000 : Winning 29 0x200019 0x1048000000080000 :=
  nodePacked 57 1 false
    [(0xe4a6, .force 12 8 (.force 9 6 (.force 25 41 (.force 63 42 (.fork 29 17 46))))),
    (0x40, .force 1 2 (.force 41 61 (.force 25 9 (.force 8 12 (.fork 42 59 63))))),
    (0x1300, .force 1 2 (.force 61 41 (.force 53 49 (.force 5 37 (.force 15 10 (.fork 7 6 11)))))),
    (0xedb7ffffffd70800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_1090000000000100 : Winning 29 0x200019 0x1090000000000100 :=
  nodePacked 53 1 false
    [(0xee4effdfffdf7206, .force 5 37 (.force 7 6 (.fork 15 10 11))),
    (0x2000008ce0, .force 1 2 (.force 61 41 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))]
    [48, 56] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_1000810010001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_588008_1000910010000,
     True.intro⟩

public theorem win_200019_1208000000080000 : Winning 29 0x200019 0x1208000000080000 :=
  nodePacked 54 1 false
    [(0x6537ffbfff97eca6, .force 38 55 (.force 12 8 (.fork 6 9 22))),
    (0x1340, .force 63 42 (.force 23 43 (.force 20 22 (.force 52 36 (.fork 55 38 53))))),
    (0x8880004000400000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2022004000000000 : Winning 29 0x200019 0x2022004000000000 :=
  nodePacked 57 1 false
    [(0x6, .force 12 8 (.force 9 6 (.force 25 41 (.force 63 42 (.fork 29 17 46))))),
    (0xdfe0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xddddffbfffdf2000, .force 12 8 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_2220004000000000 : Winning 29 0x200019 0x2220004000000000 :=
  nodePacked 49 1 false
    [(0x20000000206, .force 42 63 (.force 8 12 (.force 25 59 (.force 37 13 (.force 32 47 (.force 48 16 (.force 51 50 (.fork 17 29 34)))))))),
    (0xdde0, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xddddfdbffddf2000, .force 2 1 (.force 12 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x2000000, .force 2 1 (.force 42 63 (.force 12 8 (.force 22 62 (.force 60 41 (.force 9 6 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000000000182 : Winning 29 0x200019 0x8000000000000182 :=
  nodePacked 51 2 false
    [(0x7f77bfbbddddee64, .force 17 34 (.force 25 29 (.fork 38 12 55))),
    (0x80004000001000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29))))))),
    (0x400420020000, .force 35 19 (.force 38 55 (.force 41 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))),
    (0x2000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 38 55 (.force 26 31 (.force 50 14 (.fork 48 32 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000000000184 : Winning 29 0x200019 0x8000000000000184 :=
  nodePacked 60 1 false
    [(0x6ffffcffff0ffe62, .force 22 41 (.fork 20 23 40)),
    (0x10000100000, .force 22 41 (.force 38 55 (.force 54 6 (.force 51 57 (.force 25 12 (.fork 17 29 34)))))),
    (0x20000c00000, .force 55 38 (.force 20 40 (.force 52 36 (.force 54 53 (.force 51 57 (.force 35 19 (.force 34 17 (.force 32 33 (.fork 48 16 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000000800102 : Winning 29 0x200019 0x8000000000800102 :=
  nodePacked 51 2 false
    [(0x7f77bfbbdd5deee4, .force 17 34 (.force 25 29 (.fork 38 12 55))),
    (0x2001000, .force 17 34 (.force 19 35 (.force 16 18 (.force 38 55 (.force 26 31 (.force 50 14 (.fork 48 32 49))))))),
    (0x400420020000, .force 35 19 (.force 38 55 (.force 41 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))),
    (0x80004000000000, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 25 29 (.force 28 22 (.fork 24 20 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000000800104 : Winning 29 0x200019 0x8000000000800104 :=
  nodePacked 51 1 false
    [(0x7f73bfbbdd59eee2, .force 17 34 (.force 25 29 (.fork 38 12 55))),
    (0x80004000001000, .force 19 35 (.force 17 34 (.force 18 16 (.force 33 48 (.force 1 49 (.force 41 61 (.force 60 22 (.force 45 37 (.force 15 30 (.force 5 10 (.fork 7 6 11))))))))))),
    (0x4400420060000, .force 35 19 (.force 38 55 (.force 41 44 (.force 22 60 (.force 12 25 (.fork 6 9 54)))))),
    (0x2000000, .force 34 17 (.force 35 19 (.force 38 55 (.force 41 44 (.force 42 46 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000008880000 : Winning 29 0x200019 0x8000000008880000 :=
  nodePacked 31 1 false
    [(0x6006, .force 26 16 (.force 12 8 (.force 6 9 (.force 5 7 (.force 37 53 (.fork 15 10 48)))))),
    (0x97e0, .force 16 26 (.force 1 2 (.force 48 32 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 52 36 56))))))),
    (0x7fffffff77570800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000080008800 : Winning 29 0x200019 0x8000000080008800 :=
  nodePacked 47 1 false
    [(0x70001b8000500006, .force 38 55 (.force 12 8 (.force 51 25 (.force 34 17 (.force 42 46 (.force 32 37 (.fork 35 19 33))))))),
    (0x77760377f8f77e0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 38 55 (.force 35 44 (.fork 43 39 42))))))),
    (0x888044800000000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000080088000 : Winning 29 0x200019 0x8000000080088000 :=
  nodePacked 47 1 false
    [(0x65077cbf750760a6, .force 38 55 (.force 12 8 (.force 6 9 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x270000002001f40, .force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 43 39 (.force 40 42 (.fork 60 20 22))))))),
    (0x888004000500000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37)))))))),
    (0x1000030000000000, .force 12 8 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 52 37 (.fork 20 23 36)))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1000011010001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1000010110001,
     True.intro⟩

public theorem win_200019_8000000080108000 : Winning 29 0x200019 0x8000000080108000 :=
  nodePacked 47 1 false
    [(0x7000120000000006, .force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 34 17 (.force 42 46 (.fork 32 33 37))))))),
    (0x7776db77dc76ee0, .force 38 55 (.force 1 2 (.force 41 61 (.force 35 44 (.force 12 8 (.fork 51 19 25)))))),
    (0x2001100, .force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 43 39 (.force 42 40 (.force 51 19 (.fork 34 17 46)))))))),
    (0x888004800080000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000000080880000 : Winning 29 0x200019 0x8000000080880000 :=
  nodePacked 27 1 false
    [(0x6, .force 38 55 (.force 12 8 (.force 51 25 (.force 17 34 (.force 15 39 (.force 7 11 (.fork 5 6 10))))))),
    (0x6660, .force 38 55 (.force 1 2 (.force 41 61 (.force 44 35 (.force 12 8 (.fork 60 22 28)))))),
    (0x180, .force 1 2 (.force 55 38 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 54 53 (.force 57 51 (.force 25 9 (.force 26 24 (.fork 56 11 48))))))))))),
    (0x7fff7fff77570800, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x1000, .force 1 2 (.force 55 38 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 54 53 (.force 48 56 (.force 51 57 (.force 49 50 (.fork 17 33 34)))))))))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_40004000444,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_400040000000444,
     True.intro⟩

public theorem win_200019_8000000088008000 : Winning 29 0x200019 0x8000000088008000 :=
  nodePacked 47 1 false
    [(0x70001b0000500006, .force 12 8 (.force 9 6 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 32 37 (.fork 35 19 33)))))))),
    (0x777603777077fe0, .force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.force 60 22 (.force 40 20 (.fork 43 39 42))))))),
    (0x880044800000000, .force 12 8 (.force 9 6 (.force 1 2 (.force 13 5 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 49 33 37))))))))]
    [19, 23, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1000010110001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1000001110001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1010000110001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_104009800_1001000000110001,
     True.intro⟩

public theorem win_200019_8000000088080000 : Winning 29 0x200019 0x8000000088080000 :=
  nodePacked 23 1 false
    [(0x3000020000500006, .force 12 8 (.force 6 9 (.force 55 38 (.fork 7 5 39)))),
    (0x4fff7dff77077fe0, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_1000000011011000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_500089_1000100011010000,
     True.intro⟩

public theorem win_200019_8000000088800000 : Winning 29 0x200019 0x8000000088800000 :=
  nodePacked 19 1 false
    [(0x7f777fb775576ee6, .force 51 35 (.force 12 8 (.fork 38 25 55))),
    (0x2001100, .force 1 2 (.force 35 51 (.force 41 61 (.fork 38 44 55)))),
    (0x88004800000000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_8088008000800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_210089_8880008000800000,
     True.intro⟩

public theorem win_200019_8000008000800100 : Winning 29 0x200019 0x8000008000800100 :=
  nodePacked 7 1 false
    [(0x7fffff7fff5f7206, .force 5 6 (.fork 15 10 11)),
    (0x8c60, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000008008008000 : Winning 29 0x200019 0x8000008008008000 :=
  nodePacked 51 1 false
    [(0x7f777f3f75df6ee6, .force 12 8 (.fork 38 25 55)),
    (0x80004002001100, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8088008008000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8808008008000000,
     True.intro⟩

public theorem win_200019_8000020000000180 : Winning 29 0x200019 0x8000020000000180 :=
  nodePacked 51 1 false
    [(0x7f77bdbbddddee66, .force 17 34 (.force 25 29 (.fork 38 12 55))),
    (0x80404022001000, .force 35 19 (.force 2 1 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x400020000, .force 19 35 (.force 38 55 (.force 25 12 (.force 22 28 (.force 54 6 (.force 60 57 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000020000800100 : Winning 29 0x200019 0x8000020000800100 :=
  nodePacked 5 1 false
    [(0x7ffffdffff5f7206, .force 7 6 (.fork 15 10 11)),
    (0xc0, .force 15 10 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 17 34 (.fork 25 12 29))))))),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 7 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000080008000800 : Winning 29 0x200019 0x8000080008000800 :=
  nodePacked 59 1 false
    [(0x64a6, .force 38 55 (.force 12 8 (.force 9 6 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35))))))),
    (0x8140, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 12))))))))),
    (0x200, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 12 29))))))))),
    (0x1000, .force 1 2 (.force 38 55 (.force 41 61 (.force 35 44 (.force 51 19 (.force 17 34 (.force 60 22 (.force 57 54 (.fork 25 9 29))))))))),
    (0x77fff7fff7df0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000b0000000000 : Winning 29 0x200019 0x80000b0000000000 :=
  nodePacked 42 1 false
    [(0x7777b0bbddddeee6, .force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))),
    (0x2001100, .force 2 1 (.force 22 62 (.force 38 55 (.force 6 54 (.force 10 14 (.fork 5 7 15)))))),
    (0x888404420020000, .force 12 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_80000d0000000000 : Winning 29 0x200019 0x80000d0000000000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 12 8 (.force 9 6 (.force 25 57 (.fork 38 51 55)))),
    (0x5ffff0ffffdfffe0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000800000008800 : Winning 29 0x200019 0x8000800000008800 :=
  nodePacked 31 1 false
    [(0x4010006, .force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.fork 6 9 54))))))),
    (0x77737fbf7bde20a0, .force 26 16 (.force 2 1 (.force 12 8 (.force 38 55 (.force 14 50 (.fork 6 9 10)))))),
    (0x88c004000005740, .force 16 26 (.force 1 2 (.force 48 32 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 52 36 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000800000088000 : Winning 29 0x200019 0x8000800000088000 :=
  nodePacked 31 1 false
    [(0x4000004076026, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x888004000001f40, .force 16 26 (.force 1 2 (.force 48 32 (.force 41 61 (.force 60 22 (.force 20 40 (.fork 52 36 56))))))),
    (0x77737fbf7bd00080, .force 26 16 (.force 2 1 (.force 12 8 (.force 6 9 (.force 38 55 (.fork 14 10 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000800000108000 : Winning 29 0x200019 0x8000800000108000 :=
  nodePacked 31 1 false
    [(0x5042f04070006, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 60 41 (.force 28 44 (.fork 25 19 51))))))),
    (0x7ff27bd07bc07fe0, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0x8000000080000, .force 16 26 (.force 12 8 (.force 6 9 (.force 5 7 (.force 48 32 (.force 18 33 (.force 37 53 (.force 36 24 (.fork 38 39 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000800008008000 : Winning 29 0x200019 0x8000800008008000 :=
  nodePacked 31 1 false
    [(0x5042f070f0006, .force 12 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x7ff27b5070d07fe0, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_620401_404040004004000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_620401_400044004004000,
     True.intro⟩

public theorem win_200019_8000800080000800 : Winning 29 0x200019 0x8000800080000800 :=
  nodePacked 15 1 false
    [(0x7fff7fff7fdf6006, .force 5 10 (.force 6 7 (.fork 12 8 9))),
    (0x17e0, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 45 30 (.force 33 37 (.force 52 36 (.fork 48 18 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8000800080080000 : Winning 29 0x200019 0x8000800080080000 :=
  nodePacked 15 1 false
    [(0x7fff7fff77577306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 1 2 (.force 38 55 (.force 41 61 (.force 60 22 (.force 12 8 (.fork 44 28 35))))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_8000800080880000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_8000800088080000,
     True.intro⟩

public theorem win_200019_8000800088000000 : Winning 29 0x200019 0x8000800088000000 :=
  nodePacked 15 1 false
    [(0x7fff7fff77577306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 1 2 (.force 12 8 (.force 14 13 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))))]
    [19, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_8000800088080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208019_8000800088800000,
     True.intro⟩

public theorem win_200019_8002002000002000 : Winning 29 0x200019 0x8002002000002000 :=
  nodePacked 25 1 false
    [(0x7f75ff9ffddfcee6, .force 12 8 (.fork 38 51 55)),
    (0x1100, .force 1 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.fork 17 29 34)))))),
    (0x88004000000000, .force 12 8 (.force 1 2 (.force 9 6 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8002002002000000 : Winning 29 0x200019 0x8002002002000000 :=
  nodePacked 13 1 false
    [(0x6, .force 12 8 (.force 15 14 (.force 7 11 (.fork 5 6 10)))),
    (0x260, .force 12 8 (.force 1 2 (.force 14 15 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))),
    (0x7ffdffdffddfcc80, .force 1 2 (.force 9 5 (.fork 12 6 8))),
    (0x1100, .force 1 2 (.force 5 9 (.force 7 6 (.fork 15 10 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_8008000008008000 : Winning 29 0x200019 0x8008000008008000 :=
  nodePacked 39 1 false
    [(0x7f777f3f77576c06, .force 55 38 (.force 12 8 (.force 7 23 (.fork 6 5 9)))),
    (0x881360, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 36 52 (.fork 38 37 55)))))),
    (0x4000000080, .force 12 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))]
    [31, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2022202000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2222002000000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602048_2022002000200,
     True.intro⟩

public theorem win_200019_8080000000800100 : Winning 29 0x200019 0x8080000000800100 :=
  nodePacked 51 1 false
    [(0x6, .force 17 34 (.force 25 29 (.force 12 38 (.force 9 6 (.force 41 57 (.force 22 60 (.fork 19 28 35))))))),
    (0x7f74ff70ff50fe60, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x3000f00070000, .force 1 2 (.force 41 61 (.force 60 22 (.force 57 54 (.force 9 25 (.force 6 12 (.fork 5 7 13))))))),
    (0x80000, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15)))))))]
    [7, 39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000000180880000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000000188800000,
     True.intro⟩

public theorem win_200019_8090000000000100 : Winning 29 0x200019 0x8090000000000100 :=
  nodePacked 51 1 false
    [(0x7000000050006, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x7f00fff1ffd0fee0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x600020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 25 12 (.force 57 9 (.fork 60 22 54))))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54)))))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_80000001b0000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_80000001d0000000,
     True.intro⟩

public theorem win_200019_8800000008000800 : Winning 29 0x200019 0x8800000008000800 :=
  nodePacked 43 1 false
    [(0x777f0fff78ff7e0, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42)))),
    (0x7008030000500000, .force 55 38 (.force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))))]
    [1, 2, 42, 55] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400c008_3000000020802,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400c008_3000000020082,
     moveForcesPacked 38 55 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_284208008_1002d00010000),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20400c008_7000000020002,
     True.intro⟩

public theorem win_200019_8800040008000000 : Winning 29 0x200019 0x8800040008000000 :=
  nodePacked 11 1 false
    [(0x7777fbfff5df6046, .force 15 7 (.force 10 5 (.fork 8 9 12))),
    (0x8000000001620, .force 55 38 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 15 7 37))))))),
    (0x8080, .force 1 2 (.force 8 12 (.force 9 10 (.force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33)))))))),
    (0x2000000, .force 8 12 (.force 10 9 (.fork 15 5 7)))]
    [8, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8800040008000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8880040008000000,
     True.intro⟩

public theorem win_200019_8800080000000800 : Winning 29 0x200019 0x8800080000000800 :=
  nodePacked 27 1 false
    [(0x200f6e0, .force 1 2 (.force 41 61 (.force 60 22 (.force 20 40 (.force 52 36 (.force 48 56 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0x7777f3fff5df0000, .force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x8000000000000, .force 55 38 (.force 2 1 (.force 12 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))))]
    [1, 2, 8, 42, 55] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000440040100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000440040800000,
     moveForcesPacked 55 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200642008_2001220060000000),
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_c000440040000000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_624001_4000440440000000,
     True.intro⟩

public theorem win_200019_8800080008000000 : Winning 29 0x200019 0x8800080008000000 :=
  nodePacked 11 1 false
    [(0x7777f7fff7df6046, .force 15 7 (.force 10 5 (.fork 8 9 12))),
    (0x80000000097a0, .force 55 38 (.force 1 2 (.force 41 61 (.force 56 26 (.force 60 22 (.force 20 40 (.fork 52 36 48)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200819_8880080008000000,
     True.intro⟩

public theorem win_200019_8880000008000000 : Winning 29 0x200019 0x8880000008000000 :=
  nodePacked 51 1 false
    [(0x7777f7bbd5dde6e6, .force 17 34 (.force 25 29 (.fork 12 8 38))),
    (0x4022001100, .force 1 2 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x400020000, .force 1 2 (.force 41 61 (.force 12 8 (.force 25 38 (.fork 9 6 57)))))]
    [11, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000808880000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_218009_8000888080000000,
     True.intro⟩

public theorem win_200019_9000000000000180 : Winning 29 0x200019 0x9000000000000180 :=
  nodePacked 48 1 false
    [(0x6000000000006, .force 16 32 (.force 18 33 (.force 17 19 (.force 38 55 (.force 25 29 (.fork 51 12 34)))))),
    (0xff0fff8ffd0fe60, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x100090000, .force 1 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 38 55 (.fork 51 12 34)))))),
    (0x8000600060000, .force 16 32 (.force 2 1 (.force 26 31 (.force 15 37 (.force 10 5 (.force 14 6 (.fork 38 50 55)))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_8088000110000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_211009_8808000110000000,
     True.intro⟩

public theorem win_200019_9000000000800100 : Winning 29 0x200019 0x9000000000800100 :=
  nodePacked 12 1 false
    [(0x6, .force 6 9 (.force 5 7 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 25 (.fork 15 10 27))))))),
    (0xe660, .force 1 2 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))),
    (0x80, .force 1 2 (.force 9 6 (.force 13 5 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 38 51 55))))))),
    (0xfffffffff5f0800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20100b_8088000020000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20100b_8808000020000004,
     True.intro⟩

public theorem win_200019_a000000000800100 : Winning 29 0x200019 0xa000000000800100 :=
  nodePacked 12 1 false
    [(0xe666, .force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 35 19 (.force 33 32 (.force 41 44 (.force 40 43 (.fork 60 20 22))))))))),
    (0x80, .force 1 2 (.force 9 6 (.force 5 13 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 25 (.fork 15 10 27)))))))),
    (0xfffffffff5f0800, .force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15))))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20100b_8088000020000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20100b_8880000020000004,
     True.intro⟩

public theorem win_200019_c000000000000180 : Winning 29 0x200019 0xc000000000000180 :=
  nodePacked 60 1 false
    [(0x2ffffcffff0ffe66, .force 22 41 (.fork 20 23 40)),
    (0x10000900000, .force 1 2 (.fork 41 22 61)),
    (0x20000400000, .force 20 40 (.force 52 36 (.force 55 38 (.force 54 53 (.force 51 57 (.force 35 19 (.force 34 17 (.force 32 33 (.fork 48 16 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200019_c000000000800100 : Winning 29 0x200019 0xc000000000800100 :=
  nodePacked 60 1 false
    [(0x2000040000000006, .force 20 40 (.force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.fork 22 7 41)))))),
    (0xffff9ffff1ffee0, .force 1 2 (.fork 41 22 61)),
    (0x20000400000, .force 55 38 (.force 2 1 (.force 20 40 (.force 52 36 (.force 54 53 (.force 51 57 (.force 34 17 (.force 18 50 (.fork 48 33 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_258 : Winning 29 0x200023 0x258 :=
  nodePacked 12 2 false
    [(0x7bde73de7b5e6984, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x20002000008400, .force 61 41 (.force 63 42 (.force 29 46 (.force 25 17 (.force 45 13 (.force 60 62 (.force 28 44 (.force 22 19 (.fork 20 23 40))))))))),
    (0x84018c0184810000, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 15 10 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_454 : Winning 29 0x200023 0x454 :=
  nodePacked 14 3 false
    [(0xdddddddddddd9988, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39)))))))),
    (0x222002202020000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x2000220020000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 13 9 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4c4 : Winning 29 0x200023 0x4c4 :=
  nodePacked 14 3 false
    [(0xdddddddddddd9918, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 45 33 (.force 42 63 (.force 43 40 (.force 47 32 (.force 44 46 (.fork 35 38 39)))))))),
    (0x222002202020000, .force 13 9 (.force 12 15 (.force 63 42 (.force 29 46 (.fork 61 41 45))))),
    (0x2000220020000000, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 15 26 (.fork 13 9 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_1218 : Winning 29 0x200023 0x1218 :=
  nodePacked 6 2 false
    [(0x7bde7bdefbde6084, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4018d00, .force 37 53 (.force 41 61 (.force 42 63 (.force 43 40 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0x400040100000000, .force 15 10 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 30 (.force 20 40 (.force 22 23 (.force 52 7 (.fork 48 26 56))))))))),
    (0x8000800000000000, .force 15 10 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 26 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x1000000000000, .force 10 15 (.force 14 2 (.force 37 53 (.force 41 61 (.force 42 63 (.force 58 26 (.force 43 40 (.force 47 32 (.force 35 39 (.force 44 38 (.fork 45 33 46))))))))))),
    (0x20000000000000, .force 15 10 (.force 61 41 (.force 63 42 (.force 31 47 (.force 26 16 (.force 60 62 (.force 30 45 (.force 22 18 (.fork 20 23 40)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200063_2000001218,
     True.intro⟩

public theorem win_200023_4414 : Winning 29 0x200023 0x4414 :=
  nodePacked 6 3 false
    [(0xdddddddddddd9988, .force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))),
    (0x2200, .force 37 53 (.force 41 61 (.force 42 63 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45)))))))),
    (0x222202222020000, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 3 22 (.fork 9 12 13)))))),
    (0x2000020000000000, .force 9 13 (.force 12 3 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 36 24 (.force 38 39 (.force 34 46 (.fork 51 17 25)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_4484 : Winning 29 0x200023 0x4484 :=
  nodePacked 6 3 false
    [(0xdfdddddfdddd9018, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2022b00, .force 41 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 45 33 (.force 47 32 (.force 35 39 (.fork 44 38 46)))))))),
    (0x2022222020000000, .force 42 63 (.force 9 13 (.force 12 3 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200023_8098 : Winning 29 0x200023 0x8098 :=
  nodePacked 11 2 false
    [(0xdfddddddfddd4504, .force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x22002202020040, .force 41 61 (.force 9 13 (.force 10 8 (.force 26 56 (.fork 42 58 63))))),
    (0x200000003200, .force 63 42 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.fork 53 37 58)))))),
    (0x20000000000, .force 9 13 (.force 8 10 (.force 37 53 (.force 42 63 (.force 25 59 (.force 17 29 (.force 49 33 (.force 51 34 (.force 12 38 (.force 48 50 (.fork 32 16 47))))))))))),
    (0x2000000000000000, .force 9 13 (.force 8 10 (.force 42 63 (.force 25 59 (.force 41 57 (.force 56 26 (.fork 40 24 43)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
