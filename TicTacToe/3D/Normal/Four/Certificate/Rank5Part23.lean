module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_600188_2e20 : Winning 28 0x600188 0x2e20 :=
  nodePacked 1 0 false
    [(0xcffffdffff9f5054, .fork 41 60 61),
    (0x3000020000008000, .force 0 2 (.force 23 20 (.fork 63 42 43)))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_60018a_2e21,
     True.intro⟩

public theorem win_600188_4e40 : Winning 28 0x600188 0x4e40 :=
  nodePacked 2 0 false
    [(0x1, .force 23 20 (.force 55 39 (.force 63 43 (.force 59 51 (.fork 42 25 62))))),
    (0x3000020000000002, .force 23 20 (.force 55 39 (.force 63 43 (.force 59 51 (.fork 42 0 25))))),
    (0xcffffdffff9fb030, .force 41 60 (.fork 1 0 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_600188_8e20 : Winning 28 0x600188 0x8e20 :=
  nodePacked 0 1 false
    [(0x7ffff3ffff0f5054, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000902000, .force 1 2 (.fork 41 60 61))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600189_8e22,
     True.intro⟩

public theorem win_600188_4002001011 : Winning 28 0x600188 0x4002001011 :=
  nodePacked 51 1 false
    [(0xf777f73ff00f6666, .force 15 11 (.force 39 27 (.fork 23 20 55))),
    (0xd008800, .force 23 20 (.force 63 43 (.fork 55 39 59))),
    (0x880088000900000, .force 60 41 (.force 15 11 (.force 30 45 (.force 26 18 (.fork 37 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600188_8000002001011 : Winning 28 0x600188 0x8000002001011 :=
  nodePacked 38 1 false
    [(0xff05ff1bfd0dce26, .force 52 37 (.force 54 6 (.force 55 53 (.fork 23 20 39)))),
    (0xe2008000902040, .force 15 11 (.force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52))))),
    (0x10002000000000, .force 6 54 (.force 11 15 (.force 10 9 (.force 14 2 (.force 26 50 (.fork 41 56 60))))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_104680008_1002000018021,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_104680008_1002000018401,
     True.intro⟩

public theorem win_600188_100030001000800 : Winning 28 0x600188 0x100030001000800 :=
  nodePacked 26 0 false
    [(0xfcfff0ff0000f477, .force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.fork 23 20 27))))),
    (0x2000000fa9f0200, .force 37 52 (.force 5 53 (.force 4 6 (.force 0 12 (.fork 15 10 48)))))]
    [42, 43] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1c08009_1101010000100100,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_1c08009_1110010000100100,
     True.intro⟩

public theorem win_600188_800044002001000 : Winning 28 0x600188 0x800044002001000 :=
  nodePacked 51 0 false
    [(0x77773333fd07ee77, .force 35 19 (.force 23 20 (.force 39 55 (.fork 43 47 63)))),
    (0x8080888800980000, .force 37 52 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 15 11 26)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100688008_1842004000400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100688008_401842004000000,
     True.intro⟩

public theorem win_600188_800044402000000 : Winning 28 0x600188 0x800044402000000 :=
  nodePacked 46 0 false
    [(0xe6e29999b99b6673, .force 41 60 (.force 37 52 (.force 33 45 (.force 48 18 (.fork 15 11 26))))),
    (0x4008804, .force 20 23 (.force 60 41 (.force 40 0 (.force 52 37 (.fork 56 24 48))))),
    (0x1115222240040000, .force 11 15 (.force 9 10 (.force 12 6 (.force 23 20 (.fork 63 29 43)))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001180_10222000400008,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001180_1010222000400000,
     True.intro⟩

public theorem win_600188_800444002000000 : Winning 28 0x600188 0x800444002000000 :=
  nodePacked 34 0 false
    [(0x10002000000001, .force 23 20 (.force 39 55 (.force 15 11 (.force 51 27 (.force 43 63 (.fork 35 19 47)))))),
    (0xf707b39bf59f6206, .force 37 52 (.force 5 53 (.force 4 6 (.force 15 11 (.fork 0 10 12))))),
    (0xe0080008008c70, .force 20 23 (.force 52 37 (.force 60 41 (.force 40 0 (.fork 56 24 48)))))]
    [12, 51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100680408_401842004000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100680408_400842004008000,
     True.intro⟩

public theorem win_600188_808044002000000 : Winning 28 0x600188 0x808044002000000 :=
  nodePacked 12 0 false
    [(0x7777bbbbfd9f6037, .force 9 6 (.fork 11 10 15)),
    (0x8e40, .force 0 4 (.force 20 23 (.fork 60 40 41)))]
    [34, 46, 55, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_808044402000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_808444002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_888044002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601188_8808044002000000,
     True.intro⟩

public theorem win_600209_4002001082 : Winning 28 0x600209 0x4002001082 :=
  nodePacked 51 2 false
    [(0x7ff7f3bffd0fed74, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 34 17 (.force 35 19 (.force 33 32 (.force 41 60 (.force 37 45 (.force 5 53 (.force 15 10 (.fork 48 18 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_24800000082 : Winning 28 0x600209 0x24800000082 :=
  nodePacked 44 2 false
    [(0x7fffe1b7ff0ffd74, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 12 6 (.force 28 60 (.force 25 19 (.force 42 63 (.fork 8 4 59))))),
    (0x80000c0000000000, .force 12 6 (.force 60 28 (.fork 20 23 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_124000000082 : Winning 28 0x600209 0x124000000082 :=
  nodePacked 35 2 false
    [(0x7fffe1b7ff0ffd74, .force 23 20 (.fork 63 42 43)),
    (0x80000900000, .force 12 6 (.force 19 51 (.force 25 28 (.force 42 63 (.fork 8 4 59))))),
    (0x8000040000000000, .force 23 20 (.force 12 6 (.force 19 51 (.force 31 27 (.force 26 16 (.force 30 18 (.fork 28 25 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_8004000001082 : Winning 28 0x600209 0x8004000001082 :=
  nodePacked 25 2 false
    [(0xedf7fdbffd9fed74, .fork 41 57 60),
    (0x1200020000000000, .force 23 20 (.fork 63 42 43))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_80004000000070 : Winning 28 0x600209 0x80004000000070 :=
  nodePacked 7 1 false
    [(0xc000040000000006, .force 20 23 (.fork 60 40 41)),
    (0x3f7ffbbfff9ffd00, .force 2 1 (.fork 42 62 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_800040000000d0 : Winning 28 0x600209 0x800040000000d0 :=
  nodePacked 5 1 false
    [(0x8000002006, .force 23 20 (.fork 63 42 43)),
    (0xff7fff3fff1fdd00, .fork 1 2 13)]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600229_800040008000d0,
     True.intro⟩

public theorem win_600209_2000024800000040 : Winning 28 0x600209 0x2000024800000040 :=
  nodePacked 44 1 false
    [(0x5fffe1b7ff0ffdb6, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 1 2 (.force 5 13 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600209_2000124000000040 : Winning 28 0x600209 0x2000124000000040 :=
  nodePacked 35 1 false
    [(0x5fffe1b7ff0ffdb6, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 51 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600218_2423 : Winning 28 0x600218 0x2423 :=
  nodePacked 15 2 false
    [(0xff3fffbfff9f4984, .force 6 12 (.fork 38 54 55)),
    (0xc0004000001040, .force 7 11 (.force 20 23 (.fork 52 36 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600218_a023 : Winning 28 0x600218 0xa023 :=
  nodePacked 10 2 false
    [(0xff3fffbfff9f0984, .force 38 55 (.fork 6 12 54)),
    (0x80004000000040, .force 11 8 (.force 20 23 (.force 41 60 (.force 26 56 (.force 16 31 (.force 24 28 (.fork 25 27 57))))))),
    (0x40000000004000, .force 12 6 (.force 38 55 (.force 41 60 (.fork 25 51 57))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600618_b023,
     True.intro⟩

public theorem win_600241_2002002022 : Winning 28 0x600241 0x2002002022 :=
  nodePacked 49 2 false
    [(0xff3dff9ffd9fcc84, .force 38 54 (.force 12 3 (.fork 4 8 55))),
    (0x1008, .force 20 23 (.force 60 40 (.force 63 42 (.force 61 62 (.force 57 53 (.fork 54 38 51)))))),
    (0xc0004000000110, .force 20 23 (.force 60 40 (.fork 3 12 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600241_2000002002022 : Winning 28 0x600241 0x2000002002022 :=
  nodePacked 37 2 false
    [(0xff3dff9dfd9dcc84, .force 38 54 (.force 12 3 (.fork 4 8 55))),
    (0x1008, .force 7 52 (.force 38 54 (.force 55 4 (.fork 23 20 39)))),
    (0xc0004000000110, .force 20 23 (.force 60 40 (.fork 3 12 41)))]
    [17, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202640001_2002000022022,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_202640001_2002000022202,
     True.intro⟩

public theorem win_600241_200022002002000 : Winning 28 0x600241 0x200022002002000 :=
  nodePacked 49 1 false
    [(0xed35dd9dfd9fcca6, .force 38 54 (.force 12 3 (.fork 4 8 55))),
    (0x1108, .force 42 63 (.force 2 62 (.force 14 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))),
    (0x10c8004000000010, .force 23 20 (.force 63 42 (.fork 3 12 43)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200642001_2222002000200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200642001_202222002000000,
     True.intro⟩

public theorem win_600241_200022202000000 : Winning 28 0x600241 0x200022202000000 :=
  nodePacked 45 1 false
    [(0x7df5d19dfd0fcdb6, .force 3 12 (.force 23 20 (.fork 63 42 43))),
    (0x8004000001008, .force 20 23 (.force 60 40 (.force 15 30 (.force 10 5 (.force 2 14 (.fork 42 62 63)))))),
    (0x80000c0000900000, .force 12 3 (.force 38 54 (.fork 4 8 55)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001420_20222000200002,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001420_2020222000200000,
     True.intro⟩

public theorem win_600241_200222002000000 : Winning 28 0x600241 0x200222002000000 :=
  nodePacked 33 1 false
    [(0xc00004000000000e, .force 38 54 (.force 4 55 (.force 8 12 (.force 10 11 (.fork 5 7 15))))),
    (0x3df5d99dfd9fcdb0, .force 3 12 (.force 2 1 (.fork 42 62 63))),
    (0x8004000001000, .force 42 63 (.force 2 62 (.force 1 3 (.force 10 14 (.fork 5 13 15)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200600241_200222002002000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200600241_202222002000000,
     True.intro⟩

public theorem win_600241_202022002000000 : Winning 28 0x600241 0x202022002000000 :=
  nodePacked 13 1 false
    [(0xc00040000200b2, .force 23 20 (.force 63 42 (.fork 3 12 43))),
    (0xdd1ddd9dfd9ddd0c, .force 5 1 (.force 4 7 (.fork 38 54 55)))]
    [33, 45, 53, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_202022202000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_202222002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_222022002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602241_2202022002000000,
     True.intro⟩

public theorem win_600281_144c : Winning 28 0x600281 0x144c :=
  nodePacked 14 1 false
    [(0x7bcefbde7b9e2912, .force 37 52 (.force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))),
    (0x8020040000000020, .force 23 20 (.force 55 39 (.force 38 4 (.force 26 50 (.force 16 31 (.force 48 32 (.fork 37 15 52))))))),
    (0x401000184018000, .force 37 52 (.force 5 53 (.force 1 13 (.force 61 41 (.force 20 23 (.force 60 40 (.fork 63 42 62))))))),
    (0x10002000000000, .force 20 23 (.force 63 42 (.force 60 40 (.force 62 61 (.force 30 46 (.force 15 45 (.force 26 18 (.fork 31 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600281_504c : Winning 28 0x600281 0x504c :=
  nodePacked 10 1 false
    [(0xffcfffdfff9f0912, .force 37 52 (.fork 5 15 53)),
    (0x10002000000020, .force 8 11 (.force 23 20 (.force 42 63 (.force 25 59 (.force 19 28 (.force 27 31 (.fork 26 24 58))))))),
    (0x20000000002000, .force 15 5 (.force 37 52 (.force 42 63 (.fork 26 48 58))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600618_b023,
     True.intro⟩

public theorem win_600281_5448 : Winning 28 0x600281 0x5448 :=
  nodePacked 2 1 false
    [(0x3ffffbffff9f0932, .fork 42 62 63),
    (0x4000040000000000, .force 37 52 (.force 5 53 (.force 13 1 (.force 25 49 (.force 17 29 (.force 19 28 (.force 34 51 (.fork 18 16 50)))))))),
    (0x8000000000000000, .force 23 20 (.force 37 52 (.force 5 53 (.force 13 1 (.force 25 49 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 17 18 29)))))))))]
    [13, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600285_7448,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600285_d448,
     True.intro⟩

public theorem win_600288_d44 : Winning 28 0x600288 0xd44 :=
  nodePacked 14 0 false
    [(0xcf0ffddfff9f9011, .force 37 52 (.force 5 53 (.force 1 13 (.fork 41 60 61)))),
    (0x3060020000002022, .force 23 20 (.force 55 39 (.force 38 4 (.force 26 50 (.force 18 30 (.force 48 33 (.fork 37 15 52))))))),
    (0x90002000000000, .force 23 20 (.force 41 60 (.force 25 57 (.force 19 28 (.force 17 29 (.force 16 18 (.fork 31 26 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600288_4d40 : Winning 28 0x600288 0x4d40 :=
  nodePacked 2 0 false
    [(0x1, .force 37 52 (.force 5 53 (.force 41 60 (.fork 1 13 61)))),
    (0x37fff3fff70fb032, .force 23 20 (.force 63 43 (.fork 42 0 62))),
    (0xc8000c0008900000, .force 37 52 (.force 5 53 (.force 41 60 (.fork 1 0 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_600288_10001000d00 : Winning 28 0x600288 0x10001000d00 :=
  nodePacked 56 0 false
    [(0xeeeefcdffe9ff077, .force 52 37 (.fork 60 41 48)),
    (0x1010022000000000, .force 6 12 (.force 38 54 (.fork 4 5 55))),
    (0x1000000000000, .force 37 52 (.force 5 53 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_600288_100000001000d00 : Winning 28 0x600288 0x100000001000d00 :=
  nodePacked 40 0 false
    [(0x4000001, .force 41 60 (.force 23 20 (.fork 43 42 63))),
    (0xeefffcfffa0ff076, .force 20 23 (.fork 60 0 41)),
    (0x1000000000900000, .force 6 12 (.force 38 54 (.fork 4 5 55)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_20440c020_2002000022202,
     True.intro⟩

public theorem win_601003_10002000000888 : Winning 28 0x601003 0x10002000000888 :=
  nodePacked 15 2 false
    [(0xffefffdfff9f0154, .force 13 14 (.fork 5 9 10)),
    (0x6620, .force 20 23 (.force 60 40 (.force 63 42 (.fork 61 41 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_10002000008088 : Winning 28 0x601003 0x10002000008088 :=
  nodePacked 11 2 false
    [(0xf6e705efb0f6774, .force 20 23 (.force 60 40 (.force 63 42 (.fork 61 41 62)))),
    (0x70000b8000900000, .force 63 42 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x8080840100000000, .force 8 4 (.force 9 10 (.force 41 61 (.force 25 57 (.force 17 29 (.fork 51 34 38))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601803_10002004008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601803_11002000008088,
     True.intro⟩

public theorem win_601003_2022040000000004 : Winning 28 0x601003 0x2022040000000004 :=
  nodePacked 57 3 false
    [(0xc515fbbffd9faaa8, .force 4 8 (.force 38 55 (.force 54 6 (.fork 51 25 60)))),
    (0x8c8004000004550, .force 20 23 (.force 60 40 (.force 28 44 (.force 41 3 (.fork 25 9 19))))),
    (0x2000000, .force 20 23 (.force 60 40 (.force 54 51 (.force 6 38 (.fork 3 9 41))))),
    (0x1000000000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 9 41 (.fork 6 3 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601003_2202040000000004 : Winning 28 0x601003 0x2202040000000004 :=
  nodePacked 53 3 false
    [(0xdddd79defd9f09d8, .force 5 37 (.force 13 9 (.fork 15 10 14))),
    (0x82210000e620, .force 20 23 (.force 4 8 (.force 52 36 (.fork 55 38 54)))),
    (0x2000000, .force 20 23 (.force 37 5 (.force 52 7 (.fork 4 8 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_4000000007000002 : Winning 28 0x60100c 0x4000000007000002 :=
  nodePacked 27 0 false
    [(0x7f7777760066771, .force 23 20 (.force 19 31 (.force 43 63 (.force 51 35 (.force 15 39 (.fork 11 7 59)))))),
    (0x800000000008080, .force 41 60 (.force 23 20 (.force 19 31 (.force 35 51 (.force 38 44 (.fork 6 9 54)))))),
    (0xb008888890990800, .force 6 9 (.force 10 14 (.force 38 54 (.force 4 55 (.force 0 8 (.fork 5 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_400000000e000002 : Winning 28 0x60100c 0x400000000e000002 :=
  nodePacked 24 0 false
    [(0xafffedff6006eff1, .force 20 23 (.force 28 16 (.fork 60 41 44))),
    (0x120010010000, .force 20 23 (.force 36 48 (.force 4 52 (.force 38 55 (.fork 6 9 54))))),
    (0x1000000080980000, .force 6 9 (.force 10 14 (.force 38 54 (.force 4 55 (.force 0 8 (.fork 5 7 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_8088004000000010 : Winning 28 0x60100c 0x8088004000000010 :=
  nodePacked 59 0 false
    [(0x2000000400020003, .force 60 41 (.force 42 62 (.force 25 8 (.fork 28 19 44)))),
    (0x4777fdbbff9defe0, .force 1 0 (.fork 41 60 61)),
    (0x1000020000000000, .force 23 20 (.force 6 9 (.force 14 10 (.force 15 13 (.force 11 7 (.force 27 43 (.force 19 31 (.force 25 28 (.fork 42 8 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60100c_8880004000000010 : Winning 28 0x60100c 0x8880004000000010 :=
  nodePacked 51 0 false
    [(0x2000000000000003, .force 19 35 (.force 28 25 (.fork 60 41 44))),
    (0x4777fdbfff9fefe0, .force 1 0 (.fork 41 60 61)),
    (0x1000020000000000, .force 0 1 (.force 17 34 (.force 25 29 (.fork 19 28 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_8024800000100 : Winning 28 0x601011 0x8024800000100 :=
  nodePacked 44 1 false
    [(0xfee6eca6fe06eee6, .force 20 23 (.force 36 52 (.force 48 24 (.fork 32 16 40)))),
    (0x111011101910000, .force 42 63 (.force 2 62 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15))))))]
    [3, 19] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10440000d_8000842000008002,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10440000d_8000842080000002,
     True.intro⟩

public theorem win_601011_8124000000100 : Winning 28 0x601011 0x8124000000100 :=
  nodePacked 35 1 false
    [(0x720000000000ce06, .force 23 20 (.force 63 42 (.force 43 3 (.force 39 47 (.force 7 55 (.force 5 6 (.fork 37 52 53))))))),
    (0x88800000020000e8, .force 20 23 (.force 36 52 (.force 48 24 (.force 16 32 (.force 26 31 (.force 30 18 (.force 15 37 (.fork 60 40 45)))))))),
    (0x577e9b7fd9f2000, .force 42 63 (.force 2 62 (.force 3 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))),
    (0x40000000000, .force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 15 10 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601011_1008004000100100 : Winning 28 0x601011 0x1008004000100100 :=
  nodePacked 15 1 false
    [(0xed87ff9fff8f600e, .force 5 10 (.force 37 53 (.fork 7 6 52))),
    (0x30002000000ee0, .force 63 42 (.force 46 29 (.force 14 13 (.force 30 62 (.force 26 18 (.fork 31 16 47))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609011_1048004000100100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609011_1208004000100100,
     True.intro⟩

public theorem win_601011_1008004000800100 : Winning 28 0x601011 0x1008004000800100 :=
  nodePacked 48 1 false
    [(0xeca6fe8e72066e6e, .force 16 32 (.force 36 24 (.force 52 20 (.force 26 31 (.fork 37 7 15))))),
    (0x10002000000080, .force 16 32 (.force 36 24 (.force 26 31 (.force 18 30 (.force 42 63 (.force 3 33 (.fork 2 1 62))))))),
    (0x180018000, .force 63 42 (.force 53 58 (.force 37 5 (.force 52 7 (.fork 36 20 24))))),
    (0x10001100d180000, .force 42 63 (.force 32 16 (.force 37 47 (.force 5 53 (.fork 7 6 52)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200020100b_1020220000008004,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_200020100b_1020020040008004,
     True.intro⟩

public theorem win_601011_1048004000000100 : Winning 28 0x601011 0x1048004000000100 :=
  nodePacked 57 1 false
    [(0x20002000246, .force 42 63 (.force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xa8004d0400000008, .force 20 23 (.force 52 36 (.force 37 7 (.force 5 53 (.force 15 10 (.force 13 14 (.force 9 1 (.fork 25 41 49)))))))),
    (0x45b7b0bbfd0feca0, .force 23 20 (.force 63 42 (.force 3 43 (.force 1 2 (.force 41 61 (.fork 9 6 25))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100e08008_8000842000100080,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_100e08008_8000842000100800,
     True.intro⟩

public theorem win_601011_1208004000000100 : Winning 28 0x601011 0x1208004000000100 :=
  nodePacked 54 1 false
    [(0xed07ff0fff0fee4e, .force 20 23 (.force 52 36 (.force 37 7 (.fork 53 5 55)))),
    (0x9000a0, .force 42 63 (.force 62 2 (.force 58 50 (.force 26 10 (.force 16 31 (.force 48 32 (.force 15 37 (.force 14 13 (.fork 30 18 46))))))))),
    (0xb000b000000000, .force 23 20 (.force 63 42 (.force 3 43 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000044400000001 : Winning 28 0x601018 0x8000044400000001 :=
  nodePacked 46 1 false
    [(0x7fe7bb0bff0ded06, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0xa0000002e0, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x10001000900000, .force 6 9 (.force 7 5 (.force 15 11 (.force 60 41 (.force 44 28 (.fork 45 30 47))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001808_1222040008000,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001808_1001222000008000,
     True.intro⟩

public theorem win_601018_8000044400000002 : Winning 28 0x601018 0x8000044400000002 :=
  nodePacked 46 0 false
    [(0x1800030002000101, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0x67ffb8bbfd0feee4, .force 0 8 (.force 20 23 (.fork 60 40 41))),
    (0x900000, .force 60 41 (.force 44 28 (.force 45 47 (.force 15 30 (.force 7 11 (.fork 6 5 9))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000044400000040 : Winning 28 0x601018 0x8000044400000040 :=
  nodePacked 46 0 false
    [(0x6800000002000107, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x7ffb9bbfd9feea0, .force 0 8 (.force 41 60 (.fork 1 2 61))),
    (0x1000020000000000, .force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.fork 0 8 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000044400000200 : Winning 28 0x601018 0x8000044400000200 :=
  nodePacked 46 0 false
    [(0x6800000000000d07, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x7ffb9bbfd9fe0e0, .force 0 8 (.force 41 60 (.fork 1 2 61))),
    (0x1000020002000000, .force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.force 16 31 (.fork 0 8 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000444000000001 : Winning 28 0x601018 0x8000444000000001 :=
  nodePacked 34 1 false
    [(0x7fefbb0bff0fed06, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0xa0000002e0, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x10001000900000, .force 60 41 (.force 6 9 (.force 7 5 (.force 15 11 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000444000000002 : Winning 28 0x601018 0x8000444000000002 :=
  nodePacked 34 0 false
    [(0x7fefbb0bff0fcd05, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37)))),
    (0x1000b0009022e0, .force 0 8 (.force 17 51 (.force 25 29 (.force 28 19 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000444000000040 : Winning 28 0x601018 0x8000444000000040 :=
  nodePacked 34 0 false
    [(0x800000002000101, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x67ffb8bbfd0feea6, .force 0 8 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000900000, .force 0 8 (.force 2 1 (.force 18 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8000444000000200 : Winning 28 0x601018 0x8000444000000200 :=
  nodePacked 34 0 false
    [(0x2800000000000d07, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x47ffb9bbfd9fe0e0, .force 0 8 (.force 1 2 (.fork 41 60 61))),
    (0x1000020002000000, .force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 2 50 (.fork 0 1 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8001004000010001 : Winning 28 0x601018 0x8001004000010001 :=
  nodePacked 32 1 false
    [(0x6bceecaeef0eefe6, .force 20 23 (.force 36 52 (.force 60 41 (.fork 44 28 40)))),
    (0x10001000900000, .force 6 9 (.force 7 5 (.force 15 11 (.force 13 14 (.force 60 41 (.force 45 30 (.force 29 61 (.force 25 17 (.fork 28 19 44))))))))),
    (0x1000130010000000, .force 6 9 (.force 20 23 (.force 52 36 (.fork 7 5 37))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601018_8021004000010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100601018_8401004000010001,
     True.intro⟩

public theorem win_601018_8001004100000001 : Winning 28 0x601018 0x8001004100000001 :=
  nodePacked 16 1 false
    [(0x6bdeedbeee0eefe6, .force 20 23 (.force 28 24 (.fork 60 41 44))),
    (0x900000, .force 26 31 (.force 18 30 (.force 19 17 (.force 28 25 (.fork 60 41 44))))),
    (0x1000120011000000, .force 6 9 (.force 7 5 (.force 20 23 (.fork 52 36 37))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_611018_8021004100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_611018_8401004100000001,
     True.intro⟩

public theorem win_601018_8021004000000001 : Winning 28 0x601018 0x8021004000000001 :=
  nodePacked 58 1 false
    [(0x7bceff0eff0eed06, .force 20 23 (.force 6 9 (.force 52 36 (.fork 7 5 37)))),
    (0xa0, .force 20 23 (.force 9 6 (.force 41 60 (.force 25 57 (.force 28 19 (.force 16 24 (.force 31 26 (.fork 29 17 30)))))))),
    (0x10009000900000, .force 6 9 (.force 60 41 (.force 7 5 (.force 15 11 (.force 30 45 (.force 26 18 (.force 10 42 (.fork 14 2 13)))))))),
    (0x2000000000, .force 23 20 (.force 6 9 (.force 7 5 (.force 15 11 (.force 39 55 (.force 51 27 (.force 19 35 (.force 28 25 (.fork 60 41 44)))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a408008_8842004080000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a408008_8842014000000,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a408008_8842004000400,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_10a408008_408842004000000,
     True.intro⟩

public theorem win_601018_8080020000000081 : Winning 28 0x601018 0x8080020000000081 :=
  nodePacked 51 1 false
    [(0x7d37fd3ffd1fed26, .force 6 9 (.fork 38 25 54)),
    (0x240008000000240, .force 23 20 (.force 19 35 (.fork 25 28 38))),
    (0x2000000, .force 23 20 (.force 19 35 (.force 31 27 (.force 26 16 (.force 18 30 (.force 48 33 (.force 50 49 (.force 38 14 (.fork 6 9 54)))))))))]
    [23, 38] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004240009_8000020200420002,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004240009_8001020200420000,
     True.intro⟩

public theorem win_601018_8088002000000100 : Winning 28 0x601018 0x8088002000000100 :=
  nodePacked 59 0 false
    [(0x6766cd05ee0eee67, .force 20 23 (.force 60 41 (.force 28 44 (.force 24 16 (.fork 36 48 52))))),
    (0x11001001000080, .force 23 20 (.force 60 41 (.force 28 44 (.force 19 25 (.force 31 27 (.force 26 16 (.fork 30 18 29))))))),
    (0x100010910000, .force 6 9 (.force 7 5 (.force 11 15 (.force 27 43 (.force 41 60 (.force 26 56 (.force 24 25 (.force 48 36 (.fork 18 30 33))))))))),
    (0x20ca00000000, .force 6 9 (.force 20 23 (.force 7 5 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 60 41 44))))))),
    (0x20000000000, .force 20 23 (.force 6 9 (.force 36 52 (.force 24 48 (.force 28 16 (.force 25 19 (.force 60 44 (.force 0 40 (.force 2 1 (.force 10 14 (.fork 5 7 15))))))))))),
    (0x1000000000000000, .force 23 20 (.force 6 9 (.force 7 5 (.force 11 15 (.force 27 43 (.force 31 19 (.force 26 16 (.force 24 25 (.force 48 36 (.fork 18 30 33))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_601018_8401004000000001 : Winning 28 0x601018 0x8401004000000001 :=
  nodePacked 53 1 false
    [(0x7bdeff9eff9eed06, .force 6 9 (.fork 5 7 37)),
    (0x20000000a0, .force 9 6 (.force 41 60 (.force 61 1 (.fork 57 25 49)))),
    (0x240, .force 20 23 (.force 52 36 (.fork 37 5 7)))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102420009_8842000200020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_102420009_28842000200000,
     True.intro⟩

public theorem win_601021_2044048000 : Winning 28 0x601021 0x2044048000 :=
  nodePacked 48 1 false
    [(0xef3edf9fbb9b6e0e, .force 4 8 (.force 38 55 (.fork 6 7 54))),
    (0xc00040000001d0, .force 16 32 (.force 20 23 (.fork 24 28 36)))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2000221009_800d00a000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2000221009_800d002008000,
     True.intro⟩

public theorem win_601021_200044048000 : Winning 28 0x601021 0x200044048000 :=
  nodePacked 60 1 false
    [(0xeffededfbb0b6fde, .fork 20 23 40),
    (0x1010000900000, .force 37 53 (.force 4 8 (.fork 7 6 52)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2000228009_800d00a000000,
     True.intro⟩

public theorem win_601021_90002000800080 : Winning 28 0x601021 0x90002000800080 :=
  nodePacked 39 1 false
    [(0xff07ff1b55156b5e, .force 15 10 (.force 51 27 (.force 17 34 (.fork 25 29 38)))),
    (0x8400, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x80044aa0a0000, .force 15 10 (.force 13 14 (.force 1 9 (.force 41 61 (.fork 3 2 60)))))]
    [53, 54] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209200_2202020000020002,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202209200_2022020000020002,
     True.intro⟩

end TicTacToe.Qubic
