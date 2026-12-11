module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002620142_2400020001219 : Winning 25 0x2002620142 0x2400020001219 :=
  nodePacked 63 2 false
    [(0x7800060000000004, .force 53 5 (.force 52 7 (.fork 54 38 55))),
    (0x7fdb9dfdd9deca0, .force 42 59 (.force 61 41 (.fork 62 2 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620142_8002000020001219 : Winning 25 0x2002620142 0x8002000020001219 :=
  nodePacked 46 2 false
    [(0x77bdb39bdd1deca4, .force 38 54 (.fork 42 34 59)),
    (0x8400c4400000000, .force 23 20 (.force 19 28 (.force 31 27 (.fork 16 18 26))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e00482_108000004010802d,
     True.intro⟩

public theorem win_2002620302_2400020001059 : Winning 25 0x2002620302 0x2400020001059 :=
  nodePacked 63 2 false
    [(0x7fddbfdfdd9dcc84, .fork 5 13 53),
    (0x20000000002020, .force 7 52 (.fork 41 57 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620302_8002000020001059 : Winning 25 0x2002620302 0x8002000020001059 :=
  nodePacked 46 2 false
    [(0x7fddb7dfdd1dcc84, .fork 5 13 53),
    (0x20000000002020, .force 7 52 (.fork 41 57 61)),
    (0x80000000000, .force 23 20 (.fork 5 13 53))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14004e000a2_108000004010840d,
     True.intro⟩

public theorem win_2002620640_44420088021 : Winning 25 0x2002620640 0x44420088021 :=
  nodePacked 46 1 false
    [(0xedffb99bdd956996, .force 41 57 (.fork 3 12 60)),
    (0x1000000000001008, .force 41 57 (.force 1 61 (.fork 49 13 33))),
    (0x200020000000000, .force 8 11 (.force 14 2 (.force 3 12 (.force 30 62 (.force 49 13 (.force 33 1 (.fork 18 26 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002620640_444020088021 : Winning 25 0x2002620640 0x444020088021 :=
  nodePacked 34 1 false
    [(0x6dffb99bdd956996, .force 41 57 (.fork 3 12 60)),
    (0x1000000000000008, .force 41 57 (.force 1 61 (.fork 49 13 33))),
    (0x200020000000000, .force 2 14 (.force 11 8 (.force 12 3 (.force 20 23 (.force 49 13 (.force 50 18 (.force 52 7 (.force 36 4 (.fork 48 24 51))))))))),
    (0x8000000000000000, .force 12 3 (.force 41 57 (.force 1 61 (.fork 33 45 49))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2402620640_444020089021,
     True.intro⟩

public theorem win_2002620c02_20000200080b9 : Winning 25 0x2002620c02 0x20000200080b9 :=
  nodePacked 6 2 false
    [(0x4800040000004204, .force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27)))),
    (0xb7fdfbdfdd9d3000, .force 8 9 (.force 42 59 (.fork 2 14 62)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620c42_20000200081b9,
     True.intro⟩

public theorem win_2002620c02_20000200080e9 : Winning 25 0x2002620c02 0x20000200080e9 :=
  nodePacked 4 2 false
    [(0xddfdfddfdd9d7004, .force 9 8 (.fork 41 57 61)),
    (0x2200020000000100, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002620c12_20000200082e9,
     True.intro⟩

public theorem win_2002622404_20000200080ab : Winning 25 0x2002622404 0x20000200080ab :=
  nodePacked 11 4 false
    [(0x4800040000000310, .force 6 14 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0xb7fdfbdfdd9d5000, .force 42 62 (.fork 8 9 59))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622c04_20000200080eb,
     True.intro⟩

public theorem win_2002622804_20000200080ab : Winning 25 0x2002622804 0x20000200080ab :=
  nodePacked 10 4 false
    [(0x4800040000000310, .force 6 14 (.force 19 28 (.force 16 18 (.force 31 26 (.fork 23 20 27))))),
    (0xb7fdfbdfdd9d5000, .force 42 62 (.fork 8 9 59))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002622c04_20000200080eb,
     True.intro⟩

public theorem win_2002640811_400240084a8 : Winning 25 0x2002640811 0x400240084a8 :=
  nodePacked 58 1 false
    [(0xfb77fb9fd99b6246, .force 12 8 (.fork 38 51 55)),
    (0x8000000001100, .force 20 23 (.force 36 52 (.fork 38 39 55))),
    (0x80004000000000, .force 12 8 (.force 28 19 (.force 60 44 (.fork 20 23 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640c10_240080ab : Winning 25 0x2002640c10 0x240080ab :=
  nodePacked 2 6 false
    [(0xc2004200026040, .force 9 8 (.force 19 28 (.force 41 57 (.force 42 62 (.force 43 40 (.force 27 59 (.fork 23 20 31))))))),
    (0xff3dff9dd9991300, .force 13 49 (.force 6 14 (.fork 38 54 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002640c10_240080ad : Winning 25 0x2002640c10 0x240080ad :=
  nodePacked 1 6 false
    [(0xddfffddfd99b7040, .force 9 8 (.fork 41 57 61)),
    (0x2200020000000300, .force 20 23 (.force 36 52 (.fork 38 39 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002648021_28040004020488 : Winning 25 0x2002648021 0x28040004020488 :=
  nodePacked 58 1 false
    [(0x2000000000000002, .force 49 13 (.force 20 23 (.force 60 40 (.force 45 30 (.force 41 33 (.force 57 9 (.force 56 59 (.force 48 52 (.force 16 32 (.fork 28 19 24)))))))))),
    (0x5104010005044, .force 20 23 (.force 60 40 (.force 45 30 (.force 41 33 (.force 1 61 (.fork 9 13 57)))))),
    (0x4950e015e9010b10, .force 13 49 (.force 12 14 (.force 20 23 (.force 60 40 (.fork 28 19 44))))),
    (0x2000000002000, .force 20 23 (.force 60 40 (.force 45 30 (.force 41 33 (.force 1 61 (.force 57 9 (.force 56 59 (.force 48 52 (.force 16 32 (.fork 28 19 24)))))))))),
    (0x8080008200900000, .force 13 49 (.force 1 9 (.force 61 41 (.force 45 29 (.force 12 14 (.force 60 30 (.fork 28 19 44))))))),
    (0x80800000000, .force 19 28 (.force 23 20 (.force 31 27 (.force 63 47 (.force 13 49 (.force 1 9 (.force 12 14 (.force 29 46 (.fork 61 41 45))))))))),
    (0x1000030000000000, .force 13 49 (.force 12 14 (.force 4 8 (.force 20 23 (.force 36 52 (.fork 38 39 55)))))),
    (0x200000000000000, .force 20 23 (.force 60 40 (.force 45 30 (.force 13 49 (.force 61 29 (.fork 1 9 41))))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_1026240300008_201004441013,
     True.intro⟩

public theorem win_2002680a01_8020018028088 : Winning 25 0x2002680a01 0x8020018028088 :=
  nodePacked 39 1 false
    [(0x22000000002022, .force 8 10 (.fork 42 59 63)),
    (0xffd5fd5fe5955554, .force 5 53 (.fork 13 1 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002680a01_8028010028088 : Winning 25 0x2002680a01 0x8028010028088 :=
  nodePacked 27 1 false
    [(0xfff7fd5f65057576, .fork 23 20 31),
    (0x80100000, .force 8 10 (.fork 59 42 43))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a680a01_8028010828088,
     True.intro⟩

public theorem win_20026c4001_e004014020008 : Winning 25 0x20026c4001 0xe004014020008 :=
  nodePacked 48 1 false
    [(0x7bd0fb9de991bfd4, .force 53 5 (.fork 63 42 58)),
    (0x8420040000000020, .force 52 7 (.force 60 56 (.fork 20 23 40)))]
    [1, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020026c4001_e00401402000a,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10020026c4001_e004214020008,
     True.intro⟩

public theorem win_2002805019_4000722120 : Winning 25 0x2002805019 0x4000722120 :=
  nodePacked 41 1 false
    [(0xfdbffd9ffd0d8c86, .fork 9 6 57),
    (0x200000000000200, .force 1 2 (.force 33 45 (.force 48 18 (.force 24 36 (.fork 26 15 27))))),
    (0x40000000000000, .force 6 9 (.force 1 2 (.force 33 45 (.force 48 18 (.force 24 36 (.fork 26 15 27))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_240060d801_4450040024c0,
     True.intro⟩

public theorem win_2002858003_d4700020 : Winning 25 0x2002858003 0xd4700020 :=
  nodePacked 29 2 false
    [(0x100030000000c, .force 13 49 (.force 12 14 (.force 17 19 (.fork 51 34 38)))),
    (0xfffeffdc090a7fd0, .force 48 32 (.fork 3 2 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002858003_e4700020 : Winning 25 0x2002858003 0xe4700020 :=
  nodePacked 28 2 false
    [(0x100030000000c, .force 13 49 (.force 12 14 (.force 17 19 (.fork 51 34 38)))),
    (0xfffeffdc090a7fd0, .force 48 32 (.fork 3 2 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002898009_88c640080 : Winning 25 0x2002898009 0x88c640080 :=
  nodePacked 30 1 false
    [(0x2000000007476, .force 32 48 (.force 45 60 (.force 41 33 (.force 42 47 (.fork 43 40 63))))),
    (0xfffdffd731120b00, .force 10 5 (.force 13 49 (.force 14 12 (.fork 2 1 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002898009_8080084641000 : Winning 25 0x2002898009 0x8080084641000 :=
  nodePacked 30 1 false
    [(0x6040000002006, .force 10 5 (.force 11 7 (.force 9 8 (.force 41 57 (.fork 45 33 60))))),
    (0xfbf0f3df391249d0, .force 5 10 (.force 13 49 (.fork 1 2 9))),
    (0x401000000000620, .force 1 2 (.force 49 13 (.force 33 17 (.fork 45 41 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20028c8009_80c612080 : Winning 25 0x20028c8009 0x80c612080 :=
  nodePacked 31 1 false
    [(0x7fff77d771125f76, .fork 63 43 47),
    (0x8000880000000000, .force 1 2 (.force 33 48 (.force 17 49 (.force 41 45 (.force 9 57 (.force 12 6 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20028c8009_84c610080 : Winning 25 0x20028c8009 0x84c610080 :=
  nodePacked 31 1 false
    [(0x7fff77d731127f76, .fork 63 43 47),
    (0x8000880000000000, .force 33 48 (.force 49 13 (.fork 1 2 17)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00035_4028040008428000 : Winning 25 0x2002a00035 0x4028040008428000 :=
  nodePacked 39 1 false
    [(0xbf57fb1ff51d7f4a, .fork 55 7 38),
    (0x80004000000080, .force 13 49 (.fork 1 3 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002a00035_4028048000428000 : Winning 25 0x2002a00035 0x4028048000428000 :=
  nodePacked 27 1 false
    [(0xbfd7fb5f70147fca, .force 26 24 (.fork 31 16 19)),
    (0x85090000, .force 13 49 (.fork 1 3 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e01840_800000401010a088 : Winning 25 0x2002e01840 0x800000401010a088 :=
  nodePacked 42 0 false
    [(0x77f7739760064637, .force 59 8 (.force 27 43 (.force 31 19 (.fork 26 16 24)))),
    (0x100, .force 2 62 (.force 10 14 (.force 26 58 (.force 16 31 (.force 47 32 (.force 27 24 (.force 30 18 (.force 43 59 (.fork 41 40 56))))))))),
    (0x8088c080000, .force 47 32 (.force 2 62 (.force 8 59 (.fork 10 9 14)))),
    (0x808000000000000, .force 2 62 (.force 10 14 (.force 9 8 (.force 26 58 (.fork 41 56 57)))))]
    [16, 24, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004708120_1000002080885011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004708120_1000002088805011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004708120_1000102080805011,
     True.intro⟩

public theorem win_2002e04048_800400810b080 : Winning 25 0x2002e04048 0x800400810b080 :=
  nodePacked 39 0 false
    [(0x425, .force 43 63 (.force 47 35 (.force 42 32 (.fork 41 40 60)))),
    (0x3ff7f31ff50f0b12, .force 2 10 (.force 42 62 (.fork 63 0 43))),
    (0xc0000c0000000000, .force 2 10 (.force 41 60 (.fork 1 0 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e04048_800c00010b080 : Winning 25 0x2002e04048 0x800c00010b080 :=
  nodePacked 27 0 false
    [(0xfff7ff1f65070f37, .fork 19 28 31),
    (0x90080000, .force 2 10 (.force 42 62 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e40810_800000241080a8 : Winning 25 0x2002e40810 0x800000241080a8 :=
  nodePacked 0 1 false
    [(0x777fbbdfd90b0406, .force 8 12 (.fork 42 59 63)),
    (0x800400000007340, .force 19 28 (.force 16 17 (.force 32 48 (.fork 42 47 63)))),
    (0x8000040000000000, .force 12 8 (.force 19 28 (.force 51 38 (.fork 17 16 34))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002e41800_2418a088 : Winning 25 0x2002e41800 0x2418a088 :=
  nodePacked 41 0 false
    [(0x8a00000000000301, .force 38 51 (.force 35 44 (.force 39 36 (.force 47 43 (.force 32 42 (.fork 33 34 45)))))),
    (0x70f7d9d5d9034046, .force 45 33 (.force 9 57 (.force 8 10 (.force 42 59 (.fork 0 4 63))))),
    (0x10, .force 5 53 (.force 9 57 (.force 8 10 (.force 42 59 (.force 2 62 (.force 34 50 (.fork 38 46 51))))))),
    (0x500040200000020, .force 9 57 (.force 38 51 (.force 35 44 (.force 4 55 (.fork 8 0 10))))),
    (0x400, .force 38 51 (.force 35 44 (.force 39 36 (.force 43 47 (.force 59 27 (.fork 42 8 40)))))),
    (0x800000000, .force 51 38 (.force 9 57 (.force 8 10 (.force 42 59 (.fork 0 4 63))))),
    (0x200000000000, .force 61 1 (.force 9 57 (.force 8 10 (.force 42 59 (.fork 0 4 63)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6023604008_100000001482b080,
     True.intro⟩

public theorem win_2002e48200_41210e8 : Winning 25 0x2002e48200 0x41210e8 :=
  nodePacked 4 0 false
    [(0xef76ef0f60006d07, .force 19 28 (.force 38 55 (.force 39 36 (.fork 27 31 51)))),
    (0x1001000099010000, .force 38 55 (.force 36 39 (.force 41 57 (.force 44 35 (.force 45 33 (.force 47 46 (.fork 32 40 42))))))),
    (0x8810d000080000, .force 41 57 (.force 45 33 (.force 49 13 (.force 60 30 (.force 61 1 (.force 63 62 (.force 47 31 (.fork 42 0 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003805009_14712020 : Winning 25 0x2003805009 0x14712020 :=
  nodePacked 31 1 false
    [(0xddbedd8d080a8d06, .force 9 6 (.force 41 57 (.force 33 45 (.fork 48 18 36)))),
    (0x22412212200002d0, .force 1 2 (.force 19 27 (.force 63 43 (.force 47 15 (.force 42 32 (.force 59 8 (.fork 51 35 38))))))),
    (0x4000000000, .force 1 2 (.force 19 27 (.force 63 43 (.force 47 15 (.force 42 32 (.force 59 8 (.fork 51 35 55)))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083805009_14752020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2083805009_54712020,
     True.intro⟩

public theorem win_2003e04008_2800818b000 : Winning 25 0x2003e04008 0x2800818b000 :=
  nodePacked 51 0 false
    [(0x2000640420020001, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 63 43 59))))),
    (0x5ff7915bd4050ff6, .force 17 29 (.force 0 34 (.fork 63 42 43))),
    (0x8000080000000000, .force 53 5 (.force 52 7 (.force 54 55 (.force 60 57 (.force 48 56 (.force 50 49 (.fork 38 6 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003e04008_802000818b000 : Winning 25 0x2003e04008 0x802000818b000 :=
  nodePacked 39 0 false
    [(0xff67fd5ff4070f77, .fork 7 52 55),
    (0x90000000000080, .force 63 43 (.force 42 0 (.force 62 2 (.force 46 30 (.fork 38 34 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004021819_400222101a0 : Winning 25 0x2004021819 0x400222101a0 :=
  nodePacked 59 1 false
    [(0x3000200048006, .force 51 34 (.force 43 27 (.fork 63 23 55))),
    (0xf7fcfbddd9d86640, .force 48 15 (.force 33 18 (.fork 1 2 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004021819_8000000222101a0 : Winning 25 0x2004021819 0x8000000222101a0 :=
  nodePacked 42 1 false
    [(0x3000200048006, .force 41 56 (.force 40 43 (.fork 60 20 22))),
    (0xf7fcfbddd9d86640, .force 1 2 (.force 33 49 (.fork 48 15 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004201189_80044500000c10 : Winning 25 0x2004201189 0x80044500000c10 :=
  nodePacked 46 1 false
    [(0x7b5ebb90dbdf6246, .force 48 15 (.force 53 5 (.fork 63 29 58))),
    (0x8421000020008020, .force 1 2 (.force 41 61 (.fork 22 52 60)))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400240c00b_40000e8800002204,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400240c00b_40008e0800002204,
     True.intro⟩

public theorem win_2004201189_80444100000c10 : Winning 25 0x2004201189 0x80444100000c10 :=
  nodePacked 34 1 false
    [(0x5000200048006, .force 22 52 (.force 20 23 (.fork 60 40 41))),
    (0xff7abb98fbdb6260, .force 2 1 (.force 18 50 (.fork 48 15 33)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421900a_8001024880004001 : Winning 25 0x200421900a 0x8001024880004001 :=
  nodePacked 44 2 false
    [(0x40000000402004, .force 6 9 (.force 7 11 (.fork 5 4 53))),
    (0x7b9eed977b9e0990, .force 9 6 (.fork 5 13 53)),
    (0x660, .force 7 11 (.force 60 28 (.force 30 45 (.fork 22 18 52)))),
    (0x400000000000000, .force 53 5 (.force 7 11 (.force 60 28 (.force 30 45 (.fork 22 18 52)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2804219018_8021124080000801,
     True.intro⟩

public theorem win_200421900a_8001124080004001 : Winning 25 0x200421900a 0x8001124080004001 :=
  nodePacked 35 2 false
    [(0x40000000400664, .force 19 51 (.force 17 18 (.force 49 33 (.fork 25 13 29)))),
    (0x7b9eed977b9e0990, .force 9 6 (.fork 5 13 53)),
    (0x400000000002000, .force 53 5 (.force 7 11 (.force 22 52 (.force 18 30 (.fork 19 17 51)))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280421900a_8021124080004001,
     True.intro⟩

public theorem win_200421900a_8021024080004001 : Winning 25 0x200421900a 0x8021024080004001 :=
  nodePacked 58 2 false
    [(0x7bdea0937bde2034, .force 11 7 (.force 10 42 (.fork 9 6 8))),
    (0x4d0400000740, .force 7 11 (.force 22 52 (.force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45)))))),
    (0x800, .force 9 6 (.force 13 5 (.force 25 49 (.force 17 29 (.force 19 18 (.force 27 24 (.fork 51 35 39)))))))]
    [7, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1026480008401_1008241004210020,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1026480008401_1048240004210020,
     transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1026480008401_1208240004210020,
     True.intro⟩

public theorem win_2004219088_1020080402811 : Winning 25 0x2004219088 0x1020080402811 :=
  nodePacked 51 1 false
    [(0xfff6fd1f709e4766, .force 27 39 (.fork 25 24 38)),
    (0x8009000000, .force 19 35 (.force 17 18 (.fork 25 29 38))),
    (0x4002000000, .force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004238180_1000083001031 : Winning 25 0x2004238180 0x1000083001031 :=
  nodePacked 36 1 false
    [(0xffe6ff8f30106e4e, .force 18 19 (.fork 22 30 52)),
    (0x10000000040000, .force 3 11 (.force 39 38 (.force 51 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x8000048c80000, .force 38 39 (.force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49)))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_220431a004_102008044002b,
     True.intro⟩

public theorem win_2004238180_1001082001031 : Winning 25 0x2004238180 0x1001082001031 :=
  nodePacked 24 1 false
    [(0xeee6ec8e78cc6646, .force 56 40 (.fork 11 3 41)),
    (0x110030100000808, .force 20 28 (.force 18 19 (.fork 22 23 30))),
    (0x1000100000100000, .force 52 22 (.force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49)))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200435a004_102028040002b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200435a004_100100028040002b,
     True.intro⟩

public theorem win_2004238180_1004082001031 : Winning 25 0x2004238180 0x1004082001031 :=
  nodePacked 51 1 false
    [(0xfff6ff8778d06646, .force 19 18 (.fork 3 11 35)),
    (0x8000c0808, .force 39 27 (.force 23 55 (.fork 22 20 52)))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1001444209010_8000446101004001,
     transportedSparse sym186 (by decide +kernel) (by decide +kernel) win_1001444209010_8000c46001004001,
     True.intro⟩

public theorem win_2004238180_9000082001031 : Winning 25 0x2004238180 0x9000082001031 :=
  nodePacked 38 1 false
    [(0xeee0ff8f38806e4e, .force 22 52 (.fork 18 19 30)),
    (0x40000, .force 22 52 (.force 20 23 (.force 24 28 (.force 56 40 (.fork 11 3 41))))),
    (0x2000000080000, .force 50 14 (.force 3 11 (.force 22 52 (.force 30 18 (.fork 60 41 45))))),
    (0x1100000001100000, .force 36 39 (.force 18 19 (.fork 22 30 52))),
    (0x40400000, .force 11 3 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0x10000000000000, .force 11 3 (.force 9 10 (.force 56 41 (.force 24 40 (.force 20 28 (.force 39 36 (.fork 23 22 55)))))))]
    [36, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60024c1810_90080140080c8,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60024c1810_b0000140080c8,
     True.intro⟩

public theorem win_2004239080_1040082000131 : Winning 25 0x2004239080 0x1040082000131 :=
  nodePacked 59 1 false
    [(0xe6eefbcf39806e4e, .force 22 52 (.fork 18 19 30)),
    (0xc0000, .force 14 13 (.force 38 50 (.force 39 36 (.force 23 55 (.fork 22 20 52))))),
    (0x1110001040500000, .force 19 18 (.force 3 11 (.force 51 35 (.force 55 63 (.fork 39 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004239080_801000082000131 : Winning 25 0x2004239080 0x801000082000131 :=
  nodePacked 42 1 false
    [(0xf7eefbdf31106e4e, .force 18 19 (.fork 22 30 52)),
    (0x10000048cc0000, .force 14 13 (.force 10 58 (.force 6 2 (.fork 3 9 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440901c_81024000200842 : Winning 25 0x200440901c 0x81024000200842 :=
  nodePacked 61 0 false
    [(0xcf7ecd979b9b07a1, .force 30 18 (.force 13 14 (.fork 45 29 60))),
    (0x1000200060046000, .force 42 62 (.force 0 8 (.fork 10 5 58)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426509000_1208012018020001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000426509000_1048012018020001,
     True.intro⟩

public theorem win_200440901c_81024800200840 : Winning 25 0x200440901c 0x81024800200840 :=
  nodePacked 44 0 false
    [(0x101, .force 30 18 (.fork 60 28 45)),
    (0xdf7eed97fb9f66a0, .fork 0 1 8),
    (0x2000000000000000, .force 1 0 (.force 30 18 (.fork 60 28 45)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_280600910a_2001124000204210,
     True.intro⟩

public theorem win_200440901c_81124000200840 : Winning 25 0x200440901c 0x81124000200840 :=
  nodePacked 35 0 false
    [(0x101, .force 14 13 (.force 30 18 (.fork 62 42 46))),
    (0xdf7eed97fb9f66a0, .fork 0 1 8),
    (0x2000000000000000, .force 1 0 (.force 14 13 (.force 30 18 (.fork 62 42 46))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280440901c_81124000200842,
     True.intro⟩

public theorem win_200440920a_9020002002841 : Winning 25 0x200440920a 0x9020002002841 :=
  nodePacked 21 2 false
    [(0xcff00d92099845b4, .force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29)))),
    (0x3000f008f0040000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0x4100000000, .force 16 31 (.force 20 23 (.force 28 24 (.force 30 18 (.fork 60 44 45)))))]
    [16, 17, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460920a_9020002012841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460920a_9020002022841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460920a_9020402002841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460920a_b020002002841,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200460920a_d020002002841,
     True.intro⟩

public theorem win_200440d003_1000002322404 : Winning 25 0x200440d003 0x1000002322404 :=
  nodePacked 29 3 false
    [(0x3bdebfdf99890bf8, .force 46 63 (.fork 30 18 62)),
    (0xc420400040040000, .force 4 8 (.force 7 52 (.force 6 5 (.fork 3 9 11))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200440d003_1000022302404 : Winning 25 0x200440d003 0x1000022302404 :=
  nodePacked 17 3 false
    [(0xdff2df0bd1890bf8, .force 51 34 (.force 39 27 (.fork 38 36 50))),
    (0xc00d408040000, .force 4 8 (.force 7 52 (.force 6 5 (.fork 3 9 11))))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200442d003_1200022302404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200442d003_2001000022302404,
     True.intro⟩

public theorem win_2004420232_2210020022202000 : Winning 25 0x2004420232 0x2210020022202000 :=
  nodePacked 45 0 false
    [(0xcdccdddf99995dcd, .force 30 18 (.fork 15 48 60)),
    (0x1000040048000, .force 6 7 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 3 0 12))))),
    (0x1020000000000000, .force 49 33 (.force 6 7 (.force 12 3 (.force 0 8 (.fork 15 10 48)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_50068000e4_b4002000700010,
     True.intro⟩

public theorem win_2004422032_2010220022200200 : Winning 25 0x2004422032 0x2010220022200200 :=
  nodePacked 57 0 false
    [(0xcdecdddd99995dc5, .force 48 15 (.force 33 49 (.fork 18 3 30))),
    (0x2000240040008, .force 15 48 (.force 12 14 (.fork 0 8 10))),
    (0x1001000000008000, .force 6 7 (.force 30 18 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601064_20004010008099 : Winning 25 0x2004601064 0x20004010008099 :=
  nodePacked 11 1 false
    [(0xbbdffb9feb9f2302, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601064_2000401000c019 : Winning 25 0x2004601064 0x2000401000c019 :=
  nodePacked 41 1 false
    [(0x22d2001002122202, .force 33 45 (.force 42 62 (.force 32 47 (.force 34 35 (.fork 18 30 50))))),
    (0x200200000080, .force 11 56 (.force 42 62 (.force 10 58 (.force 9 8 (.fork 1 13 61))))),
    (0xdd0ddd8de98d0d00, .force 7 52 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601064_4020004010008019 : Winning 25 0x2004601064 0x4020004010008019 :=
  nodePacked 41 1 false
    [(0x2000000000002002, .force 10 14 (.force 7 52 (.force 11 56 (.force 8 9 (.force 42 58 (.force 43 40 (.fork 59 25 27))))))),
    (0x9edfbc9faa9f0080, .force 11 56 (.force 10 14 (.force 9 8 (.fork 1 13 61)))),
    (0x100410041004500, .force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))),
    (0x200, .force 1 61 (.force 10 14 (.force 33 45 (.force 42 58 (.force 32 47 (.force 34 35 (.fork 18 30 50))))))),
    (0x800, .force 7 52 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200460900c_2001024800000842 : Winning 25 0x200460900c 0x2001024800000842 :=
  nodePacked 44 0 false
    [(0xcffecd97ab9b67b1, .force 30 18 (.fork 60 28 45)),
    (0x1000200050040000, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200460900c_2001124000000842 : Winning 25 0x200460900c 0x2001124000000842 :=
  nodePacked 35 0 false
    [(0xc0000c0000900001, .force 13 14 (.force 19 51 (.fork 25 28 49))),
    (0x1ffee197fb0f67b0, .force 23 20 (.force 42 62 (.fork 63 0 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620142_400020041219 : Winning 25 0x2004620142 0x400020041219 :=
  nodePacked 63 2 false
    [(0x5ffd9ddddb99eca4, .force 33 49 (.fork 41 45 61)),
    (0x2002220200000000, .force 48 15 (.fork 53 5 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620142_8000000020041219 : Winning 25 0x2004620142 0x8000000020041219 :=
  nodePacked 46 2 false
    [(0x5ffd95dddb19eca4, .force 33 49 (.fork 41 45 61)),
    (0x2002220200000000, .force 48 15 (.force 38 54 (.force 14 50 (.force 42 34 (.fork 2 10 62))))),
    (0x80000000000, .force 23 20 (.force 33 49 (.fork 41 45 61)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00482_100000004810802d,
     True.intro⟩

end TicTacToe.Qubic
