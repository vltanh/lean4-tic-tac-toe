module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1002001ca_800842002002010 : Winning 26 0x1002001ca 0x800842002002010 :=
  nodePacked 49 0 false
    [(0xf7f57b9efddf0025, .force 9 12 (.fork 11 10 15)),
    (0x800400000de00, .force 33 17 (.force 48 18 (.fork 0 2 16)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002001ca_802842002000010 : Winning 26 0x1002001ca 0x802842002000010 :=
  nodePacked 13 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 0 2 (.force 11 15 (.force 41 61 (.force 16 48 (.fork 26 31 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201489_842080008060 : Winning 26 0x100201489 0x842080008060 :=
  nodePacked 63 1 false
    [(0x77760b9e59dd6a06, .force 4 8 (.force 38 55 (.force 29 46 (.fork 25 17 51)))),
    (0x888704026020110, .force 48 16 (.force 1 2 (.force 41 61 (.force 23 43 (.fork 22 20 60)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_100208000940a_8000000104210221,
     True.intro⟩

public theorem win_100201489_1842000008060 : Winning 26 0x100201489 0x1842000008060 :=
  nodePacked 26 1 false
    [(0x206, .force 31 16 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.fork 27 19 24)))))))),
    (0x110, .force 31 16 (.force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 27 (.force 51 35 (.fork 25 28 38)))))))),
    (0xe100020000400800, .force 31 16 (.force 2 1 (.force 4 8 (.force 38 55 (.force 50 14 (.force 34 18 (.fork 51 17 25))))))),
    (0x1efe79de7b9f6000, .force 1 2 (.force 8 4 (.force 11 9 (.fork 41 56 61))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104201489_1842080008060,
     True.intro⟩

public theorem win_100201489_10842000400024 : Winning 26 0x100201489 0x10842000400024 :=
  nodePacked 62 1 false
    [(0xbfef7bceff8fe002, .force 8 4 (.fork 9 6 11)),
    (0x1000100b50, .force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 61 41 (.force 63 60 (.fork 29 25 46))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100201489_8000842000008060 : Winning 26 0x100201489 0x8000842000008060 :=
  nodePacked 31 1 false
    [(0x7ffe7bde7bde6b16, .fork 16 26 48),
    (0x10000, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x4000000, .force 48 16 (.force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x1000000000000, .force 26 16 (.force 8 4 (.force 11 9 (.force 41 56 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002020ca_2842002000110 : Winning 26 0x1002020ca 0x2842002000110 :=
  nodePacked 59 0 false
    [(0x21, .force 12 9 (.fork 15 11 14)),
    (0xf7fd7bdefddfcc04, .fork 9 5 12),
    (0x1200, .force 0 2 (.force 41 61 (.force 11 15 (.force 16 48 (.fork 26 31 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002020ca_802842002000010 : Winning 26 0x1002020ca 0x802842002000010 :=
  nodePacked 8 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 0 2 (.force 11 15 (.force 41 61 (.force 16 48 (.fork 26 31 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100222409_2842002000102 : Winning 26 0x100222409 0x2842002000102 :=
  nodePacked 59 2 false
    [(0xf7f47bd0fdd8daf4, .force 48 16 (.force 33 18 (.fork 34 35 51))),
    (0x1000a00050000, .force 15 5 (.force 11 7 (.force 51 34 (.fork 27 39 43)))),
    (0x8000400000000, .force 15 5 (.force 11 7 (.force 43 27 (.force 23 63 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 16 31 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100222409_802842002000002 : Winning 26 0x100222409 0x802842002000002 :=
  nodePacked 8 2 false
    [(0xf7fd7bdefdddc0a4, .force 12 4 (.fork 9 6 11)),
    (0x1a50, .force 48 16 (.force 33 18 (.fork 34 35 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10024b002_1000200014029 : Winning 26 0x10024b002 0x1000200014029 :=
  nodePacked 25 2 false
    [(0xcffedddcdd980fd4, .force 61 41 (.fork 29 17 45)),
    (0x2020020000, .force 41 61 (.force 57 9 (.force 51 38 (.force 60 54 (.force 28 44 (.force 22 19 (.fork 30 26 45))))))),
    (0x3000220000400000, .force 37 49 (.force 47 42 (.force 63 31 (.fork 29 17 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002c200a_2842002010100 : Winning 26 0x1002c200a 0x2842002010100 :=
  nodePacked 59 0 false
    [(0xf7f07b90fdd2cef5, .force 35 51 (.fork 33 34 48)),
    (0xd004e00001000, .force 41 61 (.force 22 60 (.force 23 20 (.force 27 31 (.fork 43 11 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002c200a_802842002010000 : Winning 26 0x1002c200a 0x802842002010000 :=
  nodePacked 8 0 false
    [(0xf7f07bd0f9d25ef5, .force 33 48 (.fork 35 34 51)),
    (0xd000e04008000, .force 9 5 (.force 12 6 (.fork 0 2 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1002c3001_b000e00000008 : Winning 26 0x1002c3001 0xb000e00000008 :=
  nodePacked 50 1 false
    [(0x7ff0bbf0ddd0cff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022010000, .force 4 8 (.force 14 15 (.fork 38 26 55)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2251a00001_8e4d0000,
     True.intro⟩

public theorem win_1002c3001_d000e00000008 : Winning 26 0x1002c3001 0xd000e00000008 :=
  nodePacked 49 1 false
    [(0x7ff07bd0fdd3cff6, .force 37 25 (.fork 42 47 63)),
    (0x2002000000, .force 15 14 (.force 63 42 (.force 16 17 (.fork 31 26 47)))),
    (0x8000840000000000, .force 17 16 (.fork 25 29 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_1003c1001_b000e00000008 : Winning 26 0x1003c1001 0xb000e00000008 :=
  nodePacked 50 1 false
    [(0xfff0fff0cd00eff6, .force 17 16 (.force 25 29 (.fork 22 23 28))),
    (0x32c10000, .force 4 8 (.force 36 52 (.fork 40 44 60)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20282c0003_d7410000,
     True.intro⟩

public theorem win_1003c1001_d000e00000008 : Winning 26 0x1003c1001 0xd000e00000008 :=
  nodePacked 49 1 false
    [(0x7ff0bbf0ddc0eff6, .force 17 16 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022030000, .force 4 8 (.force 36 52 (.fork 40 44 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1004ac004_8000e00040009 : Winning 26 0x1004ac004 0x8000e00040009 :=
  nodePacked 48 1 false
    [(0xbff67bd0fbb13ff2, .force 37 26 (.fork 42 47 62)),
    (0x4000842004000000, .force 12 13 (.force 36 24 (.force 44 40 (.fork 28 25 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100609410_421842004000000 : Winning 26 0x100609410 0x421842004000000 :=
  nodePacked 63 0 false
    [(0x121, .force 14 13 (.force 6 2 (.fork 38 54 55))),
    (0x7bde7bdefb9f6ace, .fork 0 5 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_100609410_8401842004000000 : Winning 26 0x100609410 0x8401842004000000 :=
  nodePacked 53 0 false
    [(0x121, .force 14 13 (.force 6 2 (.fork 38 54 55))),
    (0x7bde7bdefb9f6ace, .fork 0 5 8)]
    [] (by decide +kernel)
    True.intro

public theorem win_100688408_421842004000000 : Winning 26 0x100688408 0x421842004000000 :=
  nodePacked 63 0 false
    [(0x7bde73defb077bf7, .fork 23 20 43),
    (0x80000900000, .force 0 5 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100688408_8401842004000000 : Winning 26 0x100688408 0x8401842004000000 :=
  nodePacked 53 0 false
    [(0x7bd67b5673077bf7, .force 23 20 (.force 27 31 (.fork 51 35 39))),
    (0x8008888900000, .force 0 5 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10228200a_9000200070001 : Winning 26 0x10228200a 0x9000200070001 :=
  nodePacked 34 2 false
    [(0xffd0ffd8fdd0ddd4, .force 5 9 (.fork 37 49 53)),
    (0x20002000000220, .force 41 61 (.fork 22 28 60)),
    (0x4000000000000, .force 49 37 (.force 41 61 (.fork 22 28 60)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_50228200a_b000200070001,
     True.intro⟩

public theorem win_1022c0003_b000e00000008 : Winning 26 0x1022c0003 0xb000e00000008 :=
  nodePacked 50 2 false
    [(0xfff0fff0ddd0fff4, .fork 17 16 29),
    (0x20030000, .force 22 28 (.force 20 23 (.force 60 40 (.force 63 42 (.fork 61 41 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1022c0003_d000e00000008 : Winning 26 0x1022c0003 0xd000e00000008 :=
  nodePacked 49 2 false
    [(0xfff0fff0ddd0fff4, .fork 17 16 29),
    (0x20030000, .force 37 13 (.fork 42 47 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_102620028_1002020018401 : Winning 26 0x102620028 0x1002020018401 :=
  nodePacked 26 1 false
    [(0xe310010040102002, .force 28 19 (.force 60 41 (.force 12 44 (.force 6 9 (.fork 38 51 54))))),
    (0xceedcde998c59d4, .force 41 60 (.force 1 61 (.fork 9 13 57))),
    (0x220000000200, .force 19 28 (.force 51 35 (.force 38 12 (.force 4 55 (.fork 6 7 54))))),
    (0x1000000000000000, .force 19 28 (.force 20 23 (.force 51 35 (.force 12 38 (.force 9 6 (.force 1 13 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102620408_1000024018021 : Winning 26 0x102620408 0x1000024018021 :=
  nodePacked 37 1 false
    [(0x2002200200007002, .force 42 47 (.force 8 59 (.force 9 11 (.fork 41 57 60)))),
    (0xcffcdddcd99c0bd4, .force 49 13 (.force 1 33 (.fork 41 60 61))),
    (0x1000020000000000, .force 19 28 (.force 35 51 (.force 33 34 (.fork 49 1 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102620408_1002020018021 : Winning 26 0x102620408 0x1002020018021 :=
  nodePacked 26 1 false
    [(0xeca6dcde998c70d6, .force 41 60 (.force 9 57 (.fork 11 8 56))),
    (0x358030000100b00, .force 18 30 (.force 42 58 (.force 2 62 (.force 50 34 (.fork 14 6 38))))),
    (0x1000200040000000, .force 24 27 (.force 42 58 (.force 8 59 (.force 11 9 (.fork 56 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400094c_800842002006000 : Winning 26 0x10400094c 0x800842002006000 :=
  nodePacked 49 0 false
    [(0xf7fd7bdef9ff00b3, .fork 9 10 12),
    (0x1200, .force 15 7 (.force 1 0 (.force 33 17 (.force 18 48 (.fork 34 35 50))))),
    (0x8400, .force 12 9 (.fork 0 1 4))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400094c_802842002004000 : Winning 26 0x10400094c 0x802842002004000 :=
  nodePacked 13 0 false
    [(0xf7fd7bdef9ff80b3, .fork 9 10 12),
    (0x1600, .force 0 1 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 16 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400284c_2842002004100 : Winning 26 0x10400284c 0x2842002004100 :=
  nodePacked 59 0 false
    [(0x8000000000201233, .force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.fork 33 35 48))))),
    (0x77fd7bdef9df8480, .force 1 0 (.fork 9 5 12))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400284c_802842002004000 : Winning 26 0x10400284c 0x802842002004000 :=
  nodePacked 8 0 false
    [(0xf7fd7bdef9ff80b3, .fork 9 10 12),
    (0x1600, .force 0 1 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 16 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400902c_842000200441 : Winning 26 0x10400902c 0x842000200441 :=
  nodePacked 63 1 false
    [(0x7767731ef00f6312, .force 11 7 (.force 43 23 (.force 27 59 (.force 25 24 (.fork 51 38 39))))),
    (0x89808c009900880, .force 14 13 (.force 46 29 (.force 30 62 (.force 22 18 (.fork 60 41 45))))),
    (0x400000, .force 7 11 (.force 14 13 (.force 38 50 (.force 23 43 (.force 39 55 (.fork 51 25 27)))))),
    (0x2000000, .force 13 14 (.force 9 1 (.force 29 46 (.force 11 7 (.force 45 61 (.force 41 56 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400902c_842000400441 : Winning 26 0x10400902c 0x842000400441 :=
  nodePacked 38 1 false
    [(0x7feb7b9efb9f0b12, .fork 14 13 50),
    (0x6000, .force 25 51 (.force 24 27 (.force 36 48 (.force 40 44 (.force 56 8 (.fork 11 7 41)))))),
    (0x14000000000000, .force 7 11 (.force 13 14 (.force 9 1 (.force 25 51 (.force 41 57 (.force 44 35 (.force 36 40 (.fork 24 27 48))))))))]
    [7, 21, 63] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2000419418_4084204061,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2000419418_44084200061,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2000419418_8000004084200061,
     True.intro⟩

public theorem win_10400902c_4000842000400480 : Winning 26 0x10400902c 0x4000842000400480 :=
  nodePacked 52 0 false
    [(0x3, .force 9 6 (.force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 48 36 (.force 41 57 (.fork 56 11 60)))))))),
    (0xbfaf7b9efbbf4910, .force 9 6 (.fork 1 0 13)),
    (0x40004000002240, .force 0 1 (.force 48 16 (.force 36 24 (.fork 4 8 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10400902c_8000842000000441 : Winning 26 0x10400902c 0x8000842000000441 :=
  nodePacked 21 1 false
    [(0x2110020000400002, .force 7 11 (.force 14 13 (.force 38 50 (.force 55 4 (.force 39 23 (.fork 51 25 27)))))),
    (0x5eef79defb9f0110, .force 11 7 (.force 13 14 (.force 1 9 (.fork 41 56 61)))),
    (0x880, .force 14 13 (.force 38 50 (.force 25 51 (.force 17 29 (.force 24 27 (.force 48 36 (.force 18 33 (.fork 16 19 31)))))))),
    (0x6200, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.fork 33 35 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104210029_1062080000402 : Winning 26 0x104210029 0x1062080000402 :=
  nodePacked 17 2 false
    [(0xfff6d0d07bd0fbd4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 25 29 (.force 27 24 (.force 51 34 (.force 15 39 (.force 7 11 (.force 4 6 (.fork 12 8 38))))))),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [33, 40, 43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230029_1062280000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230029_1072080000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230029_10e2080000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230029_1262080000402,
     True.intro⟩

public theorem win_104210209_1060280000042 : Winning 26 0x104210209 0x1060280000042 :=
  nodePacked 17 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 25 29 (.force 27 24 (.force 51 34 (.force 15 39 (.force 10 5 (.fork 11 7 8)))))),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [37, 40, 43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1062280000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1070280000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_10e0280000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1260280000042,
     True.intro⟩

public theorem win_104210209_1062080000042 : Winning 26 0x104210209 0x1062080000042 :=
  nodePacked 17 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 25 29 (.force 27 24 (.force 51 34 (.force 15 39 (.force 10 5 (.fork 11 7 8)))))),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [33, 40, 43, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1062280000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1072080000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_10e2080000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104230209_1262080000042,
     True.intro⟩

public theorem win_104401409_1842080008004 : Winning 26 0x104401409 0x1842080008004 :=
  nodePacked 63 1 false
    [(0x7ffe7bde7bbf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 60 41 (.force 40 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104401409_8001842000008004 : Winning 26 0x104401409 0x8001842000008004 :=
  nodePacked 31 1 false
    [(0x7bde7bde7bbf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184401409_8021842000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184401409_8401842000008004,
     True.intro⟩

public theorem win_104405021_8020842000208000 : Winning 26 0x104405021 0x8020842000208000 :=
  nodePacked 31 1 false
    [(0x73507b9e60172fde, .force 38 50 (.force 25 51 (.force 27 24 (.fork 19 23 28)))),
    (0xc8e00401b880000, .force 48 16 (.force 18 30 (.force 3 33 (.force 1 2 (.fork 9 6 13)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184405021_8021842000208000,
     True.intro⟩

public theorem win_104405021_8021842000200000 : Winning 26 0x104405021 0x8021842000200000 :=
  nodePacked 58 1 false
    [(0x7bde7bdefb9f0bde, .fork 15 10 13),
    (0x2400, .force 4 8 (.force 6 7 (.fork 38 50 54)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym138 (by decide +kernel) (by decide +kernel) win_246010089_1011222000408000,
     True.intro⟩

public theorem win_10440d100_800842002042000 : Winning 26 0x10440d100 0x800842002042000 :=
  nodePacked 49 0 false
    [(0x11, .force 38 50 (.force 6 54 (.force 9 3 (.fork 10 2 11)))),
    (0xf7f07b9ef9b00eee, .force 0 4 (.force 48 16 (.fork 50 38 51))),
    (0xd0040000b0000, .force 0 4 (.force 10 5 (.force 9 11 (.fork 6 2 3))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104480029_8020842000208000 : Winning 26 0x104480029 0x8020842000208000 :=
  nodePacked 31 1 false
    [(0x7fde7bdc3b927fd6, .force 48 16 (.fork 18 30 33)),
    (0x240050000, .force 25 28 (.fork 27 23 24))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184480029_8021842000208000,
     True.intro⟩

public theorem win_104480029_8021842000200000 : Winning 26 0x104480029 0x8021842000200000 :=
  nodePacked 58 1 false
    [(0x6ade79defb977356, .force 15 10 (.force 11 7 (.fork 41 56 60))),
    (0x1100020000000c80, .force 18 30 (.force 17 16 (.fork 51 34 35)))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_500840a00c_b002007001000,
     True.intro⟩

public theorem win_104488009_8000842080200020 : Winning 26 0x104488009 0x8000842080200020 :=
  nodePacked 53 1 false
    [(0x7fde7bdc3b927fd6, .force 48 16 (.fork 18 30 33)),
    (0x1000240050000, .force 11 7 (.fork 41 56 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_104589000_1001000070010001 : Winning 26 0x104589000 0x1001000070010001 :=
  nodePacked 31 1 false
    [(0xeeeefffe03066ffe, .fork 23 21 27),
    (0x8a00000, .force 14 13 (.force 38 50 (.force 6 54 (.force 3 9 (.fork 51 25 35)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184589000_1011000070010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184589000_1101000070010001,
     True.intro⟩

public theorem win_104589000_10010000d0010001 : Winning 26 0x104589000 0x10010000d0010001 :=
  nodePacked 29 1 false
    [(0xeee6ff3e00046ffe, .force 21 23 (.force 25 17 (.force 51 38 (.fork 27 24 39)))),
    (0x8009a20000, .force 14 13 (.force 38 50 (.force 6 54 (.force 3 9 (.fork 51 25 35))))),
    (0x8004002000000, .force 23 21 (.force 63 46 (.force 3 43 (.force 7 11 (.force 52 37 (.force 6 9 (.fork 4 5 36)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_116828008_b000088090001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_116828008_d000088090001,
     True.intro⟩

public theorem win_104589000_1001004050010001 : Winning 26 0x104589000 0x1001004050010001 :=
  nodePacked 63 1 false
    [(0x6eee7fbe23066ffe, .force 31 47 (.fork 23 21 27)),
    (0x8a00000, .force 47 31 (.force 29 46 (.force 42 37 (.force 10 58 (.force 2 62 (.fork 14 6 13)))))),
    (0x800080000000, .force 29 46 (.force 23 21 (.force 3 43 (.force 7 11 (.force 51 35 (.fork 39 27 55))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_16008411001_7320018,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_16008411001_27300018,
     True.intro⟩

public theorem win_104589000_1011000050010001 : Winning 26 0x104589000 0x1011000050010001 :=
  nodePacked 56 1 false
    [(0xeee2fdb609a60776, .force 14 13 (.force 11 41 (.force 3 7 (.force 38 50 (.fork 51 25 35))))),
    (0x20000000888, .force 14 13 (.force 38 50 (.force 51 25 (.force 27 39 (.fork 23 21 31))))),
    (0xc004802006000, .force 23 21 (.force 31 27 (.force 63 47 (.force 11 41 (.fork 3 7 43)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_14028411001_10000007320010,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_14028411001_1007320010,
     True.intro⟩

public theorem win_104589000_1101000050010001 : Winning 26 0x104589000 0x1101000050010001 :=
  nodePacked 52 1 false
    [(0x6eee7bde03066f7e, .force 23 21 (.force 31 27 (.force 37 7 (.fork 47 42 63)))),
    (0x8000842008a00080, .force 14 13 (.force 38 50 (.force 6 54 (.force 3 9 (.fork 51 25 35)))))]
    [29, 31] (by decide +kernel)
    ⟨transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_14008431001_10000027300010,
     transportedSparse sym183 (by decide +kernel) (by decide +kernel) win_14008431001_1027300010,
     True.intro⟩

public theorem win_104640009_842042800100 : Winning 26 0x104640009 0x842042800100 :=
  nodePacked 59 1 false
    [(0xf7fc7bdcb91adef6, .fork 48 16 33),
    (0x1000200010000, .force 1 2 (.fork 41 60 61))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2802205021_124124004020000,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2802205021_24124004020800,
     True.intro⟩

public theorem win_104640009_842042802000 : Winning 26 0x104640009 0x842042802000 :=
  nodePacked 49 1 false
    [(0xf7fc7bdcb91adef6, .fork 48 16 33),
    (0x1000200010000, .force 1 2 (.fork 41 60 61))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2000604829_124024804100000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2000604829_124124004100000,
     True.intro⟩

public theorem win_104640009_2842042800000 : Winning 26 0x104640009 0x2842042800000 :=
  nodePacked 13 1 false
    [(0xf7fc7bde391adef6, .fork 16 31 48),
    (0x1000080010000, .force 1 2 (.fork 41 60 61))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104642009_2842042800100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104642009_802842042800000,
     True.intro⟩

public theorem win_104640009_800842042800000 : Winning 26 0x104640009 0x800842042800000 :=
  nodePacked 8 1 false
    [(0xf7fc7bdcb91adef6, .fork 48 16 33),
    (0x1000200010000, .force 1 2 (.fork 41 60 61))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104640109_800842042802000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104640109_802842042800000,
     True.intro⟩

public theorem win_104640101_800842042002000 : Winning 26 0x104640101 0x800842042002000 :=
  nodePacked 49 1 false
    [(0xf7fc7bde399adefe, .fork 16 31 48),
    (0x1000080010000, .force 4 12 (.force 20 23 (.force 36 52 (.fork 40 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104640101_802842042000000 : Winning 26 0x104640101 0x802842042000000 :=
  nodePacked 13 1 false
    [(0xf7fc7bde399adefe, .fork 16 31 48),
    (0x1000080010000, .force 4 12 (.force 20 23 (.force 36 52 (.fork 40 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104642001_2842042000100 : Winning 26 0x104642001 0x2842042000100 :=
  nodePacked 59 1 false
    [(0xf7fc7bde399adefe, .fork 16 31 48),
    (0x1000080010000, .force 20 23 (.force 60 40 (.force 41 3 (.force 56 11 (.force 57 58 (.force 51 54 (.force 61 1 (.fork 63 55 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104642001_802842042000000 : Winning 26 0x104642001 0x802842042000000 :=
  nodePacked 8 1 false
    [(0xf7fc7bde399adefe, .fork 16 31 48),
    (0x1000080010000, .force 4 12 (.force 20 23 (.force 36 52 (.fork 40 44 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104650001_10520c0020000 : Winning 26 0x104650001 0x10520c0020000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 60 3 (.force 20 23 (.force 28 24 (.force 12 44 (.force 8 4 (.force 11 56 (.force 9 10 (.fork 25 19 57)))))))),
    (0xcffef8de0b98fff0, .force 1 61 (.fork 3 2 60)),
    (0x1000000000000000, .force 1 61 (.force 2 3 (.force 34 50 (.force 35 33 (.force 38 44 (.force 4 55 (.force 6 54 (.force 10 14 (.fork 5 7 15)))))))))]
    [3, 28, 29] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_280e480008_8024211808000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_280e480008_8024211810000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_280e480008_8024211900000,
     True.intro⟩

public theorem win_104682100_802842002010000 : Winning 26 0x104682100 0x802842002010000 :=
  nodePacked 3 0 false
    [(0xf7f07bd0b992def7, .force 18 30 (.force 33 48 (.fork 35 34 51))),
    (0xd000e40040000, .force 41 60 (.force 1 61 (.force 9 5 (.fork 11 10 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104880908_800842082002000 : Winning 26 0x104880908 0x800842082002000 :=
  nodePacked 49 0 false
    [(0x800c088800001651, .force 15 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 17 16 (.fork 33 1 48)))))),
    (0x77f07356797640a6, .force 9 10 (.force 51 35 (.force 48 50 (.force 0 16 (.fork 12 4 6))))),
    (0x1000000018000, .force 63 43 (.force 35 51 (.force 33 34 (.force 1 17 (.force 0 2 (.force 9 10 (.fork 12 4 6)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104880908_802842082000000 : Winning 26 0x104880908 0x802842082000000 :=
  nodePacked 13 0 false
    [(0xf7ed7bde79370037, .force 15 7 (.force 9 10 (.fork 12 6 14))),
    (0x56c0, .force 41 56 (.force 22 60 (.force 18 30 (.force 16 17 (.fork 48 0 33))))),
    (0x10000000408000, .force 63 43 (.force 9 10 (.force 12 6 (.force 0 4 (.fork 1 2 5)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
