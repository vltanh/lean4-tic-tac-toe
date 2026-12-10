module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004000028_40000008480 : Winning 29 0x2004000028 0x40000008480 :=
  nodePacked 41 0 false
    [(0xeffed9ddbbbb7b57, .force 33 45 (.force 18 48 (.fork 22 30 60))),
    (0x1001000040440000, .force 21 53 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x200200000000, .force 22 60 (.force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_40100008400 : Winning 29 0x2004000028 0x40100008400 :=
  nodePacked 22 0 false
    [(0x1001220240050001, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xeffed9dcbbba7bd6, .force 18 30 (.force 33 48 (.fork 41 45 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_40200008400 : Winning 29 0x2004000028 0x40200008400 :=
  nodePacked 22 0 false
    [(0xff0ffb1dfb0f3b03, .force 7 52 (.force 4 6 (.force 21 53 (.force 23 20 (.fork 55 38 39))))),
    (0xd000c0000040d4, .force 21 53 (.force 18 30 (.force 16 31 (.force 20 23 (.force 28 24 (.fork 19 17 25)))))),
    (0x100000, .force 7 52 (.force 21 53 (.force 16 31 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))),
    (0x20000000a00000, .force 41 60 (.force 56 11 (.force 7 52 (.force 6 4 (.force 9 12 (.force 13 1 (.fork 25 49 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_240000008400 : Winning 29 0x2004000028 0x240000008400 :=
  nodePacked 22 0 false
    [(0xeeeed0ddbbbb7b57, .force 18 30 (.force 60 41 (.force 48 33 (.fork 52 7 56)))),
    (0x11110b0200000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))),
    (0x40040000, .force 60 41 (.force 7 52 (.force 4 6 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_840000008400 : Winning 29 0x2004000028 0x840000008400 :=
  nodePacked 63 0 false
    [(0x6ace59ddbb9b7b57, .force 53 21 (.force 48 58 (.force 18 33 (.force 22 30 (.force 52 7 (.fork 60 41 56)))))),
    (0x10000000400080, .force 23 43 (.force 21 53 (.force 31 16 (.force 27 19 (.force 25 24 (.force 13 49 (.force 9 1 (.force 12 6 (.fork 29 17 46))))))))),
    (0x1501200240040000, .force 23 43 (.force 21 53 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x20000000000, .force 53 21 (.force 48 58 (.force 18 33 (.force 22 30 (.force 7 52 (.force 6 4 (.force 12 9 (.force 36 24 (.fork 38 39 54)))))))))]
    [21, 53] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c001008_c00200c000,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200c001008_c00100c000,
     True.intro⟩

public theorem win_2004000028_1040000000440 : Winning 29 0x2004000028 0x1040000000440 :=
  nodePacked 22 0 false
    [(0xeeeef9dffbbf3313, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x1110020000008880, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240001_20200028002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240001_2020200028000,
     True.intro⟩

public theorem win_2004000028_1040000000480 : Winning 29 0x2004000028 0x1040000000480 :=
  nodePacked 25 0 false
    [(0xfff0fb9df9fd0915, .force 13 49 (.force 9 1 (.force 12 6 (.force 14 15 (.fork 38 50 51))))),
    (0xe00420000f242, .force 24 27 (.force 21 53 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22)))))),
    (0x20000, .force 21 53 (.force 27 24 (.force 31 16 (.force 19 23 (.force 51 35 (.force 39 15 (.fork 38 12 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_1040100000400 : Winning 29 0x2004000028 0x1040100000400 :=
  nodePacked 22 0 false
    [(0xeeeef9defbbe7356, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x1110020000008880, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [0, 16] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240001_20200008808,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004240001_20200008880,
     True.intro⟩

public theorem win_2004000028_1040200000400 : Winning 29 0x2004000028 0x1040200000400 :=
  nodePacked 22 0 false
    [(0xeeeef9ddfbbf7357, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x1110020000008880, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_1240000000400 : Winning 29 0x2004000028 0x1240000000400 :=
  nodePacked 22 0 false
    [(0xeeeed9dfbbbf7357, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0x1110000000000080, .force 30 18 (.force 21 53 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))),
    (0x20040008800, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000028_1840000000400 : Winning 29 0x2004000028 0x1840000000400 :=
  nodePacked 41 0 false
    [(0x6eee79df7bbf7357, .force 11 56 (.force 7 15 (.fork 22 52 60))),
    (0x1110000000408880, .force 33 45 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x8000000080000000, .force 11 56 (.force 15 7 (.force 45 33 (.fork 60 22 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008020_1028000000400 : Winning 29 0x2004008020 0x1028000000400 :=
  nodePacked 22 0 false
    [(0x7b5efd5f08007b5f, .force 18 30 (.force 21 53 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0x80000000100080, .force 21 53 (.force 30 18 (.force 31 16 (.force 60 45 (.force 63 47 (.force 62 61 (.fork 42 0 2))))))),
    (0x80000000f3af0000, .force 7 52 (.force 6 4 (.force 38 54 (.force 14 50 (.force 12 13 (.fork 3 9 11)))))),
    (0x420000000000000, .force 7 52 (.force 3 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 25 49 (.force 19 28 (.force 30 18 (.force 51 35 (.force 60 45 (.fork 54 38 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008020_1048400000000 : Winning 29 0x2004008020 0x1048400000000 :=
  nodePacked 38 0 false
    [(0xd0000000800491, .force 14 50 (.force 13 12 (.force 1 9 (.force 21 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))),
    (0x730afb1bf95f004e, .force 0 10 (.force 21 53 (.force 4 55 (.force 12 8 (.fork 14 13 50))))),
    (0x800000002003b00, .force 10 0 (.force 14 50 (.force 21 53 (.force 4 55 (.fork 6 2 7))))),
    (0x4000000004000, .force 10 0 (.force 21 53 (.force 4 55 (.force 7 6 (.force 11 3 (.force 9 8 (.force 41 56 (.fork 1 13 61)))))))),
    (0x8420000000200000, .force 0 10 (.force 14 50 (.force 12 13 (.force 4 8 (.force 7 6 (.force 11 3 (.force 41 56 (.force 44 35 (.force 22 52 (.force 60 28 (.fork 45 30 33)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008020_1068000000000 : Winning 29 0x2004008020 0x1068000000000 :=
  nodePacked 38 0 false
    [(0x1, .force 14 50 (.force 12 13 (.force 21 53 (.force 4 55 (.force 7 6 (.force 3 11 (.force 16 31 (.force 52 22 (.force 20 36 (.force 24 28 (.fork 25 27 51))))))))))),
    (0x730af01ff95f004e, .force 0 10 (.force 21 53 (.force 4 55 (.force 12 8 (.fork 14 13 50))))),
    (0x80000000800490, .force 21 53 (.force 31 16 (.force 63 47 (.force 14 50 (.force 12 13 (.force 29 46 (.fork 25 17 51))))))),
    (0xc50000002003b00, .force 10 0 (.force 14 50 (.force 6 2 (.force 4 7 (.fork 21 53 55))))),
    (0x4000, .force 0 10 (.force 21 53 (.force 4 55 (.force 12 8 (.force 25 51 (.force 24 27 (.force 29 17 (.force 31 16 (.fork 63 46 47))))))))),
    (0x8020000000200000, .force 0 10 (.force 14 50 (.force 12 13 (.force 4 8 (.force 6 7 (.force 22 54 (.force 30 18 (.force 60 45 (.force 40 20 (.force 28 44 (.fork 25 19 51))))))))))),
    (0x4000000000000, .force 0 10 (.force 21 53 (.force 4 55 (.force 12 8 (.force 13 14 (.fork 25 49 51))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004408400_1000042220000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004408400_1000062200000,
     True.intro⟩

public theorem win_2004008020_10c0000000100 : Winning 29 0x2004008020 0x10c0000000100 :=
  nodePacked 41 0 false
    [(0xe6eed0ddb8bf7657, .force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x1110010041400888, .force 33 45 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x200200000000, .force 0 10 (.force 11 56 (.force 3 7 (.force 21 53 (.fork 1 2 61)))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004408400_1004000a00010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004408400_81000000a00010,
     True.intro⟩

public theorem win_2004008020_10c0000000400 : Winning 29 0x2004008020 0x10c0000000400 :=
  nodePacked 41 0 false
    [(0xeeeed1ddbbbf7357, .force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x1110000040400888, .force 33 45 (.force 21 53 (.force 1 61 (.force 49 17 (.fork 13 9 25))))),
    (0x200200000000, .force 11 56 (.force 3 7 (.force 21 53 (.force 31 16 (.force 60 22 (.force 61 1 (.fork 63 47 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008020_10c0002000000 : Winning 29 0x2004008020 0x10c0002000000 :=
  nodePacked 41 0 false
    [(0xe6eed1ddb9bf7657, .force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x1010000240400088, .force 10 0 (.force 21 53 (.force 1 61 (.force 9 13 (.fork 11 8 56))))),
    (0x100200000000800, .force 21 53 (.force 31 16 (.force 63 47 (.force 61 1 (.force 60 62 (.force 22 3 (.force 20 23 (.fork 0 10 40))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004408400_1004000a00010,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004408400_81004000a00000,
     True.intro⟩

public theorem win_2004008020_801000002000400 : Winning 29 0x2004008020 0x801000002000400 :=
  nodePacked 11 0 false
    [(0xe0eed9ddb9bf7257, .force 3 7 (.force 41 56 (.force 45 33 (.fork 60 22 30)))),
    (0x400088, .force 41 56 (.force 21 53 (.force 31 16 (.force 61 1 (.force 63 47 (.force 60 62 (.fork 45 30 33))))))),
    (0x700200040000000, .force 7 3 (.force 4 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55)))))),
    (0x10000200000000, .force 3 7 (.force 41 56 (.force 60 22 (.force 21 53 (.force 31 16 (.force 61 1 (.fork 63 47 62))))))),
    (0x1000020000000000, .force 7 3 (.force 4 6 (.force 21 53 (.force 38 55 (.force 14 50 (.force 36 39 (.fork 52 20 22)))))))]
    [8, 42] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004008480_81004000000030,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004008480_81004000200020,
     True.intro⟩

public theorem win_2004008020_801040000000400 : Winning 29 0x2004008020 0x801040000000400 :=
  nodePacked 25 0 false
    [(0xf7f4fb0ff0ff0bdf, .force 27 24 (.force 13 49 (.force 51 39 (.fork 12 14 38)))),
    (0xd009005000, .force 21 53 (.force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0xa000000002000, .force 24 27 (.force 21 53 (.force 16 31 (.force 28 20 (.force 17 29 (.fork 19 18 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008040_10000020000a0 : Winning 29 0x2004008040 0x10000020000a0 :=
  nodePacked 38 0 false
    [(0xb7b0bb9fb9bb3a1b, .force 14 50 (.force 2 10 (.force 22 54 (.force 62 42 (.fork 30 18 46))))),
    (0xa000000040004, .force 36 39 (.force 50 14 (.force 54 22 (.force 58 62 (.force 42 10 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46))))))))),
    (0x800000040400100, .force 14 50 (.force 12 13 (.force 10 2 (.force 42 58 (.force 47 32 (.force 63 31 (.fork 46 29 34))))))),
    (0x4004400000004400, .force 39 36 (.force 22 54 (.force 30 18 (.force 60 45 (.force 3 41 (.force 51 27 (.force 35 19 (.force 47 43 (.force 31 63 (.force 28 29 (.fork 12 9 44))))))))))),
    (0x40040000000000, .force 14 50 (.force 12 13 (.force 2 10 (.force 3 9 (.force 1 0 (.force 39 36 (.force 51 27 (.force 35 19 (.force 41 44 (.force 45 33 (.fork 60 22 30)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008040_1000002002080 : Winning 29 0x2004008040 0x1000002002080 :=
  nodePacked 38 0 false
    [(0xb7b0bb9fb9bb1a3b, .force 14 50 (.force 2 10 (.force 22 54 (.force 62 42 (.fork 30 18 46))))),
    (0xa000000040004, .force 36 39 (.force 50 14 (.force 54 22 (.force 58 62 (.force 42 10 (.force 32 47 (.force 44 40 (.force 35 41 (.fork 34 33 46))))))))),
    (0x4840000040400100, .force 14 50 (.force 10 2 (.force 0 5 (.force 39 36 (.force 51 27 (.force 34 17 (.fork 42 46 58))))))),
    (0x400000004400, .force 39 36 (.force 22 54 (.force 30 18 (.force 60 45 (.force 3 41 (.force 51 27 (.force 35 19 (.force 47 43 (.force 42 32 (.force 62 2 (.fork 63 31 61))))))))))),
    (0x4040000000000, .force 39 36 (.force 22 54 (.force 30 18 (.force 60 45 (.force 3 41 (.force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.force 20 21 (.force 0 40 (.force 10 5 (.fork 2 1 14)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008040_1000002400020 : Winning 29 0x2004008040 0x1000002400020 :=
  nodePacked 14 0 false
    [(0x1000000080203b1b, .force 38 50 (.force 36 39 (.force 10 2 (.force 42 58 (.force 34 46 (.force 32 47 (.force 44 40 (.fork 35 33 41)))))))),
    (0x2bde79dc69930080, .force 12 13 (.force 10 2 (.force 9 3 (.force 8 11 (.force 0 4 (.force 42 58 (.force 47 32 (.fork 63 21 31)))))))),
    (0x820300040000, .force 12 13 (.force 10 2 (.force 42 58 (.force 38 50 (.force 34 46 (.force 39 36 (.force 51 27 (.force 0 17 (.force 4 8 (.fork 21 55 63)))))))))),
    (0xc420040000000000, .force 12 13 (.force 2 10 (.force 3 9 (.force 1 0 (.force 11 7 (.force 41 56 (.force 21 61 (.force 45 33 (.force 60 30 (.force 38 50 (.fork 44 28 35)))))))))))]
    [2, 10, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20040080c0_1024000000410,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20040080c0_1024000000420,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20040080c0_1124000000400,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_20040080c0_1024800000400,
     True.intro⟩

public theorem win_2004008040_1000002400400 : Winning 29 0x2004008040 0x1000002400400 :=
  nodePacked 21 0 false
    [(0x40080010001, .force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 13 12 (.force 1 9 (.force 41 61 (.force 44 35 (.force 45 33 (.force 30 60 (.fork 46 47 62))))))))))),
    (0x4400001001000a0e, .force 31 16 (.force 63 47 (.force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 12 13 (.fork 0 8 42)))))))),
    (0x8004000003100, .force 5 53 (.force 7 4 (.force 11 3 (.force 31 16 (.force 41 56 (.force 61 1 (.force 63 47 (.force 60 62 (.fork 45 30 33))))))))),
    (0x3bd67b8f68964000, .force 5 53 (.force 7 4 (.force 3 11 (.force 9 12 (.force 1 13 (.force 0 2 (.force 31 16 (.fork 63 42 47)))))))),
    (0x800000000000, .force 5 53 (.force 4 7 (.force 38 55 (.force 14 50 (.force 12 13 (.force 0 8 (.force 9 3 (.force 39 36 (.force 51 27 (.force 34 17 (.fork 42 46 63)))))))))))]
    [4, 5, 7, 19, 28, 53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_1000002400410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_1000002400420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_1000002400480,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_1000002480400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_1000012400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_21000002400400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208040_8001000002400400,
     True.intro⟩

public theorem win_2004008040_9020000000400 : Winning 29 0x2004008040 0x9020000000400 :=
  nodePacked 7 0 false
    [(0xcc20fd0ffb1f7b0d, .force 4 5 (.force 22 52 (.force 38 54 (.force 55 21 (.fork 39 23 36))))),
    (0x33c0005000000002, .force 3 11 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.force 23 43 (.fork 22 20 52))))))),
    (0x20, .force 3 11 (.force 22 52 (.force 38 54 (.force 39 36 (.force 55 23 (.force 4 21 (.force 12 9 (.force 8 0 (.fork 14 13 50))))))))),
    (0x200000, .force 3 11 (.force 22 52 (.force 38 54 (.force 39 36 (.force 55 23 (.force 4 5 (.force 12 9 (.force 8 0 (.fork 14 13 50))))))))),
    (0x10008000c00000, .force 3 11 (.force 5 4 (.force 9 12 (.force 1 13 (.force 0 2 (.force 21 53 (.force 31 16 (.fork 63 42 47))))))))]
    [4, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c0_9020000000410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c0_b020000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20040080c0_d020000000400,
     True.intro⟩

public theorem win_2004008080_1000000000940 : Winning 29 0x2004008080 0x1000000000940 :=
  nodePacked 10 0 false
    [(0x200021, .force 22 52 (.force 30 18 (.force 42 58 (.force 60 45 (.force 62 2 (.force 63 61 (.fork 47 31 32))))))),
    (0x7bfe7bde7bdf721e, .force 0 5 (.force 42 58 (.force 63 21 (.fork 47 31 32)))),
    (0x8000000180000000, .force 0 5 (.force 22 52 (.force 30 18 (.force 60 45 (.force 3 41 (.force 2 1 (.force 20 40 (.force 21 23 (.fork 42 58 62))))))))),
    (0x840000000000, .force 22 52 (.force 5 0 (.force 18 30 (.force 21 53 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))))),
    (0x400000000000000, .force 0 5 (.force 22 52 (.force 30 18 (.force 60 45 (.force 3 41 (.force 2 1 (.force 20 40 (.force 21 23 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000200804 : Winning 29 0x2004008080 0x1000000200804 :=
  nodePacked 12 0 false
    [(0xff74ff1ff0df032b, .force 13 14 (.force 25 49 (.force 51 38 (.fork 27 24 39)))),
    (0x8a00c00b000450, .force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45))))))),
    (0x6000, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 44 (.force 25 19 (.force 27 24 (.fork 51 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000200820 : Winning 29 0x2004008080 0x1000000200820 :=
  nodePacked 38 0 false
    [(0xfff0ff0ff1df055d, .force 14 50 (.force 39 36 (.force 12 13 (.fork 51 25 27)))),
    (0xa00900a003202, .force 50 14 (.force 22 52 (.force 18 30 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 22 52 (.force 54 6 (.force 60 57 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000200840 : Winning 29 0x2004008080 0x1000000200840 :=
  nodePacked 12 0 false
    [(0xfff0ff0ff1df073f, .force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27)))),
    (0x6000, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 44 (.force 25 19 (.force 27 24 (.fork 51 38 39))))))),
    (0xe00d00a000000, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 44 (.force 29 31 (.force 46 63 (.fork 14 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000200900 : Winning 29 0x2004008080 0x1000000200900 :=
  nodePacked 38 0 false
    [(0xfff0ff0ff1df007f, .force 14 50 (.force 39 36 (.force 12 13 (.fork 51 25 27)))),
    (0xa00900a003000, .force 22 52 (.force 18 30 (.force 54 6 (.force 50 14 (.force 2 34 (.fork 62 42 58)))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 22 52 (.force 54 6 (.force 60 57 (.fork 30 18 45))))))]
    [9, 10] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_801084000000800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_801004008000800,
     True.intro⟩

public theorem win_2004008080_1000000200a00 : Winning 29 0x2004008080 0x1000000200a00 :=
  nodePacked 38 0 false
    [(0xf7f2f70ff0df007f, .force 39 36 (.force 51 27 (.force 14 50 (.fork 12 13 25)))),
    (0x80808900b003000, .force 50 14 (.force 22 52 (.force 18 30 (.force 2 34 (.force 62 42 (.fork 54 6 58)))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 22 52 (.force 54 6 (.force 30 18 (.fork 60 45 57))))))]
    [8, 10] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_801084000000800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_1084008000800,
     True.intro⟩

public theorem win_2004008080_1000000200c00 : Winning 29 0x2004008080 0x1000000200c00 :=
  nodePacked 38 0 false
    [(0xfff0ff0ff1df007f, .force 14 50 (.force 39 36 (.force 12 13 (.fork 51 25 27)))),
    (0xa00900a003000, .force 50 14 (.force 22 52 (.force 18 30 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 22 52 (.force 30 18 (.force 60 45 (.fork 54 6 57))))))]
    [8, 9] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_801004008000800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_1084008000800,
     True.intro⟩

public theorem win_2004008080_1000000202800 : Winning 29 0x2004008080 0x1000000202800 :=
  nodePacked 42 0 false
    [(0xaa6abb9bbb9b132b, .force 22 52 (.force 18 30 (.force 2 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))),
    (0x4000000000000004, .force 10 58 (.force 0 5 (.force 22 52 (.force 30 18 (.force 60 45 (.force 40 20 (.fork 41 3 43))))))),
    (0x484404400044450, .force 47 32 (.force 22 52 (.force 62 2 (.force 63 31 (.force 60 61 (.force 45 30 (.fork 41 3 33))))))),
    (0x1110000040400000, .force 10 58 (.force 5 0 (.force 6 4 (.force 14 2 (.force 32 47 (.force 38 50 (.force 34 46 (.force 35 33 (.force 36 39 (.fork 44 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000220800 : Winning 29 0x2004008080 0x1000000220800 :=
  nodePacked 25 0 false
    [(0xff74ff0ff0dd076f, .force 27 24 (.force 51 39 (.force 12 38 (.fork 13 14 49)))),
    (0x8000d009000010, .force 13 49 (.force 22 52 (.force 30 18 (.force 60 45 (.force 12 14 (.fork 28 19 44)))))),
    (0x2000000007000, .force 22 52 (.force 19 28 (.force 30 18 (.force 60 45 (.force 3 41 (.force 51 35 (.fork 27 24 39))))))),
    (0x8000000000000, .force 24 27 (.force 22 52 (.force 28 19 (.force 16 20 (.force 30 18 (.force 31 29 (.force 60 45 (.force 12 44 (.fork 13 14 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000000400810 : Winning 29 0x2004008080 0x1000000400810 :=
  nodePacked 39 0 false
    [(0xffe0ff0ff0af076f, .force 38 36 (.force 14 50 (.force 12 13 (.fork 51 25 27)))),
    (0x10001001107000, .force 23 55 (.force 27 51 (.force 31 19 (.force 63 47 (.force 21 16 (.force 0 42 (.fork 5 10 53))))))),
    (0x2000000000000, .force 51 27 (.force 38 36 (.force 14 50 (.fork 12 13 25))))]
    [25, 27, 38, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_81040000400800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_81000000400c00,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_81000000600800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_81000000410800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_81000000400801,
     True.intro⟩

public theorem win_2004008080_1000000440400 : Winning 29 0x2004008080 0x1000000440400 :=
  nodePacked 39 0 false
    [(0xfff2ff0de1b30b77, .force 51 27 (.force 38 36 (.force 12 25 (.fork 14 13 50)))),
    (0x4005212007000, .force 3 11 (.force 23 55 (.force 63 43 (.force 31 47 (.fork 27 19 51))))),
    (0x80000, .force 3 11 (.force 23 55 (.force 43 63 (.force 35 47 (.force 51 27 (.force 38 36 (.force 14 50 (.fork 12 13 25)))))))),
    (0x8000000, .force 3 11 (.force 23 55 (.force 43 63 (.force 35 47 (.force 51 19 (.force 38 36 (.force 14 50 (.fork 12 13 25)))))))),
    (0x8000000000000, .force 3 11 (.force 23 55 (.force 63 43 (.force 47 31 (.force 38 36 (.force 42 32 (.force 46 34 (.force 12 29 (.fork 14 13 50)))))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_1000008440008,
     True.intro⟩

public theorem win_2004008080_1000001200800 : Winning 29 0x2004008080 0x1000001200800 :=
  nodePacked 12 0 false
    [(0xfff0ff0ff0df077f, .force 14 13 (.force 38 50 (.force 39 36 (.fork 51 25 27)))),
    (0x6000, .force 22 52 (.force 30 18 (.force 60 45 (.force 3 41 (.force 6 9 (.force 38 54 (.force 39 36 (.fork 51 25 27)))))))),
    (0xe00d00a000000, .force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000009400000 : Winning 29 0x2004008080 0x1000009400000 :=
  nodePacked 12 0 false
    [(0x800080000000675, .force 11 3 (.force 14 13 (.force 38 50 (.force 41 56 (.force 44 35 (.force 60 28 (.fork 45 30 33))))))),
    (0xf7fef7dff2bf0002, .force 3 11 (.force 6 9 (.force 5 4 (.force 14 13 (.fork 10 0 2))))),
    (0x908, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 25 (.force 55 23 (.force 21 4 (.force 31 16 (.fork 63 47 59)))))))),
    (0x6000, .force 3 11 (.force 6 9 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_100000a040000 : Winning 29 0x2004008080 0x100000a040000 :=
  nodePacked 21 0 false
    [(0x8c00840080010501, .force 52 22 (.force 53 5 (.force 55 54 (.force 38 4 (.fork 39 23 36))))),
    (0x73de7bdd71da7a56, .force 5 53 (.force 0 10 (.force 63 42 (.fork 31 16 47)))),
    (0x20000200000020, .force 3 11 (.force 22 52 (.force 31 16 (.force 63 47 (.fork 23 20 43)))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208080_100000a040008,
     True.intro⟩

public theorem win_2004008080_100000a400000 : Winning 29 0x2004008080 0x100000a400000 :=
  nodePacked 12 0 false
    [(0x11, .force 11 3 (.force 14 13 (.force 38 50 (.force 36 39 (.force 41 56 (.force 44 35 (.force 32 40 (.force 47 42 (.fork 45 33 46))))))))),
    (0xf5fef5dfe1b70002, .force 3 11 (.force 6 9 (.force 5 4 (.force 14 13 (.fork 10 0 2))))),
    (0x6004, .force 3 11 (.force 6 9 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))),
    (0xa000a0000000f68, .force 14 13 (.force 38 50 (.force 39 36 (.force 55 23 (.force 21 4 (.force 31 16 (.force 63 47 (.force 46 29 (.fork 42 0 34)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009080_100000a480000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004009080_100001a400000,
     True.intro⟩

public theorem win_2004008080_1000020200800 : Winning 29 0x2004008080 0x1000020200800 :=
  nodePacked 25 0 false
    [(0xfff0ff1fd0df077f, .force 13 49 (.force 27 24 (.force 12 14 (.fork 51 38 39)))),
    (0x2000000001000, .force 22 52 (.force 19 28 (.force 30 18 (.force 60 45 (.force 3 41 (.force 51 35 (.fork 27 24 39))))))),
    (0x6000, .force 27 24 (.force 39 51 (.force 23 55 (.force 19 31 (.fork 22 28 52))))),
    (0xc00c009000000, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 19 (.force 12 44 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1000400200800 : Winning 29 0x2004008080 0x1000400200800 :=
  nodePacked 38 0 false
    [(0xf7f2f70bd0dd077f, .force 39 36 (.force 51 27 (.force 12 25 (.fork 14 13 50)))),
    (0x808089009001000, .force 50 14 (.force 22 52 (.force 54 6 (.force 62 58 (.force 30 18 (.force 60 45 (.force 63 61 (.force 47 31 (.fork 42 2 32))))))))),
    (0x4000022026000, .force 39 36 (.force 51 27 (.force 22 52 (.force 54 6 (.force 60 57 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1001000200800 : Winning 29 0x2004008080 0x1001000200800 :=
  nodePacked 12 0 false
    [(0xfff0ff0ff0df077f, .force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))),
    (0x6000, .force 22 52 (.force 30 18 (.force 60 45 (.force 28 44 (.force 25 19 (.force 27 24 (.fork 51 38 39))))))),
    (0xe00c00b000000, .force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1004000010800 : Winning 29 0x2004008080 0x1004000010800 :=
  nodePacked 0 1 false
    [(0x7bde7b9e7bde735e, .force 10 5 (.force 42 58 (.force 47 32 (.fork 63 21 31)))),
    (0x420, .force 22 52 (.force 30 18 (.force 60 45 (.force 3 41 (.force 20 40 (.force 2 1 (.force 21 23 (.fork 42 62 63)))))))),
    (0x8420840180200000, .force 22 52 (.force 5 10 (.force 30 18 (.force 60 45 (.force 3 41 (.force 1 2 (.force 9 13 (.fork 6 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1004100000800 : Winning 29 0x2004008080 0x1004100000800 :=
  nodePacked 0 1 false
    [(0x7bde7b9e7bde705e, .force 5 10 (.force 21 53 (.force 31 16 (.fork 63 42 47)))),
    (0x420000000000720, .force 22 52 (.force 30 18 (.force 60 45 (.force 20 40 (.force 21 23 (.force 31 16 (.fork 63 42 47))))))),
    (0x8000840080210000, .force 22 52 (.force 5 10 (.force 30 18 (.force 60 45 (.force 3 41 (.force 1 2 (.force 9 13 (.fork 6 4 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1008000000900 : Winning 29 0x2004008080 0x1008000000900 :=
  nodePacked 10 0 false
    [(0x800180200021, .force 22 52 (.force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38)))))),
    (0x7bfe7b5e7bdf725e, .force 0 5 (.force 42 58 (.force 63 21 (.fork 47 31 32)))),
    (0x8400040000000000, .force 5 0 (.force 22 52 (.force 30 18 (.force 60 45 (.force 3 41 (.force 6 4 (.force 12 9 (.fork 14 2 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1010000200800 : Winning 29 0x2004008080 0x1010000200800 :=
  nodePacked 38 0 false
    [(0xfff0fe0fd1dd077f, .force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36)))),
    (0xa00902a023000, .force 22 52 (.force 18 30 (.force 54 6 (.force 50 14 (.force 2 34 (.fork 62 42 58)))))),
    (0x4000000004000, .force 39 36 (.force 51 27 (.force 22 52 (.force 54 6 (.force 60 57 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1010040400000 : Winning 29 0x2004008080 0x1010040400000 :=
  nodePacked 21 0 false
    [(0x8000840080010001, .force 11 3 (.force 41 56 (.force 1 61 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53))))))),
    (0x7bde7adf3b9e7b5e, .force 5 53 (.force 0 10 (.force 31 16 (.fork 63 42 47)))),
    (0x420000000000420, .force 3 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1020000200800 : Winning 29 0x2004008080 0x1020000200800 :=
  nodePacked 38 0 false
    [(0xdff0fd0ff1df077d, .force 14 50 (.force 39 36 (.force 12 13 (.fork 51 25 27)))),
    (0xa00900a003000, .force 22 52 (.force 18 30 (.force 54 6 (.force 50 14 (.force 2 34 (.fork 62 42 58)))))),
    (0x4000000004000, .force 39 36 (.force 22 52 (.force 54 6 (.force 30 18 (.force 60 45 (.fork 51 27 57))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_1024800000800,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2004208080_1124000000800,
     True.intro⟩

public theorem win_2004008080_1030000200000 : Winning 29 0x2004008080 0x1030000200000 :=
  nodePacked 42 0 false
    [(0x8a6aa893bb9b3b29, .force 22 52 (.force 18 30 (.force 2 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))),
    (0x4, .force 10 58 (.force 0 5 (.force 11 3 (.force 8 9 (.force 12 4 (.force 13 14 (.fork 25 49 59))))))),
    (0x480004000004450, .force 3 11 (.force 47 32 (.force 63 31 (.force 22 52 (.force 30 18 (.force 60 45 (.fork 62 2 61))))))),
    (0x4114500c40440000, .force 10 58 (.force 5 0 (.force 6 4 (.force 14 2 (.force 3 11 (.fork 12 9 13)))))),
    (0x1000000000000000, .force 3 11 (.force 10 58 (.force 0 5 (.force 1 2 (.force 47 32 (.force 63 31 (.force 43 23 (.force 39 35 (.force 27 51 (.force 25 24 (.force 8 59 (.force 12 4 (.fork 13 14 49)))))))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208800_1040000500004,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208800_4001040000500000,
     True.intro⟩

public theorem win_2004008080_1104000000800 : Winning 29 0x2004008080 0x1104000000800 :=
  nodePacked 21 0 false
    [(0x8420840000000721, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0x7bde69977bde705e, .force 5 53 (.force 0 10 (.force 31 16 (.fork 63 42 47)))),
    (0x80010000, .force 5 53 (.force 22 52 (.force 20 23 (.force 30 18 (.force 60 45 (.fork 0 10 40))))))]
    [35, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208080_1104800000800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004208080_1124000000800,
     True.intro⟩

public theorem win_2004008080_1830000000000 : Winning 29 0x2004008080 0x1830000000000 :=
  nodePacked 42 0 false
    [(0x802000000000082b, .force 22 52 (.force 18 30 (.force 2 62 (.force 50 34 (.force 14 38 (.fork 10 6 58)))))),
    (0x5110000000400004, .force 3 11 (.force 10 58 (.force 0 5 (.force 63 21 (.force 23 43 (.force 39 55 (.force 38 36 (.force 34 46 (.fork 51 17 27))))))))),
    (0x2ace78dffbbf7350, .force 3 11 (.force 10 58 (.force 0 5 (.force 22 52 (.fork 2 1 62))))),
    (0x400000000000400, .force 3 11 (.force 22 52 (.force 30 18 (.force 60 45 (.force 62 2 (.force 63 61 (.force 21 0 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_470000 : Winning 29 0x2004200002 0x470000 :=
  nodePacked 19 0 false
    [(0x8001, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 42 58 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))))))),
    (0xdcdcdcdfda9050dc, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.fork 15 0 48)))))),
    (0x222210021002720, .force 15 48 (.force 41 61 (.force 11 56 (.force 3 7 (.force 51 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))),
    (0x2100020000000800, .force 5 53 (.force 9 13 (.force 15 48 (.force 0 10 (.force 63 42 (.force 31 47 (.force 23 27 (.fork 3 2 43)))))))),
    (0x1000000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 0 15 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_4b0000 : Winning 29 0x2004200002 0x4b0000 :=
  nodePacked 18 0 false
    [(0xdffedddde9907ff5, .force 41 61 (.force 48 15 (.fork 33 3 45))),
    (0x1000200000008, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 0 15 (.fork 42 58 63))))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 42 58 (.force 32 47 (.force 40 43 (.force 44 36 (.force 35 38 (.fork 33 34 45))))))))))),
    (0x2000220000000000, .force 48 15 (.force 3 33 (.force 0 2 (.force 53 5 (.fork 63 42 58)))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004240002_24b0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004240002_104b0000,
     True.intro⟩

public theorem win_2004200002_24a0000 : Winning 29 0x2004200002 0x24a0000 :=
  nodePacked 28 0 false
    [(0x420840108800021, .force 15 48 (.force 41 61 (.force 45 33 (.force 30 60 (.fork 31 16 29))))),
    (0x7bde7bde61147fdc, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x8000, .force 5 53 (.force 9 13 (.force 16 31 (.force 41 61 (.force 11 56 (.force 10 8 (.force 45 33 (.force 42 58 (.force 20 24 (.force 40 43 (.fork 0 60 63))))))))))),
    (0x8000000080000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.fork 15 0 48)))))),
    (0x1000000000000, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 0 15 (.fork 42 58 63)))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004280010_12510000,
     True.intro⟩

public theorem win_2004200002_104a0000 : Winning 29 0x2004200002 0x104a0000 :=
  nodePacked 25 0 false
    [(0xffddffdfe990dddd, .force 5 53 (.fork 13 9 49)),
    (0x20000000000020, .force 15 48 (.force 27 24 (.force 51 39 (.force 13 49 (.fork 12 14 38))))),
    (0x2000000042200, .force 16 31 (.force 48 15 (.force 0 32 (.force 63 42 (.fork 53 5 58)))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600010_12190000,
     True.intro⟩

public theorem win_2004200002_12420000 : Winning 29 0x2004200002 0x12420000 :=
  nodePacked 19 0 false
    [(0x8001, .force 5 53 (.force 9 13 (.force 31 16 (.force 27 23 (.force 41 61 (.force 11 56 (.force 10 8 (.force 42 58 (.fork 43 40 59))))))))),
    (0x7bdefbde09947bdc, .force 53 5 (.force 16 31 (.force 48 15 (.force 63 58 (.fork 0 32 42))))),
    (0x420040060000420, .force 15 48 (.force 31 16 (.force 23 27 (.force 41 61 (.force 11 56 (.force 3 7 (.fork 63 43 47))))))),
    (0x1000180010000, .force 5 53 (.force 9 13 (.force 41 61 (.force 11 56 (.force 10 8 (.force 0 15 (.fork 42 58 63))))))),
    (0x8000000000000000, .force 5 53 (.force 9 13 (.force 16 31 (.force 41 61 (.force 11 56 (.force 10 8 (.fork 15 0 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_20000000824 : Winning 29 0x2004200002 0x20000000824 :=
  nodePacked 25 0 false
    [(0xfffdfdddd9ddd7d9, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 15 48 (.force 27 24 (.force 31 16 (.force 51 39 (.force 63 47 (.force 55 59 (.fork 38 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_20000011400 : Winning 29 0x2004200002 0x20000011400 :=
  nodePacked 22 0 false
    [(0xff4ffd0fea0eeb0d, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x9000d011900090, .force 18 30 (.force 48 15 (.force 3 33 (.force 0 2 (.force 63 42 (.fork 53 5 58)))))),
    (0x20000000000060, .force 15 48 (.force 7 52 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_20080001400 : Winning 29 0x2004200002 0x20080001400 :=
  nodePacked 22 0 false
    [(0xff4ffd0f7b0feb0d, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000d000900090, .force 18 30 (.force 48 15 (.force 3 33 (.force 0 2 (.force 32 16 (.fork 42 47 63)))))),
    (0x60, .force 7 52 (.force 15 48 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 0 2 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_24800000800 : Winning 29 0x2004200002 0x24800000800 :=
  nodePacked 44 0 false
    [(0x8401040100008089, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30)))))))),
    (0x7bdee9967bde7354, .force 53 5 (.force 16 31 (.force 48 15 (.force 63 58 (.fork 0 32 42))))),
    (0x420, .force 15 48 (.force 31 16 (.force 47 63 (.force 45 46 (.force 30 60 (.force 29 28 (.force 25 17 (.fork 13 49 61)))))))),
    (0x80010000, .force 15 48 (.force 5 53 (.force 13 9 (.force 12 14 (.force 60 28 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))))),
    (0x20000000000000, .force 16 31 (.force 48 15 (.force 32 0 (.force 36 40 (.force 24 12 (.force 20 28 (.force 22 23 (.fork 52 4 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_24800004000 : Winning 29 0x2004200002 0x24800004000 :=
  nodePacked 44 0 false
    [(0x8409001000009cdd, .force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 17 29 (.force 16 31 (.force 19 18 (.fork 28 20 22)))))))),
    (0x20000003002220, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 3 2 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))))),
    (0x7bd6ed87f8df0100, .force 5 53 (.force 9 13 (.force 15 48 (.force 0 10 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_40000400404 : Winning 29 0x2004200002 0x40000400404 :=
  nodePacked 62 0 false
    [(0x9001800180018001, .force 41 61 (.force 33 45 (.force 49 17 (.force 5 53 (.fork 13 9 25))))),
    (0xffe79de7b9e3bb8, .force 31 16 (.force 15 48 (.force 63 47 (.fork 61 41 60)))),
    (0x2000020000000000, .force 31 16 (.force 15 48 (.force 5 53 (.force 13 9 (.force 14 12 (.force 30 46 (.force 29 28 (.fork 25 17 49))))))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2814400000_724000000000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2814400000_b24000000000,
     True.intro⟩

public theorem win_2004200002_44400002000 : Winning 29 0x2004200002 0x44400002000 :=
  nodePacked 46 0 false
    [(0x5ffe09907bde5ffd, .force 41 61 (.force 45 33 (.force 31 16 (.force 47 44 (.fork 15 48 63))))),
    (0x8001200000008000, .force 16 31 (.force 61 41 (.force 53 5 (.force 49 57 (.force 17 33 (.force 25 29 (.force 24 27 (.force 28 20 (.fork 19 18 22))))))))),
    (0x900b80010000, .force 5 53 (.force 41 61 (.force 11 56 (.force 15 48 (.force 0 10 (.fork 3 2 7)))))),
    (0x2000020000000000, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.force 63 47 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 12 9 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_70040000000 : Winning 29 0x2004200002 0x70040000000 :=
  nodePacked 43 0 false
    [(0x80018081040d, .force 15 48 (.force 5 53 (.force 13 9 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 12 14 38))))))),
    (0x7fde70de3b5e7bd0, .force 31 16 (.force 15 48 (.force 63 47 (.force 3 23 (.force 5 53 (.fork 0 2 10)))))),
    (0x20000000000020, .force 31 16 (.force 15 48 (.force 63 47 (.force 23 3 (.force 27 19 (.force 51 39 (.fork 59 11 55))))))),
    (0x8001000000008000, .force 16 31 (.force 5 53 (.force 13 9 (.force 25 49 (.force 24 27 (.force 17 29 (.force 28 20 (.fork 19 18 22))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
