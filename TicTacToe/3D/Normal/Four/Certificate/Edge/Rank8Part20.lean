module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_7104428000_d028400000041 : Winning 25 0x7104428000 0xd028400000041 :=
  nodePacked 49 1 false
    [(0xfff0fd0aa9b05fbe, .force 18 30 (.force 19 16 (.fork 25 13 28))),
    (0x2002000, .force 18 30 (.force 16 19 (.force 47 42 (.fork 31 21 63)))),
    (0x50090000, .force 52 7 (.force 4 20 (.force 25 13 (.fork 21 29 55))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_100200e204840_4000102b228,
     True.intro⟩

public theorem win_7204608000_d00800b001000 : Winning 25 0x7204608000 0xd00800b001000 :=
  nodePacked 49 0 false
    [(0xdff0dd0df09d6ffd, .force 41 45 (.fork 1 17 61)),
    (0x2000220000020002, .force 52 7 (.fork 4 20 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_7246400000_41028010043000 : Winning 25 0x7246400000 0x41028010043000 :=
  nodePacked 60 0 false
    [(0x10000000031, .force 14 50 (.force 62 46 (.force 27 24 (.force 7 52 (.force 15 45 (.force 11 3 (.force 59 43 (.fork 42 2 8)))))))),
    (0xcf0ed00d800b4b0e, .force 15 45 (.force 24 27 (.force 52 7 (.force 20 4 (.force 0 40 (.force 5 10 (.fork 21 23 53))))))),
    (0x40, .force 14 50 (.force 62 46 (.force 2 42 (.force 7 52 (.force 15 45 (.force 3 11 (.force 0 1 (.force 5 10 (.force 21 53 (.force 55 4 (.fork 20 23 40))))))))))),
    (0x900080, .force 24 27 (.force 14 50 (.force 62 46 (.force 2 42 (.force 10 6 (.force 15 45 (.force 5 0 (.force 21 53 (.force 29 17 (.force 63 61 (.fork 31 16 47))))))))))),
    (0x2020280020200400, .force 24 27 (.force 52 7 (.force 20 4 (.force 40 0 (.force 8 56 (.force 32 44 (.fork 42 47 59))))))),
    (0x9008000, .force 14 50 (.force 62 46 (.force 52 7 (.force 63 61 (.force 20 4 (.force 0 40 (.fork 42 2 21))))))),
    (0x40000000000, .force 52 7 (.force 20 4 (.force 14 50 (.force 62 46 (.force 27 24 (.force 23 21 (.force 15 45 (.force 31 19 (.fork 63 47 61))))))))),
    (0x80000000000000, .force 24 27 (.force 14 50 (.force 62 46 (.force 2 42 (.force 10 6 (.force 15 45 (.force 5 0 (.force 21 53 (.force 52 7 (.force 23 20 (.force 29 17 (.force 63 61 (.fork 31 16 47)))))))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_24246408200_200102008045808,
     True.intro⟩

public theorem win_10406648000_1048000048120001 : Winning 25 0x10406648000 0x1048000048120001 :=
  nodePacked 57 1 false
    [(0xa5b3f0fbb18975fa, .force 41 9 (.force 42 43 (.fork 2 50 62))),
    (0x48040e0000000a04, .force 37 48 (.force 49 13 (.fork 53 5 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10406648000_1208000048120001 : Winning 25 0x10406648000 0x1208000048120001 :=
  nodePacked 54 1 false
    [(0xedb3febbb1893fba, .force 38 6 (.fork 50 2 14)),
    (0x4004000004044, .force 37 48 (.force 49 13 (.force 52 7 (.fork 53 5 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12646200000_1008200000128021 : Winning 25 0x12646200000 0x1008200000128021 :=
  nodePacked 10 1 false
    [(0xcdb6ded800805bde, .force 27 24 (.force 31 16 (.force 28 29 (.fork 22 18 19)))),
    (0x20010001b14d2000, .force 42 58 (.force 8 59 (.force 9 11 (.fork 41 43 57))))]
    [27, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200400_1008200008128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200400_1048200000128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12646200400_1208200000128021,
     True.intro⟩

public theorem win_12646200000_1008200008128001 : Winning 25 0x12646200000 0x1008200008128001 :=
  nodePacked 39 1 false
    [(0xada39a09b1cd3bce, .force 38 36 (.force 46 42 (.fork 14 50 62))),
    (0x4014445000004410, .force 5 53 (.force 31 16 (.force 28 29 (.fork 22 18 19))))]
    [5, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a646200000_1008200008128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a646200000_1048200008128001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a646200000_1208200008128001,
     True.intro⟩

public theorem win_12646200000_1048200000128001 : Winning 25 0x12646200000 0x1048200000128001 :=
  nodePacked 57 1 false
    [(0xedb75050b1cd79de, .force 41 9 (.force 42 43 (.fork 32 35 47))),
    (0x8e8900000200, .force 27 24 (.force 49 13 (.fork 53 5 61))),
    (0x400, .force 5 53 (.force 13 49 (.fork 9 1 41)))]
    [5, 27] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1c043600400_1008200008128021,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1c043600400_1048200008108021,
     True.intro⟩

public theorem win_12646200000_1208200000128001 : Winning 25 0x12646200000 0x1208200000128001 :=
  nodePacked 54 1 false
    [(0xcd85de19b1807f0e, .force 5 53 (.force 22 18 (.force 6 38 (.fork 7 4 52)))),
    (0x20320040004500d0, .force 32 35 (.force 42 47 (.force 8 59 (.fork 24 27 56)))),
    (0x8000080000, .force 27 24 (.force 16 31 (.force 22 18 (.force 52 7 (.fork 53 5 55)))))]
    [5, 27] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_26462100400_1208210000028021,
     transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_26462100400_1008218000028021,
     True.intro⟩

public theorem win_12806400048_1125100000801 : Winning 25 0x12806400048 0x1125100000801 :=
  nodePacked 16 1 false
    [(0xf7fee486e0a6f7b6, .force 24 27 (.fork 28 19 20)),
    (0x800080019180000, .force 12 9 (.force 21 31 (.force 5 53 (.fork 7 4 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12806400048_1125100010800 : Winning 25 0x12806400048 0x1125100010800 :=
  nodePacked 0 1 false
    [(0xf7f6e486e0b6f7b6, .force 24 27 (.fork 19 28 51)),
    (0x808080019080000, .force 12 9 (.force 7 52 (.fork 4 5 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c06400002_27e4000000000 : Winning 25 0x12c06400002 0x27e4000000000 :=
  nodePacked 47 0 false
    [(0xeffc0090b9bb7ff5, .force 33 32 (.force 48 15 (.fork 18 3 30))),
    (0x1000000008008, .force 24 27 (.force 28 19 (.force 16 20 (.force 30 18 (.fork 31 21 29))))),
    (0x1000000340040000, .force 27 24 (.force 15 48 (.force 51 39 (.fork 19 3 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c06400002_2de4000000000 : Winning 25 0x12c06400002 0x2de4000000000 :=
  nodePacked 45 0 false
    [(0xeffc0093b9bb7ffd, .force 30 18 (.fork 15 48 60)),
    (0x1000000008000, .force 19 28 (.force 51 3 (.force 17 0 (.fork 18 16 30)))),
    (0x1000000040040000, .force 15 48 (.force 27 24 (.force 51 39 (.fork 19 3 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c06400010_107e4000000000 : Winning 25 0x12c06400010 0x107e4000000000 :=
  nodePacked 47 0 false
    [(0xefee0090b9bb7fe7, .force 33 32 (.force 48 15 (.fork 18 3 30))),
    (0x1001000000008008, .force 30 18 (.force 24 27 (.force 28 19 (.force 16 20 (.fork 31 21 29))))),
    (0x340040000, .force 15 48 (.force 27 24 (.force 51 39 (.fork 19 3 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12c06400010_10de4000000000 : Winning 25 0x12c06400010 0x10de4000000000 :=
  nodePacked 45 0 false
    [(0xdfed009309b0dfef, .force 13 49 (.force 28 19 (.force 30 18 (.fork 29 31 61)))),
    (0x20020000f00f2000, .force 24 27 (.force 8 56 (.force 12 0 (.fork 48 15 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004600601_e0000901048 : Winning 25 0x14004600601 0xe0000901048 :=
  nodePacked 63 1 false
    [(0x7fff70bf6a0e6996, .force 31 16 (.fork 15 5 47)),
    (0x800091010020, .force 18 30 (.force 50 14 (.force 34 2 (.force 51 17 (.fork 55 4 59))))),
    (0x8000, .force 55 4 (.force 18 30 (.force 51 59 (.force 34 17 (.fork 50 2 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004600601_80000e0000101048 : Winning 25 0x14004600601 0x80000e0000101048 :=
  nodePacked 23 1 false
    [(0x7f6e3007db0f6906, .force 55 4 (.force 7 39 (.force 15 5 (.fork 37 48 52)))),
    (0x9180b8000080b0, .force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004e00601_80000e0020101048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004e00601_80004e0000101048,
     True.intro⟩

public theorem win_14004600700_e000a001801 : Winning 25 0x14004600700 0xe000a001801 :=
  nodePacked 59 1 false
    [(0xf7bbf0bff19fa0ba, .force 14 50 (.fork 6 2 54)),
    (0x44000000004044, .force 24 56 (.force 16 31 (.fork 20 23 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004600700_8000e0002001801 : Winning 25 0x14004600700 0x8000e0002001801 :=
  nodePacked 27 1 false
    [(0xf7fff0bf7106e0fe, .force 23 20 (.fork 31 16 19)),
    (0x80990000, .force 6 54 (.fork 14 2 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004620201_1200060002000114 : Winning 25 0x14004620201 0x1200060002000114 :=
  nodePacked 59 1 false
    [(0xe5b7f8bf3990fcea, .force 16 31 (.fork 18 19 30)),
    (0x80010000, .force 23 20 (.force 51 34 (.force 63 55 (.force 3 43 (.fork 6 12 54))))),
    (0x400000400c0000, .force 51 34 (.force 50 14 (.force 16 31 (.fork 48 32 49)))),
    (0x8000000000000, .force 54 6 (.force 16 31 (.fork 18 19 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004620201_1a00060002000014 : Winning 25 0x14004620201 0x1a00060002000014 :=
  nodePacked 8 1 false
    [(0xe4b7f8bf3890fcea, .force 56 24 (.force 16 31 (.fork 18 19 30))),
    (0xc00d0000, .force 10 11 (.force 15 5 (.force 37 48 (.force 39 36 (.fork 51 27 34))))),
    (0x40000001000000, .force 51 34 (.force 16 31 (.fork 18 19 30))),
    (0x8000000000000, .force 54 6 (.force 16 31 (.fork 18 19 30)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004620301_1b00060002000014,
     True.intro⟩

public theorem win_14004c000a2_100000004010840d : Winning 25 0x14004c000a2 0x100000004010840d :=
  nodePacked 45 4 false
    [(0x40000000000050, .force 14 50 (.force 39 55 (.fork 37 36 52))),
    (0xefbfdebfbb2f7b00, .fork 6 4 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c00403_b0000e0000200008 : Winning 25 0x14004c00403 0xb0000e0000200008 :=
  nodePacked 62 2 false
    [(0x44000000004044, .force 15 5 (.force 37 48 (.force 39 36 (.fork 7 52 55)))),
    (0xfbbf0bffb1fbbb0, .force 14 50 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c00482_100000004010802d : Winning 25 0x14004c00482 0x100000004010802d :=
  nodePacked 45 4 false
    [(0xef6fde0fbb2f7b50, .force 39 55 (.fork 37 36 52)),
    (0x9000b000000000, .force 58 42 (.force 54 6 (.fork 50 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c00c02_100000004010808d : Winning 25 0x14004c00c02 0x100000004010808d :=
  nodePacked 45 4 false
    [(0xeeffdcbfba2f7070, .force 56 41 (.fork 8 9 24)),
    (0x100020001000300, .force 58 42 (.force 50 14 (.fork 54 6 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c48002_110100004010000d : Winning 25 0x14004c48002 0x110100004010000d :=
  nodePacked 52 4 false
    [(0xee0efe1ebb2a7f30, .force 7 37 (.force 55 39 (.fork 54 6 53))),
    (0xe0000000000040, .force 14 50 (.force 12 13 (.force 51 25 (.force 39 27 (.fork 37 7 36))))),
    (0x8000000080, .force 14 50 (.force 12 13 (.force 51 25 (.force 54 6 (.force 55 53 (.force 63 59 (.force 31 47 (.fork 21 4 16)))))))),
    (0x2000000000, .force 54 6 (.force 55 53 (.force 14 50 (.force 12 13 (.force 39 7 (.fork 51 25 27))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1082082300024_802080000080808b,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1082082300024_802080000080880b,
     True.intro⟩

public theorem win_14004e00082_108000000010802d : Winning 25 0x14004e00082 0x108000000010802d :=
  nodePacked 10 4 false
    [(0xcb7fd0bfbb0f7b50, .force 42 58 (.fork 41 43 61)),
    (0x24002e0000000000, .force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004e00482_108000004010802d,
     True.intro⟩

public theorem win_14004e00082_108000000010840d : Winning 25 0x14004e00082 0x108000000010840d :=
  nodePacked 5 4 false
    [(0x40000000000050, .force 14 50 (.fork 37 52 53)),
    (0xef3fdebfbb0f7b00, .fork 6 4 54),
    (0x200000000000, .force 30 18 (.fork 6 4 54))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14004e000a2_108000004010840d,
     True.intro⟩

public theorem win_14004e00082_108000004010800d : Winning 25 0x14004e00082 0x108000004010800d :=
  nodePacked 45 4 false
    [(0xf6fdc9dbb0f7b50, .force 41 61 (.fork 37 33 52)),
    (0xe000020200000000, .force 6 54 (.force 5 4 (.fork 37 52 53))),
    (0x10002000000000, .force 61 41 (.force 13 29 (.force 5 9 (.fork 6 4 54))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28407204100_10800000802b401,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28407204100_10800000802b021,
     True.intro⟩

public theorem win_14005600108_100060002101201 : Winning 25 0x14005600108 0x100060002101201 :=
  nodePacked 57 1 false
    [(0xecb7f8b70880ecb6, .force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 54 6 60))))),
    (0x40000000000040, .force 16 31 (.force 50 14 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 48 33 49)))))),
    (0x10080008f00f0000, .force 4 55 (.force 6 54 (.force 7 5 (.force 15 11 (.fork 37 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14005600108_300060002101001 : Winning 25 0x14005600108 0x300060002101001 :=
  nodePacked 9 1 false
    [(0xf0bbf8bff88fa0b2, .force 10 11 (.force 14 50 (.fork 6 2 54))),
    (0x44000000004044, .force 11 10 (.force 15 7 (.force 18 30 (.fork 48 33 37)))),
    (0xc00, .force 4 55 (.force 6 54 (.force 5 7 (.force 1 13 (.force 18 30 (.force 48 33 (.fork 37 15 53)))))))]
    [58, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14005600308_700060002101001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14005600308_b00060002101001,
     True.intro⟩

public theorem win_1400620020c_70000e0000400040 : Winning 25 0x1400620020c 0x70000e0000400040 :=
  nodePacked 63 0 false
    [(0x777e0bfe99feda3, .force 51 12 (.fork 55 4 59)),
    (0x888100010001010, .force 1 0 (.force 17 29 (.force 49 33 (.fork 13 5 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400620020c_d0000e0000400040 : Winning 25 0x1400620020c 0xd0000e0000400040 :=
  nodePacked 61 0 false
    [(0x20002002a4b3, .force 27 24 (.force 31 16 (.force 19 23 (.fork 51 12 35)))),
    (0xfffd0bfd99d5900, .force 1 0 (.force 13 5 (.fork 29 17 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400620040c_40080e0008408000 : Winning 25 0x1400620040c 0x40080e0008408000 :=
  nodePacked 39 0 false
    [(0xb7f3f03ff19f33b3, .fork 14 6 50),
    (0x4000000004040, .force 1 0 (.force 17 29 (.force 49 33 (.fork 37 13 36))))]
    [11, 59] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1640c20000c_40080e8800408000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1640c20000c_40088e8000408000,
     True.intro⟩

public theorem win_14006c00012_100000000810104d : Winning 25 0x14006c00012 0x100000000810104d :=
  nodePacked 9 5 false
    [(0xcd7becbbe10bada0, .force 14 50 (.force 21 55 (.fork 41 57 61))),
    (0x2084000400240000, .force 41 57 (.force 42 43 (.force 8 59 (.fork 11 10 56)))),
    (0x200120000000000, .force 28 19 (.force 30 18 (.force 29 31 (.fork 21 17 55))))]
    [14, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00212_100000000810504d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00212_100000001810104d,
     True.intro⟩

public theorem win_14006c00012_100000001810100d : Winning 25 0x14006c00012 0x100000001810100d :=
  nodePacked 44 5 false
    [(0xcf7fecb7e00eeda0, .force 21 55 (.fork 41 35 61)),
    (0x2080020800200200, .force 6 54 (.force 7 5 (.force 36 32 (.fork 37 39 52))))]
    [6, 16, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400012_80000400a1309,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400012_80000400b1109,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400012_80000400e1109,
     True.intro⟩

public theorem win_14006c00082_100000000810802d : Winning 25 0x14006c00082 0x100000000810802d :=
  nodePacked 10 4 false
    [(0xef6fde0fb12f7b50, .force 39 55 (.fork 37 36 52)),
    (0x9000b000000000, .force 51 12 (.force 42 58 (.force 8 59 (.force 41 43 (.fork 11 9 56))))),
    (0x200000000000, .force 30 18 (.force 39 55 (.fork 37 36 52)))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00482_100000004810802d,
     True.intro⟩

public theorem win_14006c00082_100000000810840d : Winning 25 0x14006c00082 0x100000000810840d :=
  nodePacked 5 4 false
    [(0x48000000000010, .force 39 55 (.fork 37 36 52)),
    (0x40, .force 14 50 (.force 39 55 (.fork 37 36 52))),
    (0xefb7de3fb12f7b00, .fork 6 4 54),
    (0x8000000000, .force 51 12 (.fork 6 4 54)),
    (0x200000000000, .force 30 18 (.fork 6 4 54))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c000a2_100000004810840d,
     True.intro⟩

public theorem win_14006c00082_100000004810800d : Winning 25 0x14006c00082 0x100000004810800d :=
  nodePacked 45 4 false
    [(0xef6fde0fb12f7b50, .force 39 55 (.fork 37 36 52)),
    (0x10003000000000, .force 51 12 (.force 6 54 (.force 55 39 (.fork 4 5 21)))),
    (0x80008000000000, .force 51 12 (.force 37 52 (.force 33 41 (.fork 49 13 17))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28403604100_800000812b401,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28403604100_800000812b021,
     True.intro⟩

public theorem win_14006c00102_100000100810001d : Winning 25 0x14006c00102 0x100000100810001d :=
  nodePacked 52 5 false
    [(0xef07fe0ff12f7e20, .force 7 37 (.force 55 39 (.fork 54 6 53))),
    (0xe800a0000080c0, .force 42 59 (.force 56 24 (.fork 41 11 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00102_101000000810001d : Winning 25 0x14006c00102 0x101000000810001d :=
  nodePacked 36 5 false
    [(0xe6eff0afe02ef6e0, .force 56 24 (.force 42 59 (.fork 41 11 43))),
    (0x8000e0011010800, .force 14 50 (.force 37 39 (.force 13 49 (.fork 12 15 51))))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006c00102_111000000810001d,
     True.intro⟩

public theorem win_14006c00401_80000e000020400a : Winning 25 0x14006c00401 0x80000e000020400a :=
  nodePacked 61 2 false
    [(0x5ffff0bf6017bbf4, .force 27 24 (.fork 19 28 31)),
    (0x99080000, .force 60 20 (.force 54 6 (.fork 51 12 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00401_80000e000021000a : Winning 25 0x14006c00401 0x80000e000021000a :=
  nodePacked 61 2 false
    [(0x44000000004044, .force 27 24 (.fork 19 28 31)),
    (0x5fbbf0bff91ebbb0, .force 14 50 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00401_80000e000120000a : Winning 25 0x14006c00401 0x80000e000120000a :=
  nodePacked 61 2 false
    [(0x44000000004044, .force 28 19 (.force 60 20 (.fork 12 44 51))),
    (0x5fbbf0bff81fbbb0, .force 14 50 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00401_a0000e0000204008 : Winning 25 0x14006c00401 0xa0000e0000204008 :=
  nodePacked 1 2 false
    [(0xffff0bf6017bbf4, .force 19 28 (.fork 27 24 31)),
    (0x4000000099080000, .force 60 20 (.force 54 6 (.fork 51 12 57)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00403_b0000e0000204008,
     True.intro⟩

public theorem win_14006c00401_a0000e0000210008 : Winning 25 0x14006c00401 0xa0000e0000210008 :=
  nodePacked 1 2 false
    [(0x4044000000004044, .force 60 20 (.force 28 19 (.fork 12 44 51))),
    (0xfbbf0bff91ebbb0, .force 6 54 (.fork 14 2 50))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00403_b0000e0000210008,
     True.intro⟩

public theorem win_14006c00401_a0000e0001200008 : Winning 25 0x14006c00401 0xa0000e0001200008 :=
  nodePacked 1 2 false
    [(0x4044000000004044, .force 60 20 (.force 28 19 (.fork 12 44 51))),
    (0xfbbf0bff81fbbb0, .force 6 54 (.fork 14 2 50))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00403_b0000e0001200008,
     True.intro⟩

public theorem win_14006c10002_100100000814000d : Winning 25 0x14006c10002 0x100100000814000d :=
  nodePacked 33 4 false
    [(0xeee8febd5108bbb0, .force 50 14 (.force 17 49 (.fork 21 29 31))),
    (0xa0204440, .force 49 17 (.force 37 13 (.force 39 36 (.fork 7 52 55)))),
    (0x2000000020000, .force 21 31 (.force 41 61 (.force 35 44 (.force 34 32 (.fork 42 43 46)))))]
    [50, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14206c10002_100500000814000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14206c10002_101100000814000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14206c10002_110100000814000d,
     True.intro⟩

public theorem win_14006c10002_101100000810000d : Winning 25 0x14006c10002 0x101100000810000d :=
  nodePacked 56 4 false
    [(0xceeefcad710af7e0, .force 21 31 (.fork 41 11 61)),
    (0x2000020280200800, .force 18 30 (.fork 19 17 28))]
    [4, 18, 36] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000012_82000000b1109,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000012_82000000a1309,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000012_82000000e1109,
     True.intro⟩

public theorem win_14006c10002_110100000810000d : Winning 25 0x14006c10002 0x110100000810000d :=
  nodePacked 52 4 false
    [(0xeeeedebfa1207ff0, .force 18 30 (.fork 19 17 28)),
    (0x2000500a8000, .force 7 37 (.force 21 31 (.fork 55 4 39)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_16014c00012_100010800010104d,
     True.intro⟩

public theorem win_14006e00002_100400000814000d : Winning 25 0x14006e00002 0x100400000814000d :=
  nodePacked 34 4 false
    [(0xcffab0b9f10bfff0, .force 42 46 (.fork 41 43 61)),
    (0x20004e0000000000, .force 54 6 (.force 55 4 (.force 7 39 (.fork 52 37 53))))]
    [33, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14406e00002_100400020814000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14406e00002_100500000814000d,
     True.intro⟩

public theorem win_1400c228008_80880e0400000001 : Winning 25 0x1400c228008 0x80880e0400000001 :=
  nodePacked 59 1 false
    [(0x7777f0bbd0dd7ff6, .fork 25 24 29),
    (0x23000000, .force 16 31 (.force 18 19 (.fork 48 33 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600108_88000e0002800200 : Winning 25 0x1400c600108 0x88000e0002800200 :=
  nodePacked 57 0 false
    [(0x4404000000007437, .force 16 31 (.force 18 30 (.force 19 17 (.force 54 6 (.fork 51 35 60))))),
    (0x48000000000040, .force 55 4 (.force 56 24 (.force 18 30 (.force 48 33 (.force 52 60 (.fork 37 7 15)))))),
    (0x3133f0bff11f8880, .force 6 54 (.force 14 50 (.force 2 10 (.force 0 1 (.fork 4 12 55)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_26011a48000_800884e480000,
     True.intro⟩

public theorem win_1400c600108_88800e0002800000 : Winning 25 0x1400c600108 0x88800e0002800000 :=
  nodePacked 51 0 false
    [(0x6577503731107cf7, .force 39 15 (.force 18 30 (.force 19 35 (.fork 16 17 31)))),
    (0x1000a008c00f8000, .force 6 54 (.force 9 12 (.force 10 11 (.fork 14 2 50))))]
    [9, 39, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1c104608008_80008e2280800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1c104608008_80008e2088800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1c104608008_8000ae2080800000,
     True.intro⟩

public theorem win_1400c600108_8a000e0002800000 : Winning 25 0x1400c600108 0x8a000e0002800000 :=
  nodePacked 9 0 false
    [(0x7437f0bff01fecb7, .force 56 24 (.fork 6 12 54)),
    (0x48000001001040, .force 55 4 (.force 11 10 (.force 18 30 (.force 48 33 (.fork 15 7 37)))))]
    [55, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600308_8a800e0002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600308_8b000e0002800000,
     True.intro⟩

public theorem win_1400c600208_82000e0002800100 : Winning 25 0x1400c600208 0x82000e0002800100 :=
  nodePacked 59 0 false
    [(0x75bff0bff11fecb7, .fork 6 12 54),
    (0x40000000001040, .force 50 14 (.force 18 30 (.force 48 33 (.force 51 49 (.fork 15 37 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600208_8a000e0002800000 : Winning 25 0x1400c600208 0x8a000e0002800000 :=
  nodePacked 8 0 false
    [(0x7437f0bff01fecb7, .force 56 24 (.fork 6 12 54)),
    (0x48000001001040, .force 55 4 (.force 11 10 (.force 18 30 (.force 48 33 (.fork 15 7 37)))))]
    [55, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600308_8a800e0002800000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1400c600308_8b000e0002800000,
     True.intro⟩

public theorem win_14042600090_1080000000940421 : Winning 25 0x14042600090 0x1080000000940421 :=
  nodePacked 15 1 false
    [(0xef7ffebf05007b4e, .force 28 19 (.fork 29 17 31)),
    (0xb80b0000, .force 37 52 (.force 13 49 (.fork 12 14 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14042600090_1080000000948021 : Winning 25 0x14042600090 0x1080000000948021 :=
  nodePacked 10 1 false
    [(0xef7ffebf05007b4e, .force 28 19 (.fork 29 17 31)),
    (0xb80b0000, .force 6 54 (.force 2 14 (.force 42 62 (.force 8 59 (.force 9 11 (.force 43 41 (.fork 12 3 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14044600900_80e0002040280 : Winning 25 0x14044600900 0x80e0002040280 :=
  nodePacked 57 0 false
    [(0xfcf7f0bf280af47f, .force 24 56 (.force 16 31 (.fork 20 23 28))),
    (0x100000091010000, .force 20 23 (.force 0 60 (.fork 4 12 55))),
    (0x900000, .force 56 24 (.force 58 59 (.force 50 14 (.fork 54 6 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14044600900_8000e0002040201 : Winning 25 0x14044600900 0x8000e0002040201 :=
  nodePacked 57 1 false
    [(0xf4fff0bf280af4fe, .force 24 56 (.force 16 31 (.fork 20 23 28))),
    (0x100000091110000, .force 6 54 (.force 4 55 (.force 7 5 (.force 15 3 (.fork 37 48 52))))),
    (0x800000, .force 56 24 (.force 55 4 (.force 54 6 (.force 52 53 (.fork 60 48 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14044600900_8080e0002040200 : Winning 25 0x14044600900 0x8080e0002040200 :=
  nodePacked 57 0 false
    [(0x1000000000001019, .force 24 56 (.force 16 31 (.fork 20 23 28))),
    (0x6577f0bfb90be4e6, .force 20 23 (.force 0 60 (.fork 4 12 55))),
    (0x8000000000900000, .force 55 4 (.force 14 50 (.force 56 24 (.force 54 6 (.force 52 53 (.force 48 60 (.fork 37 7 15)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_26048290020_1020100017440000,
     True.intro⟩

public theorem win_14044600900_8880e0002040000 : Winning 25 0x14044600900 0x8880e0002040000 :=
  nodePacked 63 0 false
    [(0x7477f03f2002f47f, .force 20 23 (.force 16 31 (.fork 24 28 56))),
    (0x300008099990080, .force 9 10 (.force 14 50 (.force 46 62 (.force 12 29 (.fork 6 3 54)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym42 (by decide +kernel) (by decide +kernel) win_21906208200_820084e480000000,
     True.intro⟩

public theorem win_14044600a00_2000e0002040101 : Winning 25 0x14044600a00 0x2000e0002040101 :=
  nodePacked 59 1 false
    [(0xe507f0bfb99b6406, .force 6 54 (.force 4 55 (.force 3 12 (.fork 7 5 15)))),
    (0x1008, .force 4 55 (.force 6 54 (.force 7 5 (.force 52 37 (.fork 20 23 36))))),
    (0xb80000000080a0, .force 14 50 (.force 31 16 (.force 29 28 (.force 46 62 (.force 12 63 (.fork 6 3 54)))))),
    (0x40, .force 4 55 (.force 20 23 (.force 36 52 (.force 16 31 (.force 24 28 (.force 48 12 (.fork 37 15 39))))))),
    (0x1040000000000000, .force 14 50 (.force 4 55 (.force 20 23 (.force 52 36 (.force 7 37 (.force 3 15 (.fork 6 5 12)))))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym45 (by decide +kernel) (by decide +kernel) win_26018250020_28000847480000,
     True.intro⟩

end TicTacToe.Qubic
