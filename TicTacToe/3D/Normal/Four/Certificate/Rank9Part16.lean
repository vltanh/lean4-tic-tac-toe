module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1000c02228009_81e4020010002 : Winning 24 0x1000c02228009 0x81e4020010002 :=
  nodePacked 40 2 false
    [(0xfff6e0b0ddd87ff4, .fork 33 18 32),
    (0x300040000, .force 5 10 (.fork 37 26 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000c12441004_c0002010a000b : Winning 24 0x1000c12441004 0xc0002010a000b :=
  nodePacked 49 4 false
    [(0xfff0ffd1a8b14ff0, .force 26 30 (.fork 37 13 15)),
    (0x204400a000, .force 44 60 (.force 42 62 (.fork 38 41 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1000c82248010_80000000b110d : Winning 24 0x1000c82248010 0x80000000b110d :=
  nodePacked 1 5 false
    [(0xdf76edb37dd06ca0, .force 41 61 (.fork 38 44 55)),
    (0x2080124000000000, .force 37 26 (.force 5 53 (.fork 13 9 49)))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248012_80000000b114d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248012_80000000b130d,
     True.intro⟩

public theorem win_1000c82248010_80000000b1149 : Winning 24 0x1000c82248010 0x80000000b1149 :=
  nodePacked 9 1 false
    [(0x22002004002022, .force 2 50 (.force 38 55 (.fork 41 44 57))),
    (0xffd4ffd379d04c80, .force 37 26 (.force 5 53 (.fork 13 1 49)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248210_80000000b114d,
     True.intro⟩

public theorem win_1000c82248010_80000000b1309 : Winning 24 0x1000c82248010 0x80000000b1309 :=
  nodePacked 6 1 false
    [(0x200020040000a2, .force 2 50 (.force 38 55 (.force 42 46 (.fork 22 54 62)))),
    (0xffd6ffd379d06000, .force 5 7 (.fork 37 26 53))]
    [2, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b130d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b1709,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b1b09,
     True.intro⟩

public theorem win_1000c82248040_80000000b120d : Winning 24 0x1000c82248040 0x80000000b120d :=
  nodePacked 1 4 false
    [(0x8420800000000020, .force 33 32 (.force 37 26 (.fork 41 45 61))),
    (0x7bd67fd379d06c80, .force 37 26 (.force 53 5 (.fork 63 47 58))),
    (0x2004000000, .force 47 63 (.force 43 39 (.force 41 61 (.force 42 40 (.fork 38 44 46)))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248042_80000000b121d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248042_80000000b130d,
     True.intro⟩

public theorem win_1000c82248040_80000000b1219 : Winning 24 0x1000c82248040 0x80000000b1219 :=
  nodePacked 8 1 false
    [(0x802004000002, .force 2 50 (.force 42 59 (.force 38 46 (.fork 22 54 62)))),
    (0x8420000000000020, .force 32 33 (.force 37 26 (.fork 42 47 59))),
    (0x7bd67fd379d06c80, .force 63 47 (.force 37 26 (.fork 53 5 58)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248140_80000000b121d,
     True.intro⟩

public theorem win_1000c82248040_80000000b1309 : Winning 24 0x1000c82248040 0x80000000b1309 :=
  nodePacked 4 1 false
    [(0x200020040000a2, .force 2 50 (.force 38 55 (.force 42 46 (.fork 22 54 62)))),
    (0xffd6ffd379d06000, .force 5 7 (.fork 37 26 53))]
    [2, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b130d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b1709,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248050_80000000b1b09,
     True.intro⟩

public theorem win_1000c82248100_80000000b101d : Winning 24 0x1000c82248100 0x80000000b101d :=
  nodePacked 1 5 false
    [(0x22002004002020, .force 41 61 (.force 38 44 (.fork 42 46 59))),
    (0xffd4ffd379d04c80, .force 37 26 (.force 5 53 (.fork 13 9 49)))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248102_80000000b105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248102_80000000b121d,
     True.intro⟩

public theorem win_1000c82248100_80000000b1059 : Winning 24 0x1000c82248100 0x80000000b1059 :=
  nodePacked 9 1 false
    [(0x22002004002002, .force 2 50 (.force 41 57 (.force 38 44 (.fork 42 46 59)))),
    (0xffd4ffd379d04c00, .force 37 26 (.force 5 53 (.fork 13 1 49)))]
    [2, 5, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b1079,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248300_80000000b10d9,
     True.intro⟩

public theorem win_1000c82248100_80000000b1219 : Winning 24 0x1000c82248100 0x80000000b1219 :=
  nodePacked 6 1 false
    [(0x802004000002, .force 2 50 (.force 42 59 (.force 38 46 (.fork 22 54 62)))),
    (0x8420000000000020, .force 32 33 (.force 37 26 (.fork 42 47 59))),
    (0x7bd67fd379d06c80, .force 63 47 (.force 37 26 (.fork 53 5 58)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c82248140_80000000b121d,
     True.intro⟩

public theorem win_1000c86040022_80000000b808d : Winning 24 0x1000c86040022 0x80000000b808d :=
  nodePacked 11 4 false
    [(0xded6dd5071d07750, .force 33 32 (.force 41 56 (.force 21 61 (.fork 37 45 53)))),
    (0x212022a300200000, .force 27 24 (.force 9 13 (.force 8 10 (.fork 59 42 43))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86040822_80000080b808d,
     True.intro⟩

public theorem win_1000c86040022_80000000b820d : Winning 24 0x1000c86040022 0x80000000b820d :=
  nodePacked 12 4 false
    [(0xfff6ff6370f06550, .fork 24 27 36),
    (0x1001000000, .force 30 22 (.force 28 29 (.force 33 32 (.force 44 60 (.force 41 38 (.force 37 45 (.fork 21 53 61))))))),
    (0x8000000000, .force 27 24 (.force 30 22 (.force 28 29 (.force 33 32 (.force 44 60 (.force 41 38 (.force 37 45 (.fork 21 53 61))))))))]
    [7, 11, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000000b828d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000000b8a0d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000080b820d,
     True.intro⟩

public theorem win_1000c86040022_80000000b880d : Winning 24 0x1000c86040022 0x80000000b880d :=
  nodePacked 7 4 false
    [(0xffe4ff5331b04010, .force 13 9 (.force 37 49 (.fork 22 30 52))),
    (0x8000003640, .force 27 24 (.force 33 32 (.force 22 30 (.force 37 52 (.force 21 53 (.fork 41 45 61)))))),
    (0x12002040400100, .force 4 6 (.force 9 13 (.force 41 57 (.force 38 44 (.fork 21 55 61)))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c860400a2_80000080b880d,
     True.intro⟩

public theorem win_1000c86040022_80000000ba00d : Winning 24 0x1000c86040022 0x80000000ba00d :=
  nodePacked 12 4 false
    [(0xfff6ff6370f04750, .fork 24 27 36),
    (0x1000000, .force 30 22 (.force 28 29 (.force 32 33 (.force 44 60 (.force 41 38 (.force 40 36 (.force 42 43 (.force 37 47 (.fork 21 53 61))))))))),
    (0x9000000000, .force 27 24 (.force 30 22 (.force 28 29 (.force 60 44 (.force 56 52 (.force 11 41 (.force 59 43 (.force 42 8 (.fork 58 10 57)))))))))]
    [7, 11, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000000ba08d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000000ba80d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1000c86041022_80000080ba00d,
     True.intro⟩

public theorem win_1000c86040022_80000080b800d : Winning 24 0x1000c86040022 0x80000080b800d :=
  nodePacked 39 4 false
    [(0xfff4735071f04510, .force 13 9 (.force 37 49 (.force 32 33 (.fork 47 42 43)))),
    (0x28c0200000040, .force 9 13 (.force 41 57 (.force 38 44 (.force 37 36 (.fork 21 53 61))))),
    (0x3200, .force 47 43 (.force 32 33 (.force 37 42 (.force 21 53 (.force 38 36 (.fork 41 44 61)))))),
    (0x2100000000, .force 43 47 (.force 9 13 (.force 41 57 (.force 38 44 (.fork 42 40 46)))))]
    [7, 11] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002608282404_a00080002882b,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1002608282404_a0008000280ab,
     True.intro⟩

public theorem win_100120a402009_800e00404d000 : Winning 24 0x100120a402009 0x800e00404d000 :=
  nodePacked 50 1 false
    [(0xeef2ec04f1aa07f6, .force 60 41 (.force 40 20 (.fork 32 16 44))),
    (0x100110900110800, .force 1 2 (.force 9 5 (.fork 41 57 60))),
    (0x1000020000000000, .force 1 2 (.force 17 49 (.force 21 29 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001806501010_1010124011200002 : Winning 24 0x1001806501010 0x1010124011200002 :=
  nodePacked 61 0 false
    [(0xcfe0cd8508814fe5, .force 18 30 (.force 3 33 (.force 51 19 (.force 49 50 (.fork 37 13 15))))),
    (0x4000000000008, .force 37 15 (.force 49 13 (.force 53 57 (.force 58 63 (.force 42 10 (.fork 8 0 59)))))),
    (0xa2022e00ea000, .force 8 0 (.force 42 59 (.force 2 62 (.force 10 58 (.force 9 11 (.fork 6 3 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001806501010_3010124011200000 : Winning 24 0x1001806501010 0x3010124011200000 :=
  nodePacked 1 0 false
    [(0xfeccd8588894fe5, .force 37 15 (.force 49 13 (.force 33 17 (.fork 18 3 30)))),
    (0x2000060060008, .force 15 37 (.force 13 14 (.force 5 9 (.fork 0 8 10)))),
    (0x20220000a000, .force 0 8 (.force 16 32 (.force 3 2 (.force 19 51 (.fork 18 17 30)))))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001806501012_7010124011200000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1001806501012_b010124011200000,
     True.intro⟩

public theorem win_1001812614000_4124104081800 : Winning 24 0x1001812614000 0x4124104081800 :=
  nodePacked 56 0 false
    [(0xfefaeda6e806a7ff, .fork 20 23 24),
    (0x1900000, .force 52 60 (.force 37 7 (.force 49 13 (.force 53 5 (.force 57 61 (.fork 58 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1001812614000_104124104081000 : Winning 24 0x1001812614000 0x104124104081000 :=
  nodePacked 11 0 false
    [(0xfefaeda6e806a7ff, .fork 20 23 24),
    (0x1100000, .force 29 17 (.force 30 31 (.force 62 46 (.force 42 2 (.force 63 0 (.force 53 58 (.force 37 5 (.force 13 49 (.fork 61 45 60))))))))),
    (0x800000, .force 20 24 (.force 29 17 (.force 31 30 (.force 52 4 (.force 7 37 (.force 15 3 (.force 63 47 (.force 42 0 (.force 8 59 (.force 2 62 (.fork 10 6 9)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040421b_248002024c4 : Winning 24 0x100200040421b 0x248002024c4 :=
  nodePacked 44 5 false
    [(0xfffeed95bb9b1920, .force 26 15 (.fork 18 30 33)),
    (0x244048000, .force 12 8 (.force 36 24 (.fork 32 16 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040421b_1240002024c4 : Winning 24 0x100200040421b 0x1240002024c4 :=
  nodePacked 35 5 false
    [(0xfffeed95bb9b1920, .force 18 33 (.fork 26 15 30)),
    (0x244048000, .force 12 8 (.force 16 32 (.force 19 51 (.force 28 25 (.fork 24 20 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040421b_10024800202444 : Winning 24 0x100200040421b 0x10024800202444 :=
  nodePacked 44 5 false
    [(0xffeeed95bb9b19a0, .force 26 15 (.fork 18 30 33)),
    (0x244048000, .force 12 8 (.force 36 24 (.fork 32 16 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040421b_10124000202444 : Winning 24 0x100200040421b 0x10124000202444 :=
  nodePacked 35 5 false
    [(0xffeeed95bb9b19a0, .force 18 33 (.fork 26 15 30)),
    (0x244048000, .force 12 8 (.force 16 32 (.force 19 51 (.force 28 25 (.fork 24 20 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040d412_1000004004212224 : Winning 24 0x100200040d412 0x1000004004212224 :=
  nodePacked 31 0 false
    [(0xefeeff8f7a8e0949, .force 52 7 (.fork 36 20 24)),
    (0x10001001100080, .force 63 47 (.force 29 46 (.force 28 30 (.force 19 25 (.force 27 23 (.force 51 39 (.force 55 59 (.force 49 50 (.force 33 17 (.fork 3 18 35))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200040d412_1000004084202224 : Winning 24 0x100200040d412 0x1000004084202224 :=
  nodePacked 16 0 false
    [(0x100000101, .force 52 7 (.fork 36 20 24)),
    (0xeffeff9e7b9e08c8, .fork 0 8 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_10020026b8000_a00007c040001 : Winning 24 0x10020026b8000 0xa00007c040001 :=
  nodePacked 31 1 false
    [(0x7bd47fdf01907fde, .force 53 5 (.fork 63 47 58)),
    (0x420000000000020, .force 7 52 (.force 3 11 (.force 63 47 (.fork 23 20 43)))),
    (0x8000800000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10020026b8000_a0000bc040001 : Winning 24 0x10020026b8000 0xa0000bc040001 :=
  nodePacked 30 1 false
    [(0xeee4dfdf01907f7e, .force 52 7 (.fork 60 45 56)),
    (0x10000000000080, .force 53 5 (.force 63 58 (.force 60 45 (.force 61 62 (.fork 41 1 3))))),
    (0x1100200000000000, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e08060_8020000024101288 : Winning 24 0x1002002e08060 0x8020000024101288 :=
  nodePacked 46 0 false
    [(0xd0840500010401, .force 49 13 (.force 51 50 (.force 27 39 (.fork 19 28 31)))),
    (0x7f0e3b9ad90e6916, .force 38 54 (.force 42 34 (.force 32 47 (.fork 0 10 16)))),
    (0x4000000000, .force 0 10 (.force 16 32 (.force 13 49 (.force 19 28 (.force 17 18 (.force 51 34 (.fork 27 31 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002002e08220_80200000241010c8 : Winning 24 0x1002002e08220 0x80200000241010c8 :=
  nodePacked 46 0 false
    [(0x7fdcbfdfd90f4d15, .fork 13 1 49),
    (0x2000000002002, .force 0 10 (.force 16 32 (.force 19 28 (.force 17 18 (.force 51 34 (.fork 27 31 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002004602a04_4000004d0e8 : Winning 24 0x1002004602a04 0x4000004d0e8 :=
  nodePacked 4 0 false
    [(0xfcfcf9dff99b0003, .force 10 8 (.force 25 49 (.fork 41 56 57))),
    (0x302020002000100, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002004602a14_4000004d4e8,
     True.intro⟩

public theorem win_1002004604a04_4000004b0e8 : Winning 24 0x1002004604a04 0x4000004b0e8 :=
  nodePacked 4 0 false
    [(0x84004000000001, .force 10 8 (.force 56 41 (.force 52 60 (.fork 20 23 36)))),
    (0xff7afb9ffb9b0102, .fork 38 50 55)]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002004604a14_4000004b4e8,
     True.intro⟩

public theorem win_1002006444108_804220241009000 : Winning 24 0x1002006444108 0x804220241009000 :=
  nodePacked 60 0 false
    [(0xe6eaddddb8bb2e77, .fork 52 7 56),
    (0x110000000000080, .force 19 28 (.force 16 17 (.force 0 32 (.force 20 40 (.fork 21 23 31)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200800940b_20008004212224 : Winning 24 0x100200800940b 0x20008004212224 :=
  nodePacked 31 4 false
    [(0x7fde7757735649d0, .force 63 47 (.fork 23 19 43)),
    (0x8000880800880000, .force 7 11 (.force 22 52 (.force 41 60 (.fork 33 18 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100200800940b_28000004212224 : Winning 24 0x100200800940b 0x28000004212224 :=
  nodePacked 31 4 false
    [(0x7fd677df735649d0, .force 63 47 (.fork 23 19 43)),
    (0x8000880000880000, .force 7 11 (.force 22 52 (.force 41 60 (.fork 33 18 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002080409418_4104214061 : Winning 24 0x1002080409418 0x4104214061 :=
  nodePacked 50 1 false
    [(0x7feafb9e7b9e2306, .fork 7 11 52),
    (0x10040000000880, .force 63 47 (.force 41 60 (.fork 33 18 45)))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_100a086420408_28040008298021,
     True.intro⟩

public theorem win_1002080409418_8000004104210061 : Winning 24 0x1002080409418 0x8000004104210061 :=
  nodePacked 42 1 false
    [(0x7feafb9e7b9e2306, .fork 7 11 52),
    (0x14000000000880, .force 14 13 (.force 33 18 (.fork 41 45 60)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_102a004223008_a00400b008023,
     True.intro⟩

public theorem win_100240200b401_a040104004128 : Winning 24 0x100240200b401 0xa040104004128 :=
  nodePacked 38 1 false
    [(0xfff4fb02f8f70ad6, .fork 36 24 39)]
    [19, 24, 35, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400602d021_c002800212418,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400602d021_c003000212418,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400602d021_c002000292418,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400602d021_c002001212418,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_100400602d021_c002008212418,
     True.intro⟩

public theorem win_1002408601018_1800d000048021 : Winning 24 0x1002408601018 0x1800d000048021 :=
  nodePacked 10 1 false
    [(0x6fe66c0b65036bc6, .force 23 20 (.force 19 31 (.force 28 25 (.fork 60 41 44)))),
    (0x92880000, .force 6 9 (.force 2 14 (.force 41 60 (.force 42 62 (.force 26 58 (.force 11 56 (.fork 43 40 59))))))),
    (0x9000930000100000, .force 6 9 (.force 2 14 (.force 42 62 (.force 26 58 (.force 31 16 (.force 19 23 (.fork 25 24 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100240c415000_800d000068021 : Winning 24 0x100240c415000 0x800d000068021 :=
  nodePacked 10 1 false
    [(0xbbf6fb0bf3b82b9a, .force 42 58 (.fork 2 6 62)),
    (0x4400040000000044, .force 25 24 (.force 19 28 (.fork 31 21 23)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100240c415000_800d000068401 : Winning 24 0x100240c415000 0x800d000068401 :=
  nodePacked 5 1 false
    [(0xffd6ff0b73982bde, .fork 21 31 53),
    (0x20000080200000, .force 25 24 (.force 28 19 (.force 60 44 (.fork 52 7 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002448401009_1048248100008004 : Winning 24 0x1002448401009 0x1048248100008004 :=
  nodePacked 57 1 false
    [(0xedb6db58b3bb6ff2, .fork 18 26 33),
    (0x204040000, .force 52 7 (.force 36 24 (.fork 4 8 20)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002448401009_1208248100008004 : Winning 24 0x1002448401009 0x1208248100008004 :=
  nodePacked 54 1 false
    [(0xedb6db58b3bb6ff2, .fork 18 26 33),
    (0x204040000, .fork 6 9 38)]
    [] (by decide +kernel)
    True.intro

public theorem win_1002508202028_2a008000078001 : Winning 24 0x1002508202028 0x2a008000078001 :=
  nodePacked 19 1 false
    [(0x20000000202, .force 33 35 (.force 23 31 (.force 22 20 (.force 25 28 (.force 24 26 (.force 52 7 (.force 56 60 (.force 40 8 (.fork 36 12 44))))))))),
    (0xddd45550f7d05dd4, .force 1 9 (.force 33 35 (.fork 41 45 61))),
    (0x280a00000000, .force 1 9 (.force 23 31 (.force 22 20 (.fork 41 60 61)))),
    (0x800000000000, .force 1 9 (.force 23 31 (.force 63 43 (.force 35 33 (.force 22 20 (.fork 41 60 61))))))]
    [57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002508282028_22a008000078001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002508282028_202a008000078001,
     True.intro⟩

public theorem win_1002508202028_2a0080000e8001 : Winning 24 0x1002508202028 0x2a0080000e8001 :=
  nodePacked 16 1 false
    [(0x202, .force 33 35 (.force 26 31 (.force 41 45 (.force 56 11 (.fork 60 22 52))))),
    (0xddd45550f7d05dd4, .force 1 9 (.force 33 35 (.fork 41 45 61))),
    (0x200000000, .force 1 9 (.force 26 31 (.force 24 25 (.force 20 28 (.force 22 23 (.fork 41 60 61)))))),
    (0x2a0800000000, .force 26 31 (.force 24 25 (.force 12 36 (.fork 9 1 6))))]
    [47, 57, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002508212028_2a8080000e8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002508212028_22a0080000e8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002508212028_202a0080000e8001,
     True.intro⟩

public theorem win_1002508202028_2a808000068001 : Winning 24 0x1002508202028 0x2a808000068001 :=
  nodePacked 57 1 false
    [(0x5dd4555077d05dd4, .force 1 9 (.force 41 61 (.fork 33 35 45))),
    (0x200200000000, .force 1 9 (.force 41 61 (.force 60 22 (.force 56 52 (.force 59 58 (.fork 11 26 43)))))),
    (0x80000000000, .force 35 33 (.force 1 9 (.force 41 61 (.force 44 38 (.force 36 40 (.force 12 24 (.fork 60 22 28)))))))]
    [1, 9, 16, 19, 31, 35, 41, 61, 63] (by decide +kernel)
    ⟨moveForcesPacked 33 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081ca_20000020024e2a20),
     moveForcesPacked 33 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081ca_20000020024e2a10),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20002020024c2a00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20000020224c2a00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20000020424c2a00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20000020024e2a00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20000020024c2a01,
     moveForcesPacked 35 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102281e8_20000020024c2e12)),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_20000020064c2a00,
     True.intro⟩

public theorem win_1002508202028_22a008000068001 : Winning 24 0x1002508202028 0x22a008000068001 :=
  nodePacked 61 1 false
    [(0x202, .force 33 35 (.fork 45 29 41)),
    (0xcd94fd5af7d05dd4, .fork 1 9 41),
    (0x20000000000, .force 33 35 (.force 29 45 (.force 9 1 (.force 12 6 (.force 46 63 (.fork 42 38 47))))))]
    [16, 19, 54, 60] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000202002482b00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000002022482b00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102084c8_2800002002482b00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102084c8_2000042002482b00,
     True.intro⟩

public theorem win_1002508202028_202a008000068001 : Winning 24 0x1002508202028 0x202a008000068001 :=
  nodePacked 57 1 false
    [(0x2000202, .force 33 35 (.force 41 45 (.force 47 42 (.force 60 22 (.force 56 52 (.force 59 58 (.fork 11 26 43))))))),
    (0xddd45550f5d05dd4, .force 33 35 (.force 9 1 (.fork 41 25 45))),
    (0x20200000000, .force 1 9 (.force 42 47 (.force 38 46 (.force 4 55 (.force 7 6 (.force 52 22 (.force 36 20 (.force 44 40 (.force 60 56 (.fork 12 24 28)))))))))),
    (0x280000000000, .force 33 35 (.force 47 42 (.force 9 1 (.force 12 6 (.force 24 36 (.fork 25 26 41))))))]
    [16, 19, 35, 47] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000202002482e00,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102081c8_2000002022482e00,
     moveForcesPacked 47 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102481c8_20010020024a2e00),
     moveForcesPacked 35 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_20202102281e8_20000020024c2e12)),
     True.intro⟩

public theorem win_100280220408c_400806000840b000 : Winning 24 0x100280220408c 0x400806000840b000 :=
  nodePacked 39 0 false
    [(0x3f767157751f0f73, .force 43 47 (.fork 23 55 63)),
    (0x8080800080800000, .force 5 53 (.fork 6 4 10))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_1008042c05041_d004087004000008,
     True.intro⟩

public theorem win_100280220408c_400806800040b000 : Winning 24 0x100280220408c 0x400806800040b000 :=
  nodePacked 27 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 18 33 (.force 26 24 (.fork 50 34 38)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a20408c_400807800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a20408c_40080e800040b000,
     True.intro⟩

public theorem win_100280220408c_400807000040b000 : Winning 24 0x100280220408c 0x400807000040b000 :=
  nodePacked 43 0 false
    [(0x3f7670577d1f0f73, .force 39 47 (.fork 23 55 63)),
    (0x8080800080800000, .force 5 53 (.fork 6 4 10))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_104400488280a_200802000870d000,
     True.intro⟩

public theorem win_100280220408c_40080e000040b000 : Winning 24 0x100280220408c 0x40080e000040b000 :=
  nodePacked 40 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 33 18 (.force 32 34 (.fork 0 1 16)))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101280220408c_40080e000840b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101280220408c_40080e800040b000,
     True.intro⟩

public theorem win_100280a204088_806800040b004 : Winning 24 0x100280a204088 0x806800040b004 :=
  nodePacked 62 0 false
    [(0xbf52f017f09f0f03, .force 5 53 (.force 26 24 (.force 4 6 (.fork 38 50 55)))),
    (0xa4004000000070, .force 18 33 (.force 26 24 (.force 16 31 (.fork 17 19 29)))),
    (0x5000000, .force 18 33 (.force 17 29 (.force 19 16 (.force 53 5 (.force 23 31 (.fork 63 43 58))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_104609000048a_8200820002488021,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_104609000048a_8000820002488221,
     True.intro⟩

public theorem win_100280a204088_807800040b000 : Winning 24 0x100280a204088 0x807800040b000 :=
  nodePacked 43 0 false
    [(0x3bd6f057f51f0f53, .force 63 23 (.fork 53 5 58)),
    (0x8420000000800020, .force 26 24 (.force 33 18 (.force 32 34 (.fork 16 0 31))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_104608000068a_8200820002488021,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_104608000068a_8200820012408021,
     True.intro⟩

public theorem win_100280a204088_80e800040b000 : Winning 24 0x100280a204088 0x80e800040b000 :=
  nodePacked 40 0 false
    [(0xbf52f017f09f0f03, .force 5 53 (.force 26 24 (.force 4 6 (.fork 38 50 55)))),
    (0xa4004000000070, .force 18 33 (.force 26 24 (.force 16 31 (.fork 17 19 29)))),
    (0x5000000, .force 17 29 (.force 18 33 (.force 16 19 (.force 0 32 (.force 2 1 (.force 5 53 (.fork 6 4 10)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101280a204088_80e800040b004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101280a204088_40080e800040b000,
     True.intro⟩

public theorem win_100280a204088_400806800040b000 : Winning 24 0x100280a204088 0x400806800040b000 :=
  nodePacked 2 0 false
    [(0xbfd6f057f59f0b03, .force 5 53 (.fork 6 4 10)),
    (0x20000000000470, .force 18 33 (.force 26 24 (.fork 50 34 38)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a20408c_400807800040b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100280a20408c_40080e800040b000,
     True.intro⟩

public theorem win_1002812000249_104a124000401000 : Winning 24 0x1002812000249 0x104a124000401000 :=
  nodePacked 57 1 false
    [(0xedb4ed90edbaedb6, .force 32 16 (.fork 33 18 34)),
    (0x700050000, .force 1 2 (.force 5 13 (.fork 15 10 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400020248d_42100400a62 : Winning 24 0x100400020248d 0x42100400a62 :=
  nodePacked 47 4 false
    [(0x80000000000010, .force 18 33 (.force 34 50 (.force 17 51 (.force 29 25 (.force 45 61 (.force 46 44 (.force 63 12 (.force 31 15 (.fork 16 19 26))))))))),
    (0x10400020404c100, .force 55 4 (.force 39 23 (.force 35 43 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x2001000, .force 18 33 (.force 34 50 (.force 55 4 (.force 23 39 (.force 63 43 (.fork 51 17 59)))))),
    (0xf67a7998f99b0000, .force 4 55 (.force 12 8 (.force 14 15 (.force 50 26 (.fork 18 33 34))))),
    (0x20400000000, .force 4 55 (.force 12 8 (.force 24 36 (.force 14 15 (.force 26 50 (.fork 25 27 51)))))),
    (0x800000000000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 31 26 (.force 55 4 (.force 23 39 (.fork 63 15 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400020248d_42100404a22 : Winning 24 0x100400020248d 0x42100404a22 :=
  nodePacked 47 4 false
    [(0x80000000000010, .force 18 33 (.force 34 50 (.force 17 51 (.force 29 25 (.force 45 61 (.force 46 44 (.force 63 12 (.force 31 15 (.fork 16 19 26))))))))),
    (0x57740b9cdd9d8040, .force 4 55 (.force 12 8 (.force 25 51 (.force 29 17 (.force 45 61 (.fork 46 44 63)))))),
    (0xa002700200000100, .force 55 4 (.force 39 23 (.force 35 43 (.force 51 19 (.force 25 12 (.fork 17 29 34)))))),
    (0x800000020001000, .force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 31 26 (.force 55 4 (.force 23 39 (.fork 63 15 43)))))))),
    (0x8000002020000, .force 55 4 (.force 23 39 (.force 63 43 (.force 15 31 (.force 53 58 (.force 52 54 (.force 60 56 (.force 45 30 (.fork 61 29 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004000429241_4002002220401a : Winning 24 0x1004000429241 0x4002002220401a :=
  nodePacked 61 2 false
    [(0xdfbefd0fd09d2da4, .force 36 24 (.fork 37 26 39)),
    (0x9009000000, .force 16 32 (.force 18 19 (.fork 26 30 37))),
    (0x4000000, .force 24 36 (.force 16 32 (.force 20 28 (.force 40 60 (.force 10 5 (.fork 8 11 56)))))),
    (0x2000000000, .force 16 32 (.force 18 19 (.force 24 36 (.force 20 28 (.force 30 26 (.fork 60 40 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004000429241_2040020022204018 : Winning 24 0x1004000429241 0x2040020022204018 :=
  nodePacked 1 2 false
    [(0xdfb0ddb9dd9d0da4, .force 51 34 (.fork 49 33 50)),
    (0xe200600000000, .force 13 5 (.force 36 24 (.fork 37 26 39)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1004000429243_2040020022206018,
     True.intro⟩

public theorem win_1004000a0440d_40e0400009042 : Winning 24 0x1004000a0440d 0x40e0400009042 :=
  nodePacked 40 4 false
    [(0xeffaf0bbff0f2bb0, .fork 20 22 60),
    (0x1000000000500000, .force 16 32 (.force 31 26 (.force 19 27 (.fork 18 17 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100400148b004_400800b002004048 : Winning 24 0x100400148b004 0x400800b002004048 :=
  nodePacked 46 0 false
    [(0x776070f8c370fb3, .force 29 63 (.force 45 61 (.force 60 30 (.fork 44 28 47)))),
    (0x3880b80050800000, .force 42 34 (.force 63 29 (.force 58 53 (.force 10 26 (.fork 0 5 21))))),
    (0x8000000020000000, .force 34 42 (.force 18 50 (.force 30 26 (.force 60 45 (.force 28 44 (.fork 16 17 20))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
