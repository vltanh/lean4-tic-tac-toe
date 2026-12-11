module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200401_8000004010000 : Winning 30 0x200401 0x8000004010000 :=
  nodePacked 22 1 false
    [(0xf0000f000000000a, .force 23 20 (.force 5 15 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0xff7f0fffb0efbf4, .force 63 42 (.force 20 23 (.force 60 40 (.force 61 62 (.fork 41 1 3))))),
    (0x900000, .force 42 63 (.force 5 15 (.force 37 53 (.force 7 52 (.force 2 62 (.fork 6 4 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_40000004010000 : Winning 30 0x200401 0x40000004010000 :=
  nodePacked 12 1 false
    [(0xea6e, .force 42 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x110, .force 15 5 (.force 14 13 (.force 63 42 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62))))))),
    (0xffbffffffbde0080, .force 15 5 (.force 14 13 (.force 6 2 (.force 9 3 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_80000004010000 : Winning 30 0x200401 0x80000004010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 15 5 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4f7ff1fffb0efbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000d00000, .force 1 2 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_400000000500000 : Winning 30 0x200401 0x400000000500000 :=
  nodePacked 12 1 false
    [(0x7377bbbfdd8deaee, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 15 5 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x8888444022020000, .force 4 8 (.force 5 15 (.force 6 7 (.force 3 9 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_400000000c00000 : Winning 30 0x200401 0x400000000c00000 :=
  nodePacked 12 1 false
    [(0xfbffffffff1f0002, .force 15 5 (.force 8 4 (.force 9 11 (.force 14 13 (.fork 6 2 3))))),
    (0xea6c, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x190, .force 15 5 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_400000004010000 : Winning 30 0x200401 0x400000004010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 43 23 (.force 15 5 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x4bfff1fffb0efbf0, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0xb0000e0000d00000, .force 15 5 (.force 11 7 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_800000004010000 : Winning 30 0x200401 0x800000004010000 :=
  nodePacked 3 1 false
    [(0x6, .force 63 42 (.force 23 43 (.force 15 5 (.force 31 47 (.force 27 19 (.force 39 51 (.fork 7 11 55))))))),
    (0x100200000bb70, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf7feffdffbde4080, .force 1 2 (.force 5 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401_8000000000500000 : Winning 30 0x200401 0x8000000000500000 :=
  nodePacked 2 1 false
    [(0x2, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 9 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))),
    (0x20000808, .force 14 6 (.force 15 5 (.force 12 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))),
    (0x7fffbfffdf8f2010, .force 6 14 (.force 3 1 (.force 9 12 (.force 15 5 (.fork 11 7 8))))),
    (0x400000005140, .force 1 3 (.force 5 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))),
    (0x8080, .force 6 14 (.force 3 1 (.force 12 9 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))),
    (0x200, .force 5 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 3 1 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200405_8000000000500020,
     True.intro⟩

public theorem win_200401_8000000000c00000 : Winning 30 0x200401 0x8000000000c00000 :=
  nodePacked 3 1 false
    [(0x51d0, .force 1 2 (.force 5 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x2200, .force 1 2 (.force 15 5 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x7fffffffff1f0800, .force 2 1 (.force 6 14 (.force 12 9 (.force 4 8 (.fork 5 7 15))))),
    (0x8000, .force 2 1 (.force 6 14 (.force 12 9 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))]
    [1, 2, 5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8000000000c00002,
     moveForcesPacked 15 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208409_8000000000c00024),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200409_8000000000c00020,
     True.intro⟩

public theorem win_200401_8000000004010000 : Winning 30 0x200401 0x8000000004010000 :=
  nodePacked 22 1 false
    [(0x7b0a7f1f7b0e3b0e, .force 5 15 (.force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0x10, .force 15 5 (.force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))))),
    (0x1802080008020, .force 20 23 (.force 60 40 (.force 3 41 (.force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))))),
    (0x40, .force 5 15 (.force 20 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 8 12 (.force 55 38 (.force 60 40 (.force 3 41 (.force 1 2 (.fork 9 11 13))))))))))),
    (0x4f400c000004080, .force 5 15 (.force 20 23 (.force 60 40 (.force 3 41 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))))),
    (0x100000, .force 5 15 (.force 37 53 (.force 7 52 (.force 4 6 (.force 8 12 (.force 9 11 (.force 13 1 (.force 25 49 (.force 28 19 (.force 42 59 (.force 47 32 (.force 55 38 (.force 39 23 (.force 43 35 (.fork 41 40 57))))))))))))))),
    (0x800000, .force 5 15 (.force 37 53 (.force 7 52 (.force 6 4 (.force 2 14 (.force 3 1 (.force 12 9 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000000401 : Winning 30 0x2004000020 0x40000000401 :=
  nodePacked 38 1 false
    [(0xef4ffa0ffb0ffb0e, .force 21 53 (.force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0x10b0010000d000d0, .force 36 39 (.force 48 15 (.force 12 24 (.force 51 25 (.fork 50 14 49))))),
    (0x9000000000, .force 14 50 (.force 15 48 (.force 21 53 (.force 4 55 (.force 7 6 (.force 11 3 (.force 41 56 (.force 1 61 (.fork 13 9 12)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40000200021,
     True.intro⟩

public theorem win_2004000020_40000000402 : Winning 30 0x2004000020 0x40000000402 :=
  nodePacked 22 0 false
    [(0xff4ffb0ffb0ffb0d, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xa000d000b00050, .force 15 48 (.force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x10000000000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000000404 : Winning 30 0x2004000020 0x40000000404 :=
  nodePacked 22 0 false
    [(0xff4ffb0ffb0fbb0b, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xa000d000b00010, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x10000000000080, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240000_20200020002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240000_2020200000002,
     True.intro⟩

public theorem win_2004000020_40000000408 : Winning 30 0x2004000020 0x40000000408 :=
  nodePacked 25 0 false
    [(0xdfddd9ddd9ddd9d5, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020220220220202, .force 49 13 (.force 24 27 (.force 48 15 (.force 51 50 (.fork 12 36 38))))),
    (0x2000000002000, .force 27 24 (.force 21 53 (.force 29 17 (.force 31 16 (.force 28 30 (.fork 19 22 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000000480 : Winning 30 0x2004000020 0x40000000480 :=
  nodePacked 25 0 false
    [(0xdfddd9ddd9ddd95d, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020220220220202, .force 49 13 (.force 24 27 (.force 48 15 (.force 51 50 (.fork 12 36 38))))),
    (0x2000000002000, .force 24 27 (.force 21 53 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000000c00 : Winning 30 0x2004000020 0x40000000c00 :=
  nodePacked 25 0 false
    [(0xdfddd9ddd9ddd0dd, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020220220220002, .force 27 24 (.force 13 49 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0x2000000002000, .force 27 24 (.force 21 53 (.force 31 16 (.force 19 23 (.force 29 17 (.fork 28 22 30))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004240000_2020200000002,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004240000_2020200020000,
     True.intro⟩

public theorem win_2004000020_40000020400 : Winning 30 0x2004000020 0x40000020400 :=
  nodePacked 22 0 false
    [(0xff4ffb0ffb0dfb0f, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xa000d000b00050, .force 52 7 (.force 18 30 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x10000000000080, .force 21 53 (.force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000040400 : Winning 30 0x2004000020 0x40000040400 :=
  nodePacked 25 0 false
    [(0xfff0fb0ff0fb4bdf, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0xd00d009009000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000000002000, .force 21 53 (.force 29 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40000200400 : Winning 30 0x2004000020 0x40000200400 :=
  nodePacked 38 0 false
    [(0x7ff0fb0ff1df0bde, .force 14 50 (.force 15 48 (.force 12 13 (.force 39 36 (.fork 51 25 27))))),
    (0x2000, .force 36 39 (.force 48 15 (.force 12 24 (.force 50 14 (.fork 51 25 49))))),
    (0x8000000, .force 36 39 (.force 50 14 (.force 48 15 (.force 51 49 (.fork 12 24 25))))),
    (0x6000000000000, .force 15 48 (.force 39 36 (.force 51 27 (.force 12 25 (.force 13 14 (.force 9 1 (.force 6 3 (.force 7 4 (.fork 22 52 54)))))))))]
    [0, 12, 14, 15, 25, 36, 39, 48, 51, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40000200021,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40000200028,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_400002000a0,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40000208020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_60000200020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40000240020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_40040200020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_1040000200020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_1000040000200020,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004400400_8000040000200020,
     True.intro⟩

public theorem win_2004000020_40000800400 : Winning 30 0x2004000020 0x40000800400 :=
  nodePacked 25 0 false
    [(0xdfddd9ddd95dd9dd, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020220220220202, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0x2000000002000, .force 24 27 (.force 21 53 (.force 17 29 (.force 16 31 (.force 19 18 (.fork 28 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40008000400 : Winning 30 0x2004000020 0x40008000400 :=
  nodePacked 22 0 false
    [(0xefeed9ddb3bb7357, .force 15 48 (.force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x1001220240048808, .force 21 53 (.force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))),
    (0x10000000000080, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40100000400 : Winning 30 0x2004000020 0x40100000400 :=
  nodePacked 22 0 false
    [(0xff4ffb0efb0ffb0f, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xa000d000b00050, .force 52 7 (.force 18 30 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x10000000000080, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40200000400 : Winning 30 0x2004000020 0x40200000400 :=
  nodePacked 25 0 false
    [(0xfff0fb0df0ff4bdf, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0xd00d009009000, .force 21 53 (.force 29 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x2000000002000, .force 24 27 (.force 21 53 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40400000400 : Winning 30 0x2004000020 0x40400000400 :=
  nodePacked 38 0 false
    [(0xff4ffb0bfb0ffb0f, .force 36 39 (.force 21 53 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0xb0000000f000d0, .force 15 48 (.force 39 36 (.force 51 27 (.force 12 25 (.fork 14 13 50))))),
    (0x9000000000, .force 14 50 (.force 15 48 (.force 12 13 (.force 21 53 (.force 31 16 (.force 51 25 (.force 55 4 (.fork 63 47 59))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40800000400 : Winning 30 0x2004000020 0x40800000400 :=
  nodePacked 25 0 false
    [(0xfff0fb07f0ff4bdf, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0xd00d009009000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000000002000, .force 24 27 (.force 21 53 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_44000000400 : Winning 30 0x2004000020 0x44000000400 :=
  nodePacked 41 0 false
    [(0xeeee9999bbbf7357, .force 11 56 (.force 15 48 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0x1111000040408888, .force 33 45 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 21 53 (.force 31 16 (.force 60 22 (.force 61 1 (.fork 63 47 62))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004400400_2220020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004400400_22200020,
     True.intro⟩

public theorem win_2004000020_48000000400 : Winning 30 0x2004000020 0x48000000400 :=
  nodePacked 25 0 false
    [(0xdfddd95dd9ddd9dd, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020220220220202, .force 24 27 (.force 49 13 (.force 48 15 (.force 51 50 (.fork 12 36 38))))),
    (0x2000000002000, .force 27 24 (.force 21 53 (.force 29 17 (.force 31 16 (.force 28 30 (.fork 19 22 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_840000000400 : Winning 30 0x2004000020 0x840000000400 :=
  nodePacked 22 0 false
    [(0xeeee59dfbbbb7057, .force 15 48 (.force 7 52 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x1101220040048b08, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x10000000000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_2040000000400 : Winning 30 0x2004000020 0x2040000000400 :=
  nodePacked 22 0 false
    [(0xeeecf9ddbbbb7357, .force 52 7 (.force 18 30 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x1101020240048808, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x10000000000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_4040000000400 : Winning 30 0x2004000020 0x4040000000400 :=
  nodePacked 25 0 false
    [(0xfff0fb0ff0ff0bdf, .force 27 24 (.force 13 49 (.force 15 48 (.force 51 39 (.fork 12 14 38))))),
    (0xd00900d000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0xb000000002000, .force 27 24 (.force 21 53 (.force 31 16 (.force 19 23 (.force 29 17 (.fork 28 22 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_8040000000400 : Winning 30 0x2004000020 0x8040000000400 :=
  nodePacked 22 0 false
    [(0xff07fb1ffb0fbb0b, .force 7 52 (.force 4 6 (.force 21 53 (.force 23 20 (.fork 55 38 39))))),
    (0xe000c000b04054, .force 15 48 (.force 30 18 (.force 60 45 (.force 7 52 (.fork 3 11 41))))),
    (0x10000000000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_40040000000400 : Winning 30 0x2004000020 0x40040000000400 :=
  nodePacked 25 0 false
    [(0xffb4fb0ff0ff0bdf, .force 15 48 (.force 27 24 (.force 51 39 (.force 13 49 (.fork 12 14 38))))),
    (0x900d00900d000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000000002000, .force 27 24 (.force 21 53 (.force 29 17 (.force 31 16 (.force 28 30 (.fork 19 22 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000020_80040000000400 : Winning 30 0x2004000020 0x80040000000400 :=
  nodePacked 25 0 false
    [(0xff70fb0ff0ff4bdf, .force 24 27 (.force 48 15 (.force 12 36 (.force 49 13 (.fork 51 38 50))))),
    (0xd00d009009000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000000002000, .force 27 24 (.force 21 53 (.force 29 17 (.force 31 16 (.force 28 30 (.fork 19 22 23))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
