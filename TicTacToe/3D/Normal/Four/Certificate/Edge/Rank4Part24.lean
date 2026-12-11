module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_18009_1000002200020 : Winning 29 0x18009 0x1000002200020 :=
  nodePacked 37 1 false
    [(0x800000000004, .force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 12 44 (.force 8 4 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))))),
    (0xeee70de55145550, .force 2 1 (.force 7 11 (.force 22 52 (.force 42 62 (.force 47 32 (.force 63 31 (.force 43 23 (.fork 41 40 60)))))))),
    (0x2000, .force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 12 44 (.force 30 45 (.force 29 31 (.force 46 63 (.force 62 14 (.fork 2 1 42))))))))))),
    (0x188880000, .force 2 1 (.force 7 11 (.force 22 52 (.force 62 42 (.force 60 41 (.force 61 63 (.force 40 20 (.force 30 45 (.force 14 46 (.force 6 10 (.fork 12 9 13))))))))))),
    (0x2000000000000000, .force 1 2 (.force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 12 44 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63))))))))))),
    (0xc000000000000000, .force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 12 44 (.force 14 13 (.force 30 45 (.force 26 18 (.force 38 50 (.fork 6 9 54)))))))))))]
    [1, 7, 9, 11, 17, 22, 29, 40, 41, 42, 43, 52, 56, 60] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000000404,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000000c00,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000000440,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000000480,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044400000400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1064000000400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1444000000400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000100400,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400800d_1044000400402),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000200400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1044000800400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_101044000000400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_11044000000400,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1001044000000400,
     True.intro⟩

public theorem win_18009_1000002200040 : Winning 29 0x18009 0x1000002200040 :=
  nodePacked 60 1 false
    [(0x26200602004406b6, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 14 13 (.fork 46 62 63))))))),
    (0x9ded9dd99987900, .force 30 45 (.force 22 41 (.force 26 18 (.force 10 5 (.force 42 58 (.fork 2 1 62)))))),
    (0xc000000040000000, .force 20 40 (.force 28 24 (.force 22 41 (.force 12 44 (.force 7 11 (.force 52 37 (.fork 4 8 36))))))),
    (0x2000000000, .force 41 22 (.force 20 40 (.force 28 24 (.force 12 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))))]
    [17, 26, 29, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_408000000d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_4080001009,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_408000000b,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_2004080000009,
     True.intro⟩

public theorem win_18009_1000002200080 : Winning 29 0x18009 0x1000002200080 :=
  nodePacked 60 1 false
    [(0x2200062200440676, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62))))))),
    (0x9ded9dd99987900, .force 30 45 (.force 22 41 (.force 26 18 (.force 10 5 (.force 42 58 (.fork 2 1 62)))))),
    (0xc420200044000000, .force 22 41 (.force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 54 38 (.force 51 57 (.force 17 34 (.fork 19 18 35)))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_400800000d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_400800000b,
     True.intro⟩

public theorem win_18009_1000002200400 : Winning 29 0x18009 0x1000002200400 :=
  nodePacked 51 1 false
    [(0xfff6fff3fdd07bf6, .force 17 34 (.fork 19 18 35)),
    (0x400040000, .force 19 35 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))]
    [17, 19] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_4010008088,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_4010008028,
     True.intro⟩

public theorem win_18009_1000002200800 : Winning 29 0x18009 0x1000002200800 :=
  nodePacked 60 1 false
    [(0x626, .force 20 40 (.force 28 24 (.force 30 45 (.force 29 31 (.force 12 44 (.force 46 63 (.fork 14 13 62))))))),
    (0x9ded9dd999871d0, .force 30 45 (.force 22 41 (.force 26 18 (.force 10 5 (.force 42 58 (.fork 2 1 62)))))),
    (0xe620262240440000, .force 20 40 (.force 28 24 (.force 1 2 (.force 5 10 (.force 12 44 (.fork 9 6 13)))))),
    (0x4000000, .force 10 5 (.force 30 45 (.force 2 1 (.force 14 6 (.force 62 46 (.fork 22 41 42))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_400100000d,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_400100000b,
     True.intro⟩

public theorem win_18009_1000002201000 : Winning 29 0x18009 0x1000002201000 :=
  nodePacked 51 1 false
    [(0xfff6ffe3fcd06ff6, .force 17 34 (.fork 19 18 35)),
    (0x400040000, .force 19 35 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))))]
    [17, 19, 24, 36] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_4004008088,
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_20026000c0_10004004008028),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_400400c008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_4004004008008,
     True.intro⟩

public theorem win_18009_1000002220000 : Winning 29 0x18009 0x1000002220000 :=
  nodePacked 29 1 false
    [(0x90, .force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.force 30 60 (.force 31 28 (.force 63 47 (.fork 12 14 46)))))))),
    (0xfffcffdfdddc0100, .force 5 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12))))),
    (0x2000, .force 11 7 (.force 10 5 (.force 9 8 (.force 2 1 (.fork 6 12 14))))),
    (0x2002000004000, .force 5 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 5, 6, 9, 10, 11, 12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00800,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e02000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_189008_8000000e00001,
     True.intro⟩

public theorem win_18009_1000006000002 : Winning 29 0x18009 0x1000006000002 :=
  nodePacked 27 2 false
    [(0xfff6ff73f1f07ff4, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x4000e0000, .force 11 7 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))),
    (0x800000000, .force 5 10 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 39))))))),
    (0x8000000000, .force 5 10 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 35))))))),
    (0x8000000000000, .force 11 7 (.force 43 59 (.force 63 23 (.force 42 21 (.force 41 40 (.force 47 31 (.force 37 32 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000006000004 : Winning 29 0x18009 0x1000006000004 :=
  nodePacked 27 1 false
    [(0xfff2ff73f1f07ff2, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x40004000e0000, .force 11 7 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))),
    (0x800000000, .force 10 5 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 39))))))),
    (0x8000000000, .force 10 5 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 35))))))),
    (0x8000000000000, .force 11 7 (.force 43 59 (.force 63 23 (.force 42 21 (.force 41 40 (.force 47 31 (.force 37 32 (.force 45 33 (.fork 60 22 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000006000020 : Winning 29 0x18009 0x1000006000020 :=
  nodePacked 27 1 false
    [(0xfff6ff73f1f07fd6, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x400060000, .force 51 39 (.force 19 35 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x8000800080000, .force 2 1 (.force 11 7 (.force 43 59 (.force 63 23 (.force 42 21 (.force 41 40 (.fork 22 60 62))))))),
    (0x8000000000, .force 2 1 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000006000040 : Winning 29 0x18009 0x1000006000040 :=
  nodePacked 27 1 false
    [(0xfff6ff73f1f07fb6, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x400060000, .force 51 39 (.force 19 35 (.force 23 31 (.force 43 63 (.fork 11 7 59))))),
    (0x8000800080000, .force 2 1 (.force 11 7 (.force 43 59 (.force 63 23 (.force 42 21 (.force 41 40 (.fork 22 60 62))))))),
    (0x8000000000, .force 2 1 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1000006000080 : Winning 29 0x18009 0x1000006000080 :=
  nodePacked 51 1 false
    [(0xfff6fff3f0f07f76, .force 19 35 (.fork 17 18 34)),
    (0x401060000, .force 27 39 (.force 19 35 (.force 23 31 (.force 2 1 (.force 43 63 (.force 11 59 (.force 10 5 (.force 6 14 (.fork 9 8 12))))))))),
    (0x800000000, .force 27 39 (.force 17 34 (.force 10 5 (.force 19 18 (.force 23 31 (.force 43 63 (.force 2 1 (.force 6 14 (.force 11 59 (.fork 9 8 12))))))))))]
    [19, 27] (by decide +kernel)
    ⟨moveForcesPacked 27 39 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002600280_10020000108028),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_400002b000,
     True.intro⟩

public theorem win_18009_1000006000200 : Winning 29 0x18009 0x1000006000200 :=
  nodePacked 41 1 false
    [(0x2110000000000002, .force 7 11 (.force 60 22 (.force 40 20 (.force 43 42 (.force 23 63 (.force 39 55 (.force 35 47 (.fork 51 19 27)))))))),
    (0x42eef1fff00e78f0, .force 1 2 (.force 22 60 (.force 21 61 (.force 63 42 (.fork 23 20 43))))),
    (0x400500, .force 1 2 (.force 11 7 (.force 21 61 (.force 42 63 (.force 43 40 (.force 27 59 (.force 51 39 (.force 17 34 (.fork 19 18 35))))))))),
    (0x100000, .force 2 1 (.force 7 11 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))),
    (0x200000, .force 2 1 (.force 7 11 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 23 (.force 47 31 (.fork 37 32 52)))))))),
    (0x800000, .force 2 1 (.force 7 11 (.force 22 60 (.force 42 62 (.force 43 40 (.force 63 21 (.force 47 31 (.fork 37 32 52)))))))),
    (0xc000c0000000000, .force 1 2 (.force 7 11 (.force 22 60 (.force 21 61 (.force 20 23 (.force 52 37 (.force 4 36 (.fork 5 6 10)))))))),
    (0x1000000000000000, .force 1 2 (.force 10 5 (.force 11 7 (.force 21 61 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))))))]
    [2, 24, 27, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1006000000042,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1007000000040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_100e000000040,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_8001006000000040,
     True.intro⟩

public theorem win_18009_1000006000400 : Winning 29 0x18009 0x1000006000400 :=
  nodePacked 42 1 false
    [(0x7420010000500006, .force 7 11 (.force 63 21 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))),
    (0xbdef8fff00e7bf0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x200000, .force 2 1 (.force 7 11 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 47 31 (.fork 37 32 52)))))))),
    (0x800000, .force 2 1 (.force 7 11 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 21 (.force 47 31 (.fork 37 32 52)))))))),
    (0x20000000000, .force 11 7 (.force 63 21 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))]
    [24, 27, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208009_1007000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208009_100e000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100208009_8001006000000020,
     True.intro⟩

public theorem win_18009_1000006000800 : Winning 29 0x18009 0x1000006000800 :=
  nodePacked 41 1 false
    [(0x4, .force 5 10 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 1 61 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 44 35 (.force 36 32 (.fork 37 39 53))))))))))))),
    (0x4bdef0ffa08277f0, .force 1 2 (.force 21 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xa420090040140000, .force 2 1 (.force 10 5 (.force 6 14 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 34 17 (.fork 42 46 62))))))))),
    (0x480000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 61 (.force 42 63 (.force 40 43 (.force 38 55 (.force 44 35 (.force 36 32 (.fork 37 39 53)))))))))))),
    (0x200000, .force 2 1 (.force 10 5 (.force 6 14 (.force 22 60 (.force 42 62 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0x1000000010000000, .force 1 2 (.force 21 61 (.force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 38 44 (.force 55 4 (.fork 51 19 59))))))))),
    (0x40000000000, .force 1 2 (.force 61 21 (.force 60 22 (.force 62 63 (.force 20 40 (.force 30 45 (.force 14 46 (.force 12 13 (.fork 28 24 44)))))))))]
    [1, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1006000000084,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1007000000080,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_100e000000080,
     True.intro⟩

public theorem win_18009_1000006001000 : Winning 29 0x18009 0x1000006001000 :=
  nodePacked 24 1 false
    [(0x10000000002, .force 5 10 (.force 7 11 (.force 4 6 (.force 20 28 (.force 52 36 (.force 22 37 (.force 23 21 (.force 39 55 (.force 43 63 (.force 35 47 (.fork 51 19 27))))))))))),
    (0xece6fcbfe8ee4004, .force 10 5 (.force 11 7 (.force 8 9 (.force 40 56 (.fork 20 28 60))))),
    (0x100000000025f0, .force 2 1 (.force 20 28 (.force 60 40 (.force 22 41 (.force 21 23 (.fork 42 62 63)))))),
    (0x300000000000800, .force 2 1 (.force 10 5 (.force 14 6 (.force 20 28 (.force 60 40 (.force 30 45 (.force 62 46 (.fork 22 41 42))))))))]
    [9, 20, 28, 38, 41, 51, 60] (by decide +kernel)
    ⟨moveForcesPacked 20 28 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_20064000d0_10004000211021)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_59001_1000004420008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_59001_1000004480008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_59001_1020004400008,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_5d001_1004004402008),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_59001_1001000004400008,
     moveForcesPacked 28 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_b9008_9000002240001),
     True.intro⟩

public theorem win_18009_1000007000000 : Winning 29 0x18009 0x1000007000000 :=
  nodePacked 27 1 false
    [(0xfff6ff63f0f06ff6, .force 51 39 (.force 17 34 (.fork 19 18 35))),
    (0x8008c000e0000, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12)))))]
    [12, 36] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1081009_800000e008000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1081009_800800e000000,
     True.intro⟩

public theorem win_18009_100000e000000 : Winning 29 0x18009 0x100000e000000 :=
  nodePacked 24 1 false
    [(0x4004000006006, .force 10 5 (.force 11 7 (.force 20 28 (.force 40 60 (.fork 8 9 56))))),
    (0xfffaffbff0fe0010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x15e0, .force 20 28 (.force 60 40 (.force 22 41 (.force 21 23 (.force 2 1 (.fork 42 62 63)))))),
    (0x800, .force 2 1 (.force 10 5 (.force 14 6 (.force 13 12 (.force 20 28 (.force 60 40 (.force 30 45 (.force 62 46 (.fork 22 41 42)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_59001_1000044400040,
     True.intro⟩

public theorem win_18009_1000022200000 : Winning 29 0x18009 0x1000022200000 :=
  nodePacked 17 1 false
    [(0xfff6fff3ddd07ff6, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 5 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_1040002000002 : Winning 29 0x18009 0x1040002000002 :=
  nodePacked 8 2 false
    [(0xfffefbfffdfe7054, .force 11 7 (.fork 10 5 9)),
    (0x20, .force 11 7 (.force 9 10 (.fork 12 4 6))),
    (0x80, .force 10 5 (.force 9 11 (.fork 12 4 6))),
    (0x200, .force 5 10 (.force 7 11 (.fork 4 6 12)))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000802,
     True.intro⟩

public theorem win_18009_1040002000004 : Winning 29 0x18009 0x1040002000004 :=
  nodePacked 22 1 false
    [(0xe5fad0d9390a7cf2, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40))))),
    (0x2042b06c0040000, .force 7 11 (.force 5 10 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x900000, .force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.force 7 11 (.force 37 52 (.fork 5 10 53))))))),
    (0x1000000000200000, .force 7 11 (.force 52 37 (.force 5 10 (.force 6 4 (.force 54 38 (.force 55 53 (.force 39 23 (.force 51 27 (.force 19 35 (.fork 17 18 34)))))))))),
    (0x2000000000, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 17 34 (.force 39 27 (.force 23 55 (.fork 43 47 63)))))))))))]
    [8, 9, 26, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_8020004000802,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_2006448200_9020048010001)),
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281209_8020006000042),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_281009_108020004000002,
     True.intro⟩

public theorem win_18009_1040002000020 : Winning 29 0x18009 0x1040002000020 :=
  nodePacked 41 1 false
    [(0x6000000000400006, .force 11 7 (.force 26 56 (.force 31 21 (.force 63 47 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35)))))))),
    (0x96fef9ff799e7650, .force 1 2 (.force 21 61 (.force 26 31 (.fork 11 7 56)))),
    (0x200880, .force 2 1 (.force 60 22 (.force 20 40 (.force 28 24 (.force 12 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))))),
    (0x100000084000000, .force 7 11 (.force 22 60 (.force 52 37 (.force 1 2 (.force 21 61 (.force 23 20 (.force 55 39 (.force 38 4 (.fork 54 6 53)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1004000200410,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_81004000200400,
     True.intro⟩

public theorem win_18009_1040002000040 : Winning 29 0x18009 0x1040002000040 :=
  nodePacked 41 1 false
    [(0x6000000000404406, .force 11 7 (.force 26 56 (.force 31 21 (.force 63 47 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35)))))))),
    (0x96fef9ff799e3230, .force 1 2 (.force 21 61 (.force 26 31 (.fork 11 7 56)))),
    (0x100000080000880, .force 5 10 (.force 60 22 (.force 45 30 (.force 37 33 (.force 21 53 (.fork 1 2 61)))))),
    (0x200000, .force 2 1 (.force 60 22 (.force 20 40 (.force 28 24 (.force 12 44 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 22 60 (.force 21 61 (.force 23 20 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1004000200210,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_81004000200200,
     True.intro⟩

public theorem win_18009_1040002000080 : Winning 29 0x18009 0x1040002000080 :=
  nodePacked 51 1 false
    [(0xf7f6fbf3fdf07e76, .force 19 35 (.fork 17 18 34)),
    (0x400060000, .force 19 35 (.force 27 39 (.force 23 31 (.force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.force 43 63 (.fork 11 8 59))))))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 27 39 (.force 23 31 (.force 2 1 (.force 10 5 (.force 6 14 (.force 9 12 (.force 43 63 (.fork 11 8 59))))))))))]
    [8, 19, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1000004040028000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1000004000028020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1000204000028000,
     True.intro⟩

public theorem win_18009_1040002000100 : Winning 29 0x18009 0x1040002000100 :=
  nodePacked 59 1 false
    [(0xf7763033f5707676, .force 11 7 (.force 27 43 (.force 51 39 (.force 17 34 (.fork 19 18 35))))),
    (0x88cbcc088e0000, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206200400_1040020040008,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_206210400_1040080060008),
     True.intro⟩

public theorem win_18009_1040002000200 : Winning 29 0x18009 0x1040002000200 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 11 7 (.force 5 10 (.force 26 56 (.force 21 31 (.force 37 53 (.force 45 33 (.fork 60 22 30))))))),
    (0xc6eef9ff79de7470, .force 11 7 (.force 26 56 (.force 21 31 (.fork 1 2 61)))),
    (0x10000000200880, .force 2 1 (.force 60 22 (.force 20 40 (.force 28 24 (.force 12 44 (.force 30 45 (.force 29 31 (.force 46 63 (.fork 14 13 62))))))))),
    (0x84000000, .force 1 2 (.force 7 11 (.force 22 60 (.force 21 61 (.force 20 23 (.force 52 37 (.force 4 36 (.fork 5 6 10)))))))),
    (0x1100000000000000, .force 1 2 (.force 10 5 (.force 7 11 (.force 21 61 (.force 31 26 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_1004000200050,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100408009_81004000200040,
     True.intro⟩

public theorem win_18009_1040002000400 : Winning 29 0x18009 0x1040002000400 :=
  nodePacked 26 1 false
    [(0x3110000000000086, .force 31 21 (.force 63 47 (.force 23 43 (.force 19 27 (.force 17 18 (.fork 51 34 35)))))),
    (0xc6eef9ff79de7270, .force 11 7 (.force 21 31 (.force 41 56 (.fork 1 2 61)))),
    (0x800, .force 1 2 (.force 21 31 (.force 41 61 (.force 22 60 (.force 18 30 (.force 19 17 (.force 23 20 (.force 51 35 (.force 39 27 (.force 55 7 (.fork 63 43 59))))))))))),
    (0x80000000, .force 1 2 (.force 11 7 (.force 41 56 (.force 61 21 (.force 60 22 (.force 62 63 (.force 20 40 (.force 30 45 (.force 14 46 (.force 12 13 (.fork 28 24 44)))))))))))]
    [8, 21, 41, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_8020004000a00,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_8020004400200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_8060004000200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2081009_108020004000200,
     True.intro⟩

public theorem win_18009_1040002000800 : Winning 29 0x18009 0x1040002000800 :=
  nodePacked 8 1 false
    [(0xfffefbfffdfe0080, .force 2 1 (.force 10 5 (.force 6 14 (.fork 12 4 9))))]
    [1, 2, 4, 5, 6, 9, 10, 12, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000820,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002000c00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002001800,
     moveForcesPacked 12 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1900d_1040000404082),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_1040002004800,
     True.intro⟩

public theorem win_18009_1040002001000 : Winning 29 0x18009 0x1040002001000 :=
  nodePacked 51 1 false
    [(0xf7f6fbe3fcf06ef6, .force 19 35 (.fork 17 18 34)),
    (0x400060000, .force 19 35 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63))))),
    (0x80000, .force 39 27 (.force 7 11 (.force 23 55 (.force 43 63 (.force 10 5 (.force 2 1 (.force 14 6 (.force 34 17 (.force 50 18 (.force 26 38 (.force 35 47 (.force 21 31 (.force 22 20 (.force 37 52 (.force 33 32 (.fork 41 45 60)))))))))))))))),
    (0x800000000, .force 17 34 (.force 19 18 (.force 27 39 (.force 23 31 (.force 5 10 (.force 11 7 (.fork 43 59 63)))))))]
    [8, 24, 36, 59] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1000004044008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_100000400400c000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1004004004008000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002600040_1000204004008000,
     True.intro⟩

public theorem win_18009_1040002002000 : Winning 29 0x18009 0x1040002002000 :=
  nodePacked 37 1 false
    [(0x8420000000000426, .force 7 11 (.force 22 52 (.force 60 41 (.force 30 45 (.force 26 18 (.force 21 31 (.fork 20 23 40))))))),
    (0x42cef9df79de5250, .force 11 7 (.force 5 10 (.force 21 53 (.force 26 31 (.force 41 56 (.fork 1 2 61)))))),
    (0x110000080000880, .force 1 2 (.force 5 10 (.force 21 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0x2000020000200000, .force 2 1 (.force 5 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 20 36 (.force 40 60 (.force 8 12 (.fork 24 28 56))))))))),
    (0x1000000000000000, .force 11 7 (.force 5 10 (.force 21 53 (.force 26 31 (.force 1 2 (.fork 41 56 61))))))]
    [8, 26, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_1004000204010,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008029_1006000204400),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_81004000204000,
     True.intro⟩

public theorem win_18009_8000000700000 : Winning 29 0x18009 0x8000000700000 :=
  nodePacked 23 1 false
    [(0x7ff6735077007ff6, .force 48 32 (.force 18 33 (.force 63 43 (.force 31 47 (.fork 19 17 27))))),
    (0x80018caf880e0000, .force 7 11 (.force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000000b00000 : Winning 29 0x18009 0x8000000b00000 :=
  nodePacked 22 1 false
    [(0xfff6ffd0bb0a7ff6, .force 48 32 (.force 18 33 (.fork 26 30 37))),
    (0x1002f44040000, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200002 : Winning 29 0x18009 0x8000100200002 :=
  nodePacked 41 2 false
    [(0xeda6dddcfb9a7774, .force 7 11 (.force 22 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))),
    (0x880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x211202204040000, .force 5 10 (.force 7 11 (.force 4 6 (.force 60 22 (.force 20 40 (.force 28 24 (.fork 12 8 44))))))),
    (0x1040000000400000, .force 10 5 (.force 11 7 (.force 26 56 (.force 42 58 (.force 43 40 (.force 59 27 (.fork 8 9 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200004 : Winning 29 0x18009 0x8000100200004 :=
  nodePacked 60 1 false
    [(0x2015222644440002, .force 20 40 (.force 28 24 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 12 9 44)))))),
    (0xcfe2ddd8bb9a7770, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x880, .force 20 40 (.force 30 45 (.force 28 24 (.force 22 41 (.force 19 25 (.fork 18 17 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200020 : Winning 29 0x18009 0x8000100200020 :=
  nodePacked 37 1 false
    [(0xeef0dddcbb0e7706, .force 11 7 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33))))),
    (0x44900050, .force 1 2 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x100000000000880, .force 1 2 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.force 49 17 (.force 25 13 (.force 28 19 (.force 24 20 (.force 12 36 (.fork 9 6 57))))))))))),
    (0x400000, .force 1 2 (.force 11 7 (.force 26 48 (.force 41 56 (.force 33 45 (.force 49 17 (.force 25 13 (.force 9 57 (.force 8 10 (.fork 12 4 6)))))))))),
    (0x7000200000000, .force 1 2 (.force 7 11 (.force 22 52 (.force 60 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 30 45 (.fork 18 17 26))))))))),
    (0x1000200000000000, .force 2 1 (.force 7 11 (.force 22 52 (.force 42 62 (.force 48 26 (.force 18 33 (.force 34 50 (.force 38 46 (.force 36 39 (.force 12 24 (.fork 6 9 54)))))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104008009_8040000410400,
     True.intro⟩

public theorem win_18009_8000100200040 : Winning 29 0x18009 0x8000100200040 :=
  nodePacked 22 1 false
    [(0xeee6dddcfb9a7736, .force 7 11 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))),
    (0x11000000000880, .force 60 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 30 45 (.fork 18 17 26)))))),
    (0x1100200200040000, .force 2 1 (.force 7 11 (.force 10 5 (.force 37 52 (.force 42 62 (.fork 26 48 58)))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x2000000000, .force 2 1 (.force 11 7 (.force 42 62 (.force 41 60 (.force 26 56 (.fork 10 5 58)))))),
    (0x20000000000, .force 7 11 (.force 10 5 (.force 37 52 (.force 26 48 (.force 18 30 (.force 42 58 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200080 : Winning 29 0x18009 0x8000100200080 :=
  nodePacked 60 1 false
    [(0x100000000000006, .force 45 30 (.force 41 22 (.force 37 33 (.force 26 48 (.force 10 5 (.force 42 58 (.fork 40 20 43))))))),
    (0xeef4dddcbb907770, .force 22 41 (.force 1 2 (.force 30 45 (.force 18 26 (.force 17 19 (.fork 33 48 49)))))),
    (0x32222444e0800, .force 20 40 (.force 28 24 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200200 : Winning 29 0x18009 0x8000100200200 :=
  nodePacked 41 1 false
    [(0xeee6dddcbb0e7576, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x100000000000880, .force 10 5 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 42 58 (.fork 40 20 43))))))),
    (0x202240900000, .force 2 1 (.force 11 7 (.force 26 56 (.force 22 60 (.force 42 62 (.fork 10 5 58)))))),
    (0x400000, .force 1 2 (.force 10 5 (.force 11 7 (.force 26 56 (.force 42 58 (.force 40 43 (.force 37 48 (.force 45 33 (.fork 60 20 30))))))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 22 60 (.force 37 52 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x11000000000000, .force 10 5 (.force 11 7 (.force 26 56 (.force 42 58 (.force 40 43 (.fork 60 20 22)))))),
    (0x1000000000000000, .force 2 1 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 22 30 (.force 42 62 (.fork 10 5 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200400 : Winning 29 0x18009 0x8000100200400 :=
  nodePacked 22 1 false
    [(0xeca6fddcbb9a7376, .force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37))))),
    (0x11000000000880, .force 60 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 30 45 (.fork 18 17 26)))))),
    (0x40000, .force 7 11 (.force 52 37 (.force 60 41 (.force 20 40 (.force 24 28 (.force 36 4 (.fork 48 12 56))))))),
    (0x44000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48))))))),
    (0x340000200000000, .force 7 11 (.force 37 52 (.force 26 48 (.force 60 41 (.fork 30 18 45))))),
    (0x2000000000, .force 1 2 (.force 11 7 (.force 41 60 (.force 26 56 (.force 18 30 (.force 17 19 (.fork 33 48 49))))))),
    (0x20000000000, .force 1 2 (.force 7 11 (.force 37 52 (.force 26 48 (.force 18 30 (.force 17 19 (.force 49 33 (.force 13 25 (.force 9 5 (.fork 12 6 14)))))))))),
    (0x1000000000000000, .force 2 1 (.force 7 11 (.force 37 52 (.force 42 62 (.force 48 26 (.force 18 33 (.force 34 50 (.force 38 46 (.force 36 39 (.force 12 24 (.fork 6 9 54)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100200800 : Winning 29 0x18009 0x8000100200800 :=
  nodePacked 60 1 false
    [(0x426, .force 20 40 (.force 28 24 (.force 41 22 (.force 45 30 (.force 44 12 (.force 47 46 (.force 63 31 (.force 43 23 (.fork 35 38 39))))))))),
    (0xeef7eeeeeece0090, .force 20 40 (.force 28 24 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 44)))))),
    (0x100111011107340, .force 30 45 (.force 22 41 (.force 26 18 (.force 10 5 (.force 42 58 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000100201000 : Winning 29 0x18009 0x8000100201000 :=
  nodePacked 25 1 false
    [(0xac80040000002002, .force 10 5 (.force 11 7 (.force 9 8 (.force 41 57 (.force 60 22 (.force 20 40 (.force 24 28 (.fork 26 27 56)))))))),
    (0x5257f8def0de4004, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 26 58 (.force 56 41 (.fork 24 27 40))))))),
    (0x100010009000910, .force 1 2 (.force 5 10 (.force 9 13 (.force 41 57 (.force 60 22 (.force 45 30 (.force 33 37 (.force 17 49 (.fork 18 19 48))))))))),
    (0x80, .force 5 10 (.force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 20 40 (.force 24 28 (.force 30 45 (.force 26 27 (.force 56 11 (.fork 48 37 52))))))))))),
    (0x20002000000000, .force 5 10 (.force 1 2 (.force 9 13 (.force 11 7 (.force 41 57 (.force 26 56 (.force 24 27 (.force 28 20 (.fork 22 19 60))))))))),
    (0x20000000000, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 26 58 (.force 24 27 (.force 20 28 (.fork 40 56 60))))))))]
    [5, 6, 9, 10, 26] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000000800400041,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000000800400401,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000000800400021,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000000800400201,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000000802400001,
     True.intro⟩

public theorem win_18009_8004000200010 : Winning 29 0x18009 0x8004000200010 :=
  nodePacked 55 1 false
    [(0x2, .force 5 10 (.force 48 32 (.force 18 33 (.force 26 37 (.force 22 30 (.force 41 60 (.fork 11 7 56))))))),
    (0x2024020004006764, .force 7 11 (.force 23 39 (.force 48 32 (.force 18 33 (.force 19 17 (.force 31 27 (.fork 63 43 47))))))),
    (0x880, .force 5 10 (.force 1 2 (.force 48 32 (.force 37 26 (.force 33 18 (.force 49 17 (.fork 13 9 25))))))),
    (0xdf53fd9ff9de0000, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12)))))]
    [12, 25, 37] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_1002004040008,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202600040_1002000048008,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2026a0040_9002030040008)),
     True.intro⟩

public theorem win_18009_8004000201000 : Winning 29 0x18009 0x8004000201000 :=
  nodePacked 25 1 false
    [(0xff565900a9906fc6, .force 48 32 (.force 26 37 (.force 18 33 (.force 22 30 (.fork 19 17 28))))),
    (0x2000000020, .force 1 2 (.force 48 32 (.force 18 33 (.force 19 17 (.force 22 28 (.force 30 26 (.fork 60 41 45))))))),
    (0x1a09f504e0000, .force 10 5 (.force 11 7 (.force 8 9 (.force 42 59 (.force 26 58 (.force 24 27 (.fork 56 40 41))))))),
    (0x20060004000000, .force 5 10 (.force 1 2 (.force 13 9 (.force 11 7 (.force 48 32 (.force 33 18 (.fork 49 17 37)))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_8000040000400005,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_289008_c000040000400001,
     True.intro⟩

public theorem win_18009_8004002200000 : Winning 29 0x18009 0x8004002200000 :=
  nodePacked 12 1 false
    [(0xf7f7fbbfdddc6006, .force 4 8 (.force 5 10 (.fork 6 7 9))),
    (0x660, .force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0x800040000000980, .force 1 2 (.force 5 10 (.fork 9 6 13)))]
    [4, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_8004002200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_8004002220000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_8004022200000,
     True.intro⟩

public theorem win_18009_80004000280000 : Winning 29 0x18009 0x80004000280000 :=
  nodePacked 4 1 false
    [(0xff7fffbfffd67306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 1 2 (.force 12 8 (.force 48 32 (.force 33 18 (.force 37 26 (.force 49 17 (.fork 13 14 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_80004100200000 : Winning 29 0x18009 0x80004100200000 :=
  nodePacked 4 1 false
    [(0xff7fffbeffde7306, .force 5 10 (.fork 7 6 11)),
    (0x40, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x880, .force 1 2 (.force 5 10 (.force 9 13 (.fork 12 6 8)))),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [5] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1900b_2000020100200024),
     True.intro⟩

public theorem win_18009_80004400200000 : Winning 29 0x18009 0x80004400200000 :=
  nodePacked 4 1 false
    [(0xff7fbbbbffde7306, .force 5 10 (.fork 7 6 11)),
    (0x460, .force 1 2 (.force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 41 60 (.fork 33 18 45))))))),
    (0x880, .force 5 10 (.force 12 8 (.force 9 6 (.fork 13 1 14))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18019_80044400200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18019_80404400200000,
     True.intro⟩

public theorem win_18009_88004000200000 : Winning 29 0x18009 0x88004000200000 :=
  nodePacked 4 1 false
    [(0x7777ffbffdde6306, .force 5 10 (.fork 7 6 11)),
    (0x460, .force 1 2 (.force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))),
    (0x2000880, .force 12 8 (.force 5 10 (.force 9 6 (.fork 13 1 14))))]
    [12, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18019_88004000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18019_888004000200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18019_8088004000200000,
     True.intro⟩

public theorem win_18009_100000002220000 : Winning 29 0x18009 0x100000002220000 :=
  nodePacked 29 1 false
    [(0xa004000007676, .force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x2000000080, .force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.force 60 30 (.force 20 40 (.force 24 28 (.force 48 32 (.fork 12 14 36))))))))),
    (0xfef5ff9fdddc0100, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_100000020220000 : Winning 29 0x18009 0x100000020220000 :=
  nodePacked 25 1 false
    [(0xa000600000007ed6, .force 48 32 (.force 26 37 (.force 24 27 (.force 28 20 (.force 22 19 (.fork 18 30 33)))))),
    (0x20, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))),
    (0x5eff9fffdddc0100, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_100000400200004 : Winning 29 0x18009 0x100000400200004 :=
  nodePacked 12 1 false
    [(0xfefbfffbffda6002, .force 5 10 (.force 6 9 (.fork 4 7 8))),
    (0xfd0, .force 14 13 (.force 48 32 (.force 24 36 (.force 26 37 (.force 25 27 (.fork 38 50 51)))))),
    (0x20, .force 48 32 (.force 36 24 (.force 37 26 (.force 38 39 (.force 13 14 (.fork 25 49 51))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_19009_4010001200100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19009_104000400200004,
     True.intro⟩

public theorem win_18009_400000002220000 : Winning 29 0x18009 0x400000002220000 :=
  nodePacked 29 1 false
    [(0x3366, .force 48 32 (.force 33 18 (.force 7 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x80044004000010, .force 10 5 (.force 2 1 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x80, .force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.force 48 32 (.force 33 18 (.fork 37 26 41))))))),
    (0xc00, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xfb7ffbbfd9dc4000, .force 7 11 (.force 5 10 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_400000020220000 : Winning 29 0x18009 0x400000020220000 :=
  nodePacked 25 1 false
    [(0x22, .force 7 11 (.force 48 32 (.force 33 18 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))),
    (0x5ed4, .force 48 32 (.force 18 33 (.force 26 37 (.force 24 27 (.force 28 20 (.fork 22 19 30)))))),
    (0xdbffdbffd9dc0100, .force 5 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12))))),
    (0x2000240004002000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_800040102000000 : Winning 29 0x18009 0x800040102000000 :=
  nodePacked 8 1 false
    [(0xf7ff7bdefdfe7056, .force 10 5 (.fork 11 7 9)),
    (0x20, .force 11 7 (.force 9 10 (.fork 12 4 6))),
    (0x880, .force 2 1 (.force 12 4 (.force 10 5 (.fork 6 9 14)))),
    (0x200, .force 4 12 (.force 7 11 (.fork 5 6 10)))]
    [10, 37, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_800040102000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_800042102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_800840102000000,
     True.intro⟩

public theorem win_18009_801040002000000 : Winning 29 0x18009 0x801040002000000 :=
  nodePacked 8 1 false
    [(0xf7fefbfffdfe7056, .force 10 5 (.fork 11 7 9)),
    (0x20, .force 11 7 (.force 9 10 (.fork 12 4 6))),
    (0x880, .force 2 1 (.force 12 4 (.force 10 5 (.fork 6 9 14)))),
    (0x200, .force 5 10 (.force 7 11 (.fork 4 6 12)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18109_801040002000400,
     True.intro⟩

public theorem win_18009_2000000400200002 : Winning 29 0x18009 0x2000000400200002 :=
  nodePacked 41 2 false
    [(0xdffeddd0fbda7ff4, .force 48 32 (.force 37 26 (.fork 33 18 45))),
    (0x1202b04040000, .force 5 10 (.force 7 11 (.force 4 6 (.force 60 22 (.force 20 40 (.force 28 24 (.fork 12 8 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_2000000800200002 : Winning 29 0x18009 0x2000000800200002 :=
  nodePacked 41 2 false
    [(0xdffeddd4fbda7ff4, .force 48 32 (.force 33 18 (.fork 37 26 45))),
    (0x1202304040000, .force 5 10 (.force 7 11 (.force 4 6 (.force 60 22 (.force 20 40 (.force 28 24 (.fork 12 8 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_4000000002220000 : Winning 29 0x18009 0x4000000002220000 :=
  nodePacked 29 1 false
    [(0x88004000003776, .force 48 32 (.force 37 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x80, .force 5 10 (.force 48 32 (.force 33 18 (.force 1 2 (.force 13 9 (.force 45 61 (.fork 37 26 41))))))),
    (0x800, .force 48 32 (.force 26 37 (.force 18 33 (.force 30 22 (.force 28 31 (.force 20 24 (.fork 60 40 45))))))),
    (0xbf77ffbfdddc4000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_4000000020220000 : Winning 29 0x18009 0x4000000020220000 :=
  nodePacked 25 1 false
    [(0x2626, .force 7 11 (.force 48 32 (.force 37 26 (.force 22 52 (.force 33 18 (.fork 41 45 60)))))),
    (0xbffcfbded99c59d0, .force 48 32 (.force 37 26 (.force 13 49 (.force 1 2 (.fork 5 9 10))))),
    (0x3042104400000, .force 5 10 (.force 7 11 (.force 6 4 (.force 9 12 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000000080880000 : Winning 29 0x18009 0x8000000080880000 :=
  nodePacked 27 1 false
    [(0x6, .force 7 11 (.force 5 10 (.force 6 4 (.force 48 32 (.force 26 37 (.force 24 25 (.fork 12 9 36))))))),
    (0x7ff0ff7877707ff0, .force 2 1 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 51 17 39))))),
    (0xf008700060000, .force 1 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000000088080000 : Winning 29 0x18009 0x8000000088080000 :=
  nodePacked 23 1 false
    [(0x7fc6, .force 48 32 (.force 18 33 (.force 26 37 (.force 22 30 (.force 20 21 (.fork 60 40 41)))))),
    (0x7fffffff77760010, .force 2 1 (.force 11 7 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0x20, .force 11 7 (.force 48 32 (.force 18 33 (.force 26 37 (.force 41 56 (.fork 22 30 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8000000088800000 : Winning 29 0x18009 0x8000000088800000 :=
  nodePacked 19 1 false
    [(0x7ff7fff377707ff6, .force 17 18 (.fork 51 34 35)),
    (0x8000c00060000, .force 1 2 (.force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18009_8001000080000002 : Winning 29 0x18009 0x8001000080000002 :=
  nodePacked 60 2 false
    [(0x6adeeeee6eee6004, .force 20 40 (.force 28 24 (.force 5 10 (.force 12 44 (.force 7 11 (.fork 4 6 8)))))),
    (0x100100000cf0, .force 22 41 (.force 20 40 (.force 28 24 (.force 19 25 (.force 17 18 (.fork 51 34 35)))))),
    (0x11001100300, .force 30 45 (.force 22 41 (.force 18 26 (.force 19 17 (.force 25 28 (.force 51 35 (.force 54 57 (.fork 38 6 12)))))))),
    (0x100000010001000, .force 20 40 (.force 30 45 (.force 22 41 (.force 21 23 (.force 26 18 (.force 5 10 (.force 7 11 (.fork 37 52 53))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_24800040200,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_124000040200,
     True.intro⟩

public theorem win_18009_8001000080000004 : Winning 29 0x18009 0x8001000080000004 :=
  nodePacked 60 1 false
    [(0x6acef0df73063012, .force 22 41 (.force 20 40 (.force 21 23 (.force 5 10 (.force 7 11 (.fork 37 52 53)))))),
    (0x10000000a04ce0, .force 30 45 (.force 20 40 (.force 28 24 (.force 22 41 (.force 19 25 (.fork 18 17 26)))))),
    (0x100000000000300, .force 20 40 (.force 30 45 (.force 22 41 (.force 18 26 (.force 11 7 (.force 19 17 (.fork 28 24 25))))))),
    (0xe200c480000, .force 20 40 (.force 30 45 (.force 10 5 (.force 28 24 (.force 12 44 (.force 8 4 (.fork 9 6 11))))))),
    (0x10000100000, .force 30 45 (.force 22 41 (.force 18 26 (.force 19 17 (.force 25 28 (.force 51 35 (.force 54 57 (.fork 38 6 12))))))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_24840000200,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2006400040_124040000200,
     True.intro⟩

end TicTacToe.Qubic
