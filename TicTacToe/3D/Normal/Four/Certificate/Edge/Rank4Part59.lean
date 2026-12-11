module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004220000_400011020 : Winning 29 0x2004220000 0x400011020 :=
  nodePacked 41 0 false
    [(0xdffdddd9fbdcefdd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 11 56 (.force 25 29 (.force 27 24 (.force 59 43 (.force 9 57 (.fork 8 10 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_402010200 : Winning 29 0x2004220000 0x402010200 :=
  nodePacked 41 0 false
    [(0xdffdddd9f9dcfdfd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 18 22))))),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 5 53 (.force 0 10 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_402010400 : Winning 29 0x2004220000 0x402010400 :=
  nodePacked 41 0 false
    [(0xdffdddd9f9dcfbfd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0x200200000000, .force 48 15 (.force 56 11 (.force 60 52 (.force 61 1 (.force 63 62 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_402010800 : Winning 29 0x2004220000 0x402010800 :=
  nodePacked 22 0 false
    [(0xeeeeddd0b9987777, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x1101220b40048008, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x10000000000080, .force 5 53 (.force 20 23 (.force 15 48 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_402011000 : Winning 29 0x2004220000 0x402011000 :=
  nodePacked 38 0 false
    [(0xff0fff0bf98ced07, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x50000000500208, .force 48 15 (.force 36 39 (.force 55 4 (.force 53 5 (.force 63 58 (.force 51 59 (.fork 50 14 49))))))),
    (0x20000000000060, .force 48 15 (.force 4 55 (.force 36 39 (.force 52 20 (.force 56 60 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))))),
    (0x9000000000, .force 48 15 (.force 55 4 (.force 53 5 (.force 52 54 (.force 63 58 (.force 51 59 (.fork 50 14 49)))))))]
    [4, 7, 55] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_8004000080280,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_8004000010280,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_8004010000280,
     True.intro⟩

public theorem win_2004220000_402014000 : Winning 29 0x2004220000 0x402014000 :=
  nodePacked 41 0 false
    [(0xdffdddd9f9dcbffd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_403010000 : Winning 29 0x2004220000 0x403010000 :=
  nodePacked 20 0 false
    [(0xff0fff8bf80cff0f, .force 53 5 (.force 22 23 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0xf0005000000070, .force 48 15 (.force 22 23 (.force 18 30 (.force 33 3 (.force 1 49 (.fork 41 45 61)))))),
    (0xc00080, .force 15 48 (.force 5 53 (.force 0 10 (.force 60 40 (.force 45 30 (.force 41 33 (.force 61 1 (.fork 63 42 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_480001020 : Winning 29 0x2004220000 0x480001020 :=
  nodePacked 41 0 false
    [(0xdffdddd97bddefdd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 11 56 (.force 25 29 (.force 27 24 (.force 59 43 (.force 9 57 (.fork 8 10 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_482000400 : Winning 29 0x2004220000 0x482000400 :=
  nodePacked 41 0 false
    [(0xdffdddd979ddfbfd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0x200200000000, .force 48 15 (.force 56 11 (.force 60 52 (.force 61 1 (.force 63 62 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_710000000 : Winning 29 0x2004220000 0x710000000 :=
  nodePacked 35 0 false
    [(0x8420840000150429, .force 25 29 (.force 49 13 (.force 24 27 (.force 48 15 (.force 12 36 (.fork 51 38 50)))))),
    (0x7bde7bd06ac87bd6, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47))))),
    (0x1000001008000, .force 16 31 (.force 18 19 (.force 5 53 (.force 22 30 (.force 29 25 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))),
    (0x80000000, .force 48 15 (.force 53 5 (.force 29 25 (.force 63 58 (.force 12 46 (.force 36 24 (.force 0 42 (.force 38 39 (.fork 4 8 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_c02010000 : Winning 29 0x2004220000 0xc02010000 :=
  nodePacked 33 0 false
    [(0xdffdddd1f9dcfffd, .force 1 49 (.fork 41 45 61)),
    (0x2002000000000002, .force 41 45 (.force 56 11 (.force 48 15 (.force 60 52 (.fork 3 18 22))))),
    (0x220000000000, .force 1 49 (.force 48 15 (.force 3 18 (.force 53 5 (.force 63 58 (.fork 0 2 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_c82000000 : Winning 29 0x2004220000 0xc82000000 :=
  nodePacked 33 0 false
    [(0xdffdddd179ddfffd, .force 1 49 (.fork 41 45 61)),
    (0x2002220000000002, .force 48 15 (.force 53 5 (.force 63 58 (.force 0 42 (.force 16 32 (.fork 18 3 19))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_d02000000 : Winning 29 0x2004220000 0xd02000000 :=
  nodePacked 33 0 false
    [(0xdffdddd0f9ddfffd, .force 1 49 (.fork 41 45 61)),
    (0x2002220000000002, .force 16 31 (.force 48 15 (.fork 18 3 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_e02000000 : Winning 29 0x2004220000 0xe02000000 :=
  nodePacked 32 0 false
    [(0x1000000008001, .force 16 31 (.force 18 19 (.force 5 53 (.force 22 30 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0xfffeffd079dc7ffe, .force 16 31 (.fork 48 0 15)),
    (0x80010000, .force 48 15 (.force 53 5 (.force 63 58 (.fork 42 0 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_e10000000 : Winning 29 0x2004220000 0xe10000000 :=
  nodePacked 32 0 false
    [(0x1000000018001, .force 25 29 (.force 24 27 (.force 42 47 (.force 10 58 (.force 8 59 (.force 11 9 (.fork 56 40 41))))))),
    (0xfffeffd06bdc7ffe, .force 48 15 (.fork 16 0 31)),
    (0x80000000, .force 48 15 (.force 0 16 (.fork 42 47 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1402010000 : Winning 29 0x2004220000 0x1402010000 :=
  nodePacked 41 0 false
    [(0xdffdddc9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_4402001000 : Winning 29 0x2004220000 0x4402001000 :=
  nodePacked 51 0 false
    [(0x8000801081010401, .force 48 15 (.force 49 50 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x7fd63b8a78dc6bde, .force 31 16 (.force 5 53 (.force 15 48 (.force 63 47 (.fork 0 10 42))))),
    (0x21000100008020, .force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 3 43 (.force 42 0 (.force 62 2 (.fork 60 41 61)))))))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004401040_8024002000200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004401040_208004002000200,
     True.intro⟩

public theorem win_2004220000_8402010000 : Winning 29 0x2004220000 0x8402010000 :=
  nodePacked 41 0 false
    [(0xdffddd59f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_10402010000 : Winning 29 0x2004220000 0x10402010000 :=
  nodePacked 41 0 false
    [(0xdffddcd9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 18 22))))),
    (0x200200000000, .force 53 5 (.force 56 11 (.force 61 1 (.force 57 49 (.force 58 59 (.fork 48 15 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20002000201 : Winning 29 0x2004220000 0x20002000201 :=
  nodePacked 57 1 false
    [(0xed4ffc0f0100fd0e, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x9000d0000000d0, .force 48 15 (.force 16 31 (.force 18 19 (.force 3 33 (.force 22 30 (.force 23 20 (.force 63 43 (.fork 53 5 58)))))))),
    (0x20, .force 15 48 (.force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 39 55 (.force 51 27 (.force 3 11 (.force 43 63 (.force 47 35 (.force 42 32 (.force 2 62 (.force 34 50 (.fork 38 36 46))))))))))))))),
    (0x20000000100000, .force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.force 48 15 (.force 60 56 (.force 51 54 (.force 49 50 (.fork 33 1 3))))))))),
    (0x1000010000000000, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))))))]
    [16, 18, 19, 22, 23, 27, 28, 29, 30, 31] (by decide +kernel)
    ⟨transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1010000022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000001022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000000022200010,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000004022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000000022200040,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000000022200020,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1080000022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000000022a00000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000008022200000,
     transportedSparse sym134 (by decide +kernel) (by decide +kernel) win_2004520000_1000000022200080,
     True.intro⟩

public theorem win_2004220000_20002010001 : Winning 29 0x2004220000 0x20002010001 :=
  nodePacked 38 1 false
    [(0xfd0efd0ef98cfd0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xa0000000000010, .force 48 15 (.force 50 14 (.force 49 51 (.force 33 1 (.force 18 3 (.force 2 34 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 54 53 (.force 58 62 (.force 42 10 (.force 15 48 (.force 32 47 (.force 51 27 (.force 59 63 (.fork 57 56 60))))))))))))),
    (0x500091005000c0, .force 48 15 (.force 50 14 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58))))))]
    [9, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_44400000088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_44000008088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_444000000088,
     True.intro⟩

public theorem win_2004220000_20002040001 : Winning 29 0x2004220000 0x20002040001 :=
  nodePacked 7 1 false
    [(0xfd0ffd0ff989fd0e, .force 5 53 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22))))),
    (0x1000100010, .force 15 48 (.force 3 11 (.force 52 22 (.force 53 5 (.force 55 54 (.force 23 39 (.force 63 43 (.fork 31 16 47)))))))),
    (0xe000c000000060, .force 15 48 (.force 3 11 (.force 22 52 (.force 23 20 (.force 63 43 (.fork 31 16 47)))))),
    (0x400000, .force 5 53 (.force 4 6 (.force 16 31 (.force 38 55 (.force 14 50 (.force 36 39 (.force 48 15 (.force 24 12 (.fork 20 28 52))))))))),
    (0x10000000000000, .force 5 53 (.force 4 6 (.force 15 48 (.force 3 11 (.force 55 38 (.force 23 39 (.force 63 43 (.fork 31 16 47))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220080_20002040201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220080_200020002040001,
     True.intro⟩

public theorem win_2004220000_20002080001 : Winning 29 0x2004220000 0x20002080001 :=
  nodePacked 22 1 false
    [(0xfd07ed17f905ed0e, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xd810c8000010d0, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58)))))),
    (0x20000000000020, .force 18 30 (.force 7 52 (.force 23 20 (.force 15 48 (.force 3 11 (.force 63 43 (.fork 31 16 47))))))),
    (0x100000, .force 15 48 (.force 5 53 (.force 7 52 (.force 3 11 (.force 4 6 (.force 18 30 (.force 55 38 (.force 23 39 (.force 63 43 (.fork 31 16 47)))))))))),
    (0x800000, .force 48 15 (.force 5 53 (.force 52 7 (.force 31 16 (.force 30 18 (.force 28 29 (.force 60 56 (.force 12 44 (.force 36 24 (.force 4 20 (.fork 38 39 55)))))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_44400000018,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_444000000018,
     True.intro⟩

public theorem win_2004220000_20002100001 : Winning 29 0x2004220000 0x20002100001 :=
  nodePacked 60 1 false
    [(0xedfedddf39807dfe, .force 16 31 (.force 15 48 (.force 30 45 (.fork 18 19 22)))),
    (0x40000, .force 48 15 (.force 52 56 (.force 31 16 (.force 7 22 (.force 5 53 (.force 4 6 (.force 38 55 (.force 50 14 (.force 36 39 (.force 12 24 (.force 28 44 (.force 29 30 (.force 63 46 (.force 62 61 (.force 54 58 (.fork 51 49 57)))))))))))))))),
    (0x80000, .force 48 15 (.force 52 56 (.force 31 16 (.force 22 7 (.force 30 18 (.force 28 29 (.force 12 44 (.force 36 24 (.force 38 39 (.force 55 4 (.fork 53 5 54))))))))))),
    (0x40000000, .force 48 15 (.force 52 56 (.force 16 31 (.force 7 22 (.force 5 53 (.force 4 6 (.force 38 55 (.force 50 14 (.force 49 51 (.force 33 1 (.fork 18 3 19))))))))))),
    (0x200080000000, .force 48 15 (.force 52 56 (.force 22 7 (.force 18 30 (.force 19 16 (.force 3 33 (.force 51 35 (.force 57 54 (.force 49 50 (.fork 53 5 61))))))))))]
    [9, 15, 16, 22, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004a01000_8040004020400000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004a01000_8001004020400000,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004a09000_80010040a0400000),
     moveForcesPacked 53 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 19 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2084a81020_802000402a410000))),
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2004c01080_10000002208048),
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_2004a01000_8000004020400040,
     True.intro⟩

public theorem win_2004220000_20002400001 : Winning 29 0x2004220000 0x20002400001 :=
  nodePacked 3 1 false
    [(0xfdfefddd699079d6, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x200000420, .force 15 48 (.force 16 31 (.force 7 11 (.force 19 18 (.force 51 35 (.force 39 27 (.force 55 23 (.fork 38 4 36)))))))),
    (0x80010000, .force 48 15 (.force 33 18 (.force 49 1 (.force 50 51 (.force 38 14 (.force 39 36 (.force 55 4 (.force 23 7 (.force 63 43 (.fork 53 5 58))))))))))]
    [9, 15, 18, 19, 28, 48, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_20002400201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_20002408001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_20002440001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_20002480001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_20012400001,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 19 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042b0008_1020082440001)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004220008_200020002400001,
     True.intro⟩

public theorem win_2004220000_20002800001 : Winning 29 0x2004220000 0x20002800001 :=
  nodePacked 38 1 false
    [(0xfd0ffd0ff90dfd0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xf00010005000d0, .force 16 31 (.force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.fork 18 3 19)))))),
    (0x20, .force 50 14 (.force 39 36 (.force 55 4 (.force 15 48 (.force 51 27 (.force 63 59 (.fork 31 16 47))))))),
    (0x8000000000, .force 16 31 (.force 50 14 (.force 48 15 (.force 51 49 (.force 55 4 (.force 63 59 (.fork 53 5 58)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_44400100008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_444000100008,
     True.intro⟩

public theorem win_2004220000_2000a000001 : Winning 29 0x2004220000 0x2000a000001 :=
  nodePacked 22 1 false
    [(0xfdfffddf3190fdfe, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_45400000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_445000000008,
     True.intro⟩

public theorem win_2004220000_20012000001 : Winning 29 0x2004220000 0x20012000001 :=
  nodePacked 22 1 false
    [(0xfdfffddf0990fdfe, .force 18 30 (.fork 16 19 31)),
    (0xe00d0000, .force 52 7 (.force 20 23 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_80044400000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_80444000000008,
     True.intro⟩

public theorem win_2004220000_20020000801 : Winning 29 0x2004220000 0x20020000801 :=
  nodePacked 22 1 false
    [(0xfffffddf0b90f7fe, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20022000001 : Winning 29 0x2004220000 0x20022000001 :=
  nodePacked 22 1 false
    [(0xfdfffddf0990fdfe, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 52 7 (.force 20 23 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_40044400000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_40444000000008,
     True.intro⟩

public theorem win_2004220000_20042000001 : Winning 29 0x2004220000 0x20042000001 :=
  nodePacked 38 1 false
    [(0xfd0ffd0fb98dfd0e, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0x90009000100010, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 48 15 (.force 33 3 (.fork 49 1 51))))))),
    (0x600000004000e0, .force 15 48 (.force 39 36 (.force 51 27 (.force 55 4 (.force 63 59 (.fork 31 16 47))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_20044400000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_20444000000008,
     True.intro⟩

public theorem win_2004220000_20082000001 : Winning 29 0x2004220000 0x20082000001 :=
  nodePacked 22 1 false
    [(0xfd07ed17790ded0e, .force 7 52 (.force 5 53 (.force 4 6 (.force 55 38 (.fork 23 20 39))))),
    (0xd810c8000010d0, .force 48 15 (.force 18 30 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58)))))),
    (0x20, .force 18 30 (.force 7 52 (.force 23 20 (.force 39 55 (.force 36 38 (.force 15 48 (.force 3 11 (.force 51 27 (.fork 19 16 35))))))))),
    (0x20000000900000, .force 7 52 (.force 18 30 (.force 19 16 (.force 48 15 (.force 3 33 (.force 51 35 (.force 50 49 (.force 38 14 (.force 54 6 (.force 62 58 (.fork 2 34 42)))))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_10044400000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_10444000000008,
     True.intro⟩

public theorem win_2004220000_20402000200 : Winning 29 0x2004220000 0x20402000200 :=
  nodePacked 57 0 false
    [(0x9001000000008001, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))))),
    (0x65fe000000002422, .force 48 15 (.force 16 31 (.force 18 19 (.force 3 33 (.force 22 30 (.force 23 20 (.force 63 43 (.fork 0 32 42)))))))),
    (0x800fddbf9dd59dc, .force 48 15 (.force 53 5 (.force 63 58 (.force 61 49 (.force 60 62 (.force 52 56 (.fork 54 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_40002000108 : Winning 29 0x2004220000 0x40002000108 :=
  nodePacked 59 0 false
    [(0x8007c0070000f801, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x77703b9079dc0666, .force 48 15 (.force 16 31 (.force 0 32 (.force 51 34 (.force 50 49 (.force 38 14 (.fork 55 4 63))))))),
    (0x80000080010090, .force 15 48 (.force 5 53 (.force 0 10 (.force 51 34 (.force 27 39 (.force 11 43 (.force 41 56 (.force 33 45 (.fork 1 49 61))))))))),
    (0x8004800000000, .force 53 5 (.force 48 15 (.force 58 63 (.force 56 57 (.force 52 60 (.force 54 55 (.force 7 22 (.force 41 11 (.force 1 61 (.force 62 50 (.fork 33 45 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_80402010000 : Winning 29 0x2004220000 0x80402010000 :=
  nodePacked 41 0 false
    [(0xdffdd5d9f9dcfffd, .force 33 45 (.fork 1 49 61)),
    (0x2002000000000002, .force 48 15 (.force 56 11 (.force 60 52 (.force 33 45 (.fork 3 18 22))))),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 1 61 (.force 0 2 (.fork 5 10 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_100402010000 : Winning 29 0x2004220000 0x100402010000 :=
  nodePacked 41 0 false
    [(0xdffdcdd9f9dcfffd, .force 1 61 (.fork 33 45 49)),
    (0x2002200200000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 5 53 (.force 0 10 (.force 63 42 (.force 23 43 (.fork 22 20 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_200402008000 : Winning 29 0x2004220000 0x200402008000 :=
  nodePacked 22 0 false
    [(0x6fff5fdb39907fff, .force 16 31 (.fork 18 19 30)),
    (0x80008000800d0000, .force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x1000000000000000, .force 30 18 (.force 7 52 (.force 5 53 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_421004000000200,
     True.intro⟩

public theorem win_2004220000_200402010000 : Winning 29 0x2004220000 0x200402010000 :=
  nodePacked 22 0 false
    [(0xeeeeddd9b9987777, .force 18 30 (.force 52 7 (.force 48 15 (.force 60 56 (.fork 3 33 41))))),
    (0x1101020240048808, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0x10000000000080, .force 48 15 (.force 23 20 (.force 53 5 (.force 63 58 (.force 3 43 (.fork 18 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_400402010000 : Winning 29 0x2004220000 0x400402010000 :=
  nodePacked 38 0 false
    [(0xff0fbf0bf98cff0f, .force 5 53 (.force 4 55 (.force 7 6 (.force 36 39 (.fork 52 20 22))))),
    (0xa00000000000f0, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))),
    (0x50009000500000, .force 48 15 (.force 55 4 (.force 50 14 (.force 53 5 (.force 51 49 (.fork 63 58 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_400482000000 : Winning 29 0x2004220000 0x400482000000 :=
  nodePacked 38 0 false
    [(0xff4fbf0b790dff0f, .force 36 39 (.force 5 53 (.force 4 55 (.force 52 20 (.fork 7 6 22))))),
    (0xa00000000000f0, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))),
    (0x10009000d00000, .force 48 15 (.force 55 4 (.force 50 14 (.force 53 5 (.force 51 49 (.fork 63 58 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_404402000000 : Winning 29 0x2004220000 0x404402000000 :=
  nodePacked 42 0 false
    [(0x8420000000000421, .force 48 15 (.force 16 31 (.force 47 32 (.force 18 19 (.force 33 3 (.force 1 49 (.fork 41 45 61))))))),
    (0x7bd6bb9bf9dd6bde, .force 48 15 (.force 58 10 (.fork 53 5 63))),
    (0x8000, .force 16 31 (.force 18 19 (.force 32 47 (.force 63 0 (.force 22 30 (.force 23 20 (.force 3 43 (.force 33 48 (.fork 41 45 60))))))))),
    (0x1000000000000, .force 16 31 (.force 18 19 (.force 32 47 (.force 58 10 (.force 53 5 (.force 22 30 (.force 52 7 (.force 54 55 (.fork 62 2 50)))))))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6006000020_8400040000200400,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_6006000020_400040000200401,
     True.intro⟩

public theorem win_2004220000_440402000000 : Winning 29 0x2004220000 0x440402000000 :=
  nodePacked 38 0 false
    [(0xf70fbb0bf90dfe4f, .force 39 36 (.force 55 4 (.force 53 5 (.force 7 23 (.fork 52 22 54))))),
    (0xf0001000d000b0, .force 16 31 (.force 50 14 (.force 48 15 (.force 0 32 (.force 49 51 (.force 33 1 (.fork 18 3 19))))))),
    (0x8000000000, .force 16 31 (.force 18 19 (.force 50 14 (.force 48 15 (.force 0 32 (.force 33 3 (.fork 49 1 51)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_200024800000200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_200124000000200,
     True.intro⟩

public theorem win_2004220000_800402008000 : Winning 29 0x2004220000 0x800402008000 :=
  nodePacked 63 0 false
    [(0x420040000000421, .force 16 31 (.force 18 19 (.force 22 30 (.force 23 20 (.force 3 43 (.force 33 48 (.fork 41 45 60))))))),
    (0x7bde7bdbf9dd7bde, .force 53 5 (.force 58 48 (.fork 42 0 10))),
    (0x1000000000000, .force 53 5 (.force 16 31 (.force 18 19 (.force 22 30 (.force 52 7 (.force 55 54 (.force 4 38 (.fork 20 23 36))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_800402010000 : Winning 29 0x2004220000 0x800402010000 :=
  nodePacked 41 0 false
    [(0xdffd5dd9f9dcfffd, .force 1 61 (.fork 33 45 49)),
    (0x2002200200000002, .force 53 5 (.force 48 15 (.force 63 58 (.force 0 42 (.force 56 11 (.force 60 52 (.force 20 40 (.fork 22 3 23))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1000202000008 : Winning 29 0x2004220000 0x1000202000008 :=
  nodePacked 18 0 false
    [(0xfffeffdd79d0fff7, .fork 16 19 31),
    (0x80090000, .force 53 5 (.force 22 30 (.force 52 7 (.force 55 54 (.force 4 38 (.fork 20 23 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_8000402001000 : Winning 29 0x2004220000 0x8000402001000 :=
  nodePacked 38 0 false
    [(0x21000000000021, .force 16 31 (.force 18 19 (.force 50 14 (.force 22 30 (.force 7 52 (.force 23 20 (.fork 55 4 39))))))),
    (0x7bd07b8b78dc6bde, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47))))),
    (0x8406840080018400, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x1001000000, .force 16 31 (.force 48 15 (.force 53 5 (.force 63 58 (.fork 0 32 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_8000402010000 : Winning 29 0x2004220000 0x8000402010000 :=
  nodePacked 38 0 false
    [(0xff07ff0bf90cff4f, .force 39 36 (.force 55 4 (.force 7 23 (.force 53 5 (.fork 52 22 54))))),
    (0x90000000000010, .force 50 14 (.force 5 53 (.force 39 36 (.force 15 48 (.force 0 10 (.force 63 42 (.force 47 31 (.force 35 43 (.force 41 44 (.force 1 61 (.fork 33 45 49))))))))))),
    (0x60000000000020, .force 50 14 (.force 39 36 (.force 55 4 (.force 7 23 (.force 15 48 (.force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))))),
    (0x9000d00080, .force 4 55 (.force 15 48 (.force 5 53 (.force 0 10 (.force 12 8 (.fork 14 13 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_8004402000000 : Winning 29 0x2004220000 0x8004402000000 :=
  nodePacked 12 0 false
    [(0x59d09999f9dd0ddd, .force 5 53 (.force 15 48 (.force 13 14 (.force 1 9 (.force 41 61 (.fork 33 45 49)))))),
    (0x2626220200006222, .force 48 15 (.force 24 36 (.force 16 31 (.force 20 28 (.force 22 23 (.fork 18 19 30)))))),
    (0x8000, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 4 6 (.force 0 8 (.force 32 48 (.fork 42 47 63))))))))),
    (0x1000000000000, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 4 6 (.force 0 8 (.force 10 15 (.fork 42 58 63))))))))),
    (0x8000000000000000, .force 5 53 (.force 16 31 (.force 18 19 (.force 22 30 (.force 7 52 (.force 4 6 (.force 0 8 (.fork 15 10 48))))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004221000_8044402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004221000_8404402000000,
     True.intro⟩

public theorem win_2004220000_10000000000007 : Winning 29 0x2004220000 0x10000000000007 :=
  nodePacked 3 4 false
    [(0xffeeffdd7bd07bd0, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x1000200008420, .force 16 31 (.force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))),
    (0x800d0000, .force 25 29 (.force 24 27 (.force 5 53 (.force 48 15 (.force 12 36 (.force 51 38 (.fork 49 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_1000000000000b : Winning 29 0x2004220000 0x1000000000000b :=
  nodePacked 2 4 false
    [(0xffeeffdd0080fff0, .force 16 31 (.force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))),
    (0x2d05d0000, .force 25 29 (.force 49 13 (.force 24 27 (.force 48 15 (.force 51 50 (.fork 12 36 38)))))),
    (0x1000023000000, .force 16 31 (.force 18 19 (.force 50 34 (.force 14 38 (.force 10 6 (.force 42 58 (.fork 22 30 62))))))),
    (0x8000000, .force 15 48 (.force 16 31 (.force 25 29 (.force 13 49 (.force 14 12 (.force 50 38 (.fork 18 19 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_10000008002001 : Winning 29 0x2004220000 0x10000008002001 :=
  nodePacked 3 1 false
    [(0xffe6ff5d73d00bd6, .force 48 15 (.force 18 33 (.fork 16 19 31))),
    (0x8008000045420, .force 15 48 (.force 11 7 (.force 41 56 (.force 60 22 (.fork 45 30 33))))),
    (0x1000200008000, .force 25 29 (.force 16 31 (.force 19 18 (.force 51 35 (.force 12 38 (.force 9 6 (.force 41 57 (.fork 22 28 60)))))))),
    (0x80090000, .force 48 15 (.force 33 18 (.force 1 49 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_10000020000003 : Winning 29 0x2004220000 0x10000020000003 :=
  nodePacked 22 2 false
    [(0xffefffdf0b90fff0, .force 18 30 (.fork 16 19 31)),
    (0x90000, .force 18 30 (.force 48 15 (.force 3 33 (.force 23 20 (.force 63 43 (.fork 53 5 58)))))),
    (0x90000000, .force 30 18 (.force 5 53 (.force 23 20 (.force 15 48 (.force 60 45 (.force 3 41 (.force 7 11 (.force 55 39 (.fork 4 6 38))))))))),
    (0x40000000, .force 20 23 (.force 16 31 (.force 28 24 (.fork 19 18 25))))]
    [2, 3, 18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_4000008000000e,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_4000008000000d,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004600040_4000008000002c,
     True.intro⟩

public theorem win_2004220000_10020020000001 : Winning 29 0x2004220000 0x10020020000001 :=
  nodePacked 25 1 false
    [(0xffeffddf0080fffe, .force 16 31 (.force 24 27 (.force 19 18 (.fork 28 20 22)))),
    (0xd05d0000, .force 48 15 (.force 49 13 (.force 51 50 (.force 24 27 (.fork 12 36 38))))),
    (0x9000000, .force 16 31 (.force 48 15 (.force 49 13 (.force 33 1 (.fork 18 3 19)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_12000008000001 : Winning 29 0x2004220000 0x12000008000001 :=
  nodePacked 41 1 false
    [(0x2000000022002002, .force 33 45 (.force 48 15 (.force 16 31 (.fork 18 3 19)))),
    (0xdfedddddd1dddffc, .force 29 25 (.force 45 33 (.fork 61 1 13))),
    (0x200200000000, .force 11 56 (.force 25 29 (.force 9 57 (.force 53 5 (.force 10 8 (.force 58 42 (.fork 48 15 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_12000020000001 : Winning 29 0x2004220000 0x12000020000001 :=
  nodePacked 18 1 false
    [(0xffedffdf5bd0fffe, .fork 16 19 31),
    (0x90000, .force 22 30 (.force 23 20 (.force 48 15 (.force 3 33 (.force 63 43 (.fork 53 5 58)))))),
    (0x80000000, .force 19 16 (.force 22 30 (.force 28 25 (.force 23 20 (.force 48 15 (.force 3 33 (.force 35 51 (.force 63 43 (.fork 53 5 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20000002000009 : Winning 29 0x2004220000 0x20000002000009 :=
  nodePacked 38 1 false
    [(0x90009000100090, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 62 42 (.fork 54 6 58))))))),
    (0x800180001100be60, .force 16 31 (.force 50 14 (.force 4 55 (.force 36 39 (.force 52 20 (.force 18 19 (.fork 22 7 30))))))),
    (0x7f067f0f604c0100, .force 16 31 (.force 48 15 (.force 4 55 (.force 36 39 (.force 24 12 (.fork 20 28 52)))))),
    (0x8000088014000, .force 48 15 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 56 60 (.force 41 11 (.force 1 61 (.fork 33 45 49))))))))),
    (0x40000000800000, .force 16 31 (.force 19 18 (.force 48 15 (.force 36 39 (.force 24 12 (.force 20 28 (.fork 4 52 55)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_404000000d,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_404000000b,
     True.intro⟩

public theorem win_2004220000_20000002000081 : Winning 29 0x2004220000 0x20000002000081 :=
  nodePacked 38 1 false
    [(0x7346730e70cc660e, .force 39 36 (.force 55 4 (.force 15 48 (.force 51 27 (.force 63 59 (.fork 31 16 47)))))),
    (0x8099889101109830, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 62 42 (.fork 54 6 58))))))),
    (0xc00040088010140, .force 50 14 (.force 39 36 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 60 22 (.fork 56 11 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20000002008001 : Winning 29 0x2004220000 0x20000002008001 :=
  nodePacked 38 1 false
    [(0x6f477e0f31007b4e, .force 36 39 (.force 4 55 (.force 52 20 (.force 16 31 (.force 18 19 (.fork 22 7 30)))))),
    (0x90009000100090, .force 16 31 (.force 18 19 (.force 50 14 (.force 2 34 (.force 22 30 (.force 54 6 (.fork 62 42 58))))))),
    (0x40010000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 14 50 (.force 6 5 (.force 10 2 (.force 42 58 (.force 34 46 (.force 32 47 (.force 35 33 (.fork 44 40 41)))))))))))),
    (0x1008010008000000, .force 39 36 (.force 55 4 (.force 23 7 (.force 16 31 (.force 18 19 (.fork 22 20 30))))))]
    [5, 10, 18, 19, 22, 23, 31, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004040040008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004240000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004040000028,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004040000018,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004040200008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_1004040100008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_11004040000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_101004040000008,
     moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_20064000c0_1011004040000008),
     True.intro⟩

public theorem win_2004220000_20000002010001 : Winning 29 0x2004220000 0x20000002010001 :=
  nodePacked 38 1 false
    [(0x1000220000000002, .force 50 14 (.force 48 15 (.force 51 49 (.force 39 36 (.force 55 4 (.force 23 7 (.force 63 59 (.force 3 43 (.force 19 35 (.force 18 33 (.fork 22 20 30))))))))))),
    (0xeec0dd1cb19803d4, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 3 18 (.force 41 45 (.force 56 11 (.fork 60 22 52)))))))),
    (0xc000108046008, .force 48 15 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 56 60 (.force 41 11 (.force 1 61 (.fork 33 45 49))))))))),
    (0x2000200000400, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 48 15 (.force 5 6 (.force 24 12 (.force 56 60 (.force 40 8 (.force 44 32 (.fork 41 11 35))))))))))),
    (0x110000000400800, .force 50 14 (.force 48 15 (.force 49 51 (.force 33 1 (.force 41 45 (.force 35 44 (.force 34 32 (.fork 18 2 3)))))))),
    (0x40009000, .force 4 55 (.force 36 39 (.force 52 20 (.force 7 22 (.force 14 50 (.force 6 5 (.force 10 2 (.force 42 58 (.force 34 46 (.force 32 47 (.force 35 33 (.fork 44 40 41))))))))))))]
    [5, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040040088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4041000088,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2006400040_4040008088,
     True.intro⟩

public theorem win_2004220000_20000002040001 : Winning 29 0x2004220000 0x20000002040001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 11 56 (.force 15 48 (.force 3 7 (.force 45 33 (.fork 60 22 30))))),
    (0xdfddddddf9d9fffc, .force 33 45 (.fork 1 49 61)),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 61 1 (.force 60 22 (.force 63 62 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_20000002080001 : Winning 29 0x2004220000 0x20000002080001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 48 15 (.force 56 11 (.force 33 45 (.force 3 18 (.fork 60 22 52))))),
    (0xdfdddddde995fffc, .force 33 45 (.fork 1 49 61)),
    (0x200000000000, .force 31 16 (.force 1 61 (.force 49 33 (.force 48 15 (.force 50 51 (.force 38 14 (.force 55 4 (.force 39 36 (.force 7 23 (.force 56 11 (.fork 52 22 60)))))))))))]
    [22, 28, 33] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_8020001200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_2008000001200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_8000001240002,
     True.intro⟩

public theorem win_2004220000_20000002400001 : Winning 29 0x2004220000 0x20000002400001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 33 45 (.force 48 15 (.force 16 31 (.fork 18 3 19)))),
    (0xdfdddddde995fffc, .force 33 45 (.fork 1 49 61)),
    (0x200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 61 1 (.force 16 31 (.force 19 18 (.force 51 35 (.force 39 27 (.force 38 36 (.force 55 4 (.force 63 59 (.force 14 50 (.force 60 62 (.force 45 30 (.fork 13 12 29))))))))))))))),
    (0x200000000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 1 61 (.force 16 31 (.force 19 18 (.force 35 51 (.force 38 44 (.force 55 4 (.force 39 36 (.force 47 43 (.force 32 42 (.fork 33 34 49)))))))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_8020001200002,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2006420000_2008020001200000,
     True.intro⟩

public theorem win_2004220000_20000002800001 : Winning 29 0x2004220000 0x20000002800001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 33 45 (.force 48 15 (.force 16 31 (.fork 18 3 19)))),
    (0xdfddddddf95dfffc, .force 33 45 (.fork 1 49 61)),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 61 1 (.force 60 22 (.force 63 62 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004220000_2000000a000001 : Winning 29 0x2004220000 0x2000000a000001 :=
  nodePacked 41 1 false
    [(0x2002000000000002, .force 48 15 (.force 16 31 (.force 33 45 (.fork 18 3 19)))),
    (0xdfddddddf1ddfffc, .force 33 45 (.fork 1 49 61)),
    (0x200200000000, .force 11 56 (.force 15 48 (.force 3 7 (.force 61 1 (.force 60 22 (.force 63 62 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
