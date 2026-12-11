module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6304721000_1005000402850011 : Winning 23 0x6304721000 0x1005000402850011 :=
  nodePacked 2 1 false
    [(0xaee07b98f908efea, .fork 42 47 62),
    (0x4100840000000000, .force 52 7 (.force 41 45 (.fork 1 49 61))),
    (0x8000000000000, .force 49 1 (.fork 42 47 62))]
    [49, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6304721004_1007000402850011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6304721004_1015000402850011,
     True.intro⟩

public theorem win_6304721000_1007000402810011 : Winning 23 0x6304721000 0x1007000402810011 :=
  nodePacked 51 1 false
    [(0xee60cc00f908ef6a, .force 36 39 (.force 44 40 (.fork 41 35 45))),
    (0x80019000000084, .force 18 30 (.force 6 54 (.force 3 9 (.force 35 19 (.fork 41 44 45))))),
    (0x320800000000, .force 42 47 (.force 2 62 (.force 39 36 (.force 15 27 (.force 14 13 (.fork 6 10 54)))))),
    (0x100000000000000, .force 52 7 (.force 41 45 (.force 44 35 (.fork 36 39 40))))]
    [18, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004006708320_1000002000817451,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004006708320_1000002010817411,
     True.intro⟩

public theorem win_6304721000_1007000802810011 : Winning 23 0x6304721000 0x1007000802810011 :=
  nodePacked 51 1 false
    [(0xe6600004f90cee6e, .force 36 39 (.force 44 40 (.force 47 42 (.fork 45 41 46)))),
    (0x9000000080, .force 5 53 (.force 6 54 (.force 9 3 (.force 1 13 (.fork 41 45 61))))),
    (0x880fd0000000100, .force 6 54 (.force 3 9 (.force 39 36 (.force 15 27 (.fork 7 11 52))))),
    (0x20000000000, .force 42 47 (.force 2 62 (.force 39 36 (.force 15 27 (.force 14 13 (.fork 6 10 54)))))),
    (0x100000000000000, .force 52 7 (.force 45 41 (.force 47 42 (.force 44 46 (.fork 36 39 40)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1004006708320_1000002010817811,
     True.intro⟩

public theorem win_6304721000_1015000402810011 : Winning 23 0x6304721000 0x1015000402810011 :=
  nodePacked 56 1 false
    [(0xeee0dd98f908e7ea, .fork 41 11 45),
    (0x4, .force 18 30 (.fork 41 11 45)),
    (0x8220000000800, .force 49 1 (.force 53 5 (.force 57 61 (.force 42 47 (.fork 58 10 59)))))]
    [18, 49] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26000661824_20000e0200809b,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26000661824_20000c0208809b,
     True.intro⟩

public theorem win_6304721000_1015000802810011 : Winning 23 0x6304721000 0x1015000802810011 :=
  nodePacked 56 1 false
    [(0xeee0dd94f90ce7ee, .fork 41 11 45),
    (0x8220000000800, .force 49 1 (.force 53 5 (.force 57 61 (.force 58 59 (.fork 42 10 47)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_26000661824_2400080208809b,
     True.intro⟩

public theorem win_6342280104_102000447000b : Winning 23 0x6342280104 0x102000447000b :=
  nodePacked 60 4 false
    [(0xeefe3990b990f6f0, .force 34 35 (.fork 42 46 47)),
    (0x40c00000000, .force 51 12 (.force 15 45 (.fork 39 27 36))),
    (0x400000000000, .force 34 35 (.fork 42 47 59)),
    (0x800000000000, .force 34 35 (.fork 42 46 59))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104c881600802_800200e88a088,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_104c881600802_a00200e888088,
     True.intro⟩

public theorem win_700244b004_a0480040040c9 : Winning 23 0x700244b004 0xa0480040040c9 :=
  nodePacked 21 1 false
    [(0xfb70fb0bc9100b02, .force 19 28 (.fork 17 16 29)),
    (0x10010010, .force 5 53 (.force 1 9 (.force 61 41 (.fork 29 17 45)))),
    (0x20, .force 4 55 (.force 23 20 (.force 17 29 (.fork 19 16 28)))),
    (0x20000, .force 34 50 (.force 48 24 (.force 5 53 (.force 1 9 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 28 19 44)))))))),
    (0x800000, .force 55 4 (.force 5 53 (.force 17 29 (.fork 19 16 28)))),
    (0x20000000, .force 4 55 (.force 23 20 (.force 19 28 (.force 31 27 (.force 53 5 (.force 63 47 (.fork 48 24 58))))))),
    (0x400000000, .force 17 29 (.fork 19 16 28)),
    (0x1000000000000, .force 50 34 (.force 17 29 (.fork 19 16 28))),
    (0x4000000000000, .force 48 24 (.force 17 29 (.fork 19 16 28))),
    (0x80000000000000, .force 23 20 (.force 17 29 (.fork 19 16 28)))]
    [10, 19, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_700264b004_a0480040044c9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_700264b004_a0480040840c9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_700264b004_40a0480040040c9,
     True.intro⟩

public theorem win_7005628100_11008042105011 : Winning 23 0x7005628100 0x11008042105011 :=
  nodePacked 60 1 false
    [(0xaeeebc0eb88c26e6, .force 56 40 (.fork 41 3 11)),
    (0x20000000008, .force 40 56 (.force 31 16 (.force 32 44 (.fork 47 42 63)))),
    (0x100010100000800, .force 16 31 (.force 41 3 (.force 1 61 (.fork 33 45 49))))]
    [16, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044406c21002_c4000012c010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044406c21002_c41000124010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044406c21002_10c40000124010d,
     True.intro⟩

public theorem win_702a304001_d00800042b010 : Winning 23 0x702a304001 0xd00800042b010 :=
  nodePacked 49 1 false
    [(0x32200100000002e2, .force 24 26 (.force 28 16 (.force 30 31 (.force 46 62 (.fork 42 34 63))))),
    (0xdd0fa0fd58d0d0c, .force 53 5 (.force 60 40 (.force 61 57 (.fork 63 42 62)))),
    (0xc000040000000000, .force 40 60 (.force 44 32 (.force 41 35 (.force 61 1 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080c408309_b000e0002080840 : Winning 23 0x1080c408309 0xb000e0002080840 :=
  nodePacked 58 1 false
    [(0xe0ffd0f7b1a374b6, .force 60 20 (.fork 30 18 45)),
    (0x1000200040140000, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080c408309_b000e0012080800 : Winning 23 0x1080c408309 0xb000e0012080800 :=
  nodePacked 58 1 false
    [(0xf0fff0f7e1b764a6, .fork 12 4 6),
    (0x1050, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080c408309_d000e0002080840 : Winning 23 0x1080c408309 0xd000e0002080840 :=
  nodePacked 57 1 false
    [(0xe0ffd0f7b1a374b6, .force 60 20 (.fork 30 18 45)),
    (0x1000200040140000, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1081c008309_a000e0002480804 : Winning 23 0x1081c008309 0xa000e0002480804 :=
  nodePacked 62 1 false
    [(0xb0fff0f7e1b764a2, .fork 12 4 6),
    (0x400000000001050, .force 56 24 (.force 48 37 (.fork 60 20 52)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_28403202838_800000802d741,
     True.intro⟩

public theorem win_1081c008309_b000e0002480800 : Winning 23 0x1081c008309 0xb000e0002480800 :=
  nodePacked 58 1 false
    [(0x2000000000201052, .force 48 37 (.force 32 16 (.fork 33 18 34))),
    (0xd0fff0f7e19764a0, .force 2 1 (.fork 12 4 6))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_14004c03c14_10000000401082eb,
     True.intro⟩

public theorem win_10884201189_101064400010c10 : Winning 23 0x10884201189 0x101064400010c10 :=
  nodePacked 46 1 false
    [(0x6eeea8a30bcee266, .force 60 20 (.force 28 44 (.fork 29 30 63))),
    (0x100000, .force 63 29 (.force 43 23 (.fork 47 15 39))),
    (0x8000101070000000, .force 19 51 (.force 23 27 (.fork 20 22 60)))]
    [52, 60] (by decide +kernel)
    ⟨moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_1024881029181_1110101026200a10),
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2482801b005_b000100007204202,
     True.intro⟩

public theorem win_10884201189_101464000010c10 : Winning 23 0x10884201189 0x101464000010c10 :=
  nodePacked 34 1 false
    [(0xeee6b8b37bd4e266, .fork 51 17 19),
    (0x80000000a0000, .force 32 33 (.force 60 20 (.fork 44 28 36)))]
    [52, 60] (by decide +kernel)
    ⟨moveForcesPacked 60 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_10248a1009181_1110101006220a10),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c84201189_1101464000010c10,
     True.intro⟩

public theorem win_10884201189_1101064000010c10 : Winning 23 0x10884201189 0x1101064000010c10 :=
  nodePacked 52 1 false
    [(0x642030337356e266, .force 19 51 (.force 23 27 (.force 39 55 (.fork 43 47 63)))),
    (0xa4e000008080000, .force 22 37 (.force 23 20 (.force 39 55 (.fork 43 47 63)))),
    (0x8080888000800000, .force 2 1 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 22 30 37)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_10c14c4421000_800040002324c808,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_10c14c4421000_800040002324c088,
     True.intro⟩

public theorem win_10c04201189_764001000c10 : Winning 23 0x10c04201189 0x764001000c10 :=
  nodePacked 47 1 false
    [(0xfff70891fad5e266, .fork 51 17 19),
    (0x80020000a0000, .force 33 32 (.force 2 1 (.fork 18 48 50)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24010858189_80e4620850,
     True.intro⟩

public theorem win_10c04201189_d64001000c10 : Winning 23 0x10c04201189 0xd64001000c10 :=
  nodePacked 45 1 false
    [(0xfff70892fad5e266, .fork 51 17 19),
    (0x80020000a0000, .force 32 33 (.fork 16 31 48))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24020858189_80d4680850,
     True.intro⟩

public theorem win_10c04201189_80764000000c10 : Winning 23 0x10c04201189 0x80764000000c10 :=
  nodePacked 47 1 false
    [(0xff770891fbd5e266, .fork 51 17 19),
    (0x80020000a0000, .force 33 32 (.force 2 1 (.fork 18 48 50)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24010858189_1000000e4620850,
     True.intro⟩

public theorem win_10c04201189_80d64000000c10 : Winning 23 0x10c04201189 0x80d64000000c10 :=
  nodePacked 45 1 false
    [(0xff770892fbd5e266, .fork 51 17 19),
    (0x80020000a0000, .force 32 33 (.fork 16 31 48))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24020858189_1000000d4680850,
     True.intro⟩

public theorem win_10c04201189_100764000000c10 : Winning 23 0x10c04201189 0x100764000000c10 :=
  nodePacked 47 1 false
    [(0xfef70891fbd5e266, .fork 51 17 19),
    (0x80020000a0000, .force 33 32 (.force 2 1 (.fork 18 48 50)))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24010858189_800000e4620850,
     True.intro⟩

public theorem win_10c04201189_100d64000000c10 : Winning 23 0x10c04201189 0x100d64000000c10 :=
  nodePacked 45 1 false
    [(0xfef70892fbd5e266, .fork 51 17 19),
    (0x80020000a0000, .force 32 33 (.fork 16 31 48))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_24020858189_800000d4680850,
     True.intro⟩

public theorem win_10c16a40002_10480000011a000d : Winning 23 0x10c16a40002 0x10480000011a000d :=
  nodePacked 57 4 false
    [(0xcdb7fcf3e841fdf0, .fork 41 9 61),
    (0x2000000000000200, .force 31 16 (.fork 30 22 29))]
    [41] (by decide +kernel)
    ⟨moveForcesPacked 22 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym6 (by decide +kernel) (by decide +kernel) win_2008587640020_d002048838401),
     True.intro⟩

public theorem win_10c16a40002_12080000011a000d : Winning 23 0x10c16a40002 0x12080000011a000d :=
  nodePacked 54 4 false
    [(0xedb6fcf20800fff0, .force 31 16 (.fork 30 22 29)),
    (0x10001e0410000, .force 41 61 (.force 42 43 (.fork 38 44 46))),
    (0x20000000000, .force 22 30 (.force 38 6 (.force 55 4 (.force 7 39 (.fork 52 37 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12602608204_104a02000012000b : Winning 23 0x12602608204 0x104a02000012000b :=
  nodePacked 57 4 false
    [(0xdb178d0fd807df0, .force 50 18 (.force 42 62 (.fork 32 35 47))),
    (0x90000, .force 35 32 (.force 48 26 (.force 42 62 (.force 59 8 (.force 7 52 (.force 53 5 (.fork 58 56 63))))))),
    (0xa004000000040000, .force 48 26 (.force 19 28 (.force 32 35 (.fork 42 47 62)))),
    (0x900000000, .force 19 28 (.force 50 18 (.force 42 62 (.force 38 46 (.fork 26 14 48))))),
    (0x4000840000000000, .force 50 18 (.force 26 48 (.force 38 14 (.force 36 39 (.fork 32 35 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12602608204_120a02000012000b : Winning 23 0x12602608204 0x120a02000012000b :=
  nodePacked 54 4 false
    [(0xed00fcd1fd857d50, .force 53 5 (.fork 52 7 55)),
    (0x910000000000a0, .force 50 18 (.fork 62 42 58)),
    (0x80000, .force 35 32 (.force 52 7 (.fork 53 5 55))),
    (0x800000000, .force 19 28 (.force 52 7 (.fork 53 5 55))),
    (0x4000000000000, .force 48 26 (.force 52 7 (.fork 53 5 55)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_106a422880040_8008e84800001208,
     True.intro⟩

public theorem win_1400420320d_1e0002004542 : Winning 23 0x1400420320d 0x1e0002004542 :=
  nodePacked 59 4 false
    [(0xf7fe600e78de08b0, .force 16 31 (.force 48 32 (.force 36 24 (.fork 37 15 39)))),
    (0x180a181018000, .force 55 4 (.force 63 51 (.force 60 20 (.force 61 62 (.fork 29 45 46))))),
    (0x1000000000, .force 16 31 (.force 20 60 (.force 22 23 (.force 48 32 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c01c12_10000000401080ed : Winning 23 0x14004c01c12 0x10000000401080ed :=
  nodePacked 45 8 false
    [(0xce7fdcbfbb0f6300, .force 21 55 (.fork 41 56 61)),
    (0x2180020000200000, .force 25 51 (.force 27 24 (.fork 19 28 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00612_100000000810704d : Winning 23 0x14006c00612 0x100000000810704d :=
  nodePacked 15 5 false
    [(0xe3ffeabfe12f00a0, .force 42 58 (.fork 8 11 59)),
    (0xc00140000000900, .force 28 19 (.force 21 55 (.fork 41 57 61)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c08612_100000001810704d,
     True.intro⟩

public theorem win_14006c00612_100000001810504d : Winning 23 0x14006c00612 0x100000001810504d :=
  nodePacked 44 5 false
    [(0xedffecb7e02e09a0, .fork 41 35 57),
    (0x200020800008000, .force 13 5 (.force 36 32 (.fork 37 39 49)))]
    [13, 16, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400452_80000400a1b89,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400452_80000400b1b09,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400452_80000400e1b09,
     True.intro⟩

public theorem win_14084648021_1000062240090404 : Winning 23 0x14084648021 0x1000062240090404 :=
  nodePacked 45 1 false
    [(0xed37589c3b927b0a, .force 6 54 (.fork 4 7 55)),
    (0x80000000000050, .force 14 50 (.force 12 13 (.force 25 51 (.force 29 17 (.fork 63 46 47))))),
    (0x248000100000080, .force 47 63 (.force 14 50 (.force 12 13 (.fork 4 8 55))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_28426218401_8446190022020,
     True.intro⟩

public theorem win_14084648021_1000262040090404 : Winning 23 0x14084648021 0x1000262040090404 :=
  nodePacked 33 1 false
    [(0xef7b589c3b920aca, .force 14 50 (.force 4 55 (.fork 12 8 13))),
    (0x80000000004010, .force 6 54 (.force 3 48 (.force 23 20 (.fork 63 43 47)))),
    (0x4000100003100, .force 47 63 (.force 6 54 (.fork 4 7 55)))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14284648021_1000a62040090404,
     True.intro⟩

public theorem win_14084648021_1000862040090404 : Winning 23 0x14084648021 0x1000862040090404 :=
  nodePacked 32 1 false
    [(0xef3f589c3b923b0a, .force 4 55 (.fork 6 7 54)),
    (0xc00000000000d0, .force 14 50 (.force 12 13 (.force 36 44 (.force 24 48 (.fork 25 27 51))))),
    (0x4000, .force 6 54 (.fork 4 7 55))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14184648021_1000862240090404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14184648021_1000a62040090404,
     True.intro⟩

public theorem win_1408c701001_1101040011818100 : Winning 23 0x1408c701001 0x1101040011818100 :=
  nodePacked 52 1 false
    [(0xe66edaaf200e6eee, .fork 4 36 55),
    (0x80201000000010, .force 30 18 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 3 1 9))))),
    (0x800000000000000, .force 25 51 (.fork 4 36 55))]
    [25, 30] (by decide +kernel)
    ⟨transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000a86111009_8020108ee8000,
     transportedSparse sym151 (by decide +kernel) (by decide +kernel) win_1000a86111009_20108ee8002,
     True.intro⟩

public theorem win_14606c10002_101500000814000d : Winning 23 0x14606c10002 0x101500000814000d :=
  nodePacked 56 4 false
    [(0xcee8fca97108f7e0, .force 49 17 (.force 21 31 (.fork 41 11 61))),
    (0x2002020080220800, .force 51 12 (.force 32 35 (.force 42 46 (.fork 8 24 59))))]
    [4, 36] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000452_82000000b1b09,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000452_82000000e1b09,
     True.intro⟩

public theorem win_14606c10002_110500000814000d : Winning 23 0x14606c10002 0x110500000814000d :=
  nodePacked 52 4 false
    [(0xeee8fe99f128df70, .force 49 17 (.fork 37 7 13)),
    (0x2002000022080, .force 51 12 (.force 35 32 (.force 21 31 (.fork 41 44 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14606e00002_101500000814000d : Winning 23 0x14606e00002 0x101500000814000d :=
  nodePacked 56 4 false
    [(0xeee0fea0d101ffe0, .force 32 35 (.fork 17 29 49)),
    (0x9200a0000, .force 16 31 (.fork 41 11 61)),
    (0x1000000000, .force 4 55 (.fork 17 29 49)),
    (0x2000000000000, .force 51 12 (.fork 41 11 61)),
    (0x8000000000000, .force 49 17 (.fork 41 11 61))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26200450_82000000b1b09,
     True.intro⟩

public theorem win_14606e00002_110500000814000d : Winning 23 0x14606e00002 0x110500000814000d :=
  nodePacked 52 4 false
    [(0xeee0feb95108fff0, .force 16 31 (.fork 17 29 49)),
    (0x80010000, .force 32 35 (.fork 17 29 49)),
    (0x2000000020000, .force 51 12 (.force 7 37 (.fork 55 4 39))),
    (0x8000020000000, .force 49 17 (.fork 37 7 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_14c06c10002_10080002001e000d : Winning 23 0x14c06c10002 0x10080002001e000d :=
  nodePacked 48 4 false
    [(0xedb6a0b1f920fff0, .force 42 46 (.fork 41 43 44)),
    (0x2005e0000000000, .force 54 6 (.force 37 15 (.force 7 52 (.fork 39 36 55))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_16004c01c12_10000000401082ed,
     True.intro⟩

public theorem win_14c06c10002_10480000001e000d : Winning 23 0x14c06c10002 0x10480000001e000d :=
  nodePacked 57 4 false
    [(0xedb6ecb1f920fdf0, .fork 41 9 44),
    (0x1120000000200, .force 33 32 (.force 24 27 (.force 42 46 (.fork 8 56 59))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2a001644a10_100120000b4e8,
     True.intro⟩

public theorem win_15000ea8002_100800840014008d : Winning 23 0x15000ea8002 0x100800840014008d :=
  nodePacked 50 4 false
    [(0x1000032005670, .force 33 49 (.force 41 61 (.fork 44 32 35))),
    (0xefb2fe29cd012900, .force 54 6 (.fork 25 28 29))]
    [33, 54] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c000804302_800008110000146d,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c000804302_800048110000144d,
     True.intro⟩

public theorem win_15000ea8002_104800840010008d : Winning 23 0x15000ea8002 0x104800840010008d :=
  nodePacked 57 4 false
    [(0xcd91fc29ff017f70, .force 61 41 (.fork 49 33 53)),
    (0x2026020200000000, .force 18 16 (.fork 25 28 29))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800302_800048110000144d,
     True.intro⟩

public theorem win_15000ea8004_104800840010008b : Winning 23 0x15000ea8004 0x104800840010008b :=
  nodePacked 57 4 false
    [(0xedb7fe2bcd057f70, .fork 25 28 29),
    (0x32000000, .force 31 27 (.fork 16 18 26))]
    [] (by decide +kernel)
    True.intro

public theorem win_15001e88002_100800801012008d : Winning 23 0x15001e88002 0x100800801012008d :=
  nodePacked 34 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x201000900010000, .force 54 6 (.force 42 46 (.fork 41 43 61))),
    (0x2000120000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88002_104800801012008d,
     True.intro⟩

public theorem win_15001e88002_100800841010008d : Winning 23 0x15001e88002 0x100800841010008d :=
  nodePacked 17 4 false
    [(0xcdb2ec20ee007f70, .force 44 32 (.fork 41 35 61)),
    (0x2201020b00010000, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26))),
    (0x4000000000000, .force 18 16 (.force 26 30 (.fork 48 12 37)))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8002_100800841014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8002_104800841010008d,
     True.intro⟩

public theorem win_15001e88002_104800801010008d : Winning 23 0x15001e88002 0x104800801010008d :=
  nodePacked 57 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x1000000010000, .force 41 61 (.fork 44 32 35)),
    (0x2000020900000000, .force 27 31 (.force 26 25 (.fork 48 12 37))),
    (0x100000000000, .force 12 48 (.force 41 61 (.force 9 25 (.fork 13 5 14))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800102_880048110000120d,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800102_880048110000104d,
     True.intro⟩

public theorem win_15001e88004_100800801012008b : Winning 23 0x15001e88004 0x100800801012008b :=
  nodePacked 34 4 false
    [(0xadb4aa28ee047f70, .force 44 32 (.fork 42 46 62)),
    (0x201000100010000, .force 54 6 (.fork 42 46 62)),
    (0x4000540000000000, .force 12 48 (.force 14 13 (.fork 6 10 54)))]
    [33, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100800821012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100a00801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_104800801012008b,
     True.intro⟩

public theorem win_15001e88004_100800841010008b : Winning 23 0x15001e88004 0x100800841010008b :=
  nodePacked 17 4 false
    [(0xee001270, .force 44 32 (.force 42 62 (.fork 41 35 43))),
    (0xefb7ee2b00056d00, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8004_104800841010008b,
     True.intro⟩

public theorem win_15001e88004_104800801010008b : Winning 23 0x15001e88004 0x104800801010008b :=
  nodePacked 57 4 false
    [(0xadb66020ee047f70, .force 44 32 (.force 41 35 (.fork 42 43 62))),
    (0x40018e0b00010000, .force 27 31 (.force 26 25 (.force 50 14 (.fork 18 30 34)))),
    (0x100000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800104_880048110000120b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800104_880048110000104b,
     True.intro⟩

public theorem win_15001ea8000_100800841010008b : Winning 23 0x15001ea8000 0x100800841010008b :=
  nodePacked 2 4 false
    [(0xee001270, .force 44 32 (.force 42 62 (.fork 41 35 43))),
    (0xefb7ee2b00056d00, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8004_104800841010008b,
     True.intro⟩

public theorem win_15001ea8000_100800841010008d : Winning 23 0x15001ea8000 0x100800841010008d :=
  nodePacked 1 4 false
    [(0xcdb2ec20ee007f70, .force 44 32 (.fork 41 35 61)),
    (0x2201020b00010000, .force 54 6 (.force 25 29 (.fork 27 26 31))),
    (0x100000000000, .force 12 48 (.force 31 27 (.fork 16 18 26))),
    (0x4000000000000, .force 18 16 (.force 26 30 (.fork 48 12 37)))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8002_100800841014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15001ea8002_104800841010008d,
     True.intro⟩

public theorem win_15001ea8000_1048008410100089 : Winning 23 0x15001ea8000 0x1048008410100089 :=
  nodePacked 57 1 false
    [(0xedb7ee2b00056f70, .force 27 31 (.fork 25 26 29)),
    (0xc001000, .force 44 32 (.force 25 29 (.fork 41 9 35))),
    (0x100062000000, .force 12 48 (.force 31 27 (.fork 16 18 26))),
    (0x80000000, .force 18 16 (.force 26 30 (.force 29 25 (.fork 48 12 37))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800300_880048110000104b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c028800300_880048110000104d,
     True.intro⟩

public theorem win_15002e08012_108008880010008d : Winning 23 0x15002e08012 0x108008880010008d :=
  nodePacked 47 5 false
    [(0x777762765077f60, .force 31 63 (.fork 19 27 28)),
    (0x8000000098080000, .force 51 12 (.force 44 32 (.force 45 46 (.force 29 17 (.fork 61 13 41))))),
    (0x6808000000000000, .force 19 28 (.fork 31 27 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_15002e08012_108080880010008d : Winning 23 0x15002e08012 0x108080880010008d :=
  nodePacked 43 5 false
    [(0xcf777027fd077f60, .fork 41 42 61),
    (0x80000, .force 51 12 (.fork 41 42 61)),
    (0x2008060000000000, .force 19 28 (.force 31 27 (.force 17 29 (.fork 16 18 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15004608142_4000210001501d : Winning 23 0x15004608142 0x4000210001501d :=
  nodePacked 48 5 false
    [(0xee0e5a8eaa8a2ea0, .force 56 24 (.force 60 52 (.fork 30 18 45))),
    (0x11b0200051140000, .force 41 61 (.force 42 43 (.force 10 58 (.force 9 11 (.fork 25 57 59)))))]
    [42, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015004608142_4004210001501d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1015004608142_4080210001501d,
     True.intro⟩

public theorem win_15004608144_4000210001501b : Winning 23 0x15004608144 0x4000210001501b :=
  nodePacked 48 5 false
    [(0xbbba3a8abb9a2ea0, .force 18 30 (.force 34 50 (.fork 42 46 62))),
    (0x800040040000, .force 42 62 (.force 46 34 (.force 41 43 (.force 11 56 (.fork 10 9 58))))),
    (0x4404400400000000, .force 56 24 (.force 60 52 (.fork 30 18 45)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1004014708320_1000102002817011,
     True.intro⟩

public theorem win_15048621020_1048208400108011 : Winning 23 0x15048621020 0x1048208400108011 :=
  nodePacked 57 1 false
    [(0xedb2de2bb0896fca, .force 26 18 (.fork 24 25 48)),
    (0x5000005040004, .force 25 29 (.force 41 9 (.fork 44 32 35))),
    (0x2000000, .force 53 37 (.force 49 61 (.force 33 1 (.force 18 26 (.fork 48 3 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15400e88002_104800800012008d : Winning 23 0x15400e88002 0x104800800012008d :=
  nodePacked 57 4 false
    [(0xcdb7b02bff057f70, .force 42 46 (.fork 41 43 61)),
    (0x20004e0000000000, .force 31 27 (.force 26 16 (.force 30 18 (.fork 28 25 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_15400e88004_100800820012008b : Winning 23 0x15400e88004 0x100800820012008b :=
  nodePacked 49 4 false
    [(0x4001440000001270, .force 18 50 (.force 26 30 (.fork 31 16 27))),
    (0xafb4ba29ff016d00, .force 54 6 (.fork 42 46 62))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c000802144_800008110000162b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c000802144_800048110000122b,
     True.intro⟩

public theorem win_15400e88004_100a00800012008b : Winning 23 0x15400e88004 0x100a00800012008b :=
  nodePacked 33 4 false
    [(0xedb1ee20ff017f70, .force 50 18 (.fork 32 35 44)),
    (0x200100900040000, .force 54 6 (.fork 42 46 62))]
    [50, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15600e88004_100e00800012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15600e88004_104a00800012008b,
     True.intro⟩

public theorem win_15400e88004_104800800012008b : Winning 23 0x15400e88004 0x104800800012008b :=
  nodePacked 57 4 false
    [(0xadb5ba29ff057f70, .fork 42 46 62),
    (0x4000440000000000, .force 50 18 (.force 26 14 (.fork 31 16 27)))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800144_800048110000122b,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800144_800048110000320b,
     True.intro⟩

public theorem win_15401e88000_100800801012008b : Winning 23 0x15401e88000 0x100800801012008b :=
  nodePacked 2 4 false
    [(0xadb4aa28ee047f70, .force 44 32 (.fork 42 46 62)),
    (0x201000100010000, .force 54 6 (.fork 42 46 62)),
    (0x4000540000000000, .force 12 48 (.force 14 13 (.fork 6 10 54)))]
    [33, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100800821012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_100a00801012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88004_104800801012008b,
     True.intro⟩

public theorem win_15401e88000_100800801012008d : Winning 23 0x15401e88000 0x100800801012008d :=
  nodePacked 1 4 false
    [(0xcdb6ec22ee047f70, .force 44 32 (.fork 41 35 61)),
    (0x201000900010000, .force 54 6 (.force 42 46 (.fork 41 43 61))),
    (0x2000120000000000, .force 12 48 (.force 14 13 (.force 31 27 (.fork 26 16 50))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15401e88002_104800801012008d,
     True.intro⟩

end TicTacToe.Qubic
