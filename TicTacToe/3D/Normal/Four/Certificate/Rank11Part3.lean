module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_11802415811_104124005300102 : Winning 22 0x11802415811 0x104124005300102 :=
  nodePacked 61 2 false
    [(0xdefbeca7f88e0004, .force 15 13 (.force 7 3 (.fork 5 6 10))),
    (0xa6e8, .force 19 28 (.force 17 18 (.force 34 51 (.fork 32 33 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_104124015200102 : Winning 22 0x11802415811 0x104124015200102 :=
  nodePacked 61 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_104124085200102 : Winning 22 0x11802415811 0x104124085200102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.force 7 3 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_2104124005280100 : Winning 22 0x11802415811 0x2104124005280100 :=
  nodePacked 1 2 false
    [(0xceebeca7f886a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.fork 3 2 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_2104124005300100 : Winning 22 0x11802415811 0x2104124005300100 :=
  nodePacked 1 2 false
    [(0x800001008000c, .force 13 15 (.force 5 9 (.force 7 6 (.fork 37 49 52)))),
    (0xdef3eca7e886a6e0, .force 19 28 (.fork 3 2 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_2104124015200100 : Winning 22 0x11802415811 0x2104124015200100 :=
  nodePacked 1 2 false
    [(0xceebeca7e88ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 15 13 (.fork 3 2 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802415811_2104124085200100 : Winning 22 0x11802415811 0x2104124085200100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 3 2 (.fork 15 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_11802419811_100124005380102 : Winning 22 0x11802419811 0x100124005380102 :=
  nodePacked 61 2 false
    [(0xdefbeca7f8862204, .force 7 3 (.fork 5 6 10)),
    (0x8, .force 5 10 (.force 7 6 (.force 37 52 (.fork 13 14 49)))),
    (0x460, .force 7 3 (.force 37 52 (.fork 13 14 49))),
    (0x4000000000000, .force 14 13 (.force 7 3 (.fork 5 6 10)))]
    [7, 14] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120c090720448_1048001248898021),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120c090720408_1048000248898021,
     True.intro⟩

public theorem win_11802419811_100124005384100 : Winning 22 0x11802419811 0x100124005384100 :=
  nodePacked 50 1 false
    [(0xdefbeca7f8862204, .force 7 3 (.fork 5 6 10)),
    (0x4e8, .force 48 32 (.force 51 49 (.force 34 17 (.force 2 18 (.force 62 42 (.force 58 54 (.force 27 39 (.force 59 43 (.fork 63 53 55)))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1048001018078401,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1208001018078401,
     True.intro⟩

public theorem win_11802419811_100124105300102 : Winning 22 0x11802419811 0x100124105300102 :=
  nodePacked 61 2 false
    [(0xdef3eca2e88026e4, .force 19 28 (.force 17 18 (.fork 51 3 34))),
    (0x8, .force 5 10 (.force 7 6 (.force 37 52 (.fork 13 14 49)))),
    (0xc0004100e0000, .force 14 13 (.force 7 3 (.fork 5 6 10)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120c090720408_1048000068898021,
     True.intro⟩

public theorem win_11802419811_100124105304100 : Winning 22 0x11802419811 0x100124105304100 :=
  nodePacked 50 1 false
    [(0xdefbeca6f88e2204, .force 7 3 (.fork 5 6 10)),
    (0x8, .force 19 28 (.force 17 18 (.force 51 34 (.force 27 39 (.force 59 43 (.force 31 23 (.fork 63 47 55))))))),
    (0x4e0, .force 19 28 (.force 51 3 (.fork 17 18 34)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1048000018878401,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1208000018878401,
     True.intro⟩

public theorem win_11802419811_110124005280102 : Winning 22 0x11802419811 0x110124005280102 :=
  nodePacked 61 2 false
    [(0xceebcca7988606ec, .force 60 20 (.force 45 30 (.fork 13 14 29))),
    (0x1000200060102000, .force 48 32 (.force 7 3 (.fork 5 6 10))),
    (0x4000000000000, .force 14 13 (.force 7 3 (.fork 5 6 10)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120c090720408_1048000249888021,
     True.intro⟩

public theorem win_11802419811_110124005284100 : Winning 22 0x11802419811 0x110124005284100 :=
  nodePacked 50 1 false
    [(0xceebeca7f8862204, .force 60 20 (.force 7 3 (.fork 5 6 10))),
    (0x10000000001004e8, .force 48 32 (.force 51 49 (.force 34 17 (.force 2 18 (.force 62 42 (.force 58 54 (.force 27 39 (.force 59 43 (.fork 63 53 55)))))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1048001028078401,
     transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_10484c4581020_1208001028078401,
     True.intro⟩

public theorem win_11802419811_2100124005380100 : Winning 22 0x11802419811 0x2100124005380100 :=
  nodePacked 1 2 false
    [(0x8c, .force 5 10 (.fork 13 9 14)),
    (0xdefbeca7f8862660, .fork 3 2 7),
    (0x4000000000000, .force 14 13 (.fork 3 2 7))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419813_2100124005384100,
     True.intro⟩

public theorem win_11802419811_2100124105300100 : Winning 22 0x11802419811 0x2100124105300100 :=
  nodePacked 1 2 false
    [(0x8c, .force 5 10 (.fork 13 9 14)),
    (0xdefbeca6f88e2660, .fork 3 2 7),
    (0x4000000000000, .force 14 13 (.fork 3 2 7))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419813_2100124105304100,
     True.intro⟩

public theorem win_11802419811_2110124005280100 : Winning 22 0x11802419811 0x2110124005280100 :=
  nodePacked 1 2 false
    [(0x100000000008c, .force 60 20 (.force 5 10 (.fork 13 9 14))),
    (0xdeeaeca6f8962660, .force 48 32 (.fork 3 2 7)),
    (0x4000100000000, .force 14 13 (.fork 3 2 7))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11802419813_2110124005284100,
     True.intro⟩

public theorem win_11882401813_2100124005214100 : Winning 22 0x11882401813 0x2100124005214100 :=
  nodePacked 50 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 3 2 (.force 6 9 (.fork 7 5 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11882401813_2104124005210100 : Winning 22 0x11882401813 0x2104124005210100 :=
  nodePacked 14 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 3 2 (.fork 15 7 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11882405811_104124005210102 : Winning 22 0x11882405811 0x104124005210102 :=
  nodePacked 61 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 29 30 (.fork 13 15 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_11882405811_2104124005210100 : Winning 22 0x11882405811 0x2104124005210100 :=
  nodePacked 1 2 false
    [(0xceebeca7788ea6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 19 (.force 3 2 (.fork 15 7 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_118a2401811_100124005290102 : Winning 22 0x118a2401811 0x100124005290102 :=
  nodePacked 61 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 45 13 (.force 63 46 (.force 15 47 (.force 7 3 (.fork 5 6 10))))))]
    [14, 17, 18, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120849070040c_10480002488a8021,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120849070040c_10080002488a8023,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120849070040c_100a0002488a8021,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_120849070040c_12080002488a8021,
     True.intro⟩

public theorem win_118a2401811_100124005294100 : Winning 22 0x118a2401811 0x100124005294100 :=
  nodePacked 50 1 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000000000, .force 63 46 (.force 47 15 (.force 43 39 (.force 59 27 (.force 51 55 (.force 34 17 (.force 18 2 (.force 33 32 (.fork 3 23 48)))))))))]
    [1, 17, 18, 20, 61] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a492804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a4d2800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a4b2800,
     moveForcesPacked 28 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20881d4208188_80084202ac92800),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2088154208188_480084200a492800,
     True.intro⟩

public theorem win_118a2401811_1001240052b0100 : Winning 22 0x118a2401811 0x1001240052b0100 :=
  nodePacked 18 1 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x100000, .force 28 30 (.force 63 46 (.force 47 15 (.force 43 39 (.force 3 23 (.force 6 9 (.force 7 5 (.force 37 52 (.force 42 32 (.fork 2 1 62)))))))))),
    (0x10000000000000, .force 63 46 (.force 47 15 (.force 43 39 (.force 3 23 (.force 1 2 (.force 9 6 (.force 13 5 (.force 61 45 (.fork 60 20 62))))))))),
    (0x1000000000000000, .force 28 30 (.force 52 20 (.force 7 37 (.force 5 6 (.fork 15 3 10)))))]
    [1, 14, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2441811_1001240052b0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2441811_1001240052b4100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2441811_1041240052b0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2441811_21001240052b0100,
     True.intro⟩

public theorem win_118a2401811_1001240052d0100 : Winning 22 0x118a2401811 0x1001240052d0100 :=
  nodePacked 17 1 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 34 51 (.force 33 32 (.force 1 49 (.force 3 2 (.force 6 9 (.fork 7 5 15)))))))]
    [1, 14, 50, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2421811_1001240052d0102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2421811_1001240052d4100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2421811_1041240052d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2421811_21001240052d0100,
     True.intro⟩

public theorem win_118a2401811_104124005290100 : Winning 22 0x118a2401811 0x104124005290100 :=
  nodePacked 14 1 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 15 13 (.fork 63 46 47)))]
    [1, 17, 18, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2405811_104124005290102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2405811_1041240052b0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2405811_1041240052d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2405811_2104124005290100,
     True.intro⟩

public theorem win_118a2401811_2100124005290100 : Winning 22 0x118a2401811 0x2100124005290100 :=
  nodePacked 1 2 false
    [(0xceebeca75880a6ec, .fork 20 52 60),
    (0x1010000000100000, .force 28 30 (.force 3 2 (.force 15 7 (.fork 63 46 47))))]
    [14, 17, 18, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2401813_2100124005294100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2401813_21001240052b0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2401813_21001240052d0100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118a2401813_2104124005290100,
     True.intro⟩

public theorem win_12903209018_1101124010110021 : Winning 22 0x12903209018 0x1101124010110021 :=
  nodePacked 52 1 false
    [(0xeeecec96e0ce0fc6, .force 26 27 (.fork 13 14 49)),
    (0x200000c006000, .force 11 7 (.force 29 17 (.force 63 46 (.fork 47 31 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c02c010c1_80107e4020000008 : Winning 22 0x12c02c010c1 0x80107e4020000008 :=
  nodePacked 47 1 false
    [(0x5fef0093dd3fce06, .fork 4 5 8),
    (0x2000000000000130, .force 13 49 (.fork 20 21 60))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24248299202_2001001017540018,
     True.intro⟩

public theorem win_12c02c010c1_8010de4020000008 : Winning 22 0x12c02c010c1 0x8010de4020000008 :=
  nodePacked 45 1 false
    [(0x6fef00935d0f6f36, .fork 20 21 60),
    (0x1000000000300000, .fork 4 5 8)]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24248389202_2001001017450009,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24248389202_2001001117450008,
     True.intro⟩

public theorem win_12c22402209_80027e4000801000 : Winning 22 0x12c22402209 0x80027e4000801000 :=
  nodePacked 47 1 false
    [(0x6ff50093dd0dcdf6, .force 60 20 (.fork 17 21 51)),
    (0x1008000000320000, .force 28 19 (.fork 1 2 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c22701100_764011820010 : Winning 22 0x12c22701100 0x764011820010 :=
  nodePacked 47 0 false
    [(0x3ff00891080c0eed, .force 13 49 (.force 15 14 (.force 26 48 (.fork 31 16 63)))),
    (0x2000200006002, .force 5 53 (.force 0 60 (.force 15 10 (.force 31 63 (.fork 26 16 48))))),
    (0x8000, .force 33 32 (.force 60 0 (.force 52 7 (.force 49 13 (.force 48 56 (.force 3 18 (.fork 51 19 50))))))),
    (0xc00d0000c4010000, .force 13 49 (.force 5 53 (.force 0 60 (.fork 15 10 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c22701100_d64011820010 : Winning 22 0x12c22701100 0xd64011820010 :=
  nodePacked 45 0 false
    [(0xdffd0893cc0dceef, .fork 13 49 61),
    (0x2002000000002000, .force 60 0 (.force 52 7 (.force 48 56 (.fork 15 26 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c22c000c1_80107e4000001008 : Winning 22 0x12c22c000c1 0x80107e4000001008 :=
  nodePacked 47 1 false
    [(0x6fef0093cd0fef36, .fork 20 21 60),
    (0x1000000000100000, .force 28 19 (.fork 17 21 51)),
    (0x200000, .force 60 20 (.force 33 32 (.force 49 13 (.fork 17 1 51)))),
    (0x10000000, .force 60 20 (.force 33 32 (.force 49 13 (.fork 17 1 21))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c22c000c1_8010de4000001008 : Winning 22 0x12c22c000c1 0x8010de4000001008 :=
  nodePacked 45 1 false
    [(0x5fed00934d374f36, .force 28 19 (.fork 13 49 61)),
    (0x2002000010082000, .force 60 20 (.fork 17 21 51))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_25248388202_2001000017451009,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_25248388202_2001000117451008,
     True.intro⟩

public theorem win_12c22c02201_80027e4000001008 : Winning 22 0x12c22c02201 0x80027e4000001008 :=
  nodePacked 47 1 false
    [(0x7ff50093cd15cdf6, .force 28 19 (.fork 17 21 51)),
    (0x80000102a0000, .force 60 20 (.force 52 7 (.force 48 56 (.fork 32 16 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14402609428_80e0004024a81 : Winning 22 0x14402609428 0x80e0004024a81 :=
  nodePacked 56 1 false
    [(0xf607f09bf19d2106, .force 54 6 (.force 55 4 (.fork 53 37 52))),
    (0xf0002000000050, .force 24 8 (.force 28 19 (.fork 20 16 23)))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2064000529428_1000212022206281,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2064000529428_3000012022206281,
     True.intro⟩

public theorem win_14402609428_1080e0004024281 : Winning 22 0x14402609428 0x1080e0004024281 :=
  nodePacked 11 1 false
    [(0xfe07f09bf99d2106, .force 54 6 (.force 55 4 (.fork 53 37 52))),
    (0x50000000000050, .force 37 53 (.force 36 39 (.force 44 32 (.fork 28 19 60)))),
    (0x2000000000, .force 20 23 (.force 28 19 (.force 16 24 (.force 44 60 (.force 32 36 (.force 33 35 (.force 48 18 (.force 54 6 (.force 55 4 (.force 53 52 (.force 63 58 (.force 29 46 (.fork 31 30 47))))))))))))),
    (0x20000000000000, .force 20 23 (.force 28 19 (.force 44 60 (.force 36 32 (.fork 24 16 48))))),
    (0x80000000000000, .force 28 19 (.force 37 53 (.force 44 60 (.fork 36 32 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14644604408_10042e2100048004 : Winning 22 0x14644604408 0x10042e2100048004 :=
  nodePacked 47 0 false
    [(0x2020001, .force 20 23 (.force 6 54 (.force 9 12 (.force 16 31 (.force 8 11 (.fork 24 28 56)))))),
    (0xcffa509801001bf2, .force 31 16 (.force 28 29 (.force 23 20 (.fork 19 25 27)))),
    (0x20010000b8992000, .force 4 55 (.force 6 54 (.force 12 9 (.force 0 8 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16000e89402_b00000008210404d : Winning 22 0x16000e89402 0xb00000008210404d :=
  nodePacked 62 4 false
    [(0xffefe0f78072bb0, .force 36 39 (.fork 48 24 26)),
    (0x1000005000000, .force 39 36 (.fork 7 52 55)),
    (0x9000000000, .force 52 7 (.force 26 48 (.force 58 42 (.force 54 50 (.fork 55 4 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16105489002_100110001015008d : Winning 22 0x16105489002 0x100110001015008d :=
  nodePacked 33 4 false
    [(0xeee6ee90e0a26f70, .force 34 35 (.fork 25 27 51)),
    (0x1800080a000000, .force 56 8 (.fork 41 11 45)),
    (0x400000000, .force 50 14 (.fork 25 27 51))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16305489002_110110001015008d,
     True.intro⟩

public theorem win_16105489002_110110001011008d : Winning 22 0x16105489002 0x110110001011008d :=
  nodePacked 52 4 false
    [(0xeeeaee9ceaa20f70, .fork 14 13 50),
    (0x4000200006000, .force 18 30 (.fork 25 27 51))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2022516048018_d0008010b3101,
     True.intro⟩

public theorem win_16305488002_100110001015008d : Winning 22 0x16305488002 0x100110001015008d :=
  nodePacked 12 4 false
    [(0xeee6ee90e0a26f70, .force 34 35 (.fork 25 27 51)),
    (0x1800080a000000, .force 56 8 (.fork 41 11 45)),
    (0x400000000, .force 50 14 (.fork 25 27 51))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_16305489002_110110001015008d,
     True.intro⟩

public theorem win_16305488002_110100001015008d : Winning 22 0x16305488002 0x110100001015008d :=
  nodePacked 52 4 false
    [(0xeeeaec80eaa27f70, .force 44 36 (.fork 35 34 41)),
    (0xc00000000, .force 50 14 (.fork 36 39 44)),
    (0x4021000000000, .force 34 35 (.fork 42 46 47))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_108a086200c14_88808000008180ab,
     True.intro⟩

public theorem win_18006629018_1048007020180201 : Winning 22 0x18006629018 0x1048007020180201 :=
  nodePacked 57 1 false
    [(0xecb7cc05d0856466, .force 11 7 (.force 56 41 (.fork 24 8 27))),
    (0x8000980, .force 18 30 (.force 48 33 (.force 31 16 (.force 63 47 (.force 43 23 (.force 58 53 (.fork 42 10 41))))))),
    (0x100320a01000000, .force 7 11 (.force 23 55 (.force 63 43 (.fork 31 16 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18006629018_1208007020180201 : Winning 22 0x18006629018 0x1208007020180201 :=
  nodePacked 54 1 false
    [(0xecb7fc0f50056466, .force 11 7 (.force 24 27 (.fork 56 8 41))),
    (0x100020089800980, .force 14 13 (.force 30 18 (.force 62 46 (.force 42 2 (.fork 58 10 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c046401809_10480e0018048200 : Winning 22 0x1c046401809 0x10480e0018048200 :=
  nodePacked 57 1 false
    [(0xedb6c00ca0ba65f6, .force 36 37 (.force 32 44 (.fork 48 16 24))),
    (0x1300301010000, .force 4 8 (.force 55 21 (.force 37 36 (.fork 7 23 52)))),
    (0x3000000000, .force 14 50 (.force 4 8 (.force 21 55 (.force 29 17 (.fork 46 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1c304218208_9e2888000840 : Winning 22 0x1c304218208 0x9e2888000840 :=
  nodePacked 59 0 false
    [(0x1000000040001, .force 55 4 (.force 51 63 (.force 14 50 (.fork 12 13 25)))),
    (0xf7fe0014735275b6, .fork 48 0 18)]
    [19, 23, 45, 46] (by decide +kernel)
    ⟨transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1024224186021_2006012002270006,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1024224186021_2006012402270002,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1024224186021_2026012002270002,
     transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_1024224186021_2206012002270002,
     True.intro⟩

public theorem win_1c304218208_be2880000840 : Winning 22 0x1c304218208 0xbe2880000840 :=
  nodePacked 46 0 false
    [(0x1000000040001, .force 14 50 (.force 12 13 (.fork 51 25 27))),
    (0xf7fe001473da75b6, .fork 48 0 18),
    (0x800000000000000, .force 27 51 (.fork 48 0 18))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_248283c9400_5000d7414020,
     True.intro⟩

public theorem win_1c304218208_de2880000840 : Winning 22 0x1c304218208 0xde2880000840 :=
  nodePacked 45 0 false
    [(0x9000000040001, .force 14 50 (.force 13 12 (.force 1 5 (.force 29 61 (.fork 17 25 49))))),
    (0xfff6001473da75b6, .force 27 51 (.fork 48 0 18))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_248258a1021_1010d2710410,
     True.intro⟩

public theorem win_1c304641001_1be2840020000 : Winning 22 0x1c304641001 0x1be2840020000 :=
  nodePacked 46 1 false
    [(0xef7e0014bb996eee, .fork 4 8 55),
    (0x80000000008110, .force 60 20 (.force 54 6 (.fork 51 25 57)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2e0283c0009_90810d7410000,
     True.intro⟩

public theorem win_1c304641001_1de2840020000 : Winning 22 0x1c304641001 0x1de2840020000 :=
  nodePacked 45 1 false
    [(0xaffe0014bb09affe, .fork 20 23 60),
    (0x5000000000900000, .force 14 50 (.fork 4 8 55))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2e0292c0009_80810d6510010,
     True.intro⟩

public theorem win_1c344204408_1004ae2880008000 : Winning 22 0x1c344204408 0x1004ae2880008000 :=
  nodePacked 63 0 false
    [(0x6ffa00143b9b3bf7, .fork 18 22 48),
    (0x1100000040000, .force 46 62 (.force 12 29 (.fork 6 2 9))),
    (0x400000400000, .force 44 36 (.force 2 6 (.force 0 1 (.fork 48 16 18))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c16240450_80000000b1b89 : Winning 22 0x20c16240450 0x80000000b1b89 :=
  nodePacked 15 1 false
    [(0xfff2fdf2e9d02022, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 38 44 55)),
    (0x100000000, .force 48 37 (.fork 2 14 50)),
    (0x1000000000000, .force 32 33 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_20c16240450_80001000b1b09 : Winning 22 0x20c16240450 0x80001000b1b09 :=
  nodePacked 48 1 false
    [(0xfff2fdf2e9d02022, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 38 44 55)),
    (0x80, .force 15 37 (.fork 2 14 50)),
    (0x8000, .force 7 5 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c16040052_80000000b1b0d : Winning 22 0x22c16040052 0x80000000b1b0d :=
  nodePacked 10 5 false
    [(0xfbf779d0e9f06020, .force 32 33 (.fork 42 47 58)),
    (0x80, .force 15 48 (.force 32 33 (.fork 42 47 58))),
    (0x400840200008000, .force 7 5 (.fork 22 30 52)),
    (0x100000000, .force 48 15 (.force 7 5 (.fork 22 30 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c16040450_80000000b1b0d : Winning 22 0x22c16040450 0x80000000b1b0d :=
  nodePacked 1 5 false
    [(0xfbf779d0e9f06020, .force 32 33 (.fork 42 47 58)),
    (0x80, .force 15 48 (.force 32 33 (.fork 42 47 58))),
    (0x400840200008000, .force 7 5 (.fork 22 30 52)),
    (0x100000000, .force 48 15 (.force 7 5 (.fork 22 30 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_240016ea004_300220e01000b : Winning 22 0x240016ea004 0x300220e01000b :=
  nodePacked 32 4 false
    [(0xffb8fd98f0900bb0, .force 50 34 (.force 6 54 (.fork 14 10 12))),
    (0x40000400005440, .force 44 35 (.force 40 36 (.fork 42 43 62)))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_241016ea004_700220e01000b,
     True.intro⟩

public theorem win_2401812030d_800040082e90042 : Winning 22 0x2401812030d 0x800040082e90042 :=
  nodePacked 26 4 false
    [(0xf6fff9bf6104f0b0, .fork 11 10 56),
    (0x100000000000c00, .force 50 14 (.fork 34 18 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401c12020d_40082e90142 : Winning 22 0x2401c12020d 0x40082e90142 :=
  nodePacked 59 4 false
    [(0xf6fff1bf6104f4b0, .fork 11 43 56),
    (0x100080000000800, .force 50 14 (.fork 34 18 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2401c12020d_800040082e90042 : Winning 22 0x2401c12020d 0x800040082e90042 :=
  nodePacked 8 4 false
    [(0xf6fff9bf6104f0b0, .fork 11 10 56),
    (0x100000000000c00, .force 50 14 (.fork 34 18 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2404809b0c0_10002017504210 : Winning 22 0x2404809b0c0 0x10002017504210 :=
  nodePacked 36 0 false
    [(0xff67fd0f20260d2f, .force 23 31 (.fork 39 51 55)),
    (0x88008080000000, .force 11 3 (.force 44 35 (.force 43 59 (.fork 40 32 42))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2425801a288_20020264e0842,
     True.intro⟩

public theorem win_2404809b0c0_10002017d04200 : Winning 22 0x2404809b0c0 0x10002017d04200 :=
  nodePacked 21 0 false
    [(0xff6ffd9fa0060d0f, .fork 4 5 55),
    (0x80000000000020, .force 35 44 (.fork 3 11 51))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404829b0c0_10002017d04210,
     True.intro⟩

public theorem win_2404829b040_2017d04280 : Winning 22 0x2404829b040 0x2017d04280 :=
  nodePacked 52 0 false
    [(0xff67ed17a0060d37, .force 35 44 (.fork 51 3 39)),
    (0x8108800000008, .force 55 4 (.force 61 1 (.fork 45 29 60))),
    (0x80000000000000, .force 39 51 (.force 61 1 (.fork 45 29 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2404829b040_10002017d04200 : Winning 22 0x2404829b040 0x10002017d04200 :=
  nodePacked 7 0 false
    [(0xff6ffd9fa0060d0f, .fork 4 5 55),
    (0x80000000000020, .force 35 44 (.fork 3 11 51))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2404829b0c0_10002017d04210,
     True.intro⟩

end TicTacToe.Qubic
