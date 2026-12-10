module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1004003209208_1208003028000060 : Winning 24 0x1004003209208 0x1208003028000060 :=
  nodePacked 54 0 false
    [(0x80010000000111, .force 7 11 (.force 18 33 (.force 14 13 (.force 26 50 (.force 22 30 (.force 20 23 (.fork 16 28 31))))))),
    (0x6536fe8bd4cd6006, .force 4 55 (.force 8 0 (.fork 11 7 10))),
    (0x80, .force 4 55 (.force 0 8 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x8800000400120c00, .force 14 13 (.force 26 50 (.force 16 31 (.force 0 32 (.fork 4 8 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040044020e1_4200200220801c : Winning 24 0x10040044020e1 0x4200200220801c :=
  nodePacked 17 1 false
    [(0xefbcdf9eb9905f02, .force 18 30 (.fork 16 19 32)),
    (0x100010000, .force 14 50 (.force 30 18 (.force 34 51 (.fork 46 42 62)))),
    (0x400c0000, .force 9 1 (.force 32 16 (.force 50 14 (.force 34 51 (.force 35 33 (.force 41 44 (.force 11 56 (.force 10 8 (.fork 42 46 58))))))))),
    (0x1000200000000000, .force 16 32 (.fork 18 19 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040044020e1_4200200222001c : Winning 24 0x10040044020e1 0x4200200222001c :=
  nodePacked 29 1 false
    [(0xffb8ff9dd99d0b00, .force 15 10 (.fork 14 12 50)),
    (0x8400, .force 16 32 (.force 30 18 (.force 28 31 (.force 20 24 (.force 1 9 (.force 60 40 (.force 61 45 (.force 63 62 (.fork 12 44 46))))))))),
    (0x4000200005000, .force 1 9 (.force 45 61 (.force 15 10 (.fork 30 18 60))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040084b1801_8008100b48088,
     True.intro⟩

public theorem win_10040044020e1_4200202220001c : Winning 24 0x10040044020e1 0x4200202220001c :=
  nodePacked 17 1 false
    [(0xffb8ff9fd99d0b02, .force 15 10 (.fork 14 12 50)),
    (0x400000000d400, .force 16 32 (.fork 18 19 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004481821_22680d8 : Winning 24 0x1004004481821 0x22680d8 :=
  nodePacked 29 1 false
    [(0xfefeeca6d8906706, .force 32 16 (.force 41 56 (.force 44 35 (.fork 36 24 40)))),
    (0x100131901010000, .force 14 50 (.force 46 63 (.force 62 30 (.fork 42 2 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004481821_222480d8 : Winning 24 0x1004004481821 0x222480d8 :=
  nodePacked 17 1 false
    [(0xfff0ffbbd9912706, .force 51 34 (.fork 50 14 49)),
    (0xe000400004000, .force 36 24 (.force 41 56 (.force 44 35 (.fork 32 16 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10040044a1801_222480d8 : Winning 24 0x10040044a1801 0x222480d8 :=
  nodePacked 5 1 false
    [(0xfff0ffbbd9912706, .force 51 34 (.fork 50 14 49)),
    (0xe000400004000, .force 36 24 (.force 41 56 (.force 44 35 (.fork 32 16 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004602284_4210004d048 : Winning 24 0x1004004602284 0x4210004d048 :=
  nodePacked 47 0 false
    [(0xff7e7b1efb0b0d23, .force 23 20 (.fork 55 4 39)),
    (0x80000000900010, .force 1 5 (.force 41 61 (.force 11 56 (.force 35 44 (.force 43 39 (.force 25 57 (.fork 27 24 59))))))),
    (0x8000000000, .force 4 55 (.force 1 5 (.force 41 61 (.force 20 23 (.force 56 11 (.fork 52 36 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004004602284_84200004d048 : Winning 24 0x1004004602284 0x84200004d048 :=
  nodePacked 32 0 false
    [(0x10001, .force 23 20 (.fork 55 4 39)),
    (0x7ffe7b9e7b9a0d32, .fork 16 0 31),
    (0x8000000000000000, .force 31 16 (.force 23 20 (.fork 55 4 39)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004104602284_84208004d048,
     True.intro⟩

public theorem win_100400700d008_c08b808002000 : Winning 24 0x100400700d008 0xc08b808002000 :=
  nodePacked 47 0 false
    [(0xe4b27507f0ff0537, .force 9 6 (.force 41 57 (.fork 11 7 56))),
    (0x3000200000002c0, .force 63 31 (.force 46 29 (.force 58 53 (.fork 42 10 34)))),
    (0x1840000000000000, .force 11 7 (.force 41 56 (.fork 9 6 57)))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100708200b008_a00800d884080,
     True.intro⟩

public theorem win_100400700d008_c80b808002000 : Winning 24 0x100400700d008 0xc80b808002000 :=
  nodePacked 43 0 false
    [(0x10000000100ff5, .force 18 33 (.force 22 30 (.force 28 19 (.fork 60 41 44)))),
    (0xffe27306f0ef0002, .force 7 11 (.force 6 9 (.force 5 4 (.fork 10 0 2))))]
    [32, 42] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_100700240b004_e008405064000,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_100700240b004_e008405044001,
     True.intro⟩

public theorem win_100400700d010_c003018402080 : Winning 24 0x100400700d010 0xc003018402080 :=
  nodePacked 52 0 false
    [(0x1340030000000109, .force 21 55 (.force 31 16 (.force 63 47 (.fork 29 17 46)))),
    (0xeca2fc8fe0bf0e66, .force 56 60 (.fork 8 0 40))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400700d010_1c003018402000 : Winning 24 0x100400700d010 0x1c003018402000 :=
  nodePacked 7 0 false
    [(0xf7e2f78fe0bf0507, .force 3 11 (.fork 6 5 9)),
    (0x800080000000a68, .force 0 8 (.force 16 32 (.fork 21 31 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400c182808_8008000e0d080 : Winning 24 0x100400c182808 0x8008000e0d080 :=
  nodePacked 55 0 false
    [(0xff66ff1dc0000777, .force 18 33 (.force 24 25 (.fork 16 17 28))),
    (0x230070000, .force 59 43 (.force 25 24 (.force 8 42 (.force 41 56 (.fork 9 10 57))))),
    (0x3000000, .force 41 56 (.force 33 18 (.force 35 44 (.force 34 32 (.force 42 46 (.fork 43 40 59))))))]
    [37, 52] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004228203024_a00200702000b,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1004228203024_200240702000b,
     True.intro⟩

public theorem win_100400c182808_88008000e0d000 : Winning 24 0x100400c182808 0x88008000e0d000 :=
  nodePacked 7 0 false
    [(0x7776ff3dc0000777, .force 18 33 (.force 24 25 (.fork 16 17 28))),
    (0x8000000230070000, .force 59 43 (.force 25 24 (.force 42 8 (.force 56 41 (.fork 58 10 57))))),
    (0x3000000, .force 18 33 (.force 56 41 (.force 60 52 (.force 0 40 (.fork 16 17 32)))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400c182888_888008000e0d000,
     True.intro⟩

public theorem win_100400c182808_108000002e0d000 : Winning 24 0x100400c182808 0x108000002e0d000 :=
  nodePacked 17 0 false
    [(0xfef6ffbdf10007f7, .fork 18 16 33),
    (0x10000, .force 33 18 (.force 1 49 (.force 0 2 (.force 9 5 (.force 10 8 (.force 40 60 (.force 42 58 (.fork 43 41 59)))))))),
    (0x200000000, .force 16 18 (.force 0 32 (.force 1 2 (.force 9 5 (.force 10 8 (.force 40 60 (.force 42 58 (.fork 43 41 59))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100400c1a2808_108000002e4d000,
     True.intro⟩

public theorem win_1004012011803_2108121104200000 : Winning 24 0x1004012011803 0x2108121104200000 :=
  nodePacked 40 2 false
    [(0xcef6ecaee8cee7fc, .fork 20 24 60),
    (0x1000000001100000, .force 22 19 (.force 3 2 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004014620108_1008000002191011 : Winning 24 0x1004014620108 0x1008000002191011 :=
  nodePacked 40 1 false
    [(0xeda6feada980eee6, .fork 18 30 33),
    (0x200000240040000, .force 54 6 (.force 15 37 (.force 56 24 (.fork 11 7 41))))]
    [36, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014014620108_1008001002191011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014014620108_1018000002191011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014014620108_1048000002191011,
     True.intro⟩

public theorem win_1004014620108_1048000002091011 : Winning 24 0x1004014620108 0x1048000002091011 :=
  nodePacked 57 1 false
    [(0xedb6ffbd2100eee6, .force 20 23 (.fork 18 30 33)),
    (0x2c8840000, .force 15 37 (.force 11 7 (.force 10 9 (.force 58 42 (.fork 56 41 59)))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026008222108_a008002009033,
     True.intro⟩

public theorem win_1004014e80800_800000a158088 : Winning 24 0x1004014e80800 0x800000a158088 :=
  nodePacked 39 0 false
    [(0xeef4ed07e0024777, .force 41 56 (.force 36 37 (.force 44 35 (.fork 12 24 60)))),
    (0x2103801003000, .force 56 41 (.force 52 60 (.force 55 4 (.fork 54 6 53)))),
    (0x1100020000000000, .force 50 14 (.force 54 6 (.force 58 62 (.force 63 53 (.fork 42 0 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004020409241_4002000222401a : Winning 24 0x1004020409241 0x4002000222401a :=
  nodePacked 61 2 false
    [(0xdfbcfd0dd09d2da4, .force 36 24 (.fork 37 26 39)),
    (0xb00d000000, .force 63 46 (.force 31 47 (.force 60 62 (.fork 30 28 45))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1010c00709001_1000764000810010,
     transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1010c00709001_1000d64000810010,
     True.intro⟩

public theorem win_1004020409241_2040020002224018 : Winning 24 0x1004020409241 0x2040020002224018 :=
  nodePacked 1 2 false
    [(0xdfbefdbfdd9d0984, .fork 5 10 13),
    (0x2420, .force 36 24 (.fork 37 26 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004024401821_2278098 : Winning 24 0x1004024401821 0x2278098 :=
  nodePacked 19 1 false
    [(0x3b9abfbfd9902706, .force 54 6 (.force 63 46 (.force 58 53 (.fork 50 14 62)))),
    (0xc464400000004040, .force 24 36 (.force 56 41 (.force 40 8 (.fork 60 20 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004024401821_227c018 : Winning 24 0x1004024401821 0x227c018 :=
  nodePacked 19 1 false
    [(0xee66fd0fc0002746, .force 36 24 (.force 37 39 (.force 52 7 (.fork 56 41 60)))),
    (0x119802b019900080, .force 54 6 (.force 63 46 (.force 58 53 (.force 62 50 (.fork 42 2 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004024404a04_8004400000849048 : Winning 24 0x1004024404a04 0x8004400000849048 :=
  nodePacked 43 0 false
    [(0x4400040000000511, .force 27 59 (.force 25 24 (.fork 41 56 57))),
    (0x3bfa33bf5b3b20a2, .force 10 8 (.fork 42 58 62))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084024404a04_8004400080849048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1084024404a04_8004c00000849048,
     True.intro⟩

public theorem win_1004024404a04_8004400080049048 : Winning 24 0x1004024404a04 0x8004400080049048 :=
  nodePacked 47 0 false
    [(0x400000000000511, .force 41 56 (.force 35 44 (.force 43 39 (.fork 42 40 62)))),
    (0x3bfa33bf5b3b20a2, .force 10 8 (.fork 42 58 62)),
    (0x4000040000000000, .force 41 56 (.force 35 44 (.force 43 39 (.force 25 57 (.fork 27 24 59)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1086080402290_8010c01000809048,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1086080402290_8010801020809048,
     True.intro⟩

public theorem win_1004024404a04_8004480000049048 : Winning 24 0x1004024404a04 0x8004480000049048 :=
  nodePacked 23 0 false
    [(0x4400040000000511, .force 21 20 (.force 41 56 (.fork 25 17 57))),
    (0x3bfa33bf5b3b20a2, .force 10 8 (.fork 42 58 62))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004024c04a04_8004480080049048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004024c04a04_8004c80000049048,
     True.intro⟩

public theorem win_1004024404a04_8004c00000049048 : Winning 24 0x1004024404a04 0x8004c00000049048 :=
  nodePacked 31 0 false
    [(0x4400040000000511, .force 21 16 (.force 41 56 (.fork 25 17 57))),
    (0x3bfa03bf5b3b20a2, .force 10 8 (.fork 42 58 62))]
    [23, 43, 44, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a01_300021006210012,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a01_2300021006210010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a01_700021006210010,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_10040a1101a01_b00021006210010,
     True.intro⟩

public theorem win_1004034c00204_d000480000041048 : Winning 24 0x1004034c00204 0xd000480000041048 :=
  nodePacked 61 0 false
    [(0x4440100023a0001, .force 37 15 (.force 7 52 (.fork 39 36 55))),
    (0xbbab6bfc901adb2, .force 14 50 (.force 21 20 (.fork 25 17 19))),
    (0x4000, .force 30 31 (.force 21 20 (.fork 25 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004034c00204_e000480000041048 : Winning 24 0x1004034c00204 0xe000480000041048 :=
  nodePacked 60 0 false
    [(0xffe979f0b3b6db3, .force 30 31 (.fork 15 37 45)),
    (0x2020c0008000, .force 14 50 (.force 21 20 (.fork 25 17 19)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004044e08200_80000020a0141048 : Winning 24 0x1004044e08200 0x80000020a0141048 :=
  nodePacked 46 0 false
    [(0x3ffabf9f1b0b2db7, .fork 14 50 62),
    (0x4004000000004000, .force 60 45 (.force 52 56 (.force 55 4 (.force 54 53 (.force 51 57 (.fork 39 7 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004044e08200_8000402080141048 : Winning 24 0x1004044e08200 0x8000402080141048 :=
  nodePacked 29 0 false
    [(0x6cee9d9f190065b7, .force 25 17 (.force 41 57 (.force 56 11 (.fork 60 45 52)))),
    (0x13102200000b0800, .force 50 14 (.force 51 49 (.force 39 27 (.fork 55 4 7)))),
    (0x2000000, .force 60 45 (.force 52 56 (.force 14 50 (.force 55 4 (.force 54 53 (.force 51 57 (.fork 39 7 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004064408204_8000402000845048 : Winning 24 0x1004064408204 0x8000402000845048 :=
  nodePacked 43 0 false
    [(0x74f6b597003025b3, .force 28 31 (.force 25 19 (.force 27 24 (.force 41 57 (.fork 11 56 59))))),
    (0xb0802089b0b0800, .force 42 62 (.force 10 58 (.force 5 0 (.force 13 1 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004064408204_8000482000045048 : Winning 24 0x1004064408204 0x8000482000045048 :=
  nodePacked 23 0 false
    [(0x7ffeb79f0b0a2db3, .force 21 20 (.fork 31 16 28)),
    (0x90310000, .force 42 62 (.force 10 58 (.force 5 0 (.force 13 1 (.fork 45 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004248501001_104822b000008000 : Winning 24 0x1004248501001 0x104822b000008000 :=
  nodePacked 57 1 false
    [(0xedb6dd0db3ab6ff6, .fork 18 3 26),
    (0x4040008, .force 4 8 (.fork 21 23 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_10044084040a2_c00800008840d : Winning 24 0x10044084040a2 0xc00800008840d :=
  nodePacked 35 4 false
    [(0x40000000000050, .force 37 52 (.force 41 44 (.fork 21 53 61))),
    (0xffb2ff33f7b73b00, .fork 6 4 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_10044084040a2_c00880000840d : Winning 24 0x10044084040a2 0xc00880000840d :=
  nodePacked 19 4 false
    [(0x40000000000050, .force 25 28 (.force 37 52 (.fork 13 9 49))),
    (0xffb27733f7b73b00, .fork 6 4 54)]
    [43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10044084840a2_c08880000840d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10044084840a2_c80880000840d,
     True.intro⟩

public theorem win_1004414682000_a002002070003 : Winning 24 0x1004414682000 0xa002002070003 :=
  nodePacked 33 2 false
    [(0xbbb0bb99e9909bb0, .force 14 50 (.force 42 46 (.force 2 62 (.fork 6 10 54)))),
    (0x4444400000004440, .force 35 32 (.force 41 44 (.force 56 11 (.fork 60 3 52)))),
    (0x40000000000, .force 14 50 (.force 12 15 (.force 44 60 (.fork 35 32 41))))]
    [2, 3] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004614682000_a002002070007,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004614682000_a00200207000b,
     True.intro⟩

public theorem win_1004414682000_a002202070001 : Winning 24 0x1004414682000 0xa002202070001 :=
  nodePacked 1 2 false
    [(0xccc4fd99e990d7f4, .force 41 61 (.force 56 11 (.fork 60 3 52))),
    (0x3330000000000808, .force 14 50 (.force 42 46 (.force 2 62 (.fork 6 10 54))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004414682002_a022202070001,
     True.intro⟩

public theorem win_100480020440d_60404009842 : Winning 24 0x100480020440d 0x60404009842 :=
  nodePacked 56 4 false
    [(0xfef67010f3d023b0, .force 19 51 (.force 16 32 (.fork 18 17 33))),
    (0x80a308070000, .force 60 52 (.force 55 4 (.force 51 19 (.force 57 54 (.fork 59 58 63))))),
    (0x80000, .force 55 4 (.force 52 60 (.force 53 54 (.force 37 5 (.force 7 22 (.fork 39 23 36)))))),
    (0x8000000000000, .force 18 33 (.force 16 32 (.force 4 55 (.force 52 60 (.force 20 36 (.force 22 23 (.force 28 24 (.fork 19 17 25))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_10a20202010e0_8020804000c0a018,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_10a20202010e0_8020004080c0a018,
     True.intro⟩

public theorem win_100480020440d_60404089042 : Winning 24 0x100480020440d 0x60404089042 :=
  nodePacked 63 4 false
    [(0x7ade710373572390, .force 43 23 (.force 39 47 (.force 37 36 (.fork 53 5 58)))),
    (0x420000000000020, .force 43 23 (.force 39 47 (.force 4 55 (.force 36 37 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))),
    (0x80b088800000, .force 32 16 (.force 55 4 (.force 51 59 (.force 49 50 (.force 53 58 (.force 57 61 (.fork 54 52 60)))))))]
    [11, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006004a02228_8020020022109082,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006004a02228_8020020082109082,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006004a02228_8020420002109082,
     True.intro⟩

public theorem win_100480020440d_70404009042 : Winning 24 0x100480020440d 0x70404009042 :=
  nodePacked 43 4 false
    [(0x88800000008000b0, .force 18 33 (.force 19 51 (.fork 16 17 32))),
    (0x7676f0b3fb572300, .force 55 4 (.force 51 19 (.fork 63 23 59))),
    (0x8000000080000, .force 23 63 (.force 55 4 (.fork 39 7 47)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006080a02228_8020820022009082,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006080a02228_8020c20002009082,
     True.intro⟩

public theorem win_100480020440d_e0404009042 : Winning 24 0x100480020440d 0xe0404009042 :=
  nodePacked 40 4 false
    [(0xfef67010f3d023b0, .force 16 32 (.force 19 51 (.fork 18 17 33))),
    (0x100010000, .force 60 20 (.force 51 19 (.force 54 57 (.force 55 4 (.fork 52 53 56))))),
    (0x880a2080e0000, .force 4 55 (.force 32 16 (.force 36 44 (.fork 20 52 60))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101480020440d_e0404009842,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101480020440d_1000e0404009042,
     True.intro⟩

public theorem win_100480020440d_8060404009042 : Winning 24 0x100480020440d 0x8060404009042 :=
  nodePacked 39 4 false
    [(0x7ad67102fb5f2390, .force 43 47 (.force 63 23 (.force 53 58 (.fork 37 5 36)))),
    (0x800000800020, .force 4 55 (.force 36 37 (.force 32 16 (.force 40 44 (.fork 20 52 60))))),
    (0x8000000100000000, .force 55 4 (.force 7 23 (.force 37 36 (.force 52 22 (.fork 53 5 54))))),
    (0x420003000000000, .force 55 4 (.force 43 47 (.force 32 16 (.fork 23 7 63))))]
    [11, 43, 56] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006000a82228_8020020022409082,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006000a82228_8020020082409082,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_1006000a82228_8020420002409082,
     True.intro⟩

public theorem win_100480020440d_100060404009042 : Winning 24 0x100480020440d 0x100060404009042 :=
  nodePacked 11 4 false
    [(0xfef67010f3d023b0, .force 16 32 (.force 19 51 (.fork 18 17 33))),
    (0x80a308070000, .force 51 19 (.force 49 50 (.force 55 4 (.force 63 59 (.force 53 58 (.force 57 61 (.fork 54 52 60)))))))]
    [19, 40, 43, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004800204c0d_100060404089042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004800204c0d_100070404009042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004800204c0d_1000e0404009042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004800204c0d_108060404009042,
     True.intro⟩

public theorem win_1004880620102_8000002091059 : Winning 24 0x1004880620102 0x8000002091059 :=
  nodePacked 9 2 false
    [(0xdff6edb77d94ec04, .fork 41 44 61),
    (0x2000120000000080, .force 5 13 (.force 37 53 (.force 15 26 (.force 39 36 (.fork 47 43 63)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620302_8000002091079,
     True.intro⟩

public theorem win_1004880620102_2008000000091059 : Winning 24 0x1004880620102 0x2008000000091059 :=
  nodePacked 9 2 false
    [(0xcdf6edb74d94ec04, .force 41 44 (.fork 25 29 57)),
    (0x1000120012000080, .force 5 13 (.force 37 53 (.force 15 26 (.force 39 36 (.fork 47 43 63))))),
    (0x20000000, .force 41 44 (.force 49 33 (.force 25 57 (.fork 13 5 37)))),
    (0x200000000000000, .force 41 44 (.force 49 33 (.force 25 29 (.fork 13 5 37))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620302_2008000000091079,
     True.intro⟩

public theorem win_1004880620202_8000002091059 : Winning 24 0x1004880620202 0x8000002091059 :=
  nodePacked 8 2 false
    [(0xdff6edb77d94ec04, .fork 41 44 61),
    (0x2000120000000080, .force 5 13 (.force 37 53 (.force 15 26 (.force 39 36 (.fork 47 43 63)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620302_8000002091079,
     True.intro⟩

public theorem win_1004880620202_2008000000091059 : Winning 24 0x1004880620202 0x2008000000091059 :=
  nodePacked 8 2 false
    [(0xcdf6edb74d94ec04, .force 41 44 (.fork 25 29 57)),
    (0x1000120012000080, .force 5 13 (.force 37 53 (.force 15 26 (.force 39 36 (.fork 47 43 63))))),
    (0x20000000, .force 41 44 (.force 49 33 (.force 25 57 (.fork 13 5 37)))),
    (0x200000000000000, .force 41 44 (.force 49 33 (.force 25 29 (.fork 13 5 37))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880620302_2008000000091079,
     True.intro⟩

public theorem win_1004880628100_800000209101b : Winning 24 0x1004880628100 0x800000209101b :=
  nodePacked 2 5 false
    [(0x8420800000000220, .force 6 54 (.force 14 10 (.fork 26 37 50))),
    (0x7bd67f9779946c80, .force 63 47 (.force 53 58 (.fork 37 5 26))),
    (0x2004000000, .force 42 62 (.force 46 34 (.force 44 41 (.fork 47 45 63))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628104_800000209105b,
     True.intro⟩

public theorem win_1004880628100_800000209101d : Winning 24 0x1004880628100 0x800000209101d :=
  nodePacked 1 5 false
    [(0xdff6edb77d946ca0, .fork 41 44 61),
    (0x2000120000000200, .force 6 54 (.force 37 26 (.force 39 36 (.fork 47 43 63))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628102_800000209105d,
     True.intro⟩

public theorem win_1004880628100_8000002091059 : Winning 24 0x1004880628100 0x8000002091059 :=
  nodePacked 9 1 false
    [(0x7bd67f9779946c00, .force 63 47 (.force 53 58 (.fork 37 5 26))),
    (0x4000000, .force 41 44 (.force 1 61 (.force 5 13 (.force 33 49 (.fork 37 45 53))))),
    (0x20002000000000, .force 11 10 (.force 20 23 (.force 41 44 (.force 47 63 (.force 43 39 (.force 40 42 (.fork 56 24 26))))))),
    (0x8400800000000000, .force 41 44 (.force 1 61 (.force 5 13 (.force 33 49 (.fork 37 26 45)))))]
    [1, 2, 5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_800000209105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_800000209105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_8000002091079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_80000020910d9,
     True.intro⟩

public theorem win_1004880628200_800000209104b : Winning 24 0x1004880628200 0x800000209104b :=
  nodePacked 2 4 false
    [(0xfff0ff9339900ca0, .force 26 37 (.force 18 30 (.fork 50 14 34))),
    (0x6002444046100, .force 4 55 (.force 41 44 (.force 42 62 (.force 43 40 (.fork 47 39 63)))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628204_800000209105b,
     True.intro⟩

public theorem win_1004880628200_800000209104d : Winning 24 0x1004880628200 0x800000209104d :=
  nodePacked 1 4 false
    [(0xdff6edb77d9428a0, .fork 41 44 61),
    (0x2000120000000100, .force 4 55 (.force 5 13 (.fork 37 26 53)))]
    [4, 10, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628202_800000209105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628202_800000209144d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628202_800000209504d,
     True.intro⟩

public theorem win_1004880628200_8000002091059 : Winning 24 0x1004880628200 0x8000002091059 :=
  nodePacked 8 1 false
    [(0x7bd67f9779946c00, .force 63 47 (.force 53 58 (.fork 37 5 26))),
    (0x4000000, .force 41 44 (.force 1 61 (.force 5 13 (.force 33 49 (.fork 37 45 53))))),
    (0x20002000000000, .force 11 10 (.force 20 23 (.force 41 44 (.force 47 63 (.force 43 39 (.force 40 42 (.fork 56 24 26))))))),
    (0x8400800000000000, .force 41 44 (.force 1 61 (.force 5 13 (.force 33 49 (.fork 37 26 45)))))]
    [1, 2, 5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_800000209105b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_800000209105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_8000002091079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004880628300_80000020910d9,
     True.intro⟩

public theorem win_1006000202609_6010200d102 : Winning 24 0x1006000202609 0x6010200d102 :=
  nodePacked 59 2 false
    [(0x7356f09efddf08c4, .force 53 5 (.force 63 58 (.fork 55 4 51))),
    (0x10, .force 39 36 (.force 53 5 (.force 63 58 (.force 55 51 (.fork 23 7 43))))),
    (0x420000000000020, .force 39 36 (.force 55 4 (.force 63 51 (.fork 23 7 43)))),
    (0x8008000000000000, .force 39 36 (.force 53 5 (.force 55 4 (.force 7 23 (.fork 52 22 54))))),
    (0x80000000000000, .force 36 39 (.force 53 5 (.force 58 63 (.force 56 57 (.force 52 60 (.force 20 4 (.fork 22 7 23)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_10480844a1001_800002a248c08,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_10480844a1001_800002a248488,
     True.intro⟩

public theorem win_1006000202609_7010200d002 : Winning 24 0x1006000202609 0x7010200d002 :=
  nodePacked 43 2 false
    [(0x73dee08efd5f08d4, .force 53 5 (.fork 63 23 58)),
    (0xc20000000000020, .force 8 11 (.force 55 4 (.force 23 63 (.fork 39 7 36)))),
    (0x8000100000800000, .force 36 39 (.force 5 53 (.force 4 55 (.force 7 6 (.fork 52 20 22)))))]
    [8, 36] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1040006804069_400071b014,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_1040006804069_400171b004,
     True.intro⟩

public theorem win_1006000202609_e010200d002 : Winning 24 0x1006000202609 0xe010200d002 :=
  nodePacked 40 2 false
    [(0xe6eef09ef4cf00f4, .force 60 20 (.force 8 11 (.fork 56 24 52))),
    (0x110000009000800, .force 39 36 (.force 55 4 (.force 20 60 (.fork 23 7 22)))),
    (0x100000, .force 4 55 (.force 36 39 (.force 8 11 (.force 56 24 (.force 52 60 (.force 33 18 (.force 5 53 (.fork 7 6 22)))))))),
    (0x1000000000000000, .force 4 55 (.force 36 39 (.force 8 11 (.force 56 24 (.force 52 20 (.force 33 18 (.force 5 53 (.fork 7 6 22))))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1014011600409_1400140006011104,
     moveForcesPacked 8 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1014011600509_1d00140006011004),
     True.intro⟩

public theorem win_1006002404409_1400041214001040 : Winning 24 0x1006002404409 0x1400041214001040 :=
  nodePacked 44 1 false
    [(0xebeeeb8de9bf2316, .force 15 5 (.fork 7 11 52)),
    (0x100000000088a0, .force 49 13 (.force 51 50 (.fork 35 19 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1006004602804_6000004d0c8 : Winning 24 0x1006004602804 0x6000004d0c8 :=
  nodePacked 9 0 false
    [(0xffdef09ffb9b0511, .fork 5 1 53),
    (0x20000000000022, .force 4 55 (.force 16 31 (.force 25 49 (.force 24 27 (.fork 20 23 28)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004602a04_7000004d0c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004602a04_e000004d0c8,
     True.intro⟩

public theorem win_1006004602804_7000004d088 : Winning 24 0x1006004602804 0x7000004d088 :=
  nodePacked 43 0 false
    [(0xf7bcf09ff09b0733, .force 6 54 (.force 25 49 (.fork 27 24 59))),
    (0x9000000, .force 49 25 (.force 53 5 (.force 57 61 (.force 51 50 (.fork 54 6 60))))),
    (0x42000002000000, .force 23 20 (.force 31 16 (.fork 27 19 59))),
    (0x800000000000000, .force 16 31 (.force 25 49 (.force 20 23 (.fork 28 19 24))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1046024402810_100222d0c8,
     True.intro⟩

public theorem win_1006004602804_e000004d088 : Winning 24 0x1006004602804 0xe000004d088 :=
  nodePacked 40 0 false
    [(0x9040800100000001, .force 23 20 (.force 25 49 (.force 27 24 (.fork 19 28 31)))),
    (0x6fbe709e7b0a0732, .force 6 54 (.force 16 31 (.force 0 32 (.fork 20 23 60)))),
    (0x80110000, .force 5 53 (.force 9 1 (.force 8 10 (.force 24 56 (.fork 25 27 49)))))]
    [6, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016004602804_e000004d0c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1016004602804_e000084d088,
     True.intro⟩

public theorem win_1006004c02810_8000100100d0c8 : Winning 24 0x1006004c02810 0x8000100100d0c8 :=
  nodePacked 9 0 false
    [(0x20000000300027, .force 10 8 (.force 25 49 (.fork 41 56 57))),
    (0xff5eff8ffa0f0100, .force 5 1 (.fork 21 20 53))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1006004c02a10_8000100100d4c8,
     True.intro⟩

public theorem win_1006008222028_22a008020008003 : Winning 24 0x1006008222028 0x22a008020008003 :=
  nodePacked 61 2 false
    [(0x4504dd1d97995f04, .force 33 18 (.force 41 45 (.force 4 55 (.force 7 6 (.fork 22 52 60))))),
    (0x8902000000000d0, .force 18 33 (.force 19 16 (.force 23 31 (.force 63 43 (.force 60 62 (.fork 22 20 41)))))),
    (0x20240040000, .force 4 55 (.force 7 6 (.force 52 22 (.force 36 20 (.force 60 56 (.force 63 62 (.force 23 43 (.force 31 19 (.force 24 12 (.fork 26 16 25)))))))))),
    (0x400000, .force 4 55 (.force 18 33 (.force 16 19 (.force 26 31 (.force 24 25 (.force 28 20 (.force 12 36 (.fork 6 7 9)))))))),
    (0x8000000000000000, .force 33 18 (.force 41 45 (.force 44 35 (.force 60 22 (.force 12 28 (.force 6 9 (.fork 4 7 55)))))))]
    [54, 60] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_1040080405231_100004004212d40,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_1040080405231_24004212d40,
     True.intro⟩

end TicTacToe.Qubic
