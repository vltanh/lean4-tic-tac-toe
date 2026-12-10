module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002608040_4044000000000888 : Winning 27 0x2002608040 0x4044000000000888 :=
  nodePacked 58 0 false
    [(0xb1040004000427, .force 29 17 (.force 28 19 (.force 30 31 (.force 45 60 (.fork 13 49 61))))),
    (0xbb0afbdff99f7310, .force 5 53 (.force 10 0 (.fork 26 42 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002608040_4440000000000888 : Winning 27 0x2002608040 0x4440000000000888 :=
  nodePacked 50 0 false
    [(0x22000000007427, .force 19 28 (.force 17 29 (.force 16 18 (.fork 26 31 48)))),
    (0xbb99ffdffd9f0310, .force 13 49 (.force 14 12 (.force 10 2 (.fork 5 0 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002610800_1100020014001000 : Winning 27 0x2002610800 0x1100020014001000 :=
  nodePacked 44 0 false
    [(0xee0eed0fe80ee74f, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0xe000d001900090, .force 17 29 (.force 18 19 (.force 49 13 (.force 33 1 (.force 48 3 (.force 0 32 (.fork 51 34 50))))))),
    (0x1000000000020, .force 52 7 (.force 13 49 (.force 29 17 (.force 45 61 (.force 47 46 (.force 32 42 (.force 20 23 (.fork 36 4 40))))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2802614000_e004004080008,
     True.intro⟩

public theorem win_2002610800_1110020004001000 : Winning 27 0x2002610800 0x1110020004001000 :=
  nodePacked 48 0 false
    [(0xeeeefddfe806e7ff, .force 28 19 (.fork 20 23 24)),
    (0x1980000, .force 0 32 (.force 53 5 (.fork 63 42 58)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2802601010_1011124010000000,
     True.intro⟩

public theorem win_2002618000_8000004080488 : Winning 27 0x2002618000 0x8000004080488 :=
  nodePacked 35 0 false
    [(0xd8d4d9d5d9905355, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x2300220220060802, .force 13 49 (.force 12 14 (.force 20 23 (.force 24 28 (.force 48 36 (.force 53 5 (.force 0 32 (.fork 63 42 58)))))))),
    (0x23000000002020, .force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.force 12 46 (.force 44 60 (.force 38 41 (.force 4 55 (.force 39 36 (.fork 0 8 42)))))))))))]
    [42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_8040004080488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_408000004080488,
     True.intro⟩

public theorem win_2002618000_8040004000488 : Winning 27 0x2002618000 0x8040004000488 :=
  nodePacked 58 0 false
    [(0xfbf7fbdfc9907b77, .force 19 28 (.fork 17 18 29)),
    (0x20060000, .force 20 23 (.fork 28 19 24)),
    (0x10000000, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1002080001409_8000805000408040,
     True.intro⟩

public theorem win_2002618000_8040004080088 : Winning 27 0x2002618000 0x8040004080088 :=
  nodePacked 35 0 false
    [(0xc995f9d5d9945905, .force 53 5 (.force 17 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x2020020220020222, .force 13 49 (.force 12 14 (.force 20 23 (.force 24 28 (.force 48 36 (.force 0 32 (.force 40 60 (.fork 8 4 56)))))))),
    (0x1240000000000050, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2000000002000, .force 5 53 (.force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.force 12 46 (.force 44 60 (.force 38 41 (.force 4 55 (.force 39 36 (.fork 0 8 10))))))))))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_8040004080488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_408040004080088,
     True.intro⟩

public theorem win_2002618000_28000004080088 : Winning 27 0x2002618000 0x28000004080088 :=
  nodePacked 35 0 false
    [(0x40700000227, .force 13 49 (.force 12 14 (.force 20 23 (.force 28 24 (.force 60 44 (.force 30 45 (.fork 29 17 31))))))),
    (0x5fd45bd0d9945d50, .force 17 29 (.force 49 13 (.force 33 1 (.force 32 34 (.force 42 47 (.fork 0 48 63)))))),
    (0x2003200000002000, .force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 12 44 46)))))))),
    (0x800020020000, .force 13 49 (.force 12 14 (.force 20 23 (.force 24 28 (.force 48 36 (.force 0 32 (.force 8 4 (.fork 40 56 60)))))))),
    (0x8000000000000000, .force 17 29 (.force 23 20 (.force 49 13 (.force 33 1 (.force 32 34 (.force 47 42 (.force 39 43 (.force 38 36 (.fork 41 44 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002618000_408000004000488 : Winning 27 0x2002618000 0x408000004000488 :=
  nodePacked 42 0 false
    [(0xfbf7fbdfc9907b77, .force 19 28 (.fork 17 18 29)),
    (0x30060000, .force 32 47 (.fork 0 48 63))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004681000_201000002010211,
     True.intro⟩

public theorem win_2002618000_408000004080088 : Winning 27 0x2002618000 0x408000004080088 :=
  nodePacked 35 0 false
    [(0xd9d4d9d5d9905b05, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2203220200042052, .force 20 23 (.force 28 24 (.force 29 17 (.force 31 30 (.force 63 47 (.force 5 53 (.fork 0 10 42))))))),
    (0x20000020020020, .force 13 49 (.force 12 14 (.force 20 23 (.force 24 28 (.force 48 36 (.force 0 32 (.force 40 60 (.fork 8 4 56))))))))]
    [10, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_408000004080488,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802618000_408040004080088,
     True.intro⟩

public theorem win_2002618000_408040004000088 : Winning 27 0x2002618000 0x408040004000088 :=
  nodePacked 10 0 false
    [(0x20000800000021, .force 19 28 (.fork 17 18 29)),
    (0xfbd7fbd7f9967b56, .fork 5 0 53)]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002618400_408040004080088,
     True.intro⟩

public theorem win_2002620080_14000020802001 : Winning 27 0x2002620080 0x14000020802001 :=
  nodePacked 41 1 false
    [(0xceeadc9dd9091776, .force 3 60 (.force 15 11 (.force 48 26 (.fork 33 18 45)))),
    (0x8, .force 19 28 (.force 57 9 (.force 45 33 (.force 5 53 (.force 18 16 (.force 30 26 (.force 6 4 (.force 60 15 (.fork 54 38 51))))))))),
    (0x10121420404c800, .force 61 1 (.force 5 53 (.force 9 57 (.force 6 4 (.fork 3 12 60))))),
    (0x2000000000100000, .force 45 33 (.force 19 28 (.force 60 3 (.force 30 15 (.fork 18 16 26))))),
    (0x1000000000000000, .force 5 53 (.force 9 57 (.force 6 4 (.force 12 3 (.fork 38 51 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620080_16000020800001 : Winning 27 0x2002620080 0x16000020800001 :=
  nodePacked 51 1 false
    [(0xdd01ff9fdd1def0e, .force 5 53 (.force 4 6 (.fork 38 12 55))),
    (0x22e0004000001070, .force 19 28 (.force 3 35 (.force 16 18 (.force 15 11 (.fork 26 31 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620100_8000024082008 : Winning 27 0x2002620100 0x8000024082008 :=
  nodePacked 35 0 false
    [(0xdf07df17d905cc07, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf000c0009012f0, .force 42 59 (.force 63 0 (.force 2 62 (.force 32 47 (.force 33 34 (.force 1 49 (.fork 41 45 61)))))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_222004000008088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_2022004000008088,
     True.intro⟩

public theorem win_2002620100_8200024002008 : Winning 27 0x2002620100 0x8200024002008 :=
  nodePacked 61 0 false
    [(0xddd0dddf0995dcd5, .force 19 28 (.force 53 5 (.force 57 49 (.fork 41 1 9)))),
    (0x2270200d0000222, .force 20 23 (.force 52 7 (.force 4 36 (.force 42 59 (.fork 0 12 63)))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2082620100_b020070000000,
     True.intro⟩

public theorem win_2002620100_9020020080008 : Winning 27 0x2002620100 0x9020020080008 :=
  nodePacked 35 0 false
    [(0x777079d0dd91def5, .force 42 59 (.force 32 47 (.force 33 34 (.fork 49 1 13)))),
    (0x800840500002002, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x8084000000000000, .force 49 13 (.force 33 1 (.force 32 34 (.fork 42 47 59))))]
    [18, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_200200000090c8,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_20020000009288,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_2002000000b088,
     True.intro⟩

public theorem win_2002620100_90200b0000000 : Winning 27 0x2002620100 0x90200b0000000 :=
  nodePacked 30 0 false
    [(0xe80024020004200f, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x1774d9dd0d99def0, .force 49 13 (.force 1 33 (.force 42 59 (.force 2 62 (.fork 0 3 63))))),
    (0x80000000000000, .force 42 59 (.force 63 0 (.force 53 5 (.force 49 13 (.force 61 57 (.fork 62 2 60))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200a700004_1011004080880000,
     True.intro⟩

public theorem win_2002620100_9020820080000 : Winning 27 0x2002620100 0x9020820080000 :=
  nodePacked 3 0 false
    [(0x6800240700012007, .force 5 53 (.force 7 52 (.force 11 15 (.force 9 10 (.fork 6 4 12))))),
    (0x97f4c990dd94def0, .force 49 13 (.force 1 33 (.force 2 0 (.fork 42 59 62))))]
    [38, 44, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620108_9024820080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620108_9120820080000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620108_b020820080000,
     True.intro⟩

public theorem win_2002620100_a000024080008 : Winning 27 0x2002620100 0xa000024080008 :=
  nodePacked 35 0 false
    [(0x77607356d105f677, .force 42 59 (.force 47 32 (.force 39 43 (.force 23 20 (.fork 7 52 55))))),
    (0x90008000900080, .force 42 59 (.force 63 0 (.force 32 47 (.force 33 34 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))),
    (0x88008c0108000800, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_2000400000b088,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2102600820_2000400000e088,
     True.intro⟩

public theorem win_2002620200_60020108020 : Winning 27 0x2002620200 0x60020108020 :=
  nodePacked 0 1 false
    [(0xfff7a0900c846d96, .force 19 28 (.force 51 34 (.force 3 35 (.fork 12 6 38)))),
    (0x4200000048, .force 19 28 (.force 16 18 (.force 48 32 (.force 49 13 (.fork 51 34 50))))),
    (0x1000, .force 19 28 (.force 16 18 (.force 48 32 (.force 51 34 (.fork 49 13 50))))),
    (0x5009d1090000, .force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.fork 51 34 38))))),
    (0x400000000, .force 7 52 (.force 19 28 (.force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.fork 51 35 38))))))),
    (0x8000000000000, .force 19 28 (.force 16 18 (.force 48 32 (.force 49 13 (.force 1 33 (.force 3 2 (.force 12 6 (.force 24 36 (.fork 26 27 31)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620201_70020108020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620201_e0020108020,
     True.intro⟩

public theorem win_2002621000_80010000a4008000 : Winning 27 0x2002621000 0x80010000a4008000 :=
  nodePacked 47 0 false
    [(0x2202020240002623, .force 28 19 (.force 7 52 (.force 23 20 (.force 39 55 (.fork 38 36 51))))),
    (0x5ddc7ddd099d49dc, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))]
    [28, 53] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20807208000_1008000088480008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20807208000_1208000008480008,
     True.intro⟩

public theorem win_2002621000_8001800024008000 : Winning 27 0x2002621000 0x8001800024008000 :=
  nodePacked 31 0 false
    [(0x7bde7fdf41056fff, .force 19 28 (.fork 23 20 27)),
    (0x400000018980000, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2082621000_8021800024008000,
     True.intro⟩

public theorem win_2002621000_8021000024008000 : Winning 27 0x2002621000 0x8021000024008000 :=
  nodePacked 58 0 false
    [(0x6a467f0f510d6f6f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 51)))),
    (0x9800d000900090, .force 49 13 (.force 28 19 (.force 60 44 (.force 1 33 (.fork 41 3 61))))),
    (0x1100000008000000, .force 23 20 (.force 38 51 (.force 39 36 (.fork 55 4 7))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_14004648000_d000040040100001,
     transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_14004648000_b000040040100001,
     True.intro⟩

public theorem win_2002628000_8200020802001 : Winning 27 0x2002628000 0x8200020802001 :=
  nodePacked 61 1 false
    [(0x222020200000022, .force 19 28 (.force 16 18 (.fork 26 31 48))),
    (0xddd5dddddd1d5fdc, .force 53 5 (.force 1 41 (.fork 49 33 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002628000_9000020010021 : Winning 27 0x2002628000 0x9000020010021 :=
  nodePacked 32 1 false
    [(0x73503bde44046fde, .force 47 42 (.force 19 28 (.force 31 63 (.fork 23 20 27)))),
    (0x8ca4c40099981000, .force 49 13 (.force 7 52 (.force 1 33 (.force 3 11 (.fork 41 60 61)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2102628000_b000020010021,
     True.intro⟩

public theorem win_2002628000_9000120000021 : Winning 27 0x2002628000 0x9000120000021 :=
  nodePacked 16 1 false
    [(0xfff0ffdecc047fde, .force 20 23 (.fork 28 19 24)),
    (0x4000011980000, .force 49 13 (.force 1 33 (.force 7 52 (.force 3 11 (.fork 41 60 61)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002638000_b000120000021,
     True.intro⟩

public theorem win_2002628000_b000020000021 : Winning 27 0x2002628000 0xb000020000021 :=
  nodePacked 50 1 false
    [(0xfff0ffdc01007fd6, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0x240000008, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x4040000, .force 23 20 (.force 19 28 (.force 31 27 (.force 63 47 (.force 7 52 (.fork 3 11 43)))))),
    (0x10080000, .force 23 20 (.force 7 52 (.force 55 39 (.force 3 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 38 4 14)))))))),
    (0x88900000, .force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.force 19 28 (.fork 18 16 26))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2802e01000_8088000020180008,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2802e01000_8808000020180008,
     True.intro⟩

public theorem win_2002628000_b000028000002 : Winning 27 0x2002628000 0xb000028000002 :=
  nodePacked 50 0 false
    [(0xee40ff0fd50d7f0d, .force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53))))),
    (0x119000d0009000d0, .force 19 28 (.force 16 18 (.force 31 26 (.force 63 47 (.force 0 42 (.fork 5 10 53)))))),
    (0x20000000000020, .force 7 52 (.force 3 11 (.force 60 41 (.force 19 28 (.force 30 45 (.fork 18 16 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002628000_1001020020040008 : Winning 27 0x2002628000 0x1001020020040008 :=
  nodePacked 33 0 false
    [(0xeeecfddddd995ff5, .fork 49 1 13),
    (0x102000000002002, .force 52 7 (.force 53 5 (.force 55 54 (.force 20 23 (.fork 4 36 38)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_200ae01000_b008004108000,
     True.intro⟩

public theorem win_2002628000_1001020220000008 : Winning 27 0x2002628000 0x1001020220000008 :=
  nodePacked 18 0 false
    [(0xeeeefdddcd907ff7, .fork 19 16 28),
    (0x100000010090000, .force 52 7 (.force 20 23 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002668000_1011020220000008,
     True.intro⟩

public theorem win_2002628000_1011020020000008 : Winning 27 0x2002628000 0x1011020020000008 :=
  nodePacked 56 0 false
    [(0x1, .force 53 5 (.force 19 28 (.force 13 49 (.force 12 14 (.force 51 38 (.force 27 39 (.fork 23 20 31))))))),
    (0xeeeeeccd40006fe6, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26)))),
    (0x11109d990010, .force 13 49 (.force 5 53 (.force 0 10 (.force 51 34 (.fork 12 14 38))))),
    (0x1000, .force 20 23 (.force 28 19 (.force 24 16 (.force 27 26 (.force 51 39 (.force 0 34 (.fork 5 10 53)))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e04000_800400810b000,
     transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_1002002e04000_800c00010b000,
     True.intro⟩

public theorem win_2002628000_2008000020802001 : Winning 27 0x2002628000 0x2008000020802001 :=
  nodePacked 45 1 false
    [(0xcfe7dddddd1d5776, .force 7 52 (.force 3 11 (.fork 41 33 60))),
    (0x1010020200000888, .force 19 28 (.force 26 48 (.fork 16 18 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640040_804081208 : Winning 27 0x2002640040 0x804081208 :=
  nodePacked 51 0 false
    [(0xffc7ffd7f993ed07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 17 29 (.force 0 34 (.force 20 23 (.force 54 38 (.fork 60 40 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640040_100014001208 : Winning 27 0x2002640040 0x100014001208 :=
  nodePacked 60 0 false
    [(0xefcfefdfe99bed07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 20 23 (.force 0 40 (.force 17 29 (.force 54 38 (.fork 51 34 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640040_1004200008088 : Winning 27 0x2002640040 0x1004200008088 :=
  nodePacked 11 0 false
    [(0xfffeff9dcd907737, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 5 53 (.force 26 30 (.force 41 56 (.force 1 61 (.fork 9 13 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640040_1000000014001208 : Winning 27 0x2002640040 0x1000000014001208 :=
  nodePacked 44 0 false
    [(0xefcfefdfe99bed07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 13 49 (.force 29 17 (.force 38 54 (.force 41 35 (.fork 45 33 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640080_10000004021028 : Winning 27 0x2002640080 0x10000004021028 :=
  nodePacked 42 0 false
    [(0x8808000000000101, .force 2 62 (.force 34 50 (.force 23 20 (.force 55 39 (.fork 38 4 46))))),
    (0x7767fb4ff909ec06, .force 23 20 (.force 55 39 (.force 59 8 (.fork 63 0 51)))),
    (0x80009000900010, .force 2 62 (.force 19 28 (.force 32 47 (.force 50 34 (.force 49 13 (.force 48 51 (.fork 0 16 63)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_24004610020_8002080060041,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_24004610020_8002480040041,
     True.intro⟩

public theorem win_2002640200_804081048 : Winning 27 0x2002640200 0x804081048 :=
  nodePacked 51 0 false
    [(0xffd5ffd7f993cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 17 29 (.force 0 34 (.force 20 23 (.force 57 41 (.fork 60 40 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640200_840081048 : Winning 27 0x2002640200 0x840081048 :=
  nodePacked 51 0 false
    [(0xffd5ffd7bd93cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 17 29 (.force 0 34 (.force 20 23 (.force 57 41 (.fork 60 40 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640200_100014001048 : Winning 27 0x2002640200 0x100014001048 :=
  nodePacked 60 0 false
    [(0xefddefdfe99bcd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 20 23 (.force 0 40 (.force 17 29 (.force 57 41 (.fork 51 34 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640200_8000004081048 : Winning 27 0x2002640200 0x8000004081048 :=
  nodePacked 35 0 false
    [(0xffd5ffd7f993cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 7 52 (.force 23 20 (.force 55 39 (.force 41 57 (.fork 38 4 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640200_8000040081048 : Winning 27 0x2002640200 0x8000040081048 :=
  nodePacked 35 0 false
    [(0xffd5ffd7bd93cd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 7 52 (.force 23 20 (.force 55 39 (.force 41 57 (.fork 38 4 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640200_1000000014001048 : Winning 27 0x2002640200 0x1000000014001048 :=
  nodePacked 44 0 false
    [(0xefddefdfe99bcd95, .force 5 53 (.fork 13 1 49)),
    (0x22000000002022, .force 20 23 (.force 41 57 (.force 38 35 (.force 4 55 (.fork 36 39 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640400_1000004018021 : Winning 27 0x2002640400 0x1000004018021 :=
  nodePacked 32 1 false
    [(0x3bb00b9a399a3b9a, .force 42 47 (.force 2 62 (.force 34 50 (.force 38 46 (.fork 6 14 54))))),
    (0x4040504040004044, .force 13 49 (.force 29 17 (.force 42 47 (.force 8 59 (.force 9 11 (.force 41 57 (.fork 45 33 61))))))),
    (0x8000840080000000, .force 17 29 (.force 20 23 (.force 49 13 (.force 1 33 (.force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.fork 61 41 57))))))))),
    (0x40e200400000000, .force 7 52 (.force 23 20 (.force 39 55 (.force 42 47 (.force 2 62 (.force 6 14 (.fork 38 36 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640400_1000004028021 : Winning 27 0x2002640400 0x1000004028021 :=
  nodePacked 51 1 false
    [(0xff66ff0ef9080a4e, .force 20 23 (.force 38 12 (.force 36 39 (.fork 4 52 55)))),
    (0x90009000906190, .force 19 28 (.force 3 35 (.force 60 41 (.force 54 57 (.fork 38 6 12))))),
    (0x4000001000, .force 7 52 (.force 19 28 (.force 23 20 (.force 55 39 (.force 63 59 (.fork 3 35 43))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402608040_8004000021031,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402608040_8004000021121,
     True.intro⟩

public theorem win_2002640400_1000104008021 : Winning 27 0x2002640400 0x1000104008021 :=
  nodePacked 16 1 false
    [(0xfffeffded9907bde, .fork 17 19 29),
    (0x20020000, .force 20 23 (.fork 28 19 24)),
    (0x80000, .force 17 29 (.force 20 23 (.force 49 13 (.force 1 33 (.force 52 7 (.force 4 36 (.force 55 38 (.force 53 54 (.fork 61 41 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640400_408040004020001 : Winning 27 0x2002640400 0x408040004020001 :=
  nodePacked 34 1 false
    [(0x7b02fbcbf989aa0a, .force 5 53 (.force 7 52 (.force 6 4 (.fork 2 14 50)))),
    (0x8005000000005144, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x20000000000020, .force 2 50 (.force 19 28 (.force 7 52 (.force 23 20 (.force 55 39 (.force 6 14 (.fork 38 4 54))))))),
    (0x80001000100000, .force 2 50 (.force 49 13 (.force 7 52 (.force 53 5 (.force 57 61 (.force 9 41 (.force 11 8 (.force 3 15 (.fork 6 12 14))))))))),
    (0x40000000000000, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))]
    [4, 7, 52] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402600440_444000018021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402600440_444000088021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2402600440_444010008021,
     True.intro⟩

public theorem win_2002640400_408040404020000 : Winning 27 0x2002640400 0x408040404020000 :=
  nodePacked 0 1 false
    [(0xfbd7bb9bf9997bde, .fork 5 15 53),
    (0x20000000008020, .force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 3 33 41)))))]
    [38, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640401_408044404020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640401_408440404020000,
     True.intro⟩

public theorem win_2002640800_2400808a : Winning 27 0x2002640800 0x2400808a :=
  nodePacked 42 0 false
    [(0x2000000001001, .force 2 62 (.force 23 20 (.force 59 8 (.force 27 43 (.fork 19 28 31))))),
    (0x7ffc33dc09106774, .force 0 63 (.force 19 28 (.force 16 17 (.fork 32 47 48)))),
    (0x8001c803d08b0000, .force 8 59 (.force 9 10 (.force 49 13 (.force 57 41 (.fork 53 5 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640800_240080a8 : Winning 27 0x2002640800 0x240080a8 :=
  nodePacked 4 0 false
    [(0x7f6ff70fd90b7346, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x10080000900000, .force 19 28 (.force 16 17 (.force 38 55 (.force 39 36 (.force 12 51 (.force 0 8 (.force 54 6 (.force 32 48 (.fork 42 47 63))))))))),
    (0x8000001000000000, .force 38 55 (.force 19 28 (.force 17 16 (.force 49 13 (.force 1 33 (.force 54 6 (.force 61 41 (.force 57 53 (.fork 51 12 60))))))))),
    (0x4000000000, .force 20 23 (.force 36 52 (.force 28 19 (.force 24 16 (.force 12 48 (.force 60 44 (.fork 0 8 40))))))),
    (0x8000000000, .force 13 49 (.force 20 23 (.force 55 38 (.force 28 19 (.force 24 16 (.force 36 52 (.force 12 48 (.force 0 8 (.fork 60 40 44)))))))))]
    [0, 10, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640810_240080a9,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002640810_240084a8,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e40810_800000241080a8),
     True.intro⟩

public theorem win_2002640800_2400a088 : Winning 27 0x2002640800 0x2400a088 :=
  nodePacked 12 0 false
    [(0x1, .force 28 19 (.force 5 53 (.force 20 23 (.force 24 16 (.force 44 60 (.force 36 48 (.force 32 40 (.fork 38 39 51)))))))),
    (0x5f76d70640024776, .force 20 23 (.force 28 19 (.force 24 16 (.force 36 48 (.fork 38 39 51))))),
    (0x91110000, .force 38 51 (.force 4 55 (.force 6 54 (.force 8 0 (.force 10 9 (.force 2 14 (.fork 42 59 62))))))),
    (0x81089908800000, .force 5 53 (.force 19 28 (.force 17 16 (.force 51 38 (.force 0 34 (.force 8 4 (.fork 42 59 63))))))),
    (0x4000000000, .force 5 53 (.force 20 23 (.force 28 19 (.force 60 44 (.force 0 40 (.force 8 4 (.fork 42 59 63))))))),
    (0x8000000000000000, .force 28 19 (.force 23 20 (.force 60 44 (.force 53 5 (.force 51 38 (.force 57 54 (.force 61 49 (.fork 41 1 9))))))))]
    [19, 45, 51, 61] (by decide +kernel)
    ⟨moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002e41800_2418a088),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002641800_20002400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002641800_800002400a088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002641800_200000002400a088,
     True.intro⟩

public theorem win_2002640800_24028088 : Winning 27 0x2002640800 0x24028088 :=
  nodePacked 42 0 false
    [(0xf7fff3df41017677, .force 23 20 (.force 59 8 (.force 27 43 (.fork 19 28 31)))),
    (0x800080098980100, .force 49 13 (.force 53 5 (.force 62 2 (.force 61 57 (.fork 63 0 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640800_2000024008088 : Winning 27 0x2002640800 0x2000024008088 :=
  nodePacked 42 0 false
    [(0xf7fdf3df41037677, .force 23 20 (.force 59 8 (.force 27 43 (.fork 19 28 31)))),
    (0x800080008900100, .force 19 28 (.force 16 17 (.force 32 47 (.fork 0 48 63)))),
    (0x90080000, .force 5 53 (.force 8 59 (.force 9 10 (.force 1 13 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640800_20000024008088 : Winning 27 0x2002640800 0x20000024008088 :=
  nodePacked 42 0 false
    [(0xf7dff3df41037677, .force 23 20 (.force 59 8 (.force 27 43 (.fork 19 28 31)))),
    (0x800080008900100, .force 19 28 (.force 16 17 (.force 32 47 (.fork 0 48 63)))),
    (0x90080000, .force 2 62 (.force 8 59 (.force 10 9 (.force 6 14 (.force 13 49 (.force 38 54 (.fork 34 46 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640800_82020204020000 : Winning 27 0x2002640800 0x82020204020000 :=
  nodePacked 1 0 false
    [(0x2270000000003731, .force 19 28 (.force 23 20 (.force 27 31 (.force 43 59 (.force 3 63 (.force 51 35 (.fork 15 7 39))))))),
    (0xdd05fdd9f9994044, .force 5 53 (.force 9 13 (.force 10 8 (.force 15 0 (.fork 7 3 52))))),
    (0x8000400008088, .force 19 28 (.force 23 20 (.force 27 31 (.force 59 43 (.force 5 53 (.force 9 13 (.fork 8 10 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640800_200000024008088 : Winning 27 0x2002640800 0x200000024008088 :=
  nodePacked 42 0 false
    [(0x80018001d00b0001, .force 5 53 (.force 8 59 (.force 9 10 (.fork 13 1 49)))),
    (0x7dfe7bde09907776, .force 19 28 (.force 16 17 (.force 32 47 (.fork 0 48 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002641000_1000014008088 : Winning 27 0x2002641000 0x1000014008088 :=
  nodePacked 11 0 false
    [(0x8488444400000511, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x7b76bb9bc9996266, .force 29 17 (.force 63 46 (.force 0 42 (.force 4 8 (.fork 38 51 55))))),
    (0x20000, .force 38 51 (.force 4 55 (.force 49 13 (.force 53 5 (.force 57 61 (.force 9 41 (.fork 8 0 10))))))),
    (0x20000000, .force 5 53 (.force 13 49 (.force 9 1 (.force 8 10 (.force 0 4 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002641000_8000004080248 : Winning 27 0x2002641000 0x8000004080248 :=
  nodePacked 35 0 false
    [(0xddd5ddd5d991cd05, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2202220220022002, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x200000000000b0, .force 13 49 (.force 15 14 (.force 23 20 (.force 29 17 (.force 63 46 (.force 47 31 (.fork 42 0 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002641000_8000040080248 : Winning 27 0x2002641000 0x8000040080248 :=
  nodePacked 35 0 false
    [(0xddd5ddd50d91cd95, .force 17 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57))))),
    (0x2202220230022002, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x20000080000020, .force 29 17 (.force 23 20 (.force 63 46 (.force 0 42 (.force 4 8 (.force 7 52 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002644000_4004804080008 : Winning 27 0x2002644000 0x4004804080008 :=
  nodePacked 51 0 false
    [(0xdfd1cd95d9919dd5, .force 29 17 (.force 5 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x2020200220020022, .force 13 49 (.force 7 52 (.force 15 12 (.force 39 27 (.fork 23 20 55))))),
    (0x2000000002200, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 17 29 (.fork 0 34 42))))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26000381000_40012400111,
     transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_26000381000_800000012400111,
     True.intro⟩

public theorem win_2002644000_c004004080008 : Winning 27 0x2002644000 0xc004004080008 :=
  nodePacked 35 0 false
    [(0xddd1dd95d9919fd5, .force 49 13 (.force 17 29 (.force 1 33 (.force 53 5 (.fork 61 41 57))))),
    (0x2200220220022002, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 42 62 (.force 47 32 (.force 39 43 (.fork 23 20 55)))))))),
    (0x20, .force 49 13 (.force 7 52 (.force 17 29 (.force 23 20 (.force 39 55 (.force 47 43 (.force 32 42 (.fork 33 1 34)))))))),
    (0x20000000000000, .force 7 52 (.force 17 29 (.force 23 20 (.force 49 13 (.force 33 1 (.force 32 34 (.force 45 41 (.force 47 42 (.force 46 44 (.fork 39 43 55))))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2802644000_e004004080008,
     True.intro⟩

public theorem win_2002644000_e004004000008 : Winning 27 0x2002644000 0xe004004000008 :=
  nodePacked 48 0 false
    [(0xfff0ff9fc990bff7, .force 19 28 (.fork 17 16 29)),
    (0x30030000, .force 20 23 (.force 52 7 (.force 4 36 (.force 60 56 (.force 0 40 (.force 8 12 (.fork 42 59 63)))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3802601000_1011124010000000,
     True.intro⟩

public theorem win_2002644000_100e004004000000 : Winning 27 0x2002644000 0x100e004004000000 :=
  nodePacked 48 0 false
    [(0xedb0ff9fc990bfff, .force 17 29 (.fork 19 16 28)),
    (0x300b0000, .force 53 5 (.force 23 20 (.force 63 58 (.fork 3 33 43))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3802601000_1000324010008000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3802601000_1000124050008000,
     True.intro⟩

public theorem win_2002644000_104c004004000000 : Winning 27 0x2002644000 0x104c004004000000 :=
  nodePacked 57 0 false
    [(0x8991ff9ff99b9fdf, .force 49 13 (.fork 53 5 61)),
    (0x2020000000002020, .force 17 29 (.fork 19 16 28))]
    [49, 58, 62] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3842600000_1000324010008000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3842600000_1000724000008000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3842600000_1000b24000008000,
     True.intro⟩

end TicTacToe.Qubic
