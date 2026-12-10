module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1024604682120_a00200207101b : Winning 21 0x1024604682120 0xa00200207101b :=
  nodePacked 2 6 false
    [(0xfff4ed90f990cc80, .fork 35 32 44),
    (0x100900000200, .force 6 54 (.fork 42 46 62))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682124_a00200207105b,
     True.intro⟩

public theorem win_1024881029181_1110101026200a10 : Winning 21 0x1024881029181 0x1110101026200a10 :=
  nodePacked 20 1 false
    [(0xeeeeeca648cc646e, .fork 16 28 32),
    (0x10000, .force 51 34 (.force 19 3 (.fork 27 23 39))),
    (0x10010000000, .force 32 16 (.fork 34 33 51))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024881129181_1110101126200a10,
     True.intro⟩

public theorem win_1024881109181_1110101006220a10 : Winning 21 0x1024881109181 0x1110101006220a10 :=
  nodePacked 29 1 false
    [(0x6eee2ca658cd646e, .fork 63 46 47),
    (0x8000c10000000000, .force 32 16 (.force 13 14 (.force 33 34 (.fork 45 37 61))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10248a1109181_1110101106220a10,
     True.intro⟩

public theorem win_1024881109181_1110101026200a10 : Winning 21 0x1024881109181 0x1110101026200a10 :=
  nodePacked 17 1 false
    [(0xeeeeeca648cc646e, .fork 16 28 32),
    (0x10000, .force 51 34 (.force 19 3 (.fork 27 23 39))),
    (0x10010000000, .force 32 16 (.fork 34 33 51))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024881129181_1110101126200a10,
     True.intro⟩

public theorem win_1024881109181_1110101106200a10 : Winning 21 0x1024881109181 0x1110101106200a10 :=
  nodePacked 40 1 false
    [(0x6aee602658cd606e, .force 43 42 (.fork 47 39 63)),
    (0x4000c8000000400, .force 28 16 (.force 29 30 (.fork 63 46 47))),
    (0x8000800000000000, .force 14 13 (.force 28 16 (.force 42 43 (.force 46 34 (.fork 30 29 62)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1034881109181_1110101106220a10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1034881109181_1110101126200a10,
     True.intro⟩

public theorem win_10248a1009181_1110101006220a10 : Winning 21 0x10248a1009181 0x1110101006220a10 :=
  nodePacked 20 1 false
    [(0x6eee2ca658cd646e, .fork 63 46 47),
    (0x8000c10000000000, .force 32 16 (.force 13 14 (.force 33 34 (.fork 45 37 61))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10248a1109181_1110101106220a10,
     True.intro⟩

public theorem win_1024a08723000_104a102007800011 : Winning 21 0x1024a08723000 0x104a102007800011 :=
  nodePacked 57 1 false
    [(0x20000000000002e2, .force 34 32 (.force 42 46 (.force 18 3 (.fork 2 50 62)))),
    (0xcdb4ed95f009cd04, .force 3 18 (.force 9 6 (.fork 1 5 61))),
    (0x40000, .force 61 1 (.force 29 45 (.force 46 63 (.fork 34 32 42))))]
    [3] (by decide +kernel)
    ⟨moveForcesPacked 1 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_3228004701a22_310000704281a009),
     True.intro⟩

public theorem win_1024b06209001_1208142408012108 : Winning 21 0x1024b06209001 0x1208142408012108 :=
  nodePacked 54 1 false
    [(0x2002200020020002, .force 4 55 (.force 5 10 (.fork 6 7 22))),
    (0xcdb4c990d1dc4ef4, .force 17 29 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024b06209001_1208142408014108 : Winning 21 0x1024b06209001 0x1208142408014108 :=
  nodePacked 54 1 false
    [(0x2002000020020002, .force 4 55 (.force 5 10 (.fork 6 7 22))),
    (0xcdb4e990d1dc2ef4, .force 17 29 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024b06301001_1108142411010108 : Winning 21 0x1024b06301001 0x1108142411010108 :=
  nodePacked 40 1 false
    [(0x20020000e0020002, .force 50 14 (.force 22 23 (.force 54 6 (.force 55 4 (.force 53 52 (.fork 58 62 63)))))),
    (0xccb4e89008cceef4, .force 17 29 (.fork 1 49 61)),
    (0x40000000000000, .force 57 9 (.force 17 29 (.fork 1 49 61)))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102640422404d_e048b00409402,
     True.intro⟩

public theorem win_1024b06301001_1208142411010108 : Winning 21 0x1024b06301001 0x1208142411010108 :=
  nodePacked 54 1 false
    [(0xecb6e890e80eeeb6, .fork 22 6 23),
    (0x10000c00040, .force 56 11 (.force 17 29 (.fork 1 49 61)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_102600c22404d_e048b00409402,
     True.intro⟩

public theorem win_1024b16201001_1108142401110108 : Winning 21 0x1024b16201001 0x1108142401110108 :=
  nodePacked 40 1 false
    [(0x2042000000000002, .force 57 9 (.force 29 17 (.force 30 31 (.fork 22 18 19)))),
    (0xccb4e890c8cceef4, .force 17 29 (.fork 1 49 61)),
    (0x20020000, .force 1 61 (.force 14 50 (.force 13 15 (.fork 9 5 57))))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1034b16201001_1308142401110108,
     True.intro⟩

public theorem win_1024b16201001_1208142401110108 : Winning 21 0x1024b16201001 0x1208142401110108 :=
  nodePacked 54 1 false
    [(0xecb6e890e886eeb6, .fork 22 6 19),
    (0x10000480040, .force 56 11 (.force 17 29 (.fork 1 49 61)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_204300642c00b_9020201203d44,
     True.intro⟩

public theorem win_102600832a014_8000011741002b : Winning 21 0x102600832a014 0x8000011741002b :=
  nodePacked 19 6 false
    [(0xff76fd0ea0805fc0, .fork 39 36 51),
    (0x8009000000000, .force 12 14 (.force 45 33 (.force 29 61 (.force 63 46 (.fork 31 23 47)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10260083aa014_8000011745002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10260083aa014_8000015741002b,
     True.intro⟩

public theorem win_102600c20404d_c048300429402 : Winning 21 0x102600c20404d 0xc048300429402 :=
  nodePacked 49 4 false
    [(0xfff0f910f09d0bb0, .fork 25 13 24),
    (0x403002000, .force 35 44 (.force 5 53 (.fork 4 7 55)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_204300642c00b_9020201203d44,
     True.intro⟩

public theorem win_102600c20404d_c048b00409402 : Winning 21 0x102600c20404d 0xc048b00409402 :=
  nodePacked 34 4 false
    [(0xa00000000000b0, .force 11 56 (.force 31 16 (.force 23 19 (.fork 43 59 63)))),
    (0xff507110f39d2b00, .force 5 53 (.fork 4 7 55))]
    [17, 43, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c048b00429402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c0c8b00409402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c848b00409402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_e048b00409402,
     True.intro⟩

public theorem win_102600c20404d_e048300409402 : Winning 21 0x102600c20404d 0xe048300409402 :=
  nodePacked 17 4 false
    [(0xfff0f910d09d2bb0, .fork 25 24 29),
    (0x423000000, .force 35 44 (.force 5 53 (.fork 4 7 55)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102600c22404d_e048b00409402,
     True.intro⟩

public theorem win_102601822a014_8001010711002b : Winning 21 0x102601822a014 0x8001010711002b :=
  nodePacked 60 6 false
    [(0xee7eec96e0cc4ec0, .fork 44 12 35),
    (0x800001100, .force 56 52 (.fork 39 36 51)),
    (0x100000000000, .force 36 39 (.fork 45 30 33))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9026040388182_2004000504471031,
     True.intro⟩

public theorem win_102601822a014_108000010711002b : Winning 21 0x102601822a014 0x108000010711002b :=
  nodePacked 40 6 false
    [(0xef76fc0ee0cc5fc0, .fork 39 36 51),
    (0x8009000000000, .force 14 12 (.force 6 10 (.force 42 43 (.fork 22 54 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026138308010_1080111007001121 : Winning 21 0x1026138308010 0x1080111007001121 :=
  nodePacked 56 1 false
    [(0xe67ee88e00036ece, .force 23 22 (.fork 31 19 30)),
    (0x8000000c0cc0000, .force 42 47 (.force 45 33 (.fork 61 1 13)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_13c1480203009_800882eb01008010,
     True.intro⟩

public theorem win_1026138308010_1180111007001021 : Winning 21 0x1026138308010 0x1180111007001021 :=
  nodePacked 8 1 false
    [(0x2000200200002002, .force 23 22 (.fork 31 19 30)),
    (0xce7ecc8cc0cf4ecc, .force 45 33 (.fork 61 1 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_102640420404d_c040b00429402 : Winning 21 0x102640420404d 0xc040b00429402 :=
  nodePacked 49 4 false
    [(0x80000008000090, .force 39 36 (.force 53 5 (.force 57 61 (.fork 25 9 13)))),
    (0x20000000000020, .force 4 55 (.force 56 11 (.force 52 60 (.fork 36 20 39)))),
    (0xff50f910f39d2b00, .force 5 53 (.fork 4 7 55))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1034b16201001_1308142401110108,
     True.intro⟩

public theorem win_102640420404d_c048b00409402 : Winning 21 0x102640420404d 0xc048b00409402 :=
  nodePacked 27 4 false
    [(0xa00000000000b0, .force 11 56 (.force 31 16 (.force 23 19 (.fork 43 59 63)))),
    (0xff507110f39d2b00, .force 5 53 (.fork 4 7 55))]
    [17, 43, 47, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c048b00429402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c0c8b00409402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_c848b00409402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640c20404d_e048b00409402,
     True.intro⟩

public theorem win_102640420404d_e040b00409402 : Winning 21 0x102640420404d 0xe040b00409402 :=
  nodePacked 17 4 false
    [(0x22a00000000000b0, .force 11 56 (.force 25 29 (.force 27 24 (.force 31 16 (.force 23 19 (.fork 43 59 63)))))),
    (0xdd50f910f39d2b00, .force 5 53 (.fork 4 7 55)),
    (0x8000000, .force 39 36 (.force 5 53 (.fork 4 7 55)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102640422404d_e048b00409402,
     True.intro⟩

public theorem win_1026808221a04_80210020700801b : Winning 21 0x1026808221a04 0x80210020700801b :=
  nodePacked 42 5 false
    [(0x8420400420000020, .force 10 8 (.force 6 14 (.fork 22 54 62))),
    (0x73dca991d0dd61c0, .force 46 34 (.force 63 29 (.fork 53 5 58))),
    (0x400, .force 5 53 (.force 47 32 (.fork 43 39 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1028a06203804_10800700001822b : Winning 21 0x1028a06203804 0x10800700001822b :=
  nodePacked 10 4 false
    [(0x7ad63900d9dc41d0, .force 58 42 (.force 63 53 (.fork 29 17 46))),
    (0x800020020000, .force 34 32 (.force 42 58 (.force 18 50 (.fork 22 30 62)))),
    (0x8420440500000000, .force 17 29 (.force 27 24 (.fork 43 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102c004748808_1180042340810081 : Winning 21 0x102c004748808 0x1180042340810081 :=
  nodePacked 47 1 false
    [(0xee7e6114bb0a7776, .fork 35 43 44),
    (0x80000000000, .force 51 27 (.fork 35 19 44)),
    (0x100000000000, .force 51 27 (.fork 35 19 43))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10474c240b000_400a408115214001,
     True.intro⟩

public theorem win_102c004748808_1180842240810081 : Winning 21 0x102c004748808 0x1180842240810081 :=
  nodePacked 32 1 false
    [(0xee76691433027776, .force 51 27 (.fork 35 19 44)),
    (0x8100888080000, .force 14 50 (.force 12 13 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_103281a620004_122800002119000b : Winning 21 0x103281a620004 0x122800002119000b :=
  nodePacked 54 4 false
    [(0xcd94ec97c484ffb0, .fork 38 6 44),
    (0x2000104000000040, .force 49 13 (.force 45 33 (.fork 42 43 62)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym9 (by decide +kernel) (by decide +kernel) win_2045816c40201_d00004119144c,
     True.intro⟩

public theorem win_1038042281409_10808000d448b00 : Winning 21 0x1038042281409 0x10808000d448b00 :=
  nodePacked 59 1 false
    [(0x2000000000000006, .force 29 17 (.fork 63 42 46)),
    (0xd6f6f47fb09360f0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_104004c502168_1000140104d415 : Winning 21 0x104004c502168 0x1000140104d415 :=
  nodePacked 50 1 false
    [(0xf7e0fbe3a0a30a82, .force 51 49 (.force 25 59 (.fork 19 28 35))),
    (0x802000812080000, .force 21 23 (.force 1 9 (.fork 41 60 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10404a148081b_80408400e270104,
     True.intro⟩

public theorem win_104004c502168_1400100104d415 : Winning 21 0x104004c502168 0x1400100104d415 :=
  nodePacked 34 1 false
    [(0xffaabbabb2ab0a82, .fork 38 46 54),
    (0x40404000000000, .force 21 23 (.force 25 59 (.fork 37 49 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104011c502160_100011100100d407 : Winning 21 0x104011c502160 0x100011100100d407 :=
  nodePacked 3 4 false
    [(0xefde4acea20f0a90, .force 21 23 (.fork 37 47 53)),
    (0x20a02000a00000, .force 30 18 (.fork 25 19 59))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104011c502168_100011104100d407,
     True.intro⟩

public theorem win_104011c502160_100011104100d405 : Winning 21 0x104011c502160 0x100011104100d405 :=
  nodePacked 45 1 false
    [(0x800000002080008, .force 1 9 (.force 21 23 (.fork 37 47 53))),
    (0xa7fe8aeea0a70a90, .fork 25 19 59)]
    [1, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a02a4_8000e08048d19,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a02a4_8080e08048d09,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10481460a02a4_808000e08048d09,
     True.intro⟩

public theorem win_1040206282238_2200005d543 : Winning 21 0x1040206282238 0x2200005d543 :=
  nodePacked 2 7 false
    [(0xbffef9dde9920880, .fork 22 28 62),
    (0x4000000010400000, .force 35 51 (.force 34 32 (.fork 38 46 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040206282268_2240005d407 : Winning 21 0x1040206282268 0x2240005d407 :=
  nodePacked 50 4 false
    [(0x10, .force 8 59 (.fork 51 35 49)),
    (0xfff0f9d1f9d20880, .fork 51 35 49),
    (0x100, .force 4 7 (.fork 51 35 49)),
    (0xa000800000000, .force 17 29 (.force 27 24 (.force 23 31 (.fork 22 20 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040206282268_402200005d407 : Winning 21 0x1040206282268 0x402200005d407 :=
  nodePacked 34 4 false
    [(0xf7f2f9d0f9d20890, .force 8 59 (.fork 35 32 51)),
    (0x808000900000100, .force 4 7 (.fork 38 46 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040426404861_10402000024b20e : Winning 21 0x1040426404861 0x10402000024b20e :=
  nodePacked 61 4 false
    [(0xdebab9bbd99b0590, .fork 38 46 54),
    (0x40404000000000, .force 27 24 (.fork 59 8 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040426404861_210400000024b20e : Winning 21 0x1040426404861 0x210400000024b20e :=
  nodePacked 41 4 false
    [(0xdebab9bbd99b0590, .fork 38 46 54),
    (0x40404000000000, .force 27 24 (.fork 43 40 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040c24c11012_80880040022e000d : Winning 21 0x1040c24c11012 0x80880040022e000d :=
  nodePacked 59 5 false
    [(0x77767b90d9106fe0, .force 32 33 (.fork 37 15 47)),
    (0x8000, .force 32 33 (.force 36 24 (.force 52 20 (.fork 37 7 47)))),
    (0x802300000000, .force 36 24 (.force 52 20 (.force 58 10 (.fork 56 57 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040c4e011082_a0002010e8c09 : Winning 21 0x1040c4e011082 0xa0002010e8c09 :=
  nodePacked 5 2 false
    [(0xfdf4a9b1b0f04154, .force 9 13 (.force 38 46 (.fork 41 44 57))),
    (0x200020000002200, .force 8 59 (.force 31 21 (.force 29 28 (.fork 46 38 63)))),
    (0x504000000000, .force 9 13 (.force 21 31 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1040ca4411012_80880040022e000d : Winning 21 0x1040ca4411012 0x80880040022e000d :=
  nodePacked 59 5 false
    [(0x7776f3a30800efe0, .force 28 30 (.fork 24 20 36)),
    (0x1051100000, .force 32 33 (.fork 37 15 47))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18344800458802_110103270400000d,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_18344800458802_110102270410000d,
     True.intro⟩

public theorem win_104140e684002_44400e01104000d : Winning 21 0x104140e684002 0x44400e01104000d :=
  nodePacked 62 4 false
    [(0xbbbafb0b6002bff0, .fork 31 16 23),
    (0x80010000, .force 20 23 (.force 41 61 (.force 11 56 (.fork 43 40 59)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 11 56 (.fork 59 8 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104140e684002_440400e01104000d : Winning 21 0x104140e684002 0x440400e01104000d :=
  nodePacked 54 4 false
    [(0xbbbafb0b6002bff0, .fork 23 20 31),
    (0x80010000, .force 20 23 (.force 41 61 (.force 11 56 (.fork 43 40 59)))),
    (0x900000, .force 16 31 (.force 41 61 (.force 11 56 (.fork 43 40 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104213820d001_8000804007512440 : Winning 21 0x104213820d001 0x8000804007512440 :=
  nodePacked 54 1 false
    [(0x6fbe4b9e008e0bbe, .force 30 31 (.fork 60 44 45)),
    (0x1000300080000000, .force 51 39 (.force 50 49 (.force 34 17 (.force 18 2 (.fork 33 3 35)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_b01604200884c_40e040c443480,
     True.intro⟩

public theorem win_104213820d001_8000804047512400 : Winning 21 0x104213820d001 0x8000804047512400 :=
  nodePacked 18 1 false
    [(0x7fb0731280880bba, .force 51 39 (.force 34 17 (.fork 50 2 49))),
    (0xe088c00020004, .force 3 33 (.force 4 8 (.force 5 53 (.fork 6 7 9))))]
    [6, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104213824d001_8000804047512440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104213824d001_8040804047512400,
     True.intro⟩

public theorem win_104213820d001_8040804007512400 : Winning 21 0x104213820d001 0x8040804007512400 :=
  nodePacked 6 1 false
    [(0x6fbe4b9e008e0bbe, .force 30 31 (.fork 60 44 45)),
    (0x1000300080000000, .force 5 53 (.fork 4 7 8))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104213820d041_8040804047512400,
     True.intro⟩

public theorem win_1044006c04a21_1840000012091d8 : Winning 21 0x1044006c04a21 0x1840000012091d8 :=
  nodePacked 40 1 false
    [(0xfc7af0bff81f2406, .fork 41 43 57),
    (0x2000a0000000000, .force 30 18 (.fork 46 34 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044007809013_8003008742124 : Winning 21 0x1044007809013 0x8003008742124 :=
  nodePacked 53 3 false
    [(0x7bc2fb8ff00b0a08, .force 50 14 (.fork 58 10 63)),
    (0x4440, .force 63 58 (.fork 46 29 34)),
    (0x8404000000000000, .force 34 46 (.force 32 16 (.force 35 33 (.force 41 44 (.force 9 57 (.force 3 6 (.fork 11 7 56)))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_902e04218800c_400180ce51022,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_902e04218800c_400188ce41022,
     True.intro⟩

public theorem win_1044007809013_8003008742184 : Winning 21 0x1044007809013 0x8003008742184 :=
  nodePacked 52 3 false
    [(0xfbc2fb8ff00b0a48, .force 50 14 (.fork 10 5 58)),
    (0x404000000004400, .force 34 46 (.force 32 16 (.force 35 33 (.force 60 56 (.fork 44 28 41))))),
    (0x20000000000000, .force 5 10 (.force 60 56 (.force 44 28 (.force 45 30 (.fork 46 34 47)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_306002444801b_10000022432221a4,
     True.intro⟩

public theorem win_1044007809013_18003008742104 : Winning 21 0x1044007809013 0x18003008742104 :=
  nodePacked 7 3 false
    [(0xffe2fb8bf00b4a08, .fork 5 6 10),
    (0x400000040, .force 50 14 (.fork 10 5 58)),
    (0x4000000000400, .force 34 46 (.force 11 3 (.force 41 56 (.force 32 16 (.fork 35 33 44)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044007809093_18003008742124,
     True.intro⟩

public theorem win_1044886420424_44280020013d0008 : Winning 21 0x1044886420424 0x44280020013d0008 :=
  nodePacked 28 0 false
    [(0xbb92fb976880bb93, .fork 6 14 54),
    (0x40000000000040, .force 50 14 (.force 41 44 (.force 8 59 (.fork 9 11 57)))),
    (0x4000000004000, .force 54 6 (.force 8 59 (.force 41 44 (.fork 9 11 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044886420424_44280020112d0008 : Winning 21 0x1044886420424 0x44280020112d0008 :=
  nodePacked 20 0 false
    [(0xbb92fb976880bb93, .fork 6 14 54),
    (0x40000000000040, .force 50 14 (.force 0 15 (.force 41 44 (.fork 40 43 60)))),
    (0x4000000004000, .force 54 6 (.force 8 59 (.force 41 44 (.fork 9 11 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044886520404_44080020112d0028 : Winning 21 0x1044886520404 0x44080020112d0028 :=
  nodePacked 53 0 false
    [(0xbb92fb976880bb93, .fork 6 14 54),
    (0x40000000000040, .force 50 14 (.force 41 44 (.force 11 56 (.fork 9 8 57)))),
    (0x4000000004000, .force 54 6 (.force 41 44 (.force 11 56 (.fork 9 8 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044886520404_44280020112d0008 : Winning 21 0x1044886520404 0x44280020112d0008 :=
  nodePacked 5 0 false
    [(0xbb92fb976880bb93, .fork 6 14 54),
    (0x40000000000040, .force 50 14 (.force 0 15 (.force 41 44 (.fork 40 43 60)))),
    (0x4000000004000, .force 54 6 (.force 8 59 (.force 41 44 (.fork 9 11 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044896420404_44080020013d0028 : Winning 21 0x1044896420404 0x44080020013d0028 :=
  nodePacked 53 0 false
    [(0xbb92fb976880bb93, .fork 14 6 50),
    (0x40000000000040, .force 50 14 (.force 41 44 (.force 11 56 (.fork 8 9 59)))),
    (0x4000000004000, .force 54 6 (.force 41 44 (.force 11 56 (.fork 9 8 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044896420404_44280020013d0008 : Winning 21 0x1044896420404 0x44280020013d0008 :=
  nodePacked 5 0 false
    [(0xbb92fb976880bb93, .fork 6 14 54),
    (0x40000000000040, .force 50 14 (.force 41 44 (.force 8 59 (.fork 9 11 57)))),
    (0x4000000004000, .force 54 6 (.force 8 59 (.force 41 44 (.fork 9 11 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1044c06c21002_c4100012c010d : Winning 21 0x1044c06c21002 0xc4100012c010d :=
  nodePacked 56 4 false
    [(0xeef2a8b3f801e6f0, .fork 41 11 44),
    (0x120000100800, .force 60 52 (.fork 33 32 49))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1062826004438_40800070020bb01,
     True.intro⟩

public theorem win_1044c06c21002_10c4000012c010d : Winning 21 0x1044c06c21002 0x10c4000012c010d :=
  nodePacked 40 4 false
    [(0xfef0bab0f811eef0, .fork 33 32 49),
    (0x2000300000000, .fork 41 43 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_10460086c1082_1800018700044d : Winning 21 0x10460086c1082 0x1800018700044d :=
  nodePacked 14 4 false
    [(0xff06bb9a70930910, .force 34 46 (.force 5 53 (.fork 13 9 15))),
    (0x20, .force 15 13 (.force 55 4 (.fork 23 20 39))),
    (0xe0400400002200, .force 17 16 (.force 33 49 (.fork 41 45 61))),
    (0x8000, .force 5 53 (.force 55 4 (.fork 23 20 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10460086c1082_1800018700404d : Winning 21 0x10460086c1082 0x1800018700404d :=
  nodePacked 10 4 false
    [(0x7bc6bb9a5091ab10, .force 53 5 (.force 63 58 (.fork 46 29 34))),
    (0x8420400420000020, .force 17 16 (.force 33 49 (.fork 41 45 61))),
    (0x20000, .force 34 46 (.force 55 4 (.fork 23 20 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046158600021_d030800007111000 : Winning 21 0x1046158600021 0xd030800007111000 :=
  nodePacked 61 1 false
    [(0xf063b0e808e6bce, .force 15 10 (.fork 39 36 51)),
    (0x8000000000410, .force 36 39 (.force 41 1 (.fork 44 35 40))),
    (0x8000, .force 31 29 (.force 46 34 (.force 41 1 (.force 44 35 (.fork 40 36 43))))),
    (0x20000000, .force 46 34 (.force 15 10 (.fork 39 36 51))),
    (0x9000000000, .force 4 55 (.force 54 6 (.force 41 1 (.force 45 33 (.fork 29 13 31))))),
    (0x400000000000, .force 29 31 (.force 15 10 (.fork 39 36 51))),
    (0x40000000000000, .force 55 4 (.force 36 39 (.force 44 40 (.fork 41 1 35)))),
    (0x80000000000000, .force 54 6 (.force 15 10 (.fork 39 36 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104644a002608_a428104448801 : Winning 21 0x104644a002608 0xa428104448801 :=
  nodePacked 56 1 false
    [(0xf6f4a80ab0bb40b6, .force 12 6 (.force 24 36 (.fork 8 40 59))),
    (0x40, .force 59 8 (.force 58 57 (.force 53 63 (.fork 5 1 21)))),
    (0x800111001000100, .force 5 1 (.force 21 53 (.force 6 12 (.fork 4 7 55))))]
    [12] (by decide +kernel)
    ⟨moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_3228004701a22_310000704281a009),
     True.intro⟩

public theorem win_104748240b000_a408115214001 : Winning 21 0x104748240b000 0xa408115214001 :=
  nodePacked 20 1 false
    [(0xbfe4bb0a288e0f6e, .fork 52 4 7),
    (0x10000040000090, .force 62 2 (.force 63 47 (.force 58 53 (.fork 54 6 50))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104748250b000_400a408115214001,
     True.intro⟩

end TicTacToe.Qubic
