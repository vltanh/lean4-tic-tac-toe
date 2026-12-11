module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100808008_1008000010001 : Winning 29 0x100808008 0x1008000010001 :=
  nodePacked 60 1 false
    [(0x6eee705e7b3e7776, .force 7 11 (.force 22 41 (.force 37 52 (.force 47 42 (.fork 63 31 43))))),
    (0x110072004400880, .force 45 30 (.force 63 43 (.force 61 62 (.force 29 13 (.force 46 12 (.fork 47 31 44)))))),
    (0x8000880080000000, .force 7 11 (.force 45 30 (.force 41 22 (.force 33 37 (.force 35 34 (.force 38 44 (.force 51 19 (.force 57 54 (.fork 25 9 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100808008_1080000010001 : Winning 29 0x100808008 0x1080000010001 :=
  nodePacked 60 1 false
    [(0x2ffe0000bb1a3ff2, .force 45 30 (.force 41 22 (.force 37 33 (.force 47 42 (.force 44 46 (.force 36 40 (.fork 38 35 39))))))),
    (0xc000f00e40244004, .force 7 11 (.force 39 55 (.force 22 41 (.force 37 52 (.force 38 36 (.force 54 6 (.fork 51 27 57))))))),
    (0x77004400000, .force 7 11 (.force 39 55 (.force 27 51 (.force 31 19 (.force 63 47 (.force 62 61 (.force 30 45 (.force 46 14 (.fork 29 12 28))))))))),
    (0x8000000000, .force 45 30 (.force 11 7 (.force 41 22 (.force 37 33 (.force 47 42 (.force 46 44 (.force 63 31 (.force 29 12 (.fork 61 13 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100808008_8001000000010001 : Winning 29 0x100808008 0x8001000000010001 :=
  nodePacked 51 1 false
    [(0x7bd6fb7677567ff6, .force 19 35 (.fork 27 31 39)),
    (0x880080000, .force 39 27 (.fork 7 11 55))]
    [21, 27, 39, 42, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_1000222000400000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_222080400000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_222000410000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_222000400008,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_10222000400000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_216200000_222000400080,
     True.intro⟩

public theorem win_102280000_1000000010003 : Winning 29 0x102280000 0x1000000010003 :=
  nodePacked 51 2 false
    [(0xedb6edb6ed96edb4, .force 3 35 (.force 12 38 (.force 9 6 (.force 41 57 (.fork 22 28 60))))),
    (0x1040000010400240, .force 3 35 (.force 29 17 (.force 12 38 (.force 63 46 (.force 55 59 (.force 23 43 (.force 27 31 (.fork 39 7 15)))))))),
    (0x104000001000, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37))))))))),
    (0x200020800000000, .force 22 28 (.force 20 23 (.force 38 12 (.force 6 54 (.force 4 55 (.force 7 5 (.fork 52 36 37)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104480008_d000000010001,
     True.intro⟩

public theorem win_102280000_1000000010005 : Winning 29 0x102280000 0x1000000010005 :=
  nodePacked 3 1 false
    [(0xedb6edb6ec86efb2, .force 22 28 (.force 60 41 (.force 51 35 (.force 54 57 (.fork 38 6 12))))),
    (0x1240120001100040, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 51 35 (.force 63 43 (.fork 12 38 46))))))),
    (0x1000, .force 17 29 (.force 22 28 (.force 35 51 (.force 33 34 (.force 49 1 (.force 37 13 (.fork 41 45 60))))))),
    (0x10400000, .force 29 17 (.force 51 35 (.force 12 38 (.force 63 46 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))),
    (0x8004800000000, .force 22 28 (.force 41 60 (.force 57 9 (.force 61 1 (.force 49 53 (.force 13 37 (.fork 29 17 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000010009 : Winning 29 0x102280000 0x1000000010009 :=
  nodePacked 37 1 false
    [(0xdddcfddcddd059d0, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x8420, .force 29 17 (.force 13 49 (.force 45 61 (.force 47 42 (.force 44 46 (.force 36 40 (.force 38 39 (.fork 41 33 35)))))))),
    (0x2202020020022200, .force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))),
    (0x20000000000000, .force 29 17 (.force 13 49 (.force 28 22 (.force 31 30 (.force 23 27 (.force 47 42 (.force 63 15 (.force 46 12 (.fork 45 44 61)))))))))]
    [1, 2, 18, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_2002220020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_20002002220000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_2002002220000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_2002222000,
     True.intro⟩

public theorem win_102280000_1000000010011 : Winning 29 0x102280000 0x1000000010011 :=
  nodePacked 12 1 false
    [(0xece6fcb6ec86eda6, .force 22 28 (.force 51 38 (.force 3 35 (.force 41 60 (.fork 9 6 57))))),
    (0x310034801100248, .force 28 22 (.force 29 17 (.force 30 31 (.force 46 63 (.force 14 62 (.force 15 13 (.fork 60 44 45))))))),
    (0x1000000010400000, .force 29 17 (.force 51 38 (.force 3 35 (.force 63 46 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102281000_9000000010011,
     True.intro⟩

public theorem win_102280000_1000000010021 : Winning 29 0x102280000 0x1000000010021 :=
  nodePacked 37 1 false
    [(0x2022200200002002, .force 29 17 (.force 28 22 (.force 31 30 (.force 27 23 (.force 26 24 (.force 42 47 (.force 59 8 (.force 11 43 (.force 56 41 (.fork 58 10 57)))))))))),
    (0x9d00090ddd44bd4, .force 29 17 (.force 13 49 (.force 45 61 (.force 33 41 (.force 47 42 (.force 46 44 (.force 12 63 (.force 51 38 (.fork 35 3 34))))))))),
    (0x8400000000000008, .force 29 17 (.force 13 49 (.force 45 61 (.force 33 41 (.force 47 42 (.force 44 46 (.force 28 22 (.force 60 12 (.fork 30 15 31))))))))),
    (0x200014800001000, .force 29 17 (.force 13 49 (.force 61 45 (.force 22 28 (.force 20 23 (.force 42 47 (.force 62 2 (.force 60 63 (.fork 41 1 3))))))))),
    (0x20020020000, .force 13 49 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.force 54 53 (.force 42 47 (.force 59 8 (.force 62 2 (.force 51 63 (.force 58 50 (.fork 57 56 60))))))))))))),
    (0x500cdc0400000000, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.force 53 57 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))))))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_80000002220010,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_4002220010,
     True.intro⟩

public theorem win_102280000_1000000010041 : Winning 29 0x102280000 0x1000000010041 :=
  nodePacked 41 1 false
    [(0x222200220000a6b2, .force 29 17 (.force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 63 46 (.fork 23 20 43))))))),
    (0xdddcfddcddd4590c, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x20020000, .force 1 61 (.force 22 28 (.force 3 60 (.force 35 51 (.force 34 33 (.force 44 38 (.force 40 36 (.force 43 42 (.fork 23 20 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000010081 : Winning 29 0x102280000 0x1000000010081 :=
  nodePacked 41 1 false
    [(0x202200222002a432, .force 22 28 (.force 9 57 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xdddcfddcddd4590c, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000240, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000010101 : Winning 29 0x102280000 0x1000000010101 :=
  nodePacked 38 1 false
    [(0xed36fda6ec86eea6, .force 51 12 (.force 4 55 (.force 3 35 (.force 22 28 (.force 60 41 (.fork 54 6 57)))))),
    (0x1208020800001008, .force 4 55 (.force 17 29 (.force 22 28 (.force 6 54 (.force 7 5 (.force 20 23 (.fork 52 36 37))))))),
    (0x80001001000050, .force 12 51 (.force 17 29 (.force 28 22 (.force 44 60 (.force 41 35 (.force 1 61 (.force 49 33 (.force 13 37 (.fork 9 5 57))))))))),
    (0x40000010500000, .force 17 29 (.force 51 12 (.force 4 55 (.force 35 3 (.force 33 34 (.force 1 49 (.fork 41 44 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000010201 : Winning 29 0x102280000 0x1000000010201 :=
  nodePacked 37 1 false
    [(0x220222022006200a, .force 47 42 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))),
    (0xdddcdddcddd0ddd4, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x20, .force 22 28 (.force 42 47 (.force 20 23 (.force 52 7 (.force 29 17 (.force 13 49 (.force 61 45 (.force 62 2 (.force 60 63 (.fork 41 1 3)))))))))),
    (0x20000000000000, .force 29 17 (.force 13 49 (.force 28 22 (.force 31 30 (.force 23 27 (.force 47 42 (.force 63 15 (.force 46 12 (.fork 45 44 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000010401 : Winning 29 0x102280000 0x1000000010401 :=
  nodePacked 37 1 false
    [(0xa40e220620022202, .force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))),
    (0x5bd0ddd8ddd4d9dc, .force 5 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.force 22 28 (.fork 41 45 60)))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_80000002220010,
     True.intro⟩

public theorem win_102280000_1000000010801 : Winning 29 0x102280000 0x1000000010801 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57))))),
    (0xdddcfddcddd451dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000012001 : Winning 29 0x102280000 0x1000000012001 :=
  nodePacked 38 1 false
    [(0xedb6fda6ec860ea6, .force 51 12 (.force 3 35 (.force 22 28 (.force 60 41 (.fork 54 6 57))))),
    (0x8020801005108, .force 17 29 (.force 4 55 (.force 22 28 (.force 20 23 (.force 6 54 (.force 7 5 (.fork 52 36 37))))))),
    (0x8050, .force 17 29 (.force 12 51 (.force 28 22 (.force 44 60 (.force 41 35 (.force 40 36 (.force 42 43 (.force 46 34 (.fork 47 37 45))))))))),
    (0x1240000010500000, .force 17 29 (.force 51 12 (.force 35 3 (.force 33 34 (.force 1 49 (.fork 41 44 61)))))),
    (0x1000000000, .force 17 29 (.force 22 28 (.force 54 6 (.force 55 4 (.force 52 53 (.force 7 37 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000014001 : Winning 29 0x102280000 0x1000000014001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xdddcfddcddd419dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000018001 : Winning 29 0x102280000 0x1000000018001 :=
  nodePacked 37 1 false
    [(0xa60e220020022202, .force 47 42 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))),
    (0x59d0dddeddd45ddc, .force 5 53 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.force 22 28 (.fork 41 45 60)))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220001009_4002220010,
     True.intro⟩

public theorem win_102280000_1000000030001 : Winning 29 0x102280000 0x1000000030001 :=
  nodePacked 51 1 false
    [(0xedb6edb6ed94edb6, .force 3 35 (.force 12 38 (.force 9 6 (.force 41 57 (.fork 22 28 60))))),
    (0x200020800000208, .force 22 28 (.force 20 23 (.force 38 12 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 52 36 37))))))),
    (0x40, .force 22 28 (.force 20 23 (.force 3 35 (.force 41 60 (.force 1 61 (.force 9 57 (.force 12 38 (.force 13 5 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))))),
    (0x1000, .force 22 28 (.force 20 23 (.force 3 35 (.force 60 41 (.force 54 57 (.force 38 6 (.force 4 55 (.force 36 52 (.force 39 37 (.force 44 40 (.force 15 27 (.force 45 30 (.force 46 47 (.force 42 34 (.force 62 2 (.force 8 59 (.force 11 7 (.force 10 9 (.fork 58 26 50))))))))))))))))))),
    (0x400000, .force 35 3 (.force 33 34 (.force 38 12 (.force 41 44 (.force 37 45 (.force 47 42 (.fork 39 36 43))))))),
    (0x10000000, .force 35 3 (.force 38 12 (.force 44 41 (.force 36 40 (.force 37 39 (.force 42 47 (.fork 34 33 46))))))),
    (0x4000000000, .force 22 28 (.force 20 23 (.force 3 35 (.force 41 60 (.force 1 61 (.force 9 57 (.force 12 6 (.force 13 5 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))))),
    (0x40100000000000, .force 3 35 (.force 22 28 (.force 41 60 (.force 12 38 (.fork 9 6 57))))),
    (0x1000000000000000, .force 38 12 (.force 4 55 (.force 35 3 (.force 44 41 (.force 22 28 (.force 36 40 (.fork 20 23 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000050001 : Winning 29 0x102280000 0x1000000050001 :=
  nodePacked 3 1 false
    [(0xedb6edb6ed92edb6, .force 51 35 (.force 12 38 (.force 9 6 (.force 41 57 (.fork 22 28 60))))),
    (0x240104000001040, .force 17 29 (.force 22 28 (.force 35 51 (.force 33 34 (.force 49 1 (.force 37 13 (.fork 41 45 60))))))),
    (0x1000000010400200, .force 29 17 (.force 51 35 (.force 12 38 (.force 63 46 (.force 23 43 (.force 27 31 (.force 39 15 (.fork 55 7 59)))))))),
    (0x8000800000000, .force 22 28 (.force 41 60 (.force 57 9 (.force 61 1 (.force 49 53 (.force 13 37 (.fork 29 17 45))))))),
    (0x20000000000, .force 17 29 (.force 22 28 (.force 20 23 (.force 51 35 (.force 38 12 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 52 36 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000000410001 : Winning 29 0x102280000 0x1000000410001 :=
  nodePacked 41 1 false
    [(0xddfcdddcdd90ddd4, .force 17 29 (.force 1 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x200000040008, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x2000000220, .force 1 61 (.force 17 29 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x20000000, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 33 17 (.force 35 34 (.force 51 3 (.fork 38 12 44)))))))),
    (0x200000000, .force 29 17 (.force 57 9 (.force 61 1 (.force 49 53 (.fork 13 37 45)))))]
    [1, 13, 17, 49, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_1000002220400,
     True.intro⟩

public theorem win_102280000_1000000810001 : Winning 29 0x102280000 0x1000000810001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xdddcfddcdd5459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x200000000000000, .force 22 28 (.force 3 60 (.force 29 17 (.force 61 1 (.force 45 13 (.force 33 37 (.fork 35 34 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000004010001 : Winning 29 0x102280000 0x1000004010001 :=
  nodePacked 37 1 false
    [(0x220202022002a602, .force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54)))))),
    (0xdddcfddcd9d459dc, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x20, .force 29 17 (.force 13 49 (.force 61 45 (.force 22 28 (.force 20 23 (.force 42 47 (.force 62 2 (.force 60 63 (.fork 41 1 3))))))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.force 22 28 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000008010001 : Winning 29 0x102280000 0x1000008010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 9 57 (.force 22 28 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddcfddcd5d459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000010010001 : Winning 29 0x102280000 0x1000010010001 :=
  nodePacked 41 1 false
    [(0xdddcfddcc8c459dc, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x2000000220, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 51 3 (.fork 38 12 44)))))),
    (0x20000004008400, .force 17 29 (.force 1 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20000000, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 33 17 (.force 35 34 (.force 51 3 (.fork 38 12 44)))))))),
    (0x200000000, .force 61 1 (.force 57 9 (.force 49 53 (.force 13 37 (.fork 29 17 45)))))]
    [1, 13, 17, 20, 24, 49, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260040,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260002,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2270000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_22e0000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260200,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_2260400,
     True.intro⟩

public theorem win_102280000_1000020010001 : Winning 29 0x102280000 0x1000020010001 :=
  nodePacked 38 1 false
    [(0xff0eff8e0c067b0e, .force 4 55 (.force 22 28 (.force 6 54 (.force 7 5 (.force 20 23 (.fork 52 36 37)))))),
    (0x1000050, .force 12 51 (.force 28 22 (.force 44 60 (.force 40 36 (.force 41 35 (.force 42 43 (.force 47 37 (.fork 46 34 45)))))))),
    (0xf00000c0d084a0, .force 51 12 (.force 35 3 (.force 33 34 (.force 41 44 (.force 1 61 (.force 49 17 (.fork 37 13 45))))))),
    (0x10000000, .force 51 12 (.force 35 3 (.force 44 41 (.force 36 40 (.force 37 39 (.force 42 47 (.fork 34 33 46))))))),
    (0x3000000000, .force 4 55 (.force 22 28 (.force 6 54 (.force 5 7 (.force 12 51 (.force 9 3 (.force 1 13 (.fork 41 57 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000040010001 : Winning 29 0x102280000 0x1000040010001 :=
  nodePacked 41 1 false
    [(0x2022002204022422, .force 9 57 (.force 22 28 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddcfddc99d459dc, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x200000000000200, .force 29 17 (.force 1 61 (.force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 63 46 (.fork 23 20 43)))))))),
    (0x8000, .force 17 29 (.force 1 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x20000000, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 33 17 (.force 35 34 (.force 51 3 (.fork 38 12 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000080010001 : Winning 29 0x102280000 0x1000080010001 :=
  nodePacked 41 1 false
    [(0x202200220402a422, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57))))),
    (0xdddcfddc59d459dc, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x200000000000200, .force 29 17 (.force 1 61 (.force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 63 46 (.fork 23 20 43)))))))),
    (0x20000000, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 33 17 (.force 35 34 (.force 51 3 (.fork 38 12 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000200010001 : Winning 29 0x102280000 0x1000200010001 :=
  nodePacked 3 1 false
    [(0xedb6edb4ed96edb6, .force 51 35 (.force 12 38 (.force 9 6 (.force 41 57 (.fork 22 28 60))))),
    (0x48004800000040, .force 22 28 (.force 41 60 (.force 57 9 (.force 61 1 (.force 49 53 (.force 13 37 (.fork 29 17 45))))))),
    (0x1200000010400200, .force 29 17 (.force 51 35 (.force 12 38 (.force 63 46 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15)))))))),
    (0x120000001000, .force 29 17 (.force 51 35 (.force 28 22 (.force 31 30 (.force 23 27 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000400010001 : Winning 29 0x102280000 0x1000400010001 :=
  nodePacked 51 1 false
    [(0xedb6edb2ec86efb6, .force 3 35 (.force 22 28 (.force 60 41 (.force 54 57 (.fork 38 6 12))))),
    (0x200020800000008, .force 22 28 (.force 20 23 (.force 38 12 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 52 36 37))))))),
    (0x104000001040, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37))))))))),
    (0x1000000011100000, .force 17 29 (.force 3 35 (.force 12 38 (.force 9 6 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37)))))))),
    (0x40000000400000, .force 38 12 (.force 35 3 (.force 41 44 (.force 9 57 (.force 1 61 (.force 13 5 (.force 49 37 (.fork 17 29 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1000800010001 : Winning 29 0x102280000 0x1000800010001 :=
  nodePacked 42 1 false
    [(0x220232022006200a, .force 22 28 (.force 20 23 (.force 37 47 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))))),
    (0xdddc4114ddd0dfd4, .force 17 29 (.force 37 47 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))),
    (0x80000000020, .force 59 8 (.force 29 17 (.force 28 22 (.force 31 30 (.force 27 23 (.force 26 24 (.force 10 58 (.force 47 37 (.force 63 15 (.force 51 55 (.fork 12 38 46))))))))))),
    (0x2080e000000000, .force 59 8 (.force 29 17 (.force 28 22 (.force 31 30 (.force 27 23 (.force 26 24 (.force 58 10 (.force 56 57 (.fork 11 41 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1001000010001 : Winning 29 0x102280000 0x1001000010001 :=
  nodePacked 12 1 false
    [(0xece6fc06ec86edb6, .force 22 28 (.force 51 38 (.force 3 35 (.force 41 60 (.fork 9 6 57))))),
    (0x31003e801100248, .force 28 22 (.force 29 17 (.force 30 31 (.force 46 63 (.force 14 62 (.force 15 13 (.fork 60 44 45))))))),
    (0x1000000010400000, .force 29 17 (.force 51 38 (.force 3 35 (.force 63 46 (.force 23 43 (.force 27 31 (.force 55 59 (.fork 39 7 15))))))))]
    [51] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1022a1000_9001020010001),
     True.intro⟩

public theorem win_102280000_1002000010001 : Winning 29 0x102280000 0x1002000010001 :=
  nodePacked 51 1 false
    [(0xedb6ed06e9966db6, .force 12 38 (.force 3 35 (.force 9 6 (.force 41 57 (.fork 22 28 60))))),
    (0x200120800000008, .force 28 22 (.force 29 17 (.force 31 30 (.force 27 23 (.force 12 38 (.force 63 46 (.fork 15 39 47))))))),
    (0x1040009010400240, .force 17 29 (.force 35 3 (.force 33 34 (.force 1 49 (.force 41 61 (.fork 38 12 44)))))),
    (0x4000000000, .force 22 28 (.force 29 17 (.force 3 35 (.force 41 60 (.force 61 1 (.force 9 57 (.force 12 6 (.force 63 46 (.fork 23 20 43)))))))))]
    [12, 15, 26] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104480008_1001040000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104480008_8001040000010001,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104480008_1040000210001,
     True.intro⟩

public theorem win_102280000_1004000010001 : Winning 29 0x102280000 0x1004000010001 :=
  nodePacked 41 1 false
    [(0x202200220000a422, .force 29 17 (.force 9 57 (.force 22 28 (.force 3 60 (.force 12 6 (.force 63 46 (.fork 23 20 43))))))),
    (0xdddcfd9cddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200, .force 1 61 (.force 22 28 (.force 20 23 (.force 17 29 (.force 33 49 (.force 35 34 (.fork 3 51 60))))))),
    (0x20020000, .force 1 61 (.force 9 57 (.force 13 5 (.force 22 28 (.force 3 60 (.force 12 6 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x200000000000000, .force 29 17 (.force 61 1 (.force 45 13 (.force 33 37 (.force 22 28 (.force 3 60 (.fork 35 34 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1008000010001 : Winning 29 0x102280000 0x1008000010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddcfd5cddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1020000010001 : Winning 29 0x102280000 0x1020000010001 :=
  nodePacked 51 1 false
    [(0xef06ed8eec066a0e, .force 22 28 (.force 20 23 (.force 38 12 (.force 6 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))),
    (0x10f00030011085f0, .force 28 22 (.force 3 35 (.force 29 17 (.force 31 30 (.force 23 27 (.force 63 43 (.fork 12 38 46))))))),
    (0x1000, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37))))))))),
    (0x10c00000, .force 29 17 (.force 12 38 (.force 63 46 (.force 59 55 (.force 42 8 (.force 47 37 (.force 15 31 (.force 39 27 (.fork 35 3 43))))))))),
    (0x4000000000, .force 28 22 (.force 29 17 (.force 31 30 (.force 27 23 (.force 15 39 (.force 47 63 (.force 37 42 (.force 13 49 (.force 45 61 (.force 12 14 (.fork 44 46 60))))))))))),
    (0x100000000000, .force 28 22 (.force 29 17 (.force 31 30 (.force 27 23 (.force 15 39 (.force 63 47 (.fork 12 38 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1040000010001 : Winning 29 0x102280000 0x1040000010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xdddcf9dcddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x200000000000000, .force 22 28 (.force 3 60 (.force 29 17 (.force 61 1 (.force 45 13 (.force 33 37 (.fork 35 34 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1080000010001 : Winning 29 0x102280000 0x1080000010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddcf5dcddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x200000000000000, .force 22 28 (.force 3 60 (.force 29 17 (.force 61 1 (.force 45 13 (.force 33 37 (.fork 35 34 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1100000010001 : Winning 29 0x102280000 0x1100000010001 :=
  nodePacked 37 1 false
    [(0x2202020200002202, .force 17 29 (.force 53 5 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.fork 55 38 54))))))),
    (0xdddceddcddd459dc, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x20, .force 29 17 (.force 13 49 (.force 45 61 (.force 33 41 (.force 35 34 (.force 51 3 (.force 47 42 (.force 38 12 (.fork 39 36 43))))))))),
    (0x20028400, .force 5 53 (.force 13 49 (.force 22 28 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.force 22 28 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1200000010001 : Winning 29 0x102280000 0x1200000010001 :=
  nodePacked 41 1 false
    [(0x2022002220022422, .force 22 28 (.force 9 57 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddcdddcddd459dc, .force 17 29 (.force 9 57 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 29 17 (.force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 63 46 (.fork 23 20 43))))))),
    (0x8000, .force 29 17 (.force 57 9 (.force 22 28 (.force 20 23 (.force 60 3 (.force 51 54 (.force 12 38 (.force 63 46 (.fork 61 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1400000010001 : Winning 29 0x102280000 0x1400000010001 :=
  nodePacked 41 1 false
    [(0x202200222402a422, .force 22 28 (.force 3 60 (.force 51 35 (.force 9 57 (.fork 12 6 38))))),
    (0xdddcbddcd9d459dc, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x200, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x200000000000000, .force 22 28 (.force 3 60 (.force 29 17 (.force 61 1 (.force 45 13 (.force 33 37 (.fork 35 34 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_1800000010001 : Winning 29 0x102280000 0x1800000010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 9 57 (.force 22 28 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0xdddc7ddcddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_3000000010001 : Winning 29 0x102280000 0x3000000010001 :=
  nodePacked 51 1 false
    [(0xedf4edb6ec86edb6, .force 12 38 (.force 22 28 (.force 3 35 (.force 9 6 (.fork 41 57 60))))),
    (0x1200120801100208, .force 29 17 (.force 28 22 (.force 31 30 (.force 27 23 (.force 15 39 (.force 12 38 (.fork 63 46 47))))))),
    (0x10400040, .force 29 17 (.force 35 3 (.force 12 38 (.force 63 46 (.force 59 55 (.force 42 8 (.force 47 37 (.force 39 43 (.fork 15 27 31))))))))),
    (0x4000001000, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_5000000010001 : Winning 29 0x102280000 0x5000000010001 :=
  nodePacked 51 1 false
    [(0x2202220e2006200e, .force 22 28 (.force 20 23 (.force 38 12 (.force 4 55 (.force 6 54 (.force 7 5 (.fork 52 36 37))))))),
    (0xddd0cdb0ddd0cff0, .force 17 29 (.force 35 3 (.force 33 34 (.force 1 49 (.force 41 61 (.fork 38 12 44)))))),
    (0x20104000001000, .force 28 22 (.force 29 17 (.force 31 30 (.force 23 27 (.force 3 35 (.force 63 43 (.force 59 55 (.force 47 15 (.fork 42 8 37)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_11000000010001 : Winning 29 0x102280000 0x11000000010001 :=
  nodePacked 60 1 false
    [(0xeda6edb6ec86efb6, .force 22 28 (.force 3 41 (.force 51 35 (.force 54 57 (.fork 38 6 12))))),
    (0x240024801100048, .force 28 22 (.force 29 17 (.force 30 31 (.force 45 15 (.force 61 13 (.force 63 62 (.fork 12 44 46))))))),
    (0x8100000001000, .force 22 28 (.force 41 3 (.force 9 57 (.force 1 61 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))))]
    [22, 28] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104481000_1000002010101,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_104481000_1000010010101,
     True.intro⟩

public theorem win_102280000_21000000010001 : Winning 29 0x102280000 0x21000000010001 :=
  nodePacked 41 1 false
    [(0x2002202220062022, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57))))),
    (0x59dcdddcddd0ddd4, .force 17 29 (.force 1 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x8, .force 17 29 (.force 1 61 (.force 57 9 (.force 33 49 (.force 35 34 (.force 44 38 (.force 40 36 (.force 42 43 (.fork 37 45 47))))))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_800000002220100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_40002220100,
     True.intro⟩

public theorem win_102280000_41000000010001 : Winning 29 0x102280000 0x41000000010001 :=
  nodePacked 41 1 false
    [(0x200220222406a022, .force 9 57 (.force 22 28 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xddbcdddcd9d05dd4, .force 17 29 (.force 1 61 (.force 49 33 (.force 13 37 (.fork 9 5 57))))),
    (0x8, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 29 17 (.force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_81000000010001 : Winning 29 0x102280000 0x81000000010001 :=
  nodePacked 41 1 false
    [(0x202200222002a422, .force 22 28 (.force 9 57 (.force 3 60 (.force 51 35 (.fork 12 6 38))))),
    (0xdd5cfddcddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_201000000010001 : Winning 29 0x102280000 0x201000000010001 :=
  nodePacked 37 1 false
    [(0xc220620022202, .force 5 53 (.force 22 28 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xddd0ddd8ddd4dddc, .force 29 17 (.force 13 49 (.force 61 45 (.force 1 41 (.fork 5 9 53))))),
    (0x20, .force 29 17 (.force 13 49 (.force 61 45 (.force 22 28 (.force 20 23 (.force 42 47 (.force 62 2 (.force 60 63 (.fork 41 1 3))))))))),
    (0x2002000000000000, .force 47 42 (.force 22 28 (.force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))))),
    (0x20000000000000, .force 17 29 (.force 49 13 (.force 33 1 (.force 35 34 (.force 3 51 (.force 22 28 (.fork 41 45 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_401000000010001 : Winning 29 0x102280000 0x401000000010001 :=
  nodePacked 41 1 false
    [(0x2002202620022006, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57))))),
    (0x8000000000008, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x59d4ddd8ddd4ddf0, .force 29 17 (.force 61 1 (.force 13 45 (.force 57 9 (.fork 49 37 53))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_800000002220100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_800040002220000,
     True.intro⟩

public theorem win_102280000_801000000010001 : Winning 29 0x102280000 0x801000000010001 :=
  nodePacked 41 1 false
    [(0x242200222002a422, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.fork 9 6 57))))),
    (0xd0dcfddcddd459dc, .force 9 57 (.force 17 29 (.force 1 61 (.force 13 5 (.fork 49 33 37))))),
    (0x200000000000200, .force 22 28 (.force 3 60 (.force 51 35 (.force 12 38 (.force 29 17 (.force 63 46 (.fork 23 20 43))))))),
    (0x100000000000000, .force 29 17 (.force 61 1 (.force 13 45 (.force 57 9 (.fork 49 37 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_2001000000010001 : Winning 29 0x102280000 0x2001000000010001 :=
  nodePacked 38 1 false
    [(0xcdb6fda6ec86eea6, .force 51 12 (.force 3 35 (.force 22 28 (.force 60 41 (.fork 54 6 57))))),
    (0x1208020801001108, .force 17 29 (.force 4 55 (.force 22 28 (.force 20 23 (.force 6 54 (.force 7 5 (.fork 52 36 37))))))),
    (0x50, .force 17 29 (.force 12 51 (.force 28 22 (.force 44 60 (.force 41 35 (.force 40 36 (.force 42 43 (.force 46 34 (.fork 47 37 45))))))))),
    (0x40000000500000, .force 51 12 (.force 35 3 (.force 33 34 (.force 41 44 (.force 37 45 (.force 47 42 (.fork 39 36 43))))))),
    (0x10000000, .force 51 12 (.force 35 3 (.force 44 41 (.force 36 40 (.force 37 39 (.force 42 47 (.fork 34 33 46))))))),
    (0x1000000000, .force 17 29 (.force 22 28 (.force 54 6 (.force 55 4 (.force 52 53 (.force 7 37 (.fork 23 20 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_4001000000010001 : Winning 29 0x102280000 0x4001000000010001 :=
  nodePacked 37 1 false
    [(0x220202020000a602, .force 17 29 (.force 5 53 (.force 22 28 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0x9ddcfddcddd459dc, .force 17 29 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x20, .force 29 17 (.force 13 49 (.force 45 61 (.force 33 41 (.force 35 34 (.force 51 3 (.force 12 38 (.force 47 42 (.fork 46 44 63))))))))),
    (0x20000020020000, .force 47 42 (.force 22 28 (.force 20 23 (.force 52 7 (.force 36 4 (.force 44 40 (.force 45 46 (.force 41 33 (.fork 38 35 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280000_8001000000010001 : Winning 29 0x102280000 0x8001000000010001 :=
  nodePacked 41 1 false
    [(0x2202620022006, .force 9 57 (.force 22 28 (.force 3 60 (.force 12 6 (.fork 51 35 38))))),
    (0x8000000000008, .force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))),
    (0x59d4ddd8ddd4ddf0, .force 29 17 (.force 61 1 (.force 13 45 (.force 57 9 (.fork 49 37 53))))),
    (0x200, .force 17 29 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.fork 51 3 12)))))),
    (0x200000000000000, .force 29 17 (.force 22 28 (.force 3 60 (.force 61 1 (.force 45 13 (.force 33 37 (.fork 35 34 51))))))),
    (0x2000000000000000, .force 29 17 (.force 9 57 (.force 28 22 (.force 31 30 (.force 27 23 (.force 26 24 (.force 11 56 (.force 8 10 (.fork 59 42 43)))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_40002220100,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_220008009_800040002220000,
     True.intro⟩

public theorem win_102410000_842000080000 : Winning 29 0x102410000 0x842000080000 :=
  nodePacked 21 0 false
    [(0xffff7bde6006ffff, .force 20 23 (.force 24 28 (.fork 26 27 31))),
    (0x88900000, .force 17 29 (.force 0 48 (.force 51 34 (.force 38 12 (.force 55 4 (.force 63 59 (.force 54 6 (.force 52 53 (.force 60 57 (.force 61 62 (.fork 41 1 3))))))))))),
    (0x11000000, .force 17 29 (.force 20 23 (.force 0 48 (.force 51 34 (.force 60 40 (.force 54 57 (.fork 38 6 12))))))),
    (0x4000000, .force 17 29 (.force 20 23 (.force 24 28 (.force 48 0 (.force 12 36 (.force 38 51 (.force 6 54 (.force 3 9 (.force 33 18 (.force 1 49 (.fork 41 60 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104008800_2e00000000 : Winning 29 0x104008800 0x2e00000000 :=
  nodePacked 42 0 false
    [(0x8021200080210021, .force 41 56 (.force 10 58 (.force 8 9 (.force 43 40 (.fork 59 25 27))))),
    (0x7bded9d07bde73de, .force 10 58 (.force 0 5 (.force 21 63 (.fork 16 31 48)))),
    (0x400000000000400, .force 41 56 (.force 43 40 (.force 3 7 (.force 63 23 (.force 31 47 (.fork 21 0 16))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym51 (by decide +kernel) (by decide +kernel) win_204008408_1000d00000001,
     True.intro⟩

public theorem win_104008800_1000e00000000 : Winning 29 0x104008800 0x1000e00000000 :=
  nodePacked 0 1 false
    [(0x7bde7bd07bdb73d6, .force 10 5 (.force 42 58 (.force 63 21 (.fork 47 31 37)))),
    (0x420, .force 3 7 (.force 1 2 (.force 41 56 (.force 21 61 (.force 31 16 (.fork 63 42 47)))))),
    (0x8420842080240000, .force 3 7 (.force 2 1 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104008801_1000e00000008,
     True.intro⟩

public theorem win_182400000_842000010000 : Winning 29 0x182400000 0x842000010000 :=
  nodePacked 21 0 false
    [(0x8cef08ce64068cef, .force 19 28 (.fork 23 20 27)),
    (0x7310731009907310, .force 28 19 (.fork 29 17 30))]
    [19, 28] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     True.intro⟩

public theorem win_182400000_842000080000 : Winning 29 0x182400000 0x842000080000 :=
  nodePacked 21 0 false
    [(0xffff7bde0990ffff, .force 29 17 (.force 30 28 (.fork 26 16 18))),
    (0x40060000, .force 16 26 (.force 20 23 (.force 24 28 (.force 48 0 (.force 36 12 (.force 4 52 (.force 38 55 (.force 44 40 (.force 41 35 (.force 1 61 (.force 9 57 (.force 5 13 (.fork 6 7 54)))))))))))))]
    [16, 26, 28, 29] (by decide +kernel)
    ⟨moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182620000_842020090000),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182600000_842010080000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182600000_842010800000,
     True.intro⟩

public theorem win_182400000_842000200000 : Winning 29 0x182400000 0x842000200000 :=
  nodePacked 26 0 false
    [(0xccf08ce09838cce, .force 28 19 (.fork 30 18 29)),
    (0x7310731060147310, .force 19 28 (.fork 27 24 23))]
    [0, 5, 19, 28, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_1842004000000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_400842004000000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_182600000_842004080000,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_842004000400,
     transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_182600000_842004008000,
     True.intro⟩

public theorem win_202400008_1048004000000000 : Winning 29 0x202400008 0x1048004000000000 :=
  nodePacked 57 0 false
    [(0xeda2dd9df9bb3577, .force 48 18 (.force 41 9 (.force 37 45 (.force 15 26 (.fork 7 11 52))))),
    (0x15000004044880, .force 41 9 (.force 37 45 (.force 49 13 (.force 1 17 (.fork 61 21 53))))),
    (0x22000000200, .force 18 48 (.force 26 30 (.force 27 24 (.force 19 28 (.force 31 23 (.fork 16 17 21)))))),
    (0x200000008000, .force 18 48 (.force 19 28 (.force 17 16 (.force 41 9 (.force 21 29 (.fork 1 49 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400002_60000002004 : Winning 29 0x2002400002 0x60000002004 :=
  nodePacked 26 0 false
    [(0xfffff0df2000dff9, .force 27 24 (.force 18 30 (.force 19 28 (.force 31 23 (.fork 16 17 21))))),
    (0xc0b70000, .force 7 52 (.force 15 48 (.force 3 11 (.force 19 28 (.force 51 35 (.fork 27 24 39)))))),
    (0x19080000, .force 18 30 (.force 7 52 (.force 48 15 (.force 33 3 (.force 17 49 (.force 21 29 (.force 31 16 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400002_70000002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006400002_e0000002004,
     True.intro⟩

public theorem win_2002400002_60000002008 : Winning 29 0x2002400002 0x60000002008 :=
  nodePacked 23 0 false
    [(0xff4ff00ffd0fdf05, .force 7 52 (.force 21 20 (.force 5 53 (.force 55 39 (.fork 4 6 38))))),
    (0xb000d0000000f0, .force 19 28 (.force 21 20 (.force 17 29 (.force 31 27 (.fork 16 18 26))))),
    (0x300000, .force 7 52 (.force 19 28 (.force 27 31 (.force 39 55 (.force 15 51 (.fork 26 24 48))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c00002_70000002008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002c00002_e0000002008,
     True.intro⟩

public theorem win_2002400002_60000003000 : Winning 29 0x2002400002 0x60000003000 :=
  nodePacked 38 0 false
    [(0xff0ff00ffd8f0d05, .force 36 39 (.force 54 6 (.force 52 7 (.force 55 53 (.fork 4 20 21))))),
    (0x20000000000208, .force 6 54 (.force 39 36 (.force 7 52 (.force 55 23 (.fork 4 5 21))))),
    (0x200060, .force 19 28 (.force 7 52 (.force 39 36 (.force 23 55 (.force 27 31 (.force 15 51 (.fork 26 24 48))))))),
    (0x100000, .force 6 54 (.force 7 52 (.force 4 5 (.force 39 36 (.fork 55 21 23))))),
    (0x1000000000, .force 19 28 (.force 6 54 (.force 7 52 (.force 4 5 (.force 55 21 (.force 23 39 (.force 27 31 (.force 26 24 (.force 48 15 (.force 14 50 (.force 2 10 (.force 0 3 (.force 16 32 (.fork 18 17 30)))))))))))))),
    (0x40000000000000, .force 36 39 (.force 52 7 (.force 20 4 (.force 28 19 (.force 24 16 (.force 26 27 (.force 18 30 (.force 50 14 (.force 15 48 (.force 2 34 (.force 0 3 (.force 5 10 (.fork 21 23 53)))))))))))))]
    [4, 7, 14, 15, 39, 40, 43, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3060000010000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3060000080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_7060000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_b060000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3060008000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3070000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_30e0000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3060010000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2006400002_3060080000000,
     True.intro⟩

public theorem win_2002400002_70000000004 : Winning 29 0x2002400002 0x70000000004 :=
  nodePacked 43 0 false
    [(0xd505a002fd0f8901, .force 7 52 (.force 13 49 (.force 5 9 (.force 21 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))),
    (0x2000000000a00408, .force 19 28 (.force 49 13 (.force 17 33 (.force 18 16 (.force 26 30 (.force 48 15 (.force 51 50 (.force 24 27 (.fork 12 36 38))))))))),
    (0xaf850d9000052f0, .force 19 28 (.force 49 13 (.force 17 33 (.force 21 29 (.force 16 18 (.force 31 26 (.fork 23 20 27))))))),
    (0x400000000, .force 7 52 (.force 13 49 (.force 5 9 (.force 6 4 (.force 38 54 (.force 12 51 (.force 15 14 (.force 36 39 (.fork 48 24 26))))))))),
    (0x100000, .force 19 28 (.force 7 52 (.force 49 13 (.force 17 33 (.force 21 29 (.force 5 53 (.force 16 18 (.force 31 26 (.force 23 27 (.force 55 39 (.fork 4 6 38)))))))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2082400400_400840004080000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2082400400_400840004080000,
     True.intro⟩

end TicTacToe.Qubic
