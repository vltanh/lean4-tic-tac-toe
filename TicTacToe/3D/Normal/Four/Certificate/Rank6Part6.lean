module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_504015_1004044404000000 : Winning 27 0x504015 0x1004044404000000 :=
  nodePacked 46 1 false
    [(0xeffbbbbbfbaf0a8a, .force 10 6 (.force 15 5 (.fork 12 8 13))),
    (0xa060, .force 3 1 (.force 12 8 (.force 63 29 (.fork 23 21 43)))),
    (0x1100, .force 10 6 (.force 52 36 (.force 37 7 (.force 21 23 (.fork 5 15 53)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0238_40b501,
     True.intro⟩

public theorem win_504015_1004444004000000 : Winning 27 0x504015 0x1004444004000000 :=
  nodePacked 34 1 false
    [(0xeffbbbbbfbaf0a8a, .force 10 6 (.force 15 5 (.fork 12 8 13))),
    (0xa020, .force 12 8 (.force 3 1 (.fork 6 9 10))),
    (0x1140, .force 52 36 (.force 37 7 (.force 21 23 (.force 1 3 (.force 41 61 (.force 33 45 (.fork 17 49 51)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a0328_40b411,
     True.intro⟩

public theorem win_504411_404044404000000 : Winning 27 0x504411 0x404044404000000 :=
  nodePacked 46 1 false
    [(0xbbfbbbbbbbab0aca, .force 62 30 (.force 15 5 (.fork 12 8 13))),
    (0x4004b120, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1431050_be200000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1431050_ae280000,
     True.intro⟩

public theorem win_504411_404444004000000 : Winning 27 0x504411 0x404444004000000 :=
  nodePacked 34 1 false
    [(0xbbbbbbbbfbaf0ace, .force 15 5 (.fork 12 8 13)),
    (0xb120, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2128_d415,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_20a2128_d451,
     True.intro⟩

public theorem win_504411_444044004000000 : Winning 27 0x504411 0x444044004000000 :=
  nodePacked 62 1 false
    [(0xbbbbbbbbfbaf0ace, .force 15 5 (.fork 12 8 13)),
    (0x40000b120, .force 46 30 (.force 60 40 (.force 2 6 (.fork 3 1 41))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1491050_8ea20000,
     True.intro⟩

public theorem win_504411_4404044004000000 : Winning 27 0x504411 0x4404044004000000 :=
  nodePacked 54 1 false
    [(0xbbbbbbbbfbaf0ace, .force 15 5 (.fork 12 8 13)),
    (0xb120, .force 60 40 (.force 2 6 (.fork 3 1 41)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1c11050_ae280000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1c11050_8e2a0000,
     True.intro⟩

public theorem win_509408_7000010000000201 : Winning 27 0x509408 0x7000010000000201 :=
  nodePacked 63 1 false
    [(0xffff6ffff0f69f6, .fork 23 21 43),
    (0x80000a00000, .force 47 31 (.force 7 11 (.force 37 52 (.force 42 32 (.fork 26 48 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509408_9000010000200201 : Winning 27 0x509408 0x9000010000200201 :=
  nodePacked 42 1 false
    [(0x6066, .force 7 11 (.force 26 58 (.fork 37 48 52))),
    (0xffffaffff8f0990, .force 14 13 (.fork 2 6 62)),
    (0x2000000000000000, .force 62 2 (.force 26 58 (.force 18 30 (.fork 48 33 37))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_200a001029_b008004008040,
     True.intro⟩

public theorem win_509408_b000010000000201 : Winning 27 0x509408 0xb000010000000201 :=
  nodePacked 62 1 false
    [(0xbdabafbbbab09f2, .force 42 2 (.force 26 58 (.force 30 18 (.fork 14 13 46)))),
    (0x425440444046004, .force 21 23 (.force 7 11 (.force 52 37 (.force 4 36 (.force 38 55 (.fork 6 5 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_509408_d000010000000201 : Winning 27 0x509408 0xd000010000000201 :=
  nodePacked 61 1 false
    [(0x120430000008f6, .force 21 23 (.force 13 14 (.force 29 45 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))),
    (0xfedfacffd8f0100, .force 7 11 (.force 14 13 (.force 6 2 (.force 52 37 (.fork 4 5 36))))),
    (0x2006000, .force 7 11 (.force 21 23 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 1 45))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_216208080_10222000410008,
     True.intro⟩

public theorem win_50d008_1008010000022001 : Winning 27 0x50d008 0x1008010000022001 :=
  nodePacked 34 1 false
    [(0xf62, .force 23 21 (.force 63 43 (.force 31 47 (.force 29 46 (.force 28 30 (.fork 19 25 27)))))),
    (0xeda5fecbfdad0004, .force 7 11 (.force 6 9 (.force 52 37 (.fork 4 5 36)))),
    (0x12003002000090, .force 6 9 (.force 2 10 (.force 50 18 (.fork 38 26 54))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a0b001_8021080000044008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200a0b001_8401080000044008,
     True.intro⟩

public theorem win_50d008_1008010400002001 : Winning 27 0x50d008 0x1008010400002001 :=
  nodePacked 17 1 false
    [(0x16003000000ef6, .force 23 21 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.force 16 24 (.fork 19 18 25))))))),
    (0xeda1fecbfda90100, .force 6 9 (.force 7 11 (.force 10 2 (.force 52 37 (.fork 4 5 36))))),
    (0x40000, .force 23 21 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.force 16 24 (.fork 19 25 27))))))),
    (0x2000000, .force 23 21 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.force 16 24 (.fork 19 18 27)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52d008_1048010400002001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_52d008_1208010400002001,
     True.intro⟩

public theorem win_50d008_1048010000002001 : Winning 27 0x50d008 0x1048010000002001 :=
  nodePacked 57 1 false
    [(0x2001002000002, .force 21 23 (.force 7 11 (.force 6 9 (.force 5 4 (.fork 37 52 53))))),
    (0xeda5fecbfdad0004, .force 7 11 (.force 6 9 (.force 52 37 (.fork 4 5 36)))),
    (0x10002000000ff0, .force 23 21 (.force 63 43 (.force 29 46 (.force 31 47 (.force 28 30 (.fork 19 25 27))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104e0a000_2842002100100,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104e0a000_802842002100000,
     True.intro⟩

public theorem win_50d008_1208010000002001 : Winning 27 0x50d008 0x1208010000002001 :=
  nodePacked 54 1 false
    [(0xedb7febbffad0db6, .fork 6 9 38),
    (0x4000000240, .force 23 21 (.force 7 11 (.force 55 39 (.fork 52 37 53))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104640101_800842042002000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_104640101_802842042000000,
     True.intro⟩

public theorem win_510405_1000044004004002 : Winning 27 0x510405 0x1000044004004002 :=
  nodePacked 50 3 false
    [(0xeff0fbb8fba8bbf8, .force 34 18 (.force 51 17 (.fork 48 32 49))),
    (0x8000000060000, .force 24 28 (.force 21 23 (.force 5 15 (.force 37 53 (.force 52 7 (.force 36 4 (.fork 48 12 32))))))),
    (0x3000300000000, .force 34 18 (.force 28 24 (.force 25 19 (.force 21 23 (.fork 17 29 51)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0328_20000000040b401,
     True.intro⟩

public theorem win_510405_1000044404000002 : Winning 27 0x510405 0x1000044404000002 :=
  nodePacked 46 3 false
    [(0xee0a9b9bbb0e3b08, .force 21 23 (.force 5 15 (.force 37 53 (.force 7 52 (.fork 6 4 14))))),
    (0x10020000080b0, .force 21 23 (.force 28 24 (.force 25 19 (.force 29 17 (.force 14 6 (.fork 30 31 62)))))),
    (0x40, .force 15 5 (.force 21 23 (.force 28 24 (.force 25 19 (.force 29 17 (.force 31 30 (.fork 63 12 47))))))),
    (0x1f4200040a00000, .force 14 6 (.force 15 5 (.force 48 32 (.force 24 28 (.fork 12 13 36)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a4308_20000000040b401,
     True.intro⟩

public theorem win_510405_1000444004000002 : Winning 27 0x510405 0x1000444004000002 :=
  nodePacked 34 3 false
    [(0xedb3bbbbf9a0abf8, .force 17 51 (.fork 18 19 50)),
    (0x240000002085000, .force 50 18 (.force 51 17 (.fork 48 32 49))),
    (0xc000000060000, .force 14 6 (.force 24 28 (.force 48 32 (.force 12 36 (.fork 15 5 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_510405_1400044004004000 : Winning 27 0x510405 0x1400044004004000 :=
  nodePacked 50 1 false
    [(0xebf0fbbafba8bbfa, .force 34 18 (.force 51 17 (.fork 48 32 49))),
    (0xa000000020000, .force 48 32 (.force 3 1 (.fork 18 33 34))),
    (0x1000100040000, .force 28 24 (.force 25 19 (.force 21 23 (.force 1 3 (.force 41 61 (.force 9 57 (.fork 5 13 15)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0328_40b411,
     True.intro⟩

public theorem win_510405_1400044404000000 : Winning 27 0x510405 0x1400044404000000 :=
  nodePacked 46 1 false
    [(0xebfe2a00eaae0b9a, .force 14 6 (.force 24 28 (.force 48 32 (.force 12 36 (.fork 15 5 13))))),
    (0x190bb1100a020, .force 23 21 (.force 3 1 (.force 63 43 (.force 12 29 (.fork 6 9 14))))),
    (0x40, .force 24 28 (.force 48 32 (.force 12 36 (.force 8 4 (.force 63 29 (.force 3 1 (.fork 23 21 43))))))),
    (0x10000001000, .force 21 23 (.force 5 15 (.force 37 53 (.force 7 52 (.fork 6 4 14)))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a4308_40b411,
     True.intro⟩

public theorem win_510405_1400444004000000 : Winning 27 0x510405 0x1400444004000000 :=
  nodePacked 34 1 false
    [(0xe9b3bbbbf9a0abfa, .force 17 51 (.fork 18 19 50)),
    (0x240000002085000, .force 50 18 (.force 51 17 (.fork 48 32 49))),
    (0xc000000060000, .force 14 6 (.force 24 28 (.force 48 32 (.force 15 5 (.fork 12 13 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_514005_1004044004000400 : Winning 27 0x514005 0x1004044004000400 :=
  nodePacked 58 1 false
    [(0xa, .force 28 24 (.force 48 32 (.force 63 53 (.force 25 19 (.force 21 23 (.force 29 17 (.force 46 12 (.fork 30 31 62)))))))),
    (0x6bda339afb0ebbf0, .force 48 32 (.force 63 53 (.force 3 1 (.fork 23 21 43)))),
    (0x8020080000a00000, .force 28 24 (.force 48 32 (.force 3 1 (.force 18 33 (.fork 19 17 25))))),
    (0x1802100000000, .force 28 24 (.force 23 21 (.force 19 25 (.force 27 31 (.force 17 18 (.force 3 1 (.fork 51 34 35)))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0618_40b121,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a0618_40d121,
     True.intro⟩

public theorem win_514005_1004044404000000 : Winning 27 0x514005 0x1004044404000000 :=
  nodePacked 46 1 false
    [(0x100110000b2f2, .force 30 62 (.force 28 24 (.force 25 19 (.force 29 31 (.fork 21 17 23))))),
    (0xeffabbaaeaae0908, .force 10 6 (.force 15 5 (.force 12 13 (.force 24 28 (.fork 48 32 36))))),
    (0x11000000, .force 23 21 (.force 3 1 (.force 63 43 (.force 12 29 (.fork 6 9 10)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a4608_40b121,
     True.intro⟩

public theorem win_514005_1004444004000000 : Winning 27 0x514005 0x1004444004000000 :=
  nodePacked 34 1 false
    [(0x3000b0000000a, .force 28 24 (.force 21 23 (.force 25 19 (.fork 17 29 51)))),
    (0xebf0bbb0fba4bbf0, .force 51 17 (.force 3 1 (.force 35 19 (.fork 32 33 48)))),
    (0x4080000000a0000, .force 10 6 (.force 48 32 (.force 15 5 (.force 24 28 (.fork 12 13 36)))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a2608_40d121,
     True.intro⟩

public theorem win_514401_404044404000000 : Winning 27 0x514401 0x404044404000000 :=
  nodePacked 46 1 false
    [(0x100003000000004a, .force 24 28 (.force 48 32 (.force 15 5 (.fork 12 13 36)))),
    (0xabbbb8bbfbaebbb0, .force 2 6 (.force 3 1 (.fork 60 40 41))),
    (0x40000000000000, .force 62 30 (.force 2 6 (.force 3 1 (.fork 60 40 41))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1435040_be200000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1435040_ae280000,
     True.intro⟩

public theorem win_514401_404444004000000 : Winning 27 0x514401 0x404444004000000 :=
  nodePacked 34 1 false
    [(0x100003000000004e, .force 17 51 (.force 19 18 (.fork 28 24 25))),
    (0xabbbb8bbfbaebbb0, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [54, 62] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a2508_d0b1,
     transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_20a2508_d071,
     True.intro⟩

public theorem win_514401_444044004000000 : Winning 27 0x514401 0x444044004000000 :=
  nodePacked 62 1 false
    [(0x100003004000004e, .force 24 28 (.force 48 32 (.force 15 5 (.fork 12 13 36)))),
    (0xabbbb8bfbbaebbb0, .force 46 30 (.force 2 6 (.force 3 1 (.fork 60 40 41))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1495040_8ea20000,
     True.intro⟩

public theorem win_514401_4404044004000000 : Winning 27 0x514401 0x4404044004000000 :=
  nodePacked 54 1 false
    [(0x100003000000004e, .force 24 28 (.force 48 32 (.force 15 5 (.fork 12 13 36)))),
    (0xabbbb8bbfbaebbb0, .force 2 6 (.force 3 1 (.fork 60 40 41)))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1c15040_ae280000,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1c15040_8e2a0000,
     True.intro⟩

public theorem win_540148_11001000001011 : Winning 27 0x540148 0x11001000001011 :=
  nodePacked 24 1 false
    [(0xefeefdee2a0aeea6, .force 60 41 (.force 26 30 (.force 21 23 (.fork 16 28 31)))),
    (0x1c4a00000, .force 16 28 (.force 19 17 (.force 51 35 (.force 60 41 (.fork 54 38 57))))),
    (0x1000020010000000, .force 56 40 (.force 26 30 (.force 25 27 (.force 42 59 (.force 10 58 (.fork 2 14 62))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_148090c_8000c000e000400,
     True.intro⟩

public theorem win_541801_1000204008088 : Winning 27 0x541801 0x1000204008088 :=
  nodePacked 37 1 false
    [(0xeffeeecce0a06776, .force 60 40 (.force 28 44 (.force 19 25 (.fork 16 17 24)))),
    (0x11011b0b0000, .force 4 8 (.force 21 23 (.force 36 52 (.fork 38 39 55)))),
    (0x1000001000000000, .force 4 8 (.force 21 23 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_548005_1001040001201000 : Winning 27 0x548005 0x1001040001201000 :=
  nodePacked 36 1 false
    [(0x208002000000089a, .force 10 5 (.force 26 30 (.force 50 34 (.fork 14 6 38)))),
    (0xcf6ee98fee8b6760, .force 52 4 (.force 3 1 (.fork 7 11 37))),
    (0x6000000000, .force 5 10 (.force 3 1 (.force 7 11 (.fork 4 6 52))))]
    [28, 44, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203028101_90400002c0008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203028101_9040800240008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_203028101_b040000240008,
     True.intro⟩

public theorem win_548005_1001040010201000 : Winning 27 0x548005 0x1001040010201000 :=
  nodePacked 44 1 false
    [(0xeecaab8b0a8b2b9a, .force 10 5 (.force 26 30 (.force 50 34 (.fork 14 6 38)))),
    (0x2004000460, .force 34 50 (.force 3 1 (.force 11 7 (.force 51 17 (.force 27 39 (.force 19 35 (.force 43 59 (.fork 23 31 63)))))))),
    (0x244044e0004000, .force 5 10 (.force 3 1 (.force 7 11 (.force 4 6 (.fork 52 36 37)))))]
    [24, 36, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c041808_9020000430001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c041808_9020400410001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c041808_d020000410001,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10c041808_b020000410001,
     True.intro⟩

public theorem win_548005_1001041000201000 : Winning 27 0x548005 0x1001041000201000 :=
  nodePacked 24 1 false
    [(0xeeeefbefa0826ffa, .force 28 16 (.force 26 30 (.fork 25 19 27))),
    (0xa090000, .force 10 5 (.force 50 34 (.force 26 30 (.fork 14 6 38)))),
    (0x44000000, .force 3 1 (.force 34 50 (.force 51 17 (.force 19 35 (.fork 28 16 25)))))]
    [28, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1548005_1001041010201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1548005_1011041000201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1548005_1101041000201000,
     True.intro⟩

public theorem win_548005_1001140000201000 : Winning 27 0x548005 0x1001140000201000 :=
  nodePacked 28 1 false
    [(0xe6e6ebafcc806efa, .force 19 25 (.fork 16 17 24)),
    (0x808005020020100, .force 24 16 (.force 26 30 (.fork 25 19 27))),
    (0x2090000, .force 26 30 (.force 10 5 (.force 14 6 (.fork 50 34 38))))]
    [24, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2420503_408060004001800,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2420503_408070004001000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2420503_4080e0004001000,
     True.intro⟩

public theorem win_548005_1011040000201000 : Winning 27 0x548005 0x1011040000201000 :=
  nodePacked 56 1 false
    [(0x200002000000088a, .force 26 30 (.force 10 5 (.force 50 34 (.fork 14 6 38)))),
    (0xceeee9efaa8b6770, .force 26 30 (.force 3 1 (.fork 11 7 41))),
    (0x44000000, .force 34 50 (.force 3 1 (.force 7 11 (.force 51 17 (.force 35 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))]
    [24, 28, 36, 44] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20a40a800_8222000201002,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20a40a800_8222000201020,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20a40a800_2008222000201000,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20a40a800_28222000201000,
     True.intro⟩

public theorem win_548005_1101040000201000 : Winning 27 0x548005 0x1101040000201000 :=
  nodePacked 52 1 false
    [(0x200002000000088a, .force 26 30 (.force 10 5 (.force 50 34 (.fork 14 6 38)))),
    (0xceeee9cfee8b6770, .force 3 1 (.fork 7 11 37)),
    (0x1000000, .force 36 4 (.force 3 1 (.fork 7 11 37))),
    (0x2000000000, .force 5 10 (.force 3 1 (.force 7 11 (.fork 4 6 36))))]
    [28, 36, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204a0008a_8000222002000201,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204a0008a_8002222002000001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_204a0008a_8200222002000001,
     True.intro⟩

public theorem win_581011_8024800000108 : Winning 27 0x581011 0x8024800000108 :=
  nodePacked 44 1 false
    [(0xeff7edb7eda7eee6, .fork 28 25 60),
    (0x1000000012000000, .force 36 52 (.force 48 24 (.fork 32 16 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_581011_8104800000108 : Winning 27 0x581011 0x8104800000108 :=
  nodePacked 41 1 false
    [(0x6db7e0b7ff07eee6, .force 21 23 (.force 40 60 (.fork 42 43 63))),
    (0x9240090000a00000, .force 28 25 (.force 24 16 (.fork 36 48 52))),
    (0x40000000000, .force 36 52 (.force 24 48 (.fork 28 16 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_588009_1000b10010000 : Winning 27 0x588009 0x1000b10010000 :=
  nodePacked 34 1 false
    [(0xeffefcf0efa67ff6, .fork 60 40 41),
    (0x1000030000000000, .force 23 21 (.force 31 27 (.fork 63 43 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_588009_1000d10010000 : Winning 27 0x588009 0x1000d10010000 :=
  nodePacked 33 1 false
    [(0xeffefcf0efa67ff6, .fork 60 40 41),
    (0x1000030000000000, .force 2 1 (.force 21 23 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60002d_20060000000442 : Winning 27 0x60002d 0x20060000000442 :=
  nodePacked 26 4 false
    [(0xffd3f0fb0b90fb90, .force 18 30 (.force 34 50 (.force 16 31 (.fork 17 19 51)))),
    (0xc0004b0090000, .force 18 30 (.force 48 33 (.force 37 15 (.force 52 7 (.force 60 56 (.fork 20 23 40)))))),
    (0x40060000, .force 20 23 (.force 16 31 (.force 48 32 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781009_d000000810810000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_781009_b000000810810000,
     True.intro⟩

public theorem win_60002d_8020020000000442 : Winning 27 0x60002d 0x8020020000000442 :=
  nodePacked 48 4 false
    [(0x7fde7dfc3b9a7b90, .force 16 32 (.force 26 31 (.fork 18 30 33))),
    (0x8002c4048000, .force 16 32 (.force 20 23 (.force 24 28 (.force 36 12 (.force 52 4 (.fork 60 40 56)))))),
    (0x100010000, .force 18 33 (.force 20 23 (.force 26 30 (.force 37 15 (.force 52 7 (.fork 60 40 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600189_8e22 : Winning 27 0x600189 0x8e22 :=
  nodePacked 13 2 false
    [(0xeffffcffff0f5054, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 37 52 (.force 25 49 (.fork 42 59 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60018a_2e21 : Winning 27 0x60018a 0x2e21 :=
  nodePacked 15 2 false
    [(0xeaeed9ddfb9b5054, .force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60)))),
    (0x511062204040000, .force 23 20 (.force 39 55 (.force 43 63 (.force 51 27 (.fork 35 19 47))))),
    (0x200000000000, .force 37 52 (.force 48 26 (.force 33 18 (.fork 41 60 61)))),
    (0x1000000000000000, .force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600215_7448 : Winning 27 0x600215 0x7448 :=
  nodePacked 15 1 false
    [(0x3ffffbffff9f09a2, .fork 42 62 63),
    (0x4000040000000000, .force 20 23 (.force 52 36 (.force 37 7 (.force 53 5 (.fork 55 38 54))))),
    (0x8000000000000000, .force 23 20 (.force 42 62 (.force 55 38 (.force 7 39 (.force 37 52 (.force 32 47 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600215_d448 : Winning 27 0x600215 0xd448 :=
  nodePacked 13 1 false
    [(0x3ffffbffff9f0122, .fork 42 62 63),
    (0xc000040000000000, .force 5 1 (.force 23 20 (.force 37 53 (.force 7 52 (.fork 55 38 39)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602215_d4c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602215_dc48,
     True.intro⟩

public theorem win_600229_248000000c2 : Winning 27 0x600229 0x248000000c2 :=
  nodePacked 44 2 false
    [(0x7fffe1b7ff0ffd14, .force 23 20 (.fork 63 42 43)),
    (0x80000900000, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8000040000000000, .force 10 15 (.force 8 11 (.force 12 4 (.force 60 28 (.fork 20 23 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600229_1240000000c2 : Winning 27 0x600229 0x1240000000c2 :=
  nodePacked 35 2 false
    [(0x7fffe1b7ff0ffd14, .force 23 20 (.fork 63 42 43)),
    (0x8000080000900000, .force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 32 16 34))))),
    (0x40000000000, .force 15 10 (.force 23 20 (.force 43 63 (.force 51 19 (.fork 39 27 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600229_800040008000d0 : Winning 27 0x600229 0x800040008000d0 :=
  nodePacked 39 1 false
    [(0x2006, .force 37 53 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 10 26))))),
    (0xff7fff3fff1fdd00, .fork 1 2 13)]
    [] (by decide +kernel)
    True.intro

public theorem win_600285_7448 : Winning 27 0x600285 0x7448 :=
  nodePacked 15 1 false
    [(0x3ffffbffff9f0932, .fork 42 62 63),
    (0xc000040000000000, .force 23 20 (.force 39 55 (.force 37 52 (.force 26 48 (.force 31 16 (.fork 27 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600285_d448 : Winning 27 0x600285 0xd448 :=
  nodePacked 13 1 false
    [(0x3ffffbffff9f0932, .fork 42 62 63),
    (0xc000040000000000, .force 5 1 (.fork 37 52 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002a1_2000000000b048 : Winning 27 0x6002a1 0x2000000000b048 :=
  nodePacked 14 1 false
    [(0x3b463b2b370f0d02, .force 23 20 (.force 55 39 (.force 38 4 (.force 42 63 (.force 46 34 (.fork 62 2 30)))))),
    (0x448040c400000014, .force 20 23 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.force 26 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))))))),
    (0x18001008000000, .force 42 63 (.force 23 20 (.force 62 2 (.force 46 30 (.force 38 34 (.fork 55 4 39)))))),
    (0x40000000, .force 23 20 (.force 42 63 (.force 2 62 (.force 55 39 (.force 38 4 (.force 50 26 (.fork 34 18 46))))))),
    (0x800080000000, .force 23 20 (.force 55 39 (.force 38 4 (.force 26 50 (.force 30 18 (.force 46 62 (.fork 42 34 63))))))),
    (0x8000040000000000, .force 23 20 (.force 55 39 (.force 38 4 (.force 26 50 (.force 31 16 (.force 30 18 (.force 28 29 (.force 46 62 (.fork 19 25 27))))))))),
    (0x1000000000000, .force 23 20 (.force 55 39 (.force 38 4 (.force 26 50 (.force 18 30 (.force 16 31 (.force 17 19 (.force 51 34 (.fork 63 42 59)))))))))]
    [20, 23] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2094828008_1800022680080),
     True.intro⟩

public theorem win_600618_b023 : Winning 27 0x600618 0xb023 :=
  nodePacked 14 2 false
    [(0x40000000000044, .force 11 8 (.force 38 55 (.force 26 50 (.fork 41 56 60)))),
    (0xff3fffbfff9f0980, .force 6 2 (.fork 38 54 55)),
    (0x80004000000000, .force 8 11 (.force 2 6 (.force 42 62 (.force 25 59 (.fork 41 57 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100d_2008020004000802 : Winning 27 0x60100d 0x2008020004000802 :=
  nodePacked 56 4 false
    [(0x1ef7f9fffb9fe7f0, .fork 42 62 63),
    (0xc000040000000000, .force 20 23 (.force 8 4 (.fork 40 24 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100d_2108020004000002 : Winning 27 0x60100d 0x2108020004000002 :=
  nodePacked 11 4 false
    [(0x1ef7f9fffb9fe7f0, .fork 42 62 63),
    (0xc000040000000000, .force 8 4 (.fork 9 6 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_601019_1008000008008102 : Winning 27 0x601019 0x1008000008008102 :=
  nodePacked 39 2 false
    [(0x6db7d37fb70f6ee4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.fork 38 54 55))]
    [30, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220b001_8001000000844108,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220b001_8001080000044108,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220b001_8021000000044108,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20220b001_8401000000044108,
     True.intro⟩

public theorem win_601019_1008000040008102 : Winning 27 0x601019 0x1008000040008102 :=
  nodePacked 45 2 false
    [(0x6db7d37fb70f6ee4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.fork 38 54 55))]
    [27, 39, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206009101_8001000000842018,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206009101_8001080000042018,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206009101_8401000000042018,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206009101_8021000000042018,
     True.intro⟩

public theorem win_601019_1008008000008102 : Winning 27 0x601019 0x1008008000008102 :=
  nodePacked 27 2 false
    [(0x6db7d37fb70f6ee4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.fork 38 54 55))]
    [30, 45, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608089_8001001020001804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608089_8001401000001804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608089_8021001000001804,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1608089_8401001000001804,
     True.intro⟩

public theorem win_601019_1008200000008102 : Winning 27 0x601019 0x1008200000008102 :=
  nodePacked 30 2 false
    [(0x6db7d37fb70f6ee4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 6 9 (.fork 38 54 55))]
    [27, 39, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2620809_100024024104000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2620809_104024024100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2620809_100024824100000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2620809_100124024100000,
     True.intro⟩

public theorem win_601019_1048000000008102 : Winning 27 0x601019 0x1048000000008102 :=
  nodePacked 57 2 false
    [(0x6db7d37fb70f6ee4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 9 6 (.force 25 41 (.force 17 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31))))))))]
    [27, 30, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104e08008_842002140100,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104e08008_842002142000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104e08008_800842002140000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_104e08008_2842002140000,
     True.intro⟩

public theorem win_601019_1208000000008102 : Winning 27 0x601019 0x1208000000008102 :=
  nodePacked 54 2 false
    [(0xed37df3fb79f6ea4, .fork 38 6 55),
    (0x80004000000040, .force 23 20 (.fork 63 42 43))]
    [27, 30, 39, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104640009_842042802000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104640009_842042800100,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104640009_2842042800000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104640009_800842042800000,
     True.intro⟩

public theorem win_601019_8000024000100102 : Winning 27 0x601019 0x8000024000100102 :=
  nodePacked 48 2 false
    [(0x7ffe6db43b8a6ee4, .force 16 32 (.force 26 31 (.fork 18 30 33))),
    (0x4008000, .force 33 18 (.force 32 16 (.force 35 34 (.force 19 51 (.force 28 25 (.force 44 60 (.fork 36 24 40))))))),
    (0x8003c0050000, .force 6 9 (.force 5 7 (.force 37 53 (.fork 15 10 26))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600029_1020040040108002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600029_1020240000108002,
     True.intro⟩

public theorem win_601019_8000024000800102 : Winning 27 0x601019 0x8000024000800102 :=
  nodePacked 60 2 false
    [(0x6acee0a7ee0eeee4, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))),
    (0x421000010010000, .force 20 40 (.force 6 9 (.force 52 36 (.fork 7 5 37)))),
    (0x110091001100000, .force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.force 42 62 (.force 26 58 (.force 31 16 (.force 30 18 (.fork 28 29 44))))))))),
    (0x40800000000, .force 44 28 (.force 6 9 (.force 5 7 (.force 40 20 (.force 32 36 (.force 16 48 (.force 26 31 (.force 30 18 (.fork 15 10 45)))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004e08008_8021020000140800,
     True.intro⟩

public theorem win_601019_8000024800000102 : Winning 27 0x601019 0x8000024800000102 :=
  nodePacked 44 2 false
    [(0x6fffecb7ef0feee4, .force 20 23 (.fork 60 28 40)),
    (0x900000, .force 6 9 (.force 5 7 (.force 28 60 (.force 25 19 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))),
    (0x1000010010000000, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601019_8000124000000102 : Winning 27 0x601019 0x8000124000000102 :=
  nodePacked 35 2 false
    [(0x7defec06fd0fc004, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0x20000a002002ee0, .force 20 23 (.force 36 52 (.force 48 24 (.force 33 18 (.fork 32 16 34))))),
    (0x10011100900000, .force 6 9 (.force 5 7 (.force 19 51 (.force 25 28 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
