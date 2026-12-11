module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_24000648400_421042204000000 : Winning 26 0x24000648400 0x421042204000000 :=
  nodePacked 63 0 false
    [(0xbde799d7b9b7bf5, .force 47 31 (.force 60 3 (.fork 61 1 62))),
    (0x700000008000000a, .force 5 0 (.force 4 55 (.fork 6 7 54)))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24004c21001_80004c0022200100,
     True.intro⟩

public theorem win_24000648400_8401042204000000 : Winning 26 0x24000648400 0x8401042204000000 :=
  nodePacked 53 0 false
    [(0x7b0e799cfb9b7baf, .force 55 4 (.fork 54 6 52)),
    (0xd0000000000050, .force 1 61 (.force 0 5 (.fork 3 2 60)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_24243208000_11003004440008,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_24243208000_1003004440088,
     True.intro⟩

public theorem win_24000649000_1003207000000 : Winning 26 0x24000649000 0x1003207000000 :=
  nodePacked 27 0 false
    [(0xeffeed85e09b0ff7, .force 13 14 (.force 60 3 (.fork 44 28 35))),
    (0x1000100810004008, .force 39 51 (.force 55 4 (.fork 23 7 20)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24004c21001_80004c0022200100,
     True.intro⟩

public theorem win_2400064a000_3002206000002 : Winning 26 0x2400064a000 0x3002206000002 :=
  nodePacked 17 0 false
    [(0xefb0fd9df0990db5, .force 6 54 (.force 12 14 (.fork 3 9 60))),
    (0x1040000000005248, .force 19 16 (.force 23 20 (.force 27 31 (.force 55 4 (.fork 39 7 51)))))]
    [24, 27, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_3002207000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_300220e000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_7002206000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_b002206000002,
     True.intro⟩

public theorem win_2400064a000_3002207000000 : Winning 26 0x2400064a000 0x3002207000000 :=
  nodePacked 27 0 false
    [(0xeff4ed05f0914ff5, .force 51 39 (.force 35 44 (.fork 3 19 60))),
    (0x1000100800020008, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54)))),
    (0x9000080000, .force 12 14 (.force 60 3 (.fork 44 28 35)))]
    [1, 12, 51] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022200800,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022201000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24004c20101_88080c0022200000,
     True.intro⟩

public theorem win_2400064a000_300220e000000 : Winning 26 0x2400064a000 0x300220e000000 :=
  nodePacked 24 0 false
    [(0xeff0ed95e0990ff5, .force 12 14 (.force 60 3 (.fork 44 28 35))),
    (0x1000100810025008, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54))))]
    [1, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_300220e000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_700220e000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_b00220e000000,
     True.intro⟩

public theorem win_2400064a000_7002206000000 : Winning 26 0x2400064a000 0x7002206000000 :=
  nodePacked 51 0 false
    [(0xeff0ed15f1915ff5, .force 27 39 (.force 35 44 (.fork 3 19 60))),
    (0x10001088000a0008, .force 1 61 (.force 6 54 (.force 5 9 (.fork 4 7 55))))]
    [1, 27] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24104c08001_80008c2880200000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24104c08001_80008c2080200020,
     True.intro⟩

public theorem win_2400064a000_b002206000000 : Winning 26 0x2400064a000 0xb002206000000 :=
  nodePacked 50 0 false
    [(0xeff0ed95e0910ff5, .force 12 14 (.force 60 3 (.fork 44 28 35))),
    (0x1000100810085008, .force 54 6 (.force 62 58 (.fork 2 34 42))),
    (0x20000, .force 1 61 (.force 3 60 (.fork 2 0 34)))]
    [1, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24184c00001_80008c2800208000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24184c00001_80208c2000208000,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_24184c00001_80008c2000208020,
     True.intro⟩

public theorem win_24000658000_1002b04000001 : Winning 26 0x24000658000 0x1002b04000001 :=
  nodePacked 34 1 false
    [(0xbffab990fb9a7ffa, .force 42 46 (.fork 2 50 62)),
    (0x4004400000000004, .force 19 17 (.force 20 23 (.fork 28 24 25)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24400658000_1042b04000001,
     True.intro⟩

public theorem win_24000658000_1042304000001 : Winning 26 0x24000658000 0x1042304000001 :=
  nodePacked 47 1 false
    [(0xf00000008000000e, .force 20 23 (.force 28 24 (.fork 19 17 25))),
    (0xbfe79907b9a7bf0, .force 63 31 (.force 60 3 (.fork 61 1 62))),
    (0x400000000, .force 35 44 (.force 3 60 (.fork 19 17 51)))]
    [10, 35, 58] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24184c00001_80008c2000208020,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24184c00001_80008c2800208000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24184c00001_80208c2000208000,
     True.intro⟩

public theorem win_24000658000_1802304000001 : Winning 26 0x24000658000 0x1802304000001 :=
  nodePacked 42 1 false
    [(0xbffa0998fb9a7ffa, .force 34 46 (.fork 2 50 62)),
    (0x4004700000000004, .force 19 17 (.force 20 23 (.fork 28 24 25))),
    (0x400000000, .force 35 44 (.force 3 60 (.fork 19 17 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24000668000_3002206000002 : Winning 26 0x24000668000 0x3002206000002 :=
  nodePacked 13 0 false
    [(0xefb0fd9df0990db5, .force 6 54 (.force 12 14 (.fork 3 9 60))),
    (0x1040000000005248, .force 19 16 (.force 23 20 (.force 27 31 (.force 55 4 (.fork 39 7 51)))))]
    [24, 27, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_3002207000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_300220e000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_7002206000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400066a000_b002206000002,
     True.intro⟩

public theorem win_24000668000_7002204000002 : Winning 26 0x24000668000 0x7002204000002 :=
  nodePacked 51 0 false
    [(0xfff0fd9dd9996ffd, .fork 25 12 29),
    (0x1000, .force 19 16 (.fork 25 28 29)),
    (0x20000000, .force 19 16 (.fork 25 12 28))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24400648001_1042b04010000,
     True.intro⟩

public theorem win_24000668000_b002204000002 : Winning 26 0x24000668000 0xb002204000002 :=
  nodePacked 50 0 false
    [(0xfff0fd9dc9907ffd, .force 25 29 (.fork 19 16 28)),
    (0x30090000, .force 2 34 (.force 54 6 (.fork 62 42 58)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_24400658000_1042b04000001,
     True.intro⟩

public theorem win_24001648000_100220e002000 : Winning 26 0x24001648000 0x100220e002000 :=
  nodePacked 49 0 false
    [(0xdd0cfd9df09b5d8d, .force 61 1 (.force 55 4 (.force 53 57 (.fork 54 6 52)))),
    (0x22f0000000000272, .force 20 23 (.force 28 16 (.force 44 35 (.fork 60 3 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24001648000_300220e000000 : Winning 26 0x24001648000 0x300220e000000 :=
  nodePacked 13 0 false
    [(0xeff0ed95e0990ff5, .force 12 14 (.force 60 3 (.fork 44 28 35))),
    (0x1000100810025008, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54))))]
    [1, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_300220e000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_700220e000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2400164a000_b00220e000000,
     True.intro⟩

public theorem win_24002648000_100220d001000 : Winning 26 0x24002648000 0x100220d001000 :=
  nodePacked 36 0 false
    [(0xff6efd8df00b6fef, .force 4 55 (.fork 20 23 52)),
    (0x90000000900010, .force 17 29 (.fork 19 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_24002648000_100000004000b88 : Winning 26 0x24002648000 0x100000004000b88 :=
  nodePacked 10 0 false
    [(0xfef7fcbfc8906077, .force 12 51 (.force 19 28 (.fork 17 16 29))),
    (0x80000300b1000, .force 6 54 (.force 0 5 (.force 2 14 (.fork 42 62 63))))]
    [24, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24002648400_100000005000b88,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24002648400_100010004000b88,
     True.intro⟩

public theorem win_24002648000_100000004000e88 : Winning 26 0x24002648000 0x100000004000e88 :=
  nodePacked 8 0 false
    [(0xfabff9bfc9907037, .force 6 54 (.force 17 29 (.fork 19 16 28))),
    (0x400000300b0040, .force 12 51 (.force 35 44 (.fork 4 0 55)))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24002648100_100040004000e88,
     moveForcesPacked 42 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_26006c02001_202200000020022e),
     True.intro⟩

public theorem win_24002648000_1000002204030002 : Winning 26 0x24002648000 0x1000002204030002 :=
  nodePacked 49 0 false
    [(0x8118099981001, .force 55 4 (.force 57 9 (.force 53 61 (.fork 54 6 52)))),
    (0xeff5ec1d60006ffc, .force 51 12 (.force 23 20 (.force 27 39 (.fork 19 28 31))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004600060_4000204000008b : Winning 26 0x24004600060 0x4000204000008b :=
  nodePacked 2 4 false
    [(0xffbbfd9fbb9f3310, .fork 14 10 50),
    (0x4000000004400, .force 4 55 (.force 11 56 (.force 23 20 (.force 31 16 (.force 27 19 (.force 43 59 (.fork 42 40 62))))))),
    (0x8000, .force 11 56 (.fork 14 10 50))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004600064_4000204000088b,
     True.intro⟩

public theorem win_24004600060_40002040000889 : Winning 26 0x24004600060 0x40002040000889 :=
  nodePacked 15 1 false
    [(0x9bbbfd9fbb9f0514, .force 1 61 (.force 14 50 (.fork 13 9 12))),
    (0x6404000000007200, .force 4 55 (.force 31 16 (.force 23 20 (.force 27 19 (.force 47 63 (.force 35 44 (.fork 39 43 51)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24004600441_4004000010880e,
     True.intro⟩

public theorem win_24004610020_8002080060041 : Winning 26 0x24004610020 0x8002080060041 :=
  nodePacked 34 1 false
    [(0xeff7ed936200ef96, .force 20 23 (.force 28 24 (.force 44 35 (.fork 60 3 12)))),
    (0x1000100819981008, .force 1 61 (.force 9 13 (.force 11 56 (.force 42 46 (.fork 10 8 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004610020_8002480040041 : Winning 26 0x24004610020 0x8002480040041 :=
  nodePacked 17 1 false
    [(0x2200200022002202, .force 20 23 (.force 28 24 (.force 44 35 (.fork 60 3 12)))),
    (0xddf3dd9b5998dd98, .force 1 61 (.force 9 13 (.fork 25 29 57)))]
    [2, 50] (by decide +kernel)
    ⟨moveForcesPacked 50 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24004624030_84000002048445),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24004620030_8000000204c441,
     True.intro⟩

public theorem win_24004620040_248000002001208 : Winning 26 0x24004620040 0x248000002001208 :=
  nodePacked 60 0 false
    [(0xe0000d0000982023, .force 35 44 (.force 56 11 (.force 48 52 (.force 30 18 (.fork 15 37 45))))),
    (0xdb7f0b7f905cd94, .force 20 23 (.force 0 40 (.force 61 1 (.fork 63 42 62))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2420e201000_d00b001008000,
     True.intro⟩

public theorem win_24004681000_201000002010211 : Winning 26 0x24004681000 0x201000002010211 :=
  nodePacked 32 1 false
    [(0xedf6edb6f996ede6, .force 35 44 (.fork 3 51 60)),
    (0x1008000000000008, .force 18 30 (.force 35 44 (.force 34 33 (.fork 50 2 14)))),
    (0x100800000000, .force 11 56 (.force 14 50 (.force 15 13 (.fork 3 7 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004700008_1000100002841040 : Winning 26 0x24004700008 0x1000100002841040 :=
  nodePacked 28 0 false
    [(0xefffedbf680aefb7, .fork 16 24 31),
    (0x81010000, .force 11 56 (.force 4 55 (.force 7 15 (.fork 52 36 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004700020_1000002040808041 : Winning 26 0x24004700020 0x1000002040808041 :=
  nodePacked 45 1 false
    [(0x200a00009b087002, .force 4 55 (.force 44 35 (.force 36 52 (.force 40 32 (.force 42 43 (.fork 46 34 47)))))),
    (0xd95dd9f20060d9c, .force 1 61 (.force 9 13 (.force 25 57 (.force 28 19 (.fork 24 16 27))))),
    (0xc260000000000200, .force 61 1 (.force 29 13 (.force 25 17 (.force 28 19 (.fork 16 24 31))))),
    (0x10000, .force 44 35 (.force 14 50 (.force 46 47 (.force 61 1 (.force 29 13 (.force 25 17 (.fork 12 51 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004700020_1000042100810400 : Winning 26 0x24004700020 0x1000042100810400 :=
  nodePacked 47 0 false
    [(0xef3e791efb0efb0e, .force 4 55 (.fork 6 7 54)),
    (0xc00080000000d0, .force 44 35 (.force 14 50 (.force 46 45 (.fork 30 18 62))))]
    [0, 48] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_24005642000_7003042000008,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_24005642000_e003042000008,
     True.intro⟩

public theorem win_24004700020_1000202040800041 : Winning 26 0x24004700020 0x1000202040800041 :=
  nodePacked 15 1 false
    [(0xe004000000007202, .force 4 55 (.force 16 31 (.force 36 52 (.force 44 35 (.force 40 32 (.force 56 11 (.fork 24 8 28))))))),
    (0xffbdd9fbb0f0d9c, .force 14 50 (.force 1 61 (.fork 13 9 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004700020_1000842000810400 : Winning 26 0x24004700020 0x1000842000810400 :=
  nodePacked 32 0 false
    [(0xef3f791efb0efb0f, .force 4 55 (.fork 6 7 54)),
    (0xc00080000000d0, .force 18 30 (.force 35 44 (.force 34 33 (.fork 50 2 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24004c20100_8000c0022200001 : Winning 26 0x24004c20100 0x8000c0022200001 :=
  nodePacked 63 1 false
    [(0x70bbf1bfd91db0ba, .force 11 56 (.force 14 50 (.force 10 9 (.fork 6 2 54)))),
    (0x744000000004644, .force 18 30 (.force 19 16 (.force 35 44 (.fork 3 51 60))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1024008642000_2002207008002,
     True.intro⟩

public theorem win_24004c20100_8000c0022200800 : Winning 26 0x24004c20100 0x8000c0022200800 :=
  nodePacked 27 0 false
    [(0x77fff1bf0110f6fe, .force 19 31 (.fork 18 16 30)),
    (0xd00d0000, .force 35 44 (.force 54 6 (.force 60 3 (.force 51 57 (.force 39 15 (.force 7 55 (.fork 37 36 52)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24008662000_2002207008002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24008662000_3002207000002,
     True.intro⟩

public theorem win_24004c20100_88000c0022200000 : Winning 26 0x24004c20100 0x88000c0022200000 :=
  nodePacked 0 1 false
    [(0x67f7a1b3d115e6f6, .force 51 34 (.force 35 44 (.fork 3 19 60))),
    (0x1000100808000008, .force 11 56 (.force 14 50 (.force 10 9 (.fork 6 2 54)))),
    (0x400400080000, .force 12 4 (.force 60 3 (.fork 44 28 35)))]
    [11, 12, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022200800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004c20101_88000c0022201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24004c20101_88080c0022200000,
     True.intro⟩

public theorem win_24006b00000_1008001080420001 : Winning 26 0x24006b00000 0x1008001080420001 :=
  nodePacked 34 1 false
    [(0xe0f7b9ab790df0fe, .force 57 9 (.force 56 11 (.force 59 58 (.fork 42 8 46)))),
    (0xd00000000000f00, .force 35 44 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39))))),
    (0x40000000000, .force 50 14 (.force 55 4 (.force 27 24 (.force 35 44 (.force 39 7 (.force 43 47 (.fork 11 56 59))))))),
    (0x400000000000, .force 56 11 (.force 57 9 (.force 59 58 (.force 24 27 (.fork 8 40 42)))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2420d600000_1010082041048,
     True.intro⟩

public theorem win_24006b00000_1208001080400001 : Winning 26 0x24006b00000 0x1208001080400001 :=
  nodePacked 54 1 false
    [(0x2000000040000602, .force 55 4 (.force 56 11 (.force 24 27 (.force 39 7 (.force 35 44 (.force 43 47 (.fork 40 8 42))))))),
    (0xcc05dd8d090d400c, .force 17 29 (.force 55 4 (.force 53 52 (.force 56 11 (.force 37 5 (.force 49 13 (.fork 33 1 45))))))),
    (0x1010, .force 61 1 (.force 56 11 (.force 50 14 (.force 58 62 (.force 24 27 (.force 42 10 (.fork 40 8 43))))))),
    (0xb22022300020e0, .force 61 1 (.force 56 11 (.force 50 14 (.force 58 62 (.force 24 27 (.force 40 8 (.fork 42 10 43))))))),
    (0x100, .force 50 14 (.force 58 62 (.force 42 10 (.force 43 40 (.force 63 3 (.force 53 48 (.fork 55 4 52))))))),
    (0x100000000000800, .force 61 1 (.force 55 4 (.force 50 14 (.force 58 62 (.force 53 52 (.force 48 63 (.fork 37 5 15))))))),
    (0x8000, .force 61 1 (.force 55 4 (.force 27 24 (.force 39 7 (.force 35 44 (.force 11 56 (.fork 43 47 59)))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_24006b00040_8000008020411208,
     True.intro⟩

public theorem win_24008612000_17100042 : Winning 26 0x24008612000 0x17100042 :=
  nodePacked 63 0 false
    [(0x6000040000001205, .force 55 4 (.force 59 51 (.force 43 11 (.fork 3 23 60)))),
    (0x1000000000000008, .force 55 4 (.force 59 51 (.force 43 11 (.fork 42 0 40)))),
    (0xffff9bfe08ecdb0, .force 60 3 (.force 62 61 (.fork 42 0 2)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24008612000_40000017100002 : Winning 26 0x24008612000 0x40000017100002 :=
  nodePacked 42 0 false
    [(0x9000000000000001, .force 40 43 (.force 46 34 (.force 44 35 (.force 47 45 (.fork 32 36 37))))),
    (0x6fbe09b0c08ecffc, .force 0 63 (.force 35 44 (.force 34 46 (.fork 32 33 48)))),
    (0x1f00f20001000, .force 43 40 (.force 59 11 (.force 55 4 (.fork 63 0 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24100648000_1842204000400 : Winning 26 0x24100648000 0x1842204000400 :=
  nodePacked 58 0 false
    [(0xfb6e6004fb0b7bef, .force 44 35 (.force 4 55 (.force 36 40 (.fork 20 23 52)))),
    (0x90199800900010, .force 54 6 (.force 62 50 (.force 61 1 (.fork 60 3 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24100648000_401842204000000 : Winning 26 0x24100648000 0x401842204000000 :=
  nodePacked 10 0 false
    [(0x300000000000002f, .force 20 23 (.force 44 35 (.force 36 40 (.fork 4 52 55)))),
    (0x4bde799cfb9b7bd0, .force 0 5 (.force 1 61 (.fork 3 2 60)))]
    [53, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100648400_421842204000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24100648400_8401842204000000,
     True.intro⟩

public theorem win_2410c402000_284a002000100 : Winning 26 0x2410c402000 0x284a002000100 :=
  nodePacked 59 0 false
    [(0xf6fd7116f1bfd6ff, .fork 11 43 56),
    (0x100080000000800, .force 35 44 (.force 3 60 (.force 33 34 (.fork 18 30 48)))),
    (0x800000000, .force 43 11 (.force 3 60 (.force 23 63 (.force 31 19 (.fork 21 16 20)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2410c402000_284a802000000 : Winning 26 0x2410c402000 0x284a802000000 :=
  nodePacked 43 0 false
    [(0xf6fd7116f1bfd6ff, .fork 11 56 59),
    (0x100, .force 59 11 (.force 3 60 (.force 23 63 (.force 31 19 (.fork 21 16 20))))),
    (0x100000000000800, .force 3 60 (.force 6 54 (.force 12 9 (.fork 14 15 50))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2a002c14000_8400408c280000,
     True.intro⟩

public theorem win_2410c402000_80284a002000000 : Winning 26 0x2410c402000 0x80284a002000000 :=
  nodePacked 8 0 false
    [(0xe7fc0910b1bbdef7, .force 35 44 (.force 18 30 (.force 33 34 (.fork 3 48 60)))),
    (0x1001700640040008, .force 6 54 (.force 11 56 (.force 10 9 (.fork 14 2 50))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2410c402100_80284a802000000,
     True.intro⟩

public theorem win_24203208000_1003004440008 : Winning 26 0x24203208000 0x1003004440008 :=
  nodePacked 30 0 false
    [(0xdfecfd8d98997f75, .force 1 61 (.fork 17 29 49)),
    (0x2002000020020002, .force 44 35 (.force 60 45 (.fork 12 28 51)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24243208000_1003004440088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24243208000_11003004440008,
     True.intro⟩

public theorem win_24203208000_1003044040008 : Winning 26 0x24203208000 0x1003044040008 :=
  nodePacked 22 0 false
    [(0xdffcfd8d98997ff5, .force 1 61 (.fork 17 29 49)),
    (0x2002000020020002, .force 20 23 (.fork 28 16 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_24246200000_3000080041208 : Winning 26 0x24246200000 0x3000080041208 :=
  nodePacked 6 0 false
    [(0x5000d51d10014001, .force 24 27 (.force 4 55 (.force 37 45 (.fork 5 7 53)))),
    (0xaff0288028daadb6, .force 35 44 (.force 34 32 (.force 46 42 (.fork 14 50 62)))),
    (0x8002000000000, .force 50 14 (.force 1 61 (.force 35 44 (.force 34 32 (.force 42 46 (.force 54 22 (.fork 58 10 62)))))))]
    [24, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24246200040_3000081041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24246200040_7000080041208,
     True.intro⟩

public theorem win_24246200000_3000081041008 : Winning 26 0x24246200000 0x3000081041008 :=
  nodePacked 36 0 false
    [(0xfff0dd0d38dbedb7, .fork 37 39 45),
    (0x208000000040, .force 9 57 (.force 35 44 (.force 34 32 (.force 46 42 (.fork 14 50 62))))),
    (0x8002000000000, .force 50 14 (.force 11 56 (.force 35 44 (.force 34 32 (.force 42 46 (.force 8 59 (.fork 10 9 58)))))))]
    [9, 50] (by decide +kernel)
    ⟨transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_24424600200_8004400010801048,
     transportedSparse sym163 (by decide +kernel) (by decide +kernel) win_24424600200_8004500010001048,
     True.intro⟩

public theorem win_24246200000_7000080041008 : Winning 26 0x24246200000 0x7000080041008 :=
  nodePacked 51 0 false
    [(0xeee0cd0920db6db3, .force 45 37 (.force 15 60 (.fork 27 24 39))),
    (0x1000100018000040, .force 9 57 (.force 61 1 (.force 45 37 (.fork 29 13 17)))),
    (0x11020b000008000, .force 24 27 (.force 35 44 (.force 17 29 (.fork 34 0 32))))]
    [2, 9, 24, 34] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_24246201000_1008b00010008002,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_24246201000_1008300018008002,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_24246201000_1208300010008002,
     transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_24246201000_1008700010008002,
     True.intro⟩

public theorem win_24806200010_81140000007000 : Winning 26 0x24806200010 0x81140000007000 :=
  nodePacked 15 0 false
    [(0xee66e927e0570767, .force 11 56 (.force 3 7 (.force 51 19 (.fork 27 24 39)))),
    (0x118009000000888, .force 24 27 (.force 17 29 (.force 16 31 (.force 28 20 (.fork 19 18 22))))),
    (0x8880000, .force 11 56 (.force 7 3 (.force 9 57 (.force 5 6 (.fork 10 0 8)))))]
    [24, 28, 60] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24806204001_8004102020001110,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24806204001_8004102010001110,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_24806204001_9004102000001110,
     True.intro⟩

public theorem win_24806200010_81140001003000 : Winning 26 0x24806200010 0x81140001003000 :=
  nodePacked 36 0 false
    [(0xaf4ee907e88e0f0b, .force 52 20 (.force 37 39 (.force 7 22 (.fork 5 6 53)))),
    (0x4000000000010004, .force 37 39 (.force 5 53 (.force 7 6 (.fork 52 20 22)))),
    (0x3000a0001000e0, .force 16 31 (.force 17 29 (.force 19 18 (.force 3 51 (.fork 22 28 60))))),
    (0x8000, .force 14 50 (.force 52 20 (.force 37 39 (.force 5 53 (.fork 7 6 22))))),
    (0x400000, .force 37 39 (.force 33 45 (.force 17 29 (.force 61 1 (.force 16 31 (.force 18 19 (.force 34 32 (.fork 50 2 14))))))))]
    [14, 28, 60] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_24c06204000_88c100000420001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_24c06204000_80e100000420001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_24c06204000_80d100000420001,
     True.intro⟩

public theorem win_24806200010_81140010003000 : Winning 26 0x24806200010 0x81140010003000 :=
  nodePacked 60 0 false
    [(0xad30e9a7e8978de3, .force 14 50 (.force 3 22 (.force 51 19 (.fork 57 9 54)))),
    (0x424e000000080004, .force 22 3 (.force 56 11 (.force 24 27 (.force 40 8 (.fork 20 0 23))))),
    (0x400008, .force 17 29 (.force 56 11 (.force 24 27 (.force 40 8 (.force 0 20 (.force 51 34 (.fork 57 9 54))))))),
    (0x1000000200, .force 24 27 (.force 16 31 (.force 3 22 (.force 19 51 (.fork 17 18 29)))))]
    [14, 24] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_1024806204000_88e100000400001,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_1024806204000_80e100000420001,
     True.intro⟩

public theorem win_24806200010_1081140000003000 : Winning 26 0x24806200010 0x1081140000003000 :=
  nodePacked 28 0 false
    [(0xee6ee9b760ce0fef, .force 24 27 (.fork 16 20 31)),
    (0x80008000, .force 14 50 (.force 24 27 (.force 20 16 (.fork 22 19 23)))),
    (0x10000008110000, .force 56 11 (.force 29 17 (.force 30 31 (.fork 22 18 19))))]
    [14, 24, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24816200010_1081140000007000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24816200010_1081140001003000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24816200010_1181140000003000,
     True.intro⟩

public theorem win_26000348000_208044400021 : Winning 26 0x26000348000 0x208044400021 :=
  nodePacked 12 1 false
    [(0xfff5dd1bb9890fde, .force 25 51 (.fork 13 14 49)),
    (0xa000402026000, .force 4 55 (.force 44 35 (.force 28 60 (.force 24 16 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26000381000_40012400111 : Winning 26 0x26000381000 0x40012400111 :=
  nodePacked 59 1 false
    [(0x2000100c00002002, .force 36 39 (.force 48 24 (.force 26 15 (.force 31 16 (.force 27 23 (.fork 11 43 56)))))),
    (0x28000000020268, .force 45 33 (.force 44 35 (.force 46 47 (.force 29 63 (.fork 61 1 13))))),
    (0x97d7e993ed85cc80, .force 5 53 (.force 35 44 (.force 3 51 (.force 9 6 (.fork 1 13 61)))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_1002848001009_1208228200008000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_1002848001009_1048228200008000,
     True.intro⟩

public theorem win_26000381000_800000012400111 : Winning 26 0x26000381000 0x800000012400111 :=
  nodePacked 42 1 false
    [(0xf7ff6006ed87eeee, .force 36 39 (.force 32 47 (.fork 40 43 44))),
    (0x999900000000, .force 46 34 (.force 29 63 (.force 61 1 (.fork 45 13 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600a410000_8000084200248 : Winning 26 0x2600a410000 0x8000084200248 :=
  nodePacked 12 0 false
    [(0xfff0fd056082edb7, .force 36 39 (.force 24 48 (.fork 28 19 20))),
    (0x20002100c0000, .force 35 44 (.force 39 36 (.force 43 47 (.force 59 11 (.fork 42 8 40))))),
    (0x5009801100000, .force 19 28 (.force 17 18 (.force 33 45 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2600a410000_1048000084200200 : Winning 26 0x2600a410000 0x1048000084200200 :=
  nodePacked 57 0 false
    [(0xed27fd0f6006fd0f, .force 36 39 (.force 52 7 (.force 20 4 (.fork 28 19 24)))),
    (0x900000118000f0, .force 36 39 (.force 44 35 (.force 32 40 (.force 45 33 (.fork 47 42 46))))),
    (0x9000180000, .force 33 45 (.force 35 44 (.force 32 34 (.force 0 48 (.force 49 13 (.force 1 17 (.force 2 3 (.fork 42 47 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26010a20000_8000202480011 : Winning 26 0x26010a20000 0x8000202480011 :=
  nodePacked 12 1 false
    [(0xeff7ed95ed15efe6, .fork 44 35 60),
    (0x8, .force 35 44 (.force 1 61 (.force 5 53 (.force 13 9 (.force 15 14 (.force 36 39 (.fork 48 24 26))))))),
    (0x1000100000000000, .force 1 61 (.force 5 53 (.force 13 9 (.force 15 14 (.force 36 39 (.fork 48 24 26))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26010a21000_8000a02480011,
     True.intro⟩

public theorem win_26010a20000_8000a02480001 : Winning 26 0x26010a20000 0x8000a02480001 :=
  nodePacked 3 1 false
    [(0xff77fd00ed15ff66, .force 39 36 (.fork 55 4 7)),
    (0x80000000000090, .force 53 5 (.force 61 1 (.force 63 43 (.force 48 58 (.force 60 62 (.force 56 52 (.fork 26 11 15))))))),
    (0x9000000000, .force 4 55 (.force 5 53 (.force 6 7 (.force 9 12 (.fork 1 13 61)))))]
    [32, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26010a20008_8000b02480001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26010a20008_8000e02480001,
     True.intro⟩

public theorem win_26010a20000_8000c02480001 : Winning 26 0x26010a20000 0x8000c02480001 :=
  nodePacked 3 1 false
    [(0x2002200000000002, .force 39 36 (.fork 55 4 7)),
    (0xdff5dd91ed15fff4, .force 33 45 (.fork 1 49 61))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26010a20008_8000e02480001,
     True.intro⟩

public theorem win_26010a20000_8001202480001 : Winning 26 0x26010a20000 0x8001202480001 :=
  nodePacked 3 1 false
    [(0x7000000000001006, .force 35 44 (.force 43 63 (.force 47 39 (.fork 42 32 40)))),
    (0xff7e185ed15eff0, .force 61 1 (.force 63 43 (.force 60 62 (.fork 44 12 35)))),
    (0x80001c0800000000, .force 1 61 (.force 5 53 (.force 9 13 (.force 6 12 (.fork 4 7 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26010a20000_8008202480001 : Winning 26 0x26010a20000 0x8008202480001 :=
  nodePacked 15 1 false
    [(0x2220100000007222, .force 26 48 (.force 11 56 (.force 3 7 (.force 63 43 (.fork 31 16 47))))),
    (0xcdd5ed15ed150dd4, .force 1 61 (.force 5 53 (.force 13 9 (.force 12 14 (.fork 44 35 60))))),
    (0x1000000000000008, .force 35 44 (.force 1 61 (.force 4 55 (.force 5 53 (.force 6 7 (.force 13 9 (.force 14 12 (.fork 26 48 50)))))))),
    (0x2000000000000, .force 1 61 (.force 26 48 (.force 50 14 (.force 11 56 (.force 3 7 (.force 63 43 (.fork 31 16 47)))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_26010a28000_8008a02480001,
     True.intro⟩

public theorem win_26010a20000_88000202480001 : Winning 26 0x26010a20000 0x88000202480001 :=
  nodePacked 63 1 false
    [(0x700004000000100e, .force 35 44 (.force 53 5 (.force 48 58 (.force 39 36 (.force 47 43 (.fork 15 26 31)))))),
    (0xf77e995ed15eff0, .force 61 1 (.force 60 62 (.fork 44 12 35))),
    (0x100800000000, .force 3 43 (.force 61 1 (.force 53 5 (.force 60 62 (.force 48 58 (.force 56 52 (.fork 26 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26014800004_40000027a0000 : Winning 26 0x26014800004 0x40000027a0000 :=
  nodePacked 29 0 false
    [(0xeff0dd9d09007ffb, .force 15 48 (.force 30 31 (.fork 45 33 60))),
    (0x1000000008000, .force 44 35 (.force 12 60 (.force 46 63 (.fork 45 33 47)))),
    (0x100a2002c0000000, .force 11 56 (.force 39 36 (.force 7 55 (.fork 15 3 48))))]
    [16, 18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26024880100_100000012730000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_26024880100_100000013720000,
     True.intro⟩

end TicTacToe.Qubic
