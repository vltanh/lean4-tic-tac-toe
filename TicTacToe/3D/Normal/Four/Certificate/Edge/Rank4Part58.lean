module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004008020_8001004000004000 : Winning 29 0x2004008020 0x8001004000004000 :=
  nodePacked 41 0 false
    [(0x6acedd9dbbbf3757, .force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30)))),
    (0x200240400088, .force 10 0 (.force 11 56 (.force 9 8 (.force 1 13 (.fork 21 53 61))))),
    (0x110000000000800, .force 10 0 (.force 33 45 (.force 21 53 (.force 58 42 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))),
    (0x400000000000000, .force 53 21 (.force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0x1000000000000000, .force 10 0 (.force 33 45 (.force 21 53 (.force 58 42 (.force 56 11 (.force 57 59 (.force 25 9 (.force 17 29 (.fork 1 49 61)))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004408400_8401000002002000,
     True.intro⟩

public theorem win_2004008080_1000000404004 : Winning 29 0x2004008080 0x1000000404004 :=
  nodePacked 42 0 false
    [(0x7bde7bde7b9f3b5a, .force 10 58 (.force 0 5 (.force 47 32 (.fork 63 21 31)))),
    (0x8020800180200020, .force 11 3 (.force 41 56 (.force 33 45 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58))))))),
    (0x400000000000000, .force 11 3 (.force 32 47 (.force 41 56 (.force 33 45 (.force 35 34 (.force 44 38 (.fork 40 36 43)))))))]
    [0, 10] (by decide +kernel)
    ⟨moveForcesPacked 3 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208808_1020000002083),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208800_1020000002022,
     True.intro⟩

public theorem win_2004008080_1000000404040 : Winning 29 0x2004008080 0x1000000404040 :=
  nodePacked 10 0 false
    [(0x800180b00021, .force 11 3 (.force 41 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))),
    (0x7bbe7b9e7b0f3b1e, .force 0 5 (.force 42 58 (.force 63 21 (.fork 47 31 32)))),
    (0x8400040000000000, .force 11 3 (.force 9 8 (.force 41 56 (.force 5 0 (.force 1 13 (.fork 21 53 61))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004008480_1004000404040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004008480_41000000404040,
     True.intro⟩

public theorem win_2004008080_1000000444000 : Winning 29 0x2004008080 0x1000000444000 :=
  nodePacked 39 0 false
    [(0x7b567757f3333777, .force 3 11 (.force 23 55 (.force 51 27 (.force 43 63 (.fork 35 19 47))))),
    (0x8080808080800, .force 38 36 (.force 55 23 (.force 21 4 (.force 5 53 (.force 0 10 (.force 63 42 (.fork 31 16 47))))))),
    (0x80000000800000, .force 3 11 (.force 51 27 (.force 19 35 (.force 38 36 (.force 12 25 (.force 6 9 (.force 5 4 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))))))),
    (0x8420800000000000, .force 3 11 (.force 51 27 (.force 38 36 (.force 12 25 (.force 6 9 (.force 4 5 (.fork 55 21 23)))))))]
    [3] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_20040080a0_1000080440008,
     True.intro⟩

public theorem win_2004008080_1000040404000 : Winning 29 0x2004008080 0x1000040404000 :=
  nodePacked 42 0 false
    [(0x8020800180200021, .force 11 3 (.force 41 56 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))),
    (0x3bde3bde3b9f3b5e, .force 10 58 (.force 0 5 (.force 47 32 (.fork 63 21 31)))),
    (0x400000000000400, .force 11 3 (.force 41 56 (.force 43 40 (.force 47 32 (.force 39 35 (.fork 27 51 59))))))]
    [46, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208800_1220020002000,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004208800_2001220000002000,
     True.intro⟩

public theorem win_2004008080_1000040600000 : Winning 29 0x2004008080 0x1000040600000 :=
  nodePacked 23 0 false
    [(0xff72ff0fb01f0f7f, .force 39 55 (.force 38 36 (.force 14 50 (.force 51 27 (.fork 12 13 25))))),
    (0x4005001007000, .force 3 11 (.force 63 43 (.force 31 47 (.force 27 19 (.fork 39 51 55))))),
    (0x800000a000000, .force 11 3 (.force 41 56 (.force 33 45 (.force 39 55 (.force 38 36 (.force 35 44 (.force 47 43 (.fork 32 34 42)))))))),
    (0x80008000000000, .force 3 11 (.force 63 43 (.force 47 31 (.force 42 32 (.force 10 58 (.force 0 5 (.force 2 1 (.force 14 6 (.force 38 50 (.force 46 34 (.fork 12 13 29)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008080_1024000000200 : Winning 29 0x2004008080 0x1024000000200 :=
  nodePacked 25 0 false
    [(0xeee0cd95a9b00d77, .force 22 52 (.force 30 18 (.force 13 49 (.force 60 45 (.force 28 19 (.fork 12 14 44)))))),
    (0xe000000001008, .force 22 52 (.force 18 30 (.force 19 28 (.force 16 17 (.force 31 21 (.fork 27 23 24)))))),
    (0x1110200250476000, .force 27 24 (.force 39 51 (.force 23 55 (.force 31 19 (.force 3 11 (.fork 63 43 47)))))),
    (0x80000, .force 27 24 (.force 51 39 (.force 11 3 (.force 59 43 (.force 63 55 (.force 47 31 (.fork 42 8 32)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2004208800_1040000c00004,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2004208800_4001040000c00000,
     True.intro⟩

public theorem win_2004048000_1020240000000 : Winning 29 0x2004048000 0x1020240000000 :=
  nodePacked 0 1 false
    [(0x7fde70dd3bda7bde, .force 5 10 (.force 21 53 (.force 63 42 (.fork 31 16 47)))),
    (0x20090000010000, .force 10 5 (.force 42 58 (.force 63 21 (.fork 47 31 32)))),
    (0x840000000000, .force 5 10 (.force 21 53 (.force 16 31 (.force 17 19 (.force 51 34 (.force 27 39 (.fork 25 24 29)))))))]
    [5, 10, 21, 31, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004048001_1020240000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004048001_1020240000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004048001_1020240200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004048001_10202c0000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004048001_8001020240000000,
     True.intro⟩

public theorem win_2004200002_2c80000 : Winning 29 0x2004200002 0x2c80000 :=
  nodePacked 28 0 false
    [(0xcffedddd01107ffd, .force 41 61 (.force 45 33 (.force 31 16 (.force 30 29 (.fork 15 48 60))))),
    (0x1001000208008000, .force 31 16 (.force 5 53 (.force 13 9 (.force 29 30 (.fork 61 41 45))))),
    (0x2000220060070000, .force 5 53 (.force 9 13 (.force 15 48 (.force 0 10 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004280010_b2400000,
     True.intro⟩

public theorem win_2004200002_a480000 : Winning 29 0x2004200002 0xa480000 :=
  nodePacked 28 0 false
    [(0xcffedddd01107ffd, .force 41 61 (.force 45 33 (.force 31 16 (.force 30 29 (.fork 15 48 60))))),
    (0x1001000200808000, .force 31 16 (.force 5 53 (.force 13 9 (.force 29 30 (.fork 61 41 45))))),
    (0x2000220060070000, .force 5 53 (.force 9 13 (.force 15 48 (.force 0 10 (.force 3 2 (.force 6 12 (.fork 7 4 11)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004280010_d2400000,
     True.intro⟩

public theorem win_2004200002_12c00000 : Winning 29 0x2004200002 0x12c00000 :=
  nodePacked 19 0 false
    [(0xdffddddd0910fffd, .force 16 31 (.force 17 18 (.force 33 49 (.fork 41 45 61)))),
    (0x20022202e0070000, .force 5 53 (.force 15 48 (.force 0 10 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_1a400000 : Winning 29 0x2004200002 0x1a400000 :=
  nodePacked 19 0 false
    [(0xdffddddd0190fffd, .force 16 31 (.force 17 18 (.force 33 49 (.fork 41 45 61)))),
    (0x20022202e0070000, .force 5 53 (.force 15 48 (.force 0 10 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_70000800000 : Winning 29 0x2004200002 0x70000800000 :=
  nodePacked 43 0 false
    [(0x4000000000400cdd, .force 15 48 (.force 5 53 (.force 13 9 (.force 25 49 (.force 27 24 (.force 12 14 (.fork 51 38 39))))))),
    (0x20000000000020, .force 48 15 (.force 16 31 (.force 0 32 (.force 3 2 (.force 33 18 (.force 49 17 (.force 50 51 (.force 38 14 (.force 4 55 (.force 12 8 (.fork 36 24 39))))))))))),
    (0x3bdef0dffb1f0100, .force 15 48 (.force 5 53 (.force 9 13 (.force 0 10 (.force 3 2 (.force 7 11 (.fork 6 4 12))))))),
    (0x2200, .force 31 16 (.force 15 48 (.force 5 53 (.force 0 10 (.force 3 2 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 35 63))))))))),
    (0x840100000000d000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_e0000800000 : Winning 29 0x2004200002 0xe0000800000 :=
  nodePacked 40 0 false
    [(0x1001000009011, .force 16 31 (.force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 24 27 (.force 19 18 (.fork 28 20 22)))))))),
    (0x4420000000002ee4, .force 16 31 (.force 48 15 (.force 0 32 (.force 20 60 (.force 24 28 (.force 12 36 (.fork 8 4 56))))))),
    (0x3bdef0cffa1f4100, .force 5 53 (.force 9 13 (.force 15 48 (.force 0 10 (.force 3 2 (.force 6 12 (.fork 7 4 11))))))),
    (0x1400000, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.force 15 48 (.force 12 14 (.force 31 16 (.fork 63 46 47))))))))]
    [3, 63] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004480200_248020002000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004480200_1240020002000000,
     True.intro⟩

public theorem win_2004200002_1000800400020 : Winning 29 0x2004200002 0x1000800400020 :=
  nodePacked 25 0 false
    [(0xfffcffd5d99ddfdd, .force 17 29 (.fork 49 13 33)),
    (0x2000220022000, .force 16 31 (.force 24 27 (.force 41 61 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_2000240000002000 : Winning 29 0x2004200002 0x2000240000002000 :=
  nodePacked 29 0 false
    [(0xdfffdbdf0004dffd, .force 25 17 (.force 27 24 (.force 31 16 (.force 19 23 (.fork 28 22 30))))),
    (0xc20b0000, .force 5 53 (.force 15 48 (.force 0 10 (.force 3 2 (.force 7 11 (.force 6 4 (.force 22 52 (.force 60 41 (.fork 20 23 40))))))))),
    (0x19d00000, .force 48 15 (.force 17 25 (.force 33 49 (.force 18 3 (.fork 16 19 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200002_2000240020000000 : Winning 29 0x2004200002 0x2000240020000000 :=
  nodePacked 13 0 false
    [(0xdfdfdbdfdbdfdddd, .fork 5 9 53),
    (0x20000000000220, .force 16 31 (.force 49 25 (.force 17 33 (.force 48 15 (.force 51 50 (.fork 0 32 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20004000004001 : Winning 29 0x2004200020 0x20004000004001 :=
  nodePacked 41 1 false
    [(0x2202000002022202, .force 15 48 (.force 11 56 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0xdddddd9df9dd9ddc, .force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))),
    (0x200200000000, .force 61 1 (.force 15 48 (.force 11 56 (.force 3 7 (.force 60 22 (.force 63 62 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20004000004400 : Winning 29 0x2004200020 0x20004000004400 :=
  nodePacked 22 0 false
    [(0xffdfff9f0002bb9b, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0xbb990000, .force 48 15 (.force 52 7 (.force 60 56 (.force 3 41 (.fork 18 30 33))))),
    (0x40040000, .force 7 52 (.force 15 48 (.force 3 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_20004000004404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_20004000004440,
     True.intro⟩

public theorem win_2004200020_2000400000c000 : Winning 29 0x2004200020 0x2000400000c000 :=
  nodePacked 25 0 false
    [(0xdddddd9fd9dd1ddd, .force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))),
    (0x2202220000000202, .force 27 24 (.force 31 16 (.force 19 23 (.force 29 17 (.fork 28 22 30))))),
    (0x20000, .force 13 49 (.force 1 9 (.force 27 24 (.force 31 16 (.force 19 23 (.force 28 22 (.force 61 41 (.fork 29 30 45))))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600020_20020000008880,
     moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20046000a0_30020000808800),
     True.intro⟩

public theorem win_2004200020_20004000014000 : Winning 29 0x2004200020 0x20004000014000 :=
  nodePacked 41 0 false
    [(0xdddddd9df9dc9ddd, .force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))),
    (0x2202200202022202, .force 15 48 (.force 0 10 (.force 11 56 (.force 3 7 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20004080004000 : Winning 29 0x2004200020 0x20004080004000 :=
  nodePacked 41 0 false
    [(0xdfdddd9d59dd9ddd, .force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))),
    (0x2002200222022202, .force 15 48 (.force 0 10 (.force 11 56 (.force 3 7 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20040000008400 : Winning 29 0x2004200020 0x20040000008400 :=
  nodePacked 22 0 false
    [(0xff47fb0ff30f7b0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x9800d0080000d0, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x100000, .force 7 52 (.force 4 6 (.force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.force 55 38 (.fork 23 27 39))))))))]
    [23] (by decide +kernel)
    ⟨moveForcesPacked 7 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20046000a0_30040000808400),
     True.intro⟩

public theorem win_2004200020_20040000010400 : Winning 29 0x2004200020 0x20040000010400 :=
  nodePacked 38 0 false
    [(0xff4ffb0fea0efb0f, .force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))),
    (0x90000011d000d0, .force 15 48 (.force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27))))),
    (0x9000000000, .force 4 55 (.force 7 6 (.force 15 48 (.force 11 3 (.force 41 56 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20040000080400 : Winning 29 0x2004200020 0x20040000080400 :=
  nodePacked 22 0 false
    [(0xff4ffb0ffb07fb0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x8000d000900050, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x10000000000080, .force 18 30 (.force 48 15 (.force 3 33 (.force 60 41 (.force 16 31 (.force 0 32 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20040080000400 : Winning 29 0x2004200020 0x20040080000400 :=
  nodePacked 38 0 false
    [(0xff4ffb0f7b0ffb0f, .force 36 39 (.force 4 55 (.force 52 20 (.fork 7 6 22)))),
    (0x90000000d000d0, .force 15 48 (.force 14 50 (.force 12 13 (.force 39 36 (.fork 51 25 27))))),
    (0x9000000000, .force 4 55 (.force 7 6 (.force 15 48 (.force 11 3 (.force 41 56 (.force 1 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_20044000004000 : Winning 29 0x2004200020 0x20044000004000 :=
  nodePacked 30 0 false
    [(0xffdfbb9b0002bfdf, .force 22 18 (.force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0xbb990000, .force 22 18 (.force 7 52 (.force 15 48 (.force 60 45 (.fork 3 11 41))))),
    (0x440000, .force 15 48 (.force 31 16 (.force 29 28 (.force 45 60 (.force 61 13 (.fork 41 1 33))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200c200020_20070000000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200c200020_200e0000000800,
     True.intro⟩

public theorem win_2004200020_20804000004000 : Winning 29 0x2004200020 0x20804000004000 :=
  nodePacked 41 0 false
    [(0xdddd0d9df9dd9ddd, .force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))),
    (0x2202700202022202, .force 15 48 (.force 0 10 (.force 11 56 (.force 3 7 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200020_21004000004000 : Winning 29 0x2004200020 0x21004000004000 :=
  nodePacked 25 0 false
    [(0x59d0dd9fd9dd9ddd, .force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))),
    (0x220e220000002202, .force 16 31 (.force 24 27 (.force 28 20 (.force 17 29 (.fork 19 18 22))))),
    (0x20000, .force 13 49 (.force 1 9 (.force 27 24 (.force 31 16 (.force 19 23 (.force 28 22 (.force 61 41 (.fork 29 30 45))))))))]
    [29, 58, 63] (by decide +kernel)
    ⟨moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_200e202000_3840021000000),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600020_421020000000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600020_8021020000000800,
     True.intro⟩

public theorem win_2004200020_21040000000400 : Winning 29 0x2004200020 0x21040000000400 :=
  nodePacked 22 0 false
    [(0x6a4efb0ffb0ffb0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x100000, .force 7 52 (.force 4 6 (.force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.force 55 38 (.fork 23 27 39))))))))]
    [23, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_21040000800400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_421040000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_8021040000000400,
     True.intro⟩

public theorem win_2004200020_8020004000004000 : Winning 29 0x2004200020 0x8020004000004000 :=
  nodePacked 25 0 false
    [(0x5bdcdd9dd9dd9ddd, .force 29 17 (.force 13 49 (.force 61 45 (.fork 1 9 41)))),
    (0x2002220200002202, .force 27 24 (.force 31 16 (.force 19 23 (.force 29 17 (.fork 28 22 30))))),
    (0x20000, .force 27 24 (.force 13 49 (.force 31 16 (.force 19 23 (.force 28 22 (.force 29 30 (.force 61 45 (.fork 1 9 41)))))))),
    (0x400000020000000, .force 48 15 (.force 13 49 (.force 9 1 (.force 24 27 (.force 12 36 (.force 3 6 (.force 31 16 (.force 33 18 (.fork 41 45 57)))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004600020_8021020000000800,
     True.intro⟩

public theorem win_2004200020_8020040000000400 : Winning 29 0x2004200020 0x8020040000000400 :=
  nodePacked 22 0 false
    [(0x7b4efb0ffb0ffb0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x48000d000900050, .force 48 15 (.force 18 30 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x10000000000080, .force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600020_8021040000000400,
     True.intro⟩

public theorem win_2004200080_24800000001 : Winning 29 0x2004200080 0x24800000001 :=
  nodePacked 44 1 false
    [(0xefeeec860100ff6e, .force 31 16 (.force 22 52 (.force 30 18 (.force 28 29 (.force 23 20 (.fork 19 25 27)))))),
    (0x1001011100000010, .force 53 5 (.force 22 52 (.force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25))))))),
    (0x8a0b0000, .force 22 52 (.force 23 20 (.force 48 15 (.force 18 30 (.force 3 33 (.force 63 43 (.fork 53 5 58))))))),
    (0x70040000, .force 15 48 (.force 22 52 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 16 19)))))),
    (0x10000000d00000, .force 15 48 (.force 5 53 (.force 6 4 (.force 3 11 (.force 12 9 (.force 60 28 (.force 45 30 (.force 47 46 (.fork 31 16 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_24800004000 : Winning 29 0x2004200080 0x24800004000 :=
  nodePacked 44 0 false
    [(0x842104010000b421, .force 22 52 (.force 30 18 (.force 23 20 (.force 55 39 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))),
    (0x7bdee9967bde0b5e, .force 53 5 (.force 48 15 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x80010000, .force 22 52 (.force 30 18 (.force 20 23 (.force 15 48 (.force 60 45 (.force 0 40 (.fork 5 10 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_b0000000010 : Winning 29 0x2004200080 0xb0000000010 :=
  nodePacked 42 0 false
    [(0x8001800180018001, .force 10 58 (.force 22 52 (.force 2 62 (.force 18 30 (.force 14 6 (.fork 50 34 38)))))),
    (0x7ffe70de7bde7f6e, .force 15 48 (.force 31 16 (.fork 47 32 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_e0000000010 : Winning 29 0x2004200080 0xe0000000010 :=
  nodePacked 40 0 false
    [(0x9521000000008421, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 20 23 24)))))),
    (0x6acef0dffb0f7b4e, .force 5 53 (.force 15 48 (.force 0 10 (.force 20 60 (.fork 22 23 52))))),
    (0x10000000d00000, .force 5 53 (.force 16 31 (.force 48 15 (.force 32 0 (.force 36 44 (.force 12 24 (.force 38 39 (.force 50 14 (.fork 51 25 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_124000000001 : Winning 29 0x2004200080 0x124000000001 :=
  nodePacked 35 1 false
    [(0x77766516f3567776, .force 15 48 (.force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0x8888888000008808, .force 31 16 (.force 22 52 (.force 23 20 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))),
    (0x108090000, .force 53 5 (.force 22 52 (.force 23 20 (.force 39 55 (.force 43 47 (.force 63 3 (.fork 48 15 58))))))),
    (0x800000, .force 53 5 (.force 16 31 (.force 15 48 (.force 3 11 (.force 22 52 (.force 18 30 (.fork 19 17 51))))))),
    (0x1000000000000, .force 53 5 (.force 22 52 (.force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_124000004000 : Winning 29 0x2004200080 0x124000004000 :=
  nodePacked 35 0 false
    [(0x8020e40180010421, .force 15 48 (.force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 22 20 52)))))),
    (0x7fde09967bde3b5e, .force 31 16 (.force 15 48 (.force 63 47 (.force 5 53 (.fork 0 10 42))))),
    (0x1000000008000, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_4024800000000 : Winning 29 0x2004200080 0x4024800000000 :=
  nodePacked 44 0 false
    [(0x8421840300008021, .force 22 52 (.force 30 18 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27)))))),
    (0x7bda69907bde7f5e, .force 16 31 (.force 53 5 (.force 48 15 (.force 0 32 (.fork 63 42 58))))),
    (0x480010000, .force 52 22 (.force 48 15 (.force 60 56 (.force 12 28 (.force 36 24 (.force 20 4 (.fork 40 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_4124000000000 : Winning 29 0x2004200080 0x4124000000000 :=
  nodePacked 35 0 false
    [(0xc461040100008421, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0x3b9ae9967bde7b5e, .force 53 5 (.force 48 15 (.force 63 58 (.force 16 31 (.fork 0 32 42))))),
    (0x80010000, .force 15 48 (.force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_10000400000028 : Winning 29 0x2004200080 0x10000400000028 :=
  nodePacked 38 0 false
    [(0xff6fff0bfb4fff47, .force 39 36 (.fork 55 4 23)),
    (0x80009000900010, .force 15 48 (.force 14 50 (.force 12 13 (.force 31 16 (.force 63 47 (.force 29 46 (.fork 25 17 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_10060000000010 : Winning 29 0x2004200080 0x10060000000010 :=
  nodePacked 20 0 false
    [(0xffeff0df0800ff6f, .force 22 23 (.force 18 30 (.force 16 31 (.force 19 17 (.fork 28 24 25))))),
    (0x80010000, .force 22 23 (.force 30 18 (.force 15 48 (.force 60 45 (.force 5 53 (.fork 0 10 40)))))),
    (0x730e0000, .force 15 48 (.force 3 11 (.force 31 16 (.force 63 47 (.fork 23 22 43))))),
    (0xc00000, .force 16 31 (.force 24 28 (.force 48 15 (.force 0 32 (.force 12 36 (.force 53 5 (.force 63 58 (.force 29 46 (.fork 25 17 27)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004222000_2044400000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004222000_2444000000002,
     True.intro⟩

public theorem win_2004200080_10060000000020 : Winning 29 0x2004200080 0x10060000000020 :=
  nodePacked 22 0 false
    [(0xffeff0df0800ff5f, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x80010000, .force 15 48 (.force 3 11 (.force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))))),
    (0x730e0000, .force 15 48 (.force 3 11 (.force 31 16 (.force 63 47 (.fork 23 20 43))))),
    (0x900000, .force 15 48 (.force 3 11 (.force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.force 27 39 (.fork 25 24 28))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600080_10070000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600080_100e0000000020,
     True.intro⟩

public theorem win_2004200080_10060000000040 : Winning 29 0x2004200080 0x10060000000040 :=
  nodePacked 38 0 false
    [(0xff6ff00ffb4fff2f, .force 39 36 (.fork 55 4 23)),
    (0x80009000900010, .force 50 14 (.force 16 31 (.force 48 15 (.force 51 49 (.force 0 32 (.force 17 34 (.fork 25 12 29)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006410000_e0080020000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006410000_44480100000,
     True.intro⟩

public theorem win_2004200080_10070000000000 : Winning 29 0x2004200080 0x10070000000000 :=
  nodePacked 43 0 false
    [(0x6eee70df7b5e7777, .force 15 48 (.force 3 11 (.force 63 23 (.fork 31 16 47)))),
    (0x800808, .force 31 16 (.force 15 48 (.force 47 63 (.force 39 35 (.force 38 36 (.force 4 55 (.fork 5 6 53))))))),
    (0x1000000008000, .force 31 16 (.force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 63 3 (.force 59 51 (.fork 27 11 19)))))))),
    (0x8000800080010000, .force 15 48 (.force 11 3 (.force 27 59 (.force 39 51 (.force 55 23 (.fork 38 4 36)))))),
    (0x1100000000000000, .force 31 16 (.force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 3 63 (.fork 15 11 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_100a0000000020 : Winning 29 0x2004200080 0x100a0000000020 :=
  nodePacked 22 0 false
    [(0xfdeff0df0100fd5f, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.fork 23 20 27))))),
    (0x200000072060200, .force 15 48 (.force 23 20 (.force 39 55 (.force 27 51 (.fork 31 16 19))))),
    (0x80010000, .force 15 48 (.force 3 11 (.force 20 23 (.force 30 18 (.force 60 45 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))))),
    (0x8980000, .force 18 30 (.force 48 15 (.force 3 33 (.force 16 31 (.force 0 32 (.force 2 1 (.fork 42 62 63)))))))]
    [40, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600080_100b0000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600080_100e0000000020,
     True.intro⟩

public theorem win_2004200080_100b0000000000 : Winning 29 0x2004200080 0x100b0000000000 :=
  nodePacked 42 0 false
    [(0x1, .force 15 48 (.force 3 11 (.force 5 53 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 2 58))))))),
    (0x7fee70567bde7f7e, .force 16 31 (.force 32 47 (.fork 0 48 63))),
    (0x8000, .force 31 16 (.force 63 0 (.force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 27 19 (.force 59 51 (.fork 25 8 24))))))))),
    (0x808980010000, .force 15 48 (.force 3 11 (.force 5 53 (.force 6 4 (.force 12 9 (.force 14 13 (.fork 10 0 2))))))),
    (0x8001000000000000, .force 31 16 (.force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 19 27 (.force 22 20 (.force 30 18 (.fork 28 25 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_100e0000000000 : Winning 29 0x2004200080 0x100e0000000000 :=
  nodePacked 40 0 false
    [(0x9101000000009101, .force 5 53 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))))))),
    (0x6eee40ce0a8e6e66, .force 16 31 (.force 48 15 (.force 0 32 (.force 20 60 (.force 24 28 (.force 8 56 (.fork 12 4 36))))))),
    (0xb011f1510008, .force 5 53 (.force 4 6 (.force 15 48 (.force 0 10 (.force 12 8 (.force 14 13 (.fork 38 50 55))))))),
    (0x10, .force 16 31 (.force 53 5 (.force 48 15 (.force 0 32 (.force 20 60 (.force 28 24 (.force 22 23 (.force 19 25 (.fork 18 17 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_10820000000020 : Winning 29 0x2004200080 0x10820000000020 :=
  nodePacked 38 0 false
    [(0xff6f7d0ffb4fff4f, .force 39 36 (.fork 55 4 23)),
    (0x80000000900010, .force 15 48 (.force 14 50 (.force 12 13 (.force 51 25 (.fork 39 27 36))))),
    (0x9000000000, .force 50 14 (.force 48 15 (.force 51 49 (.force 4 55 (.force 12 25 (.force 0 8 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_12000000000028 : Winning 29 0x2004200080 0x12000000000028 :=
  nodePacked 38 0 false
    [(0xff6dff0ffb4fff47, .force 39 36 (.fork 55 4 23)),
    (0x80000000000010, .force 16 31 (.force 48 15 (.force 0 32 (.force 36 39 (.force 12 24 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))))),
    (0x9000900000, .force 4 55 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 12 8 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_20024800000000 : Winning 29 0x2004200080 0x20024800000000 :=
  nodePacked 44 0 false
    [(0xff0fed970800ff7f, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0xb30b0000, .force 15 48 (.force 22 52 (.force 30 18 (.force 60 45 (.force 20 23 (.force 0 40 (.force 10 5 (.fork 42 58 63)))))))),
    (0xd0000040d40000, .force 31 16 (.force 15 48 (.force 63 47 (.force 0 42 (.force 5 10 (.force 6 4 (.force 3 11 (.force 9 12 (.fork 1 2 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_20120800000000 : Winning 29 0x2004200080 0x20120800000000 :=
  nodePacked 38 0 false
    [(0xff0fed97fb9fff0f, .force 4 55 (.force 6 5 (.fork 22 52 54))),
    (0xd0000000400070, .force 50 14 (.force 48 15 (.force 51 49 (.force 12 25 (.fork 36 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_20124000000000 : Winning 29 0x2004200080 0x20124000000000 :=
  nodePacked 35 0 false
    [(0xff0fed970800ff7f, .force 16 31 (.force 22 52 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))),
    (0xf3570000, .force 15 48 (.force 3 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))),
    (0xd0000000880000, .force 31 16 (.force 15 48 (.force 63 47 (.force 3 11 (.force 0 42 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_20200080000008 : Winning 29 0x2004200080 0x20200080000008 :=
  nodePacked 38 0 false
    [(0xff0fdf9f7b9fff07, .force 4 55 (.force 6 5 (.fork 22 52 54))),
    (0xd0000000400070, .force 50 14 (.force 48 15 (.force 36 39 (.force 12 24 (.fork 51 25 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_30060000000000 : Winning 29 0x2004200080 0x30060000000000 :=
  nodePacked 55 0 false
    [(0xff4ff00ffb5fff6f, .force 39 23 (.fork 38 4 36)),
    (0x5000000010, .force 23 39 (.force 31 16 (.force 15 48 (.force 63 47 (.fork 3 11 43))))),
    (0x8000800000, .force 31 16 (.force 15 48 (.force 63 47 (.force 51 59 (.force 38 4 (.force 14 50 (.fork 12 13 25)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004404004_204020002040000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004404004_4020002040200,
     True.intro⟩

public theorem win_2004200080_300a0000000000 : Winning 29 0x2004200080 0x300a0000000000 :=
  nodePacked 55 0 false
    [(0xff4ff00ffb4fff6f, .force 38 4 (.fork 39 23 36)),
    (0x5000100010, .force 31 16 (.force 15 48 (.force 63 47 (.force 51 59 (.fork 39 23 27))))),
    (0x8000800000, .force 15 48 (.force 4 38 (.force 5 6 (.force 0 10 (.force 31 16 (.fork 63 42 47))))))]
    [40, 42] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004404004_204000002040200,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004404004_4020002040200,
     True.intro⟩

public theorem win_2004200080_30820000000000 : Winning 29 0x2004200080 0x30820000000000 :=
  nodePacked 55 0 false
    [(0xff4f7d0ffb5fff6f, .force 39 23 (.fork 38 4 36)),
    (0x10, .force 31 16 (.force 39 23 (.force 15 48 (.force 51 27 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 12 36))))))))),
    (0x8000800000, .force 38 4 (.force 50 14 (.force 48 15 (.force 51 49 (.force 63 59 (.force 16 31 (.fork 0 32 42))))))),
    (0x1000000000, .force 31 16 (.force 39 23 (.force 15 48 (.force 51 27 (.force 63 59 (.force 0 42 (.force 17 34 (.force 25 29 (.fork 38 4 12))))))))),
    (0x4000000000, .force 23 39 (.force 31 16 (.force 19 27 (.force 22 20 (.force 30 18 (.fork 28 25 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_50060000000000 : Winning 29 0x2004200080 0x50060000000000 :=
  nodePacked 38 0 false
    [(0xff2ff00ffb4fff6f, .force 55 4 (.fork 39 23 36)),
    (0x80009000900010, .force 53 5 (.force 50 14 (.force 16 31 (.force 48 15 (.force 51 49 (.force 0 32 (.force 17 34 (.fork 25 12 29))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006410000_e00a0000000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2006410000_44480800000,
     True.intro⟩

public theorem win_2004200080_248000000000020 : Winning 29 0x2004200080 0x248000000000020 :=
  nodePacked 60 0 false
    [(0xeca6ff9ffb9f7f1f, .force 52 22 (.fork 48 15 56)),
    (0x10004000400040, .force 15 48 (.force 45 30 (.force 41 33 (.fork 11 3 56)))),
    (0x101000000008000, .force 16 31 (.force 22 52 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004200080_1048000000000020 : Winning 29 0x2004200080 0x1048000000000020 :=
  nodePacked 57 0 false
    [(0xec06ff9f2000ef5f, .force 16 31 (.force 22 52 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30)))))),
    (0xa00040530e1000, .force 31 16 (.force 15 48 (.force 63 47 (.force 3 11 (.force 23 43 (.fork 22 20 52)))))),
    (0x88910000, .force 15 48 (.force 11 3 (.force 41 56 (.force 52 22 (.force 61 1 (.force 49 53 (.fork 25 9 13))))))),
    (0x110000000400000, .force 48 15 (.force 16 31 (.force 0 32 (.force 63 42 (.force 53 58 (.force 49 61 (.force 25 13 (.force 29 17 (.force 12 46 (.fork 24 27 36))))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004424000_9000440000001,
     True.intro⟩

public theorem win_2004200080_2022000000000008 : Winning 29 0x2004200080 0x2022000000000008 :=
  nodePacked 57 0 false
    [(0xdd0dffcf0002ff67, .force 31 16 (.force 22 52 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29)))))),
    (0xc00010909d0010, .force 48 15 (.force 52 22 (.force 56 60 (.force 41 11 (.force 59 58 (.force 25 9 (.force 8 42 (.fork 24 27 40)))))))),
    (0x10000009400000, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 5 10 (.force 4 6 (.force 12 8 (.force 14 13 (.fork 38 50 55))))))))),
    (0x62000000, .force 31 16 (.force 15 48 (.force 22 52 (.force 23 20 (.force 27 19 (.fork 39 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004210000_8040080400000 : Winning 29 0x2004210000 0x8040080400000 :=
  nodePacked 25 0 false
    [(0x9dd5d9dd099cdfd9, .force 17 29 (.force 53 5 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x2002200250002002, .force 48 15 (.force 0 32 (.force 29 17 (.force 53 5 (.force 63 58 (.force 12 46 (.fork 24 27 36))))))),
    (0x220020000000020, .force 48 15 (.force 17 29 (.force 49 13 (.force 18 19 (.fork 33 1 3))))),
    (0x20020000, .force 48 15 (.force 0 32 (.force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.force 63 58 (.force 60 62 (.force 2 3 (.force 40 20 (.force 56 52 (.fork 24 8 27))))))))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004600080_8010024800000000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004600080_8010124000000000,
     True.intro⟩

public theorem win_2004220000_2010408 : Winning 29 0x2004220000 0x2010408 :=
  nodePacked 0 1 false
    [(0x7bdefbdff9dc7356, .force 48 15 (.force 53 5 (.fork 63 42 58))),
    (0x210000000008a0, .force 34 51 (.force 42 63 (.force 32 47 (.force 38 46 (.force 36 39 (.force 44 40 (.fork 35 33 41))))))),
    (0x8000, .force 51 34 (.force 53 5 (.force 63 42 (.force 48 58 (.force 49 50 (.force 1 33 (.fork 61 41 57))))))),
    (0x8400040000000000, .force 48 15 (.force 51 34 (.force 49 50 (.force 1 33 (.force 61 41 (.fork 53 5 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_82000408 : Winning 29 0x2004220000 0x82000408 :=
  nodePacked 38 0 false
    [(0xff4fff0f790dfb07, .force 36 39 (.force 5 53 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0xb0009000d00010, .force 50 14 (.force 48 15 (.force 51 49 (.force 0 34 (.force 32 16 (.fork 42 47 63)))))),
    (0xe0, .force 15 48 (.force 39 36 (.force 51 27 (.force 0 34 (.force 63 42 (.fork 55 4 59))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
