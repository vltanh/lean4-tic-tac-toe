module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100849070040c_10080002488a8021 : Winning 22 0x100849070040c 0x10080002488a8021 :=
  nodePacked 45 1 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x5010000, .force 18 50 (.force 14 6 (.force 42 62 (.force 38 46 (.force 36 37 (.fork 4 52 55))))))]
    [1, 49, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040c_10080002488a8023,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040c_100a0002488a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040c_10480002488a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040c_12080002488a8021,
     True.intro⟩

public theorem win_100849070040c_100a0002088a8021 : Winning 22 0x100849070040c 0x100a0002088a8021 :=
  nodePacked 1 4 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x1010000, .force 18 50 (.fork 30 26 29)),
    (0x200004000000, .force 30 29 (.force 62 42 (.fork 14 6 46)))]
    [30, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100849070040e_100a0002488a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100849070040e_104a0002088a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100849070040e_120a0002088a8021,
     True.intro⟩

public theorem win_100849070040c_10480002088a8021 : Winning 22 0x100849070040c 0x10480002088a8021 :=
  nodePacked 57 1 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x1010000, .force 18 50 (.fork 30 26 29)),
    (0x200004000000, .force 30 29 (.force 14 6 (.fork 62 42 46)))]
    [1, 30, 49] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1280401030060d_80042102c820a2,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1280401030060d_800421024821a2,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_1280401030060d_8004a1024820a2,
     True.intro⟩

public theorem win_100849070040c_12080002088a8021 : Winning 22 0x100849070040c 0x12080002088a8021 :=
  nodePacked 54 1 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x10000, .force 18 50 (.fork 30 26 29)),
    (0x200005000000, .force 30 29 (.fork 6 14 38))]
    [1, 30, 49] (by decide +kernel)
    ⟨transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10141012820a5_40b2042012510000,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10141012820a5_4092042012510100,
     transportedSparse sym191 (by decide +kernel) (by decide +kernel) win_10141012820a5_40d2042012510000,
     True.intro⟩

public theorem win_1008880620684_800000809e02b : Winning 22 0x1008880620684 0x800000809e02b :=
  nodePacked 12 4 false
    [(0xff76ff7777040950, .fork 23 20 55),
    (0x80000000900000, .force 37 52 (.fork 36 24 38))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008880621484_800200809822b : Winning 22 0x1008880621484 0x800200809822b :=
  nodePacked 13 4 false
    [(0xff76ff5777044950, .fork 23 20 55),
    (0x80000000900000, .force 14 6 (.force 62 42 (.force 30 46 (.fork 29 25 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008880621484_800200809a02b : Winning 22 0x1008880621484 0x800200809a02b :=
  nodePacked 9 4 false
    [(0xff74ff5775044950, .fork 23 20 55),
    (0x82000000900000, .force 25 29 (.force 42 62 (.fork 8 11 59)))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008880621684_800200a09a02b,
     True.intro⟩

public theorem win_1008880622484_800000809826b : Winning 22 0x1008880622484 0x800000809826b :=
  nodePacked 12 4 false
    [(0xff76ff7777044910, .fork 23 20 55),
    (0x80000000900000, .force 25 29 (.fork 37 49 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008896620800_80802288d8008 : Winning 22 0x1008896620800 0x80802288d8008 :=
  nodePacked 63 0 false
    [(0x420040000000401, .force 41 56 (.force 44 38 (.force 60 12 (.fork 61 1 62)))),
    (0x7bd6f375411073f6, .force 58 53 (.fork 42 0 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008896620800_1080002288d8008 : Winning 22 0x1008896620800 0x1080002288d8008 :=
  nodePacked 42 0 false
    [(0x8020000000000027, .force 43 47 (.force 10 58 (.fork 8 9 59))),
    (0x7ad6fb75411073d0, .force 63 0 (.fork 58 10 53)),
    (0x400000000000400, .force 0 63 (.force 43 47 (.force 40 41 (.force 60 20 (.force 12 44 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008c86041022_80000080b828d : Winning 22 0x1008c86041022 0x80000080b828d :=
  nodePacked 11 4 false
    [(0xfef6ec2070f06550, .force 32 33 (.force 41 56 (.force 44 38 (.fork 36 24 40)))),
    (0x15301000000, .force 56 41 (.force 60 52 (.force 28 44 (.fork 30 22 29)))),
    (0x100120000000000, .force 32 33 (.force 36 24 (.force 37 38 (.fork 47 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008c86041022_80000080b8a0d : Winning 22 0x1008c86041022 0x80000080b8a0d :=
  nodePacked 7 4 false
    [(0xe7e6535031b06050, .force 32 33 (.force 22 30 (.force 37 52 (.fork 47 42 43)))),
    (0x1010a40340400000, .force 55 23 (.force 36 24 (.force 38 37 (.fork 4 6 21)))),
    (0x800002000000000, .force 43 47 (.force 4 6 (.force 22 30 (.force 32 33 (.force 36 24 (.force 20 52 (.fork 23 21 55)))))))]
    [8, 10, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008c860410a2_80000080b8b0d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008c860410a2_80000080b8e0d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008c860410a2_80800080b8a0d,
     True.intro⟩

public theorem win_1008c86041022_80000080ba08d : Winning 22 0x1008c86041022 0x80000080ba08d :=
  nodePacked 11 4 false
    [(0xfef6ec2070f04750, .force 32 33 (.force 41 56 (.force 44 38 (.fork 36 24 40)))),
    (0x15301000000, .force 56 41 (.force 60 52 (.force 28 44 (.fork 30 22 29)))),
    (0x100120000000000, .force 32 33 (.force 36 24 (.force 37 38 (.fork 47 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008c86041022_80000080ba80d : Winning 22 0x1008c86041022 0x80000080ba80d :=
  nodePacked 7 4 false
    [(0xe7e6535031b04750, .force 32 33 (.force 22 30 (.force 37 52 (.fork 47 42 43)))),
    (0x1010a40340400000, .force 55 23 (.force 36 24 (.force 38 37 (.fork 4 6 21)))),
    (0x800002000000000, .force 43 47 (.force 22 30 (.force 32 33 (.force 6 4 (.force 38 54 (.force 41 44 (.fork 42 40 46)))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008c860410a2_80800080ba80d,
     True.intro⟩

public theorem win_100a024223028_202a00020b008003 : Winning 22 0x100a024223028 0x202a00020b008003 :=
  nodePacked 57 2 false
    [(0xdd54ff0dd0dd4d04, .force 6 9 (.force 4 7 (.fork 38 36 55))),
    (0x800050000002d0, .force 31 16 (.force 28 30 (.force 60 44 (.force 41 22 (.fork 56 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c090720408_1008000068898021 : Winning 22 0x100c090720408 0x1008000068898021 :=
  nodePacked 45 1 false
    [(0x2202020200040002, .force 54 6 (.force 36 37 (.fork 4 52 55))),
    (0xcdb4dd1d07007bd4, .force 33 18 (.force 1 49 (.fork 41 37 61))),
    (0x2000000000, .force 4 55 (.force 36 52 (.force 12 24 (.fork 6 9 54))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120c090720408_1048000068898021,
     True.intro⟩

public theorem win_100c090720408_1008200028898021 : Winning 22 0x100c090720408 0x1008200028898021 :=
  nodePacked 30 1 false
    [(0xcdb6df3d03005bd6, .fork 18 26 33),
    (0x200000204040000, .force 54 6 (.force 4 55 (.fork 36 37 52)))]
    [13, 54, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c0d0720408_100820002889a021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c0d0720408_1048200028898021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c0d0720408_3008200028898021,
     True.intro⟩

public theorem win_100c090720408_1048000028898021 : Winning 22 0x100c090720408 0x1048000028898021 :=
  nodePacked 57 1 false
    [(0xed26df0f07047bc6, .force 36 37 (.fork 4 52 55)),
    (0x90002000000010, .force 33 18 (.force 1 49 (.force 41 61 (.force 35 44 (.force 34 32 (.force 43 47 (.fork 42 40 46))))))),
    (0x1000000000, .force 33 18 (.force 1 49 (.force 41 61 (.force 35 44 (.force 32 34 (.force 47 43 (.fork 37 42 45)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_380401020068d_42102482962,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_380401020068d_800042102482862,
     True.intro⟩

public theorem win_100c816e02000_e000088189048 : Winning 22 0x100c816e02000 0xe000088189048 :=
  nodePacked 9 0 false
    [(0x7f707f3761074527, .fork 55 4 7),
    (0x8080000000000010, .force 47 43 (.fork 41 44 57)),
    (0x800, .force 7 55 (.fork 41 44 57))]
    [7, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02200_e0000881890c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02200_e800088189048,
     True.intro⟩

public theorem win_100c816e02000_e000088189088 : Winning 22 0x100c816e02000 0xe000088189088 :=
  nodePacked 11 0 false
    [(0x7ef06d3761074537, .fork 41 44 56),
    (0x100000000000200, .force 6 54 (.force 29 17 (.force 61 45 (.fork 41 1 44)))),
    (0x8000020000000000, .force 47 43 (.force 37 36 (.force 42 32 (.force 10 58 (.fork 8 9 59))))),
    (0x100000000000, .force 6 54 (.force 29 17 (.force 61 45 (.fork 41 1 56))))]
    [6, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02800_e0000881890c8,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100c816e02800_e800088189088,
     True.intro⟩

public theorem win_100c816e02000_e800088189008 : Winning 22 0x100c816e02000 0xe800088189008 :=
  nodePacked 63 0 false
    [(0x7f607f0761074d37, .force 7 55 (.fork 37 36 52)),
    (0x90003000000200, .force 6 54 (.force 42 0 (.fork 58 10 53)))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_20e618c001008_840981880008e000,
     transportedSparse sym3 (by decide +kernel) (by decide +kernel) win_20e618c001008_880981880008e000,
     True.intro⟩

public theorem win_1014011600509_1d00140006011004 : Winning 22 0x1014011600509 0x1d00140006011004 :=
  nodePacked 57 1 false
    [(0xe0feeabfe89e6052, .force 11 9 (.fork 15 5 7)),
    (0x8020, .force 54 6 (.force 23 20 (.force 55 4 (.force 7 39 (.fork 52 37 53))))),
    (0x280, .force 54 6 (.force 55 4 (.force 5 15 (.fork 53 37 52))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1016008202709_9000e010200d802,
     True.intro⟩

public theorem win_10140d4421020_10080000211d8401 : Winning 22 0x10140d4421020 0x10080000211d8401 :=
  nodePacked 41 1 false
    [(0xadb2b03302a02bd2, .force 14 50 (.force 42 43 (.fork 46 34 62))),
    (0x4004, .force 42 43 (.force 34 46 (.force 35 44 (.force 33 32 (.force 1 49 (.force 9 13 (.fork 6 3 54))))))),
    (0x4004000400000008, .force 35 44 (.force 43 42 (.force 39 47 (.force 37 36 (.force 7 52 (.force 4 6 (.fork 21 53 55))))))),
    (0x200080000000000, .force 54 6 (.force 14 50 (.force 46 62 (.force 34 42 (.force 35 44 (.force 33 32 (.force 1 49 (.force 37 45 (.fork 21 53 61)))))))))]
    [27, 35, 39, 42, 46, 54] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102448e180028_1008000051878401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102448e180028_1008100011878401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102448e180028_1008200011878401,
     moveForcesPacked 35 44 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10348d4421020_10081400211d8401),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102448e180028_1008080011878401,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102448e180028_1208000011878401,
     True.intro⟩

public theorem win_1014101282085_4012042012510100 : Winning 22 0x1014101282085 0x4012042012510100 :=
  nodePacked 59 1 false
    [(0xb7ecea8eec86ce7a, .fork 36 12 44),
    (0x101000001000, .force 4 55 (.force 5 6 (.fork 1 3 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101424a501001_100826b100008100 : Winning 22 0x101424a501001 0x100826b100008100 :=
  nodePacked 47 1 false
    [(0xedb6580cb1ab6ef6, .fork 18 3 26),
    (0x200000004040008, .force 54 6 (.force 19 28 (.fork 23 21 31)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_122c481420009_104800004e258002,
     True.intro⟩

public theorem win_101424a501001_104826b000008100 : Winning 22 0x101424a501001 0x104826b000008100 :=
  nodePacked 57 1 false
    [(0xedb6580cb1ab6ef6, .fork 18 3 26),
    (0x800004040008, .force 32 16 (.force 19 28 (.fork 23 21 31)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_9014222c40201_80024e2500001048,
     True.intro⟩

public theorem win_1015014620108_1058000002191011 : Winning 22 0x1015014620108 0x1058000002191011 :=
  nodePacked 57 1 false
    [(0xed06feada980eee6, .fork 18 30 33),
    (0x240040000, .fork 37 15 39)]
    [53, 55] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026008222548_a0080028090b3,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1026008222548_8a0080020090b3,
     True.intro⟩

public theorem win_1016004602824_240e0000849088 : Winning 22 0x1016004602824 0x240e0000849088 :=
  nodePacked 63 0 false
    [(0x3b0af01ffb1b0011, .force 9 1 (.force 6 54 (.fork 10 8 14))),
    (0x302, .force 6 54 (.force 16 31 (.force 0 32 (.force 25 49 (.force 20 60 (.fork 28 19 24)))))),
    (0x4450000000004440, .force 9 1 (.force 16 31 (.force 32 0 (.fork 36 39 44)))),
    (0x8000000000, .force 55 4 (.force 9 1 (.force 6 54 (.fork 10 8 14)))),
    (0x80000000000000, .force 39 36 (.force 9 1 (.force 10 8 (.fork 6 14 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1016004602a04_e000084d0c8 : Winning 22 0x1016004602a04 0xe000084d0c8 :=
  nodePacked 63 0 false
    [(0x7f5ef01ffb1b0511, .fork 5 1 53),
    (0x80000000000002, .force 39 36 (.fork 53 5 58)),
    (0x20000000000020, .force 4 55 (.force 39 36 (.force 25 49 (.force 24 27 (.fork 8 10 56))))),
    (0x8000000000, .force 55 4 (.fork 5 1 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010600182_101010800010105d : Winning 22 0x1017010600182 0x101010800010105d :=
  nodePacked 9 5 false
    [(0x20000000006020, .force 10 11 (.force 41 61 (.fork 25 19 57))),
    (0xefceee0fef8f8800, .fork 5 13 53)]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1017010600382_101010800010145d,
     True.intro⟩

public theorem win_1017010600184_101010800010105b : Winning 22 0x1017010600184 0x101010800010105b :=
  nodePacked 9 5 false
    [(0x7eeea0fed87ec20, .force 42 62 (.fork 25 19 59)),
    (0xe800040002080000, .force 11 10 (.force 56 24 (.fork 26 15 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010600184_1110108000101059 : Winning 22 0x1017010600184 0x1110108000101059 :=
  nodePacked 9 1 false
    [(0x6eeea0fed87ec22, .force 42 62 (.fork 25 19 59)),
    (0xe800040002080000, .force 26 15 (.force 30 18 (.fork 31 16 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010600380_101010800010105b : Winning 22 0x1017010600380 0x101010800010105b :=
  nodePacked 2 5 false
    [(0x7eeea0fed87ec20, .force 42 62 (.fork 25 19 59)),
    (0xe800040002080000, .force 11 10 (.force 56 24 (.fork 26 15 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010600380_101010800010105d : Winning 22 0x1017010600380 0x101010800010105d :=
  nodePacked 1 5 false
    [(0x20000000006020, .force 10 11 (.force 41 61 (.fork 25 19 57))),
    (0xefceee0fef8f8800, .fork 5 13 53)]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1017010600382_101010800010145d,
     True.intro⟩

public theorem win_10184c4481020_1048000008178401 : Winning 22 0x10184c4481020 0x1048000008178401 :=
  nodePacked 57 1 false
    [(0xedb6fe7b01a06bde, .fork 28 25 29),
    (0x2000000, .force 24 36 (.force 56 8 (.force 29 28 (.force 63 46 (.fork 58 53 59))))),
    (0x10000000, .force 24 36 (.force 56 8 (.force 58 59 (.force 63 53 (.force 46 29 (.force 42 38 (.fork 41 11 43))))))),
    (0x20000000, .force 24 36 (.force 25 28 (.force 41 9 (.fork 56 8 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10184c4481020_1208000008178401 : Winning 22 0x10184c4481020 0x1208000008178401 :=
  nodePacked 54 1 false
    [(0xedb6fe7b01a06bde, .fork 28 25 29),
    (0x32000000, .force 24 36 (.force 38 6 (.force 14 50 (.fork 46 42 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101a80220408c_40080e000840b800 : Winning 22 0x101a80220408c 0x40080e000840b800 :=
  nodePacked 59 0 false
    [(0xb676f007f11f0763, .force 38 36 (.fork 55 4 23)),
    (0x80005000800010, .force 0 1 (.force 32 16 (.fork 33 18 34)))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c88410108a_200d02000ae88000,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_204c88410108a_200d020018e88000,
     True.intro⟩

public theorem win_101a80220408c_48080e000840b000 : Winning 22 0x101a80220408c 0x48080e000840b000 :=
  nodePacked 11 0 false
    [(0xb776f00775170763, .force 55 23 (.fork 38 4 36)),
    (0x5080880010, .force 0 1 (.force 32 16 (.fork 33 18 34)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220488c_48880e000840b000,
     True.intro⟩

public theorem win_101a802204888_8080e000840b004 : Winning 22 0x101a802204888 0x8080e000840b004 :=
  nodePacked 62 0 false
    [(0xb776f00775170763, .force 55 23 (.fork 38 4 36)),
    (0x5080880010, .force 33 18 (.force 34 32 (.force 53 5 (.force 63 58 (.force 61 60 (.force 17 29 (.fork 49 1 57)))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_9240020d00851_108000d042228088,
     True.intro⟩

public theorem win_101a802204888_8880e000840b000 : Winning 22 0x101a802204888 0x8880e000840b000 :=
  nodePacked 63 0 false
    [(0x3356f057f59f0753, .fork 53 5 58),
    (0x420000000000020, .force 36 38 (.force 32 44 (.fork 33 18 34)))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_9024040b001a8_801000b024441011,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_9024040b001a8_801040b004441011,
     True.intro⟩

public theorem win_101a802204888_48080e000840b000 : Winning 22 0x101a802204888 0x48080e000840b000 :=
  nodePacked 2 0 false
    [(0xb776f00775170763, .force 55 23 (.fork 38 4 36)),
    (0x5080880010, .force 0 1 (.force 32 16 (.fork 33 18 34)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101a80220488c_48880e000840b000,
     True.intro⟩

public theorem win_101c242501001_1008263108008100 : Winning 22 0x101c242501001 0x1008263108008100 :=
  nodePacked 47 1 false
    [(0xedb6580cb1ab6ef6, .fork 18 3 26),
    (0x200000004040008, .force 54 6 (.force 21 23 (.force 29 17 (.fork 28 19 31))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_102c4c1420009_104820000e258002,
     True.intro⟩

public theorem win_101c242501001_1048263008008100 : Winning 22 0x101c242501001 0x1048263008008100 :=
  nodePacked 57 1 false
    [(0xedb6d80cb1aa6ef6, .force 32 16 (.fork 18 3 26)),
    (0x4050008, .force 21 23 (.force 29 17 (.fork 28 19 31)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_9052444820028_10022000027c8401,
     True.intro⟩

public theorem win_101c80020440d_80e0404009842 : Winning 22 0x101c80020440d 0x80e0404009842 :=
  nodePacked 56 4 false
    [(0xe6e6f033f3cf23b0, .fork 60 20 52),
    (0x1010000000100000, .force 32 16 (.fork 36 37 44))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_10c00e4401850_8080004012a4c088,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_10c00e4401850_800000c012a4c088,
     True.intro⟩

public theorem win_101c80020440d_1080e0404009042 : Winning 22 0x101c80020440d 0x1080e0404009042 :=
  nodePacked 11 4 false
    [(0xfef6e002fbde23b0, .force 32 16 (.fork 36 37 44)),
    (0x3100010000, .force 55 4 (.force 20 60 (.fork 23 7 22))),
    (0x100000000000, .force 4 55 (.force 36 37 (.fork 20 52 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020886804940_8100888009009208 : Winning 22 0x1020886804940 0x8100888009009208 :=
  nodePacked 51 0 false
    [(0x7ef03537507f24b7, .fork 50 38 49),
    (0x6004000000000, .force 42 59 (.fork 10 2 58))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_9020483844048_84004a14790000,
     transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_9020483844048_4004a14790010,
     True.intro⟩

public theorem win_1020886804940_8100888021009208 : Winning 22 0x1020886804940 0x8100888021009208 :=
  nodePacked 46 0 false
    [(0x7ef22537507f24b7, .fork 38 44 50),
    (0xc104000000000, .force 27 19 (.force 10 2 (.fork 42 58 59)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11840a4404a04_8004e00040849048,
     True.intro⟩

public theorem win_1020886804940_8100c88001009208 : Winning 22 0x1020886804940 0x8100c88001009208 :=
  nodePacked 29 0 false
    [(0x7efe0577505424b7, .force 27 19 (.fork 21 16 17)),
    (0x2000002b0000, .force 44 38 (.force 10 2 (.fork 42 58 59)))]
    [27, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10208a6804940_8100c88009009208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10208a6804940_8100d88001009208,
     True.intro⟩

public theorem win_1020c16240050_80001000b1b09 : Winning 22 0x1020c16240050 0x80001000b1b09 :=
  nodePacked 10 1 false
    [(0xfff2fdf2e9d02022, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 38 44 55)),
    (0x80, .force 15 37 (.fork 2 14 50)),
    (0x8000, .force 7 5 (.fork 2 14 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c82248050_80020000b1709 : Winning 22 0x1020c82248050 0x80020000b1709 :=
  nodePacked 11 1 false
    [(0x2000000000000002, .force 2 50 (.fork 38 44 55)),
    (0xdf76ed937dd060a4, .force 1 61 (.fork 38 44 55)),
    (0x80104000000000, .force 56 26 (.force 60 52 (.force 63 47 (.fork 61 1 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c82248050_80020000b1b09 : Winning 22 0x1020c82248050 0x80020000b1b09 :=
  nodePacked 10 1 false
    [(0xfff2fdd37dd020a2, .fork 2 14 50),
    (0x4000000004004, .force 1 61 (.fork 38 44 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020d0a801801_888058200018088 : Winning 22 0x1020d0a801801 0x888058200018088 :=
  nodePacked 63 1 false
    [(0x7776f860f07e6776, .fork 24 26 36),
    (0x1005000000, .force 9 57 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_1022882025011_c005004292108 : Winning 22 0x1022882025011 0xc005004292108 :=
  nodePacked 47 1 false
    [(0xfff2600679d48ee6, .force 42 32 (.fork 43 39 40)),
    (0x40100000000, .force 45 33 (.force 63 15 (.fork 46 29 44))),
    (0x198000000000, .force 33 45 (.fork 32 34 42))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024481428009_104800800e250002 : Winning 22 0x1024481428009 0x104800800e250002 :=
  nodePacked 57 2 false
    [(0x6db6303b70187ff4, .force 42 46 (.force 43 40 (.fork 63 23 47))),
    (0x8000cd0000800000, .force 12 36 (.force 9 6 (.force 10 5 (.fork 8 4 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024488520009_1008100017250002 : Winning 22 0x1024488520009 0x1008100017250002 :=
  nodePacked 12 2 false
    [(0xedb6edbb6088edb4, .fork 6 9 54),
    (0x240, .force 23 19 (.force 63 43 (.fork 46 29 42))),
    (0x200000000000000, .force 54 6 (.force 23 19 (.force 63 43 (.fork 46 29 42))))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024488521009_1048100017250002,
     True.intro⟩

public theorem win_1024488520009_1048000017250002 : Winning 22 0x1024488520009 0x1048000017250002 :=
  nodePacked 57 2 false
    [(0x6db6a0bb6000eff4, .force 23 19 (.force 42 46 (.fork 43 40 63))),
    (0x8000000000881000, .force 44 35 (.force 42 46 (.force 40 43 (.force 36 32 (.force 52 4 (.fork 37 7 39)))))),
    (0x450000000000, .force 23 19 (.force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 37 36 52)))))),
    (0x80000000000, .force 44 35 (.force 23 19 (.force 46 42 (.force 47 45 (.force 15 63 (.force 7 11 (.force 37 52 (.fork 39 36 55))))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_20c0220609241_e000222002802128,
     True.intro⟩

public theorem win_1024498420009_1048000007350002 : Winning 22 0x1024498420009 0x1048000007350002 :=
  nodePacked 57 2 false
    [(0x6db6b0bb6000fff4, .force 42 46 (.force 23 19 (.fork 43 40 63))),
    (0x90000880000, .force 46 42 (.force 44 35 (.force 29 30 (.force 63 12 (.fork 47 15 45))))),
    (0x440000000000, .force 30 29 (.force 23 19 (.force 63 43 (.force 15 47 (.force 7 11 (.force 39 55 (.fork 37 36 52))))))),
    (0x8000000000000000, .force 35 44 (.force 32 33 (.force 42 46 (.force 43 40 (.fork 47 37 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026000222588_a008002009073 : Winning 22 0x1026000222588 0xa008002009073 :=
  nodePacked 27 2 false
    [(0xfff4dd1df5d94a04, .fork 33 18 45),
    (0x200200040000, .fork 22 52 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008222508_a008002009073 : Winning 22 0x1026008222508 0xa008002009073 :=
  nodePacked 7 2 false
    [(0xfff4dd1df5d94a04, .fork 33 18 45),
    (0x200200040000, .fork 22 52 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008222508_a0080020090b3 : Winning 22 0x1026008222508 0xa0080020090b3 :=
  nodePacked 6 2 false
    [(0xff74dd1df5594a04, .fork 33 18 45),
    (0x200200040000, .fork 22 54 60)]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222548_a0080028090b3,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026008222548_8a0080020090b3,
     True.intro⟩

public theorem win_1027802209800_8148205002608 : Winning 22 0x1027802209800 0x8148205002608 :=
  nodePacked 58 0 false
    [(0x7bd6e905f8df41d5, .fork 53 5 63),
    (0x2, .force 5 53 (.force 4 55 (.force 7 6 (.fork 52 20 22)))),
    (0x20, .force 1 61 (.force 55 4 (.force 53 63 (.force 52 54 (.force 29 17 (.force 60 56 (.force 30 45 (.force 28 31 (.fork 22 7 19))))))))),
    (0x20000000000000, .force 4 55 (.force 0 8 (.force 16 32 (.force 52 20 (.force 17 29 (.force 19 18 (.fork 22 7 28))))))),
    (0x8000000000000000, .force 1 61 (.force 55 4 (.force 53 5 (.force 52 54 (.force 29 17 (.force 60 56 (.force 30 45 (.force 28 31 (.fork 22 7 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1027802209800_8148205004608 : Winning 22 0x1027802209800 0x8148205004608 :=
  nodePacked 58 0 false
    [(0x7bd6e905f8df2193, .fork 53 5 63),
    (0x20000000000020, .force 17 29 (.force 4 55 (.force 0 8 (.force 16 32 (.force 19 18 (.force 22 28 (.fork 20 23 52))))))),
    (0x8000000000000000, .force 17 29 (.force 55 4 (.force 53 5 (.force 52 54 (.force 56 60 (.force 57 59 (.fork 49 13 61)))))))]
    [2, 6] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_902e042218010_8400100c461025,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_902e042218010_8400140c461021,
     True.intro⟩

public theorem win_1027802209800_a148205000608 : Winning 22 0x1027802209800 0xa148205000608 :=
  nodePacked 58 0 false
    [(0x5bd4e905f8df61d5, .force 1 61 (.fork 53 5 63)),
    (0x2020000000000022, .force 17 29 (.force 4 55 (.force 0 8 (.force 16 32 (.force 19 18 (.force 22 28 (.fork 20 23 52))))))),
    (0x8000000000000000, .force 55 4 (.force 53 5 (.force 52 54 (.force 13 14 (.force 60 56 (.force 45 30 (.fork 29 17 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1027802209800_408148205002208 : Winning 22 0x1027802209800 0x408148205002208 :=
  nodePacked 10 0 false
    [(0x1, .force 4 55 (.force 52 20 (.force 7 22 (.fork 5 6 53)))),
    (0xfbd6e905f8df41d6, .fork 5 0 53),
    (0x20, .force 1 61 (.force 4 55 (.force 29 17 (.force 52 20 (.force 60 56 (.force 30 45 (.force 28 31 (.fork 22 7 19)))))))),
    (0x20000000000000, .force 4 55 (.force 52 20 (.force 7 22 (.fork 5 0 6))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
