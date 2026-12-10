module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_104222409_802842002008002 : Winning 25 0x104222409 0x802842002008002 :=
  nodePacked 8 2 false
    [(0x77fc7bde79dc5af4, .fork 16 31 48),
    (0x1000000010000, .force 12 4 (.fork 9 6 11)),
    (0x8000000000000000, .force 31 16 (.force 12 4 (.fork 9 6 11)))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104222509_802842082008002,
     True.intro⟩

public theorem win_104230029_1062280000402 : Winning 25 0x104230029 0x1062280000402 :=
  nodePacked 45 2 false
    [(0xfff6d0d07bd0fbd4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 25 29 (.force 27 24 (.force 51 34 (.force 15 39 (.force 7 11 (.force 4 6 (.fork 12 8 38))))))),
    (0x8000c00000000, .force 25 29 (.force 24 27 (.force 28 20 (.fork 19 18 22))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1802c88048_802e210000280,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1802c88048_822e010000280,
     True.intro⟩

public theorem win_104230029_1072080000402 : Winning 25 0x104230029 0x1072080000402 :=
  nodePacked 43 2 false
    [(0xfff6d0d07bd0fbd4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 23 63 (.force 25 29 (.force 24 27 (.fork 20 22 28))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2403007201_2445004008500,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2403007201_402445004008100,
     True.intro⟩

public theorem win_104230029_10e2080000402 : Winning 25 0x104230029 0x10e2080000402 :=
  nodePacked 40 2 false
    [(0xfff6d0d07bd0fbd4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 20 60 (.force 25 29 (.fork 24 27 28)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311021_1447080000410,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311021_144e080000410,
     True.intro⟩

public theorem win_104230029_1262080000402 : Winning 25 0x104230029 0x1262080000402 :=
  nodePacked 33 2 false
    [(0xfff6d0d07bdcfbd4, .fork 34 35 51),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304230029_1272080000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304230029_12e2080000402,
     True.intro⟩

public theorem win_104230209_1062280000042 : Winning 25 0x104230209 0x1062280000042 :=
  nodePacked 45 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 25 29 (.force 27 24 (.force 51 34 (.force 15 39 (.force 10 5 (.fork 11 7 8)))))),
    (0x8000c00000000, .force 25 29 (.force 24 27 (.force 28 20 (.fork 19 18 22))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1802c88028_802e210000480,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1802c88028_822e010000480,
     True.intro⟩

public theorem win_104230209_1070280000042 : Winning 25 0x104230209 0x1070280000042 :=
  nodePacked 43 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 25 29 (.force 24 27 (.force 23 63 (.fork 20 22 28))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200284e028_20840444010c0,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200284e028_420800444010c0,
     True.intro⟩

public theorem win_104230209_1072080000042 : Winning 25 0x104230209 0x1072080000042 :=
  nodePacked 43 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 25 29 (.force 24 27 (.force 23 63 (.fork 20 22 28))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200284e028_20840444010c0,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200284e028_42084044401080,
     True.intro⟩

public theorem win_104230209_10e0280000042 : Winning 25 0x104230209 0x10e0280000042 :=
  nodePacked 40 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 20 60 (.force 25 29 (.fork 24 27 28)))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311041_1447080000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311041_144d080000210,
     True.intro⟩

public theorem win_104230209_10e2080000042 : Winning 25 0x104230209 0x10e2080000042 :=
  nodePacked 40 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0x8000c000c0000, .force 20 60 (.force 25 29 (.fork 24 27 28)))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311041_1447080000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_504311041_144e080000210,
     True.intro⟩

public theorem win_104230209_1260280000042 : Winning 25 0x104230209 0x1260280000042 :=
  nodePacked 37 2 false
    [(0xfff6d0d07bd0fdb4, .force 19 18 (.fork 51 34 35)),
    (0xc0000, .force 5 53 (.force 15 10 (.force 51 34 (.force 27 39 (.fork 25 24 29))))),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104230209_1270280000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104230209_12e0280000042,
     True.intro⟩

public theorem win_104230209_1262080000042 : Winning 25 0x104230209 0x1262080000042 :=
  nodePacked 33 2 false
    [(0xfff6d0d07bdcfdb4, .fork 34 35 51),
    (0x8000c00000000, .force 19 18 (.force 25 29 (.force 24 27 (.fork 28 20 22))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304230209_1272080000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304230209_12e2080000042,
     True.intro⟩

public theorem win_104640109_800842042802000 : Winning 25 0x104640109 0x800842042802000 :=
  nodePacked 49 1 false
    [(0xf7fc7bde391adef6, .fork 16 31 48),
    (0x1000080010000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_104640109_802842042800000 : Winning 25 0x104640109 0x802842042800000 :=
  nodePacked 13 1 false
    [(0xf7fc7bdcb91adef6, .fork 48 16 33),
    (0x1000200010000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_104642009_2842042800100 : Winning 25 0x104642009 0x2842042800100 :=
  nodePacked 59 1 false
    [(0xf7fc7bde391adef6, .fork 16 31 48),
    (0x1000080010000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_104642009_802842042800000 : Winning 25 0x104642009 0x802842042800000 :=
  nodePacked 8 1 false
    [(0xf7fc7bdcb91adef6, .fork 48 16 33),
    (0x1000200010000, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_104780101_1842002812000 : Winning 25 0x104780101 0x1842002812000 :=
  nodePacked 49 1 false
    [(0xeeec0acee906ceee, .force 40 60 (.force 36 44 (.fork 4 12 52))),
    (0x1000001010, .force 18 30 (.force 60 40 (.force 41 3 (.force 56 11 (.force 61 1 (.force 57 53 (.force 51 54 (.force 59 58 (.fork 63 55 62))))))))),
    (0x1100710010000000, .force 4 12 (.force 38 55 (.force 14 50 (.force 6 54 (.force 10 2 (.fork 5 7 15)))))),
    (0x10000000000000, .force 4 12 (.force 38 55 (.force 54 6 (.force 60 40 (.force 51 57 (.fork 3 35 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104780101_3842002810000 : Winning 25 0x104780101 0x3842002810000 :=
  nodePacked 13 1 false
    [(0xeee06a8ef906ceee, .force 4 12 (.force 36 52 (.fork 40 44 60))),
    (0x110105000001010, .force 60 40 (.force 41 3 (.force 61 1 (.force 45 29 (.fork 30 15 18))))),
    (0x1000010000000000, .force 4 12 (.force 18 30 (.force 38 55 (.force 50 14 (.force 34 2 (.force 51 17 (.fork 35 3 33)))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104782101_7842002810000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_104782101_b842002810000,
     True.intro⟩

public theorem win_104e08108_800842002142000 : Winning 25 0x104e08108 0x800842002142000 :=
  nodePacked 49 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 0 48 (.force 2 1 (.force 4 12 (.force 38 55 (.force 6 54 (.fork 10 5 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e08108_802842002140000 : Winning 25 0x104e08108 0x802842002140000 :=
  nodePacked 13 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 12 14 (.fork 0 4 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e0a008_2842002140100 : Winning 25 0x104e0a008 0x2842002140100 :=
  nodePacked 59 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 0 48 (.force 1 2 (.fork 5 9 10))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e0a008_802842002140000 : Winning 25 0x104e0a008 0x802842002140000 :=
  nodePacked 8 0 false
    [(0xe6fd79def90b5677, .force 11 7 (.fork 41 56 60)),
    (0x1100020000000880, .force 16 31 (.force 12 14 (.fork 0 4 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10628008c_4010842080408000 : Winning 25 0x10628008c 0x4010842080408000 :=
  nodePacked 63 0 false
    [(0x3767735679177f73, .force 51 35 (.force 55 59 (.fork 23 39 43))),
    (0x888088800800000, .force 0 1 (.force 16 48 (.fork 17 18 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10628800c_c000842080400080 : Winning 25 0x10628800c 0xc000842080400080 :=
  nodePacked 52 0 false
    [(0xfe77b5670977f73, .force 27 24 (.fork 51 35 39)),
    (0x8008809000000, .force 0 1 (.force 16 48 (.fork 17 18 29)))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006080400813_b110020004210000,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006080400813_7110020004210000,
     True.intro⟩

public theorem win_10628800c_d000842080400000 : Winning 25 0x10628800c 0xd000842080400000 :=
  nodePacked 61 0 false
    [(0x10020000000003, .force 7 11 (.force 27 24 (.fork 51 35 39))),
    (0xfef79de79977f70, .fork 1 0 41)]
    [7] (by decide +kernel)
    ⟨transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_1004248501001_104822b000008000,
     True.intro⟩

public theorem win_10628800c_e000842080400000 : Winning 25 0x10628800c 0xe000842080400000 :=
  nodePacked 60 0 false
    [(0xfe77b5670977f73, .force 27 24 (.fork 51 35 39)),
    (0x18008809000000, .force 7 11 (.force 0 1 (.force 16 48 (.fork 17 18 29))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1000882609800_1110124014004000,
     True.intro⟩

public theorem win_106781000_9040011810001 : Winning 25 0x106781000 0x9040011810001 :=
  nodePacked 49 1 false
    [(0xff04bb0ae804cf4e, .force 37 13 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xb040f4000000b0, .force 17 29 (.force 1 33 (.force 41 61 (.force 9 57 (.fork 3 6 60))))),
    (0x2000, .force 17 29 (.force 1 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 52 7 (.force 4 36 (.fork 55 38 54)))))))),
    (0x40000000000000, .force 17 29 (.force 1 33 (.force 41 61 (.force 13 37 (.fork 9 5 57)))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1000886620800_80040280d8008,
     True.intro⟩

public theorem win_107680004_1000018150009 : Winning 25 0x107680004 0x1000018150009 :=
  nodePacked 33 1 false
    [(0x2802020022002, .force 34 35 (.force 42 62 (.force 38 46 (.force 6 54 (.fork 14 10 50))))),
    (0xaffc7adcc080dff0, .force 42 62 (.force 37 47 (.force 49 13 (.fork 17 1 29)))),
    (0x4000040000000000, .force 17 29 (.force 1 49 (.force 35 34 (.force 41 61 (.force 38 44 (.force 6 54 (.fork 14 10 50)))))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_307680004_1010018150009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_307680004_1001000018150009,
     True.intro⟩

public theorem win_107680004_1010018110009 : Winning 25 0x107680004 0x1010018110009 :=
  nodePacked 60 1 false
    [(0xadb2beba0080adb2, .force 18 30 (.force 50 34 (.force 38 14 (.force 54 6 (.fork 51 12 57))))),
    (0x244404080005240, .force 29 17 (.force 62 42 (.force 61 63 (.force 45 13 (.fork 30 15 18))))),
    (0x8000020020000, .force 42 62 (.force 10 58 (.force 14 6 (.force 50 38 (.fork 18 30 34))))),
    (0x440000000, .force 42 62 (.force 8 59 (.force 37 47 (.force 13 49 (.force 5 53 (.force 9 1 (.fork 10 11 58))))))),
    (0x4000000000000000, .force 18 30 (.force 50 34 (.force 14 38 (.force 10 6 (.force 42 58 (.force 8 59 (.force 37 47 (.force 53 5 (.force 49 13 (.force 57 61 (.fork 9 11 41)))))))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1000886620800_80002280d8008,
     True.intro⟩

public theorem win_107680004_1040018110009 : Winning 25 0x107680004 0x1040018110009 :=
  nodePacked 40 1 false
    [(0xbee2a8a20080b6e2, .force 18 30 (.force 50 34 (.force 38 14 (.force 44 36 (.force 41 35 (.fork 56 8 11)))))),
    (0x10, .force 18 30 (.force 36 44 (.force 50 34 (.force 38 14 (.force 37 39 (.force 7 52 (.force 49 13 (.force 53 5 (.force 57 61 (.force 54 6 (.fork 51 12 60))))))))))),
    (0x100020000000900, .force 18 30 (.force 36 44 (.force 50 34 (.force 38 14 (.force 6 54 (.force 4 55 (.force 37 39 (.fork 7 5 52)))))))),
    (0x401c505cc0004000, .force 56 8 (.force 41 11 (.force 1 61 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33))))))),
    (0x20020000, .force 44 36 (.force 56 8 (.force 41 11 (.force 1 61 (.force 38 35 (.force 6 54 (.fork 14 10 50)))))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516640100_10400410b1001,
     True.intro⟩

public theorem win_107680004_1001000018110009 : Winning 25 0x107680004 0x1001000018110009 :=
  nodePacked 40 1 false
    [(0x6eeeaece082fee2, .force 44 36 (.force 42 62 (.fork 8 56 59))),
    (0xa800001200000110, .force 18 30 (.force 50 34 (.force 38 14 (.force 62 42 (.fork 54 6 58))))),
    (0x4010040000000000, .force 56 8 (.force 18 30 (.force 41 11 (.force 34 50 (.force 35 33 (.fork 44 36 38))))))]
    [18, 44, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516640100_90000410b1001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516640100_90008400b1001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516640100_d0000400b1001,
     True.intro⟩

public theorem win_10c061808_b020400410001 : Winning 25 0x10c061808 0xb020400410001 :=
  nodePacked 50 1 false
    [(0xffe0fd9af3b80776, .force 15 7 (.fork 14 13 38)),
    (0x1000600000e080, .force 43 59 (.force 63 23 (.force 25 24 (.fork 29 21 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c061808_d020400410001 : Winning 25 0x10c061808 0xd020400410001 :=
  nodePacked 49 1 false
    [(0x77f0b5fac008e7f6, .force 25 24 (.force 43 59 (.force 63 23 (.fork 29 21 46)))),
    (0x8800480033b00000, .force 1 33 (.force 15 7 (.force 13 14 (.fork 9 5 6))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c208128_800842002002801 : Winning 25 0x10c208128 0x800842002002801 :=
  nodePacked 49 1 false
    [(0xf7f57b56715656d6, .force 31 16 (.force 19 23 (.fork 51 35 39))),
    (0x80810000, .force 51 39 (.force 48 50 (.force 33 18 (.fork 35 19 34)))),
    (0x80000, .force 16 31 (.force 51 39 (.force 48 50 (.force 33 18 (.force 1 17 (.force 41 61 (.force 22 60 (.force 20 23 (.force 24 28 (.force 40 56 (.fork 36 12 44))))))))))),
    (0x8008800000000, .force 31 16 (.force 23 19 (.force 22 20 (.force 60 41 (.fork 30 18 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c208128_800842002080801 : Winning 25 0x10c208128 0x800842002080801 :=
  nodePacked 22 1 false
    [(0xe7fd59deb19056d6, .force 30 18 (.fork 60 41 45)),
    (0x1000220000030000, .force 18 30 (.force 33 48 (.force 34 35 (.force 50 2 (.force 38 14 (.force 4 55 (.fork 6 7 54))))))),
    (0x40040000, .force 23 20 (.force 39 51 (.force 55 7 (.force 38 4 (.force 6 54 (.force 12 9 (.fork 14 13 50)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c608128_800842002082801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c608128_802842002080801,
     True.intro⟩

public theorem win_10c208128_802842002000801 : Winning 25 0x10c208128 0x802842002000801 :=
  nodePacked 13 1 false
    [(0x5242, .force 31 16 (.force 19 23 (.fork 51 35 39))),
    (0xf7fd7bdef1df0494, .force 12 14 (.fork 9 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_116828008_b000088090001 : Winning 25 0x116828008 0xb000088090001 :=
  nodePacked 50 1 false
    [(0xeff0ddfe01007ff6, .force 21 29 (.force 22 20 (.force 60 41 (.fork 30 18 45)))),
    (0x1000220040540000, .force 14 38 (.force 12 13 (.force 63 43 (.fork 29 21 46)))),
    (0x20200000, .force 11 7 (.force 14 38 (.force 12 13 (.force 41 56 (.fork 60 22 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_116828008_d000088090001 : Winning 25 0x116828008 0xd000088090001 :=
  nodePacked 49 1 false
    [(0xeee0fdfe41047776, .force 21 29 (.force 11 7 (.force 41 56 (.fork 22 20 60)))),
    (0x1110020020700880, .force 13 37 (.force 12 14 (.force 9 6 (.fork 1 5 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11e208080_8000842081400004 : Winning 25 0x11e208080 0x8000842081400004 :=
  nodePacked 62 0 false
    [(0x20000001, .force 3 11 (.force 51 39 (.force 35 19 (.force 33 34 (.force 48 18 (.force 50 49 (.fork 38 12 14))))))),
    (0x3ff7590040957772, .force 3 11 (.force 51 39 (.force 35 19 (.force 34 33 (.fork 17 0 29))))),
    (0x220000000808, .force 51 39 (.force 17 29 (.force 0 34 (.force 48 16 (.force 50 49 (.fork 38 12 14)))))),
    (0x800de000a0000, .force 11 3 (.force 41 56 (.force 9 57 (.force 1 61 (.force 5 13 (.fork 10 0 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11e208080_c000842081400000 : Winning 25 0x11e208080 0xc000842081400000 :=
  nodePacked 2 0 false
    [(0x40002080b, .force 51 39 (.force 38 12 (.force 4 55 (.force 6 5 (.fork 14 10 50))))),
    (0xff73b5a409d6770, .force 3 11 (.force 0 1 (.force 17 29 (.fork 51 34 39)))),
    (0x8408020001000, .force 3 11 (.force 0 1 (.force 10 5 (.force 14 6 (.force 48 16 (.force 18 33 (.fork 50 34 38)))))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11e208084_d000842081400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11e208084_e000842081400000,
     True.intro⟩

public theorem win_182748000_1002040891001 : Winning 25 0x182748000 0x1002040891001 :=
  nodePacked 41 1 false
    [(0xe000800000000006, .force 9 57 (.force 3 60 (.force 11 7 (.force 8 10 (.force 42 59 (.force 56 26 (.fork 40 24 43))))))),
    (0xffe7dce3c026ee0, .force 61 1 (.force 63 47 (.fork 60 3 62))),
    (0x1000000000000000, .force 29 17 (.force 47 63 (.force 61 1 (.force 45 13 (.force 44 46 (.force 36 40 (.force 38 35 (.fork 4 52 55))))))))]
    [3, 4, 8, 24, 36] (by decide +kernel)
    ⟨moveForcesPacked 9 57 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 47 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_12ae180400041_8040811a00219008))),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c641000_80040c108000d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c641000_80040c108000b,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c641000_80040c10a0009,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_281c641000_80044c1080009,
     True.intro⟩

public theorem win_182d80008_8001000018250001 : Winning 25 0x182d80008 0x8001000018250001 :=
  nodePacked 42 1 false
    [(0x6956e9b66502eda6, .force 51 35 (.force 12 38 (.force 9 6 (.fork 41 57 60)))),
    (0x280004000000250, .force 37 47 (.force 41 60 (.force 33 45 (.fork 35 34 51)))),
    (0x1000, .force 35 51 (.force 41 60 (.force 44 38 (.fork 40 36 43)))),
    (0x8000800000000, .force 37 47 (.force 41 60 (.force 52 7 (.force 36 4 (.fork 40 43 44))))),
    (0x1000120000000000, .force 37 47 (.force 51 35 (.force 52 7 (.force 36 4 (.fork 38 12 39)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20814b10001_10480000814a0008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20814b10001_12080000814a0008,
     True.intro⟩

public theorem win_184400069_8021842000208000 : Winning 25 0x184400069 0x8021842000208000 :=
  nodePacked 58 1 false
    [(0x7bde7bde7b9f6c06, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 2 1 (.force 14 10 (.fork 38 50 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184400069_8401842000208000 : Winning 25 0x184400069 0x8401842000208000 :=
  nodePacked 53 1 false
    [(0x7bde7bde7b9f6c06, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 2 1 (.force 14 10 (.fork 38 50 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184401409_8021842000008004 : Winning 25 0x184401409 0x8021842000008004 :=
  nodePacked 58 1 false
    [(0x7bde7bde7b9f6082, .force 8 4 (.fork 9 6 11)),
    (0xb70, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_14004c01007_b0000e0000200048,
     True.intro⟩

public theorem win_184401409_8401842000008004 : Winning 25 0x184401409 0x8401842000008004 :=
  nodePacked 53 1 false
    [(0x7bde7bde7bbf60a2, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184405021_8021842000208000 : Winning 25 0x184405021 0x8021842000208000 :=
  nodePacked 58 1 false
    [(0x7b007b9e7b9f2e0e, .force 38 50 (.force 6 54 (.fork 4 7 8))),
    (0xde0040000001d0, .force 30 18 (.force 46 62 (.force 28 29 (.force 60 44 (.force 20 40 (.force 24 16 (.fork 25 19 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184480029_8021842000208000 : Winning 25 0x184480029 0x8021842000208000 :=
  nodePacked 58 1 false
    [(0x7bde7bde60177fd6, .force 27 23 (.fork 25 24 28)),
    (0x1b800000, .force 18 30 (.force 17 16 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184589000_1011000070010001 : Winning 25 0x184589000 0x1011000070010001 :=
  nodePacked 56 1 false
    [(0xeeeefffe03066ffe, .fork 23 21 27),
    (0x8a00000, .force 11 41 (.force 14 13 (.force 38 50 (.force 3 7 (.fork 51 25 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184589000_1101000070010001 : Winning 25 0x184589000 0x1101000070010001 :=
  nodePacked 52 1 false
    [(0xeeeefffe03066ffe, .fork 23 21 27),
    (0x8a00000, .force 37 7 (.fork 47 42 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400029_8021842010200000 : Winning 25 0x186400029 0x8021842010200000 :=
  nodePacked 58 1 false
    [(0x1200020000002206, .force 15 10 (.force 27 24 (.force 19 23 (.fork 51 35 39)))),
    (0x69de79de699fddd0, .force 1 2 (.force 9 13 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400821_8021842000208000 : Winning 25 0x186400821 0x8021842000208000 :=
  nodePacked 58 1 false
    [(0x7bde7bde099377de, .force 28 19 (.fork 30 18 29)),
    (0x700c0000, .force 56 41 (.force 59 57 (.fork 27 24 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_186541000_b000051010001 : Winning 25 0x186541000 0xb000051010001 :=
  nodePacked 50 1 false
    [(0x7ff03fba08080ffe, .force 14 38 (.force 15 13 (.force 63 47 (.force 21 23 (.fork 29 17 46))))),
    (0x80000002a000, .force 34 2 (.force 38 14 (.force 6 54 (.force 46 42 (.force 23 21 (.force 63 29 (.fork 3 9 43))))))),
    (0x4000, .force 34 2 (.force 21 23 (.force 29 17 (.force 46 63 (.force 42 38 (.force 59 8 (.force 33 35 (.force 37 47 (.force 41 45 (.force 56 11 (.fork 58 10 57))))))))))),
    (0x400020a00000, .force 14 38 (.force 15 13 (.force 47 63 (.force 42 37 (.fork 2 34 62))))),
    (0x4000000000, .force 21 23 (.force 2 34 (.force 17 29 (.force 42 62 (.force 10 58 (.force 14 6 (.force 15 13 (.fork 47 37 63)))))))),
    (0x8000000000000000, .force 14 38 (.force 15 13 (.force 21 23 (.force 2 34 (.force 17 29 (.force 10 6 (.fork 42 58 62)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym149 (by decide +kernel) (by decide +kernel) win_100042408002b_20002002272004,
     True.intro⟩

public theorem win_186620002_1040820090009 : Winning 25 0x186620002 0x1040820090009 :=
  nodePacked 51 2 false
    [(0xddd4d9d4599059d4, .force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37)))),
    (0x20002000048420, .force 33 49 (.force 41 61 (.force 57 9 (.force 54 60 (.fork 38 6 12))))),
    (0x2200220000002200, .force 20 23 (.force 24 27 (.force 38 12 (.force 6 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))),
    (0x2000200000000, .force 18 30 (.force 41 61 (.force 57 9 (.force 54 60 (.fork 38 6 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186620002_9040020090009 : Winning 25 0x186620002 0x9040020090009 :=
  nodePacked 35 2 false
    [(0xfff0fbf05994fff4, .fork 33 34 49),
    (0x200000000, .force 18 30 (.force 24 27 (.force 41 61 (.force 44 38 (.force 40 36 (.fork 56 8 11)))))),
    (0x4000400000000, .force 49 33 (.force 18 30 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_916640004_d020040090009,
     True.intro⟩

public theorem win_186620800_10000200d8009 : Winning 25 0x186620800 0x10000200d8009 :=
  nodePacked 33 1 false
    [(0xdef0fdf4599073d4, .force 1 49 (.fork 41 56 61)),
    (0x108020000000000, .force 35 34 (.force 27 24 (.force 43 59 (.force 47 39 (.force 37 42 (.fork 49 1 13)))))),
    (0x2006000000000000, .force 24 27 (.force 56 41 (.force 8 40 (.force 42 59 (.fork 10 9 58)))))]
    [1, 5, 10, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620800_10000200d800b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620800_10000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620800_10000200d8409,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_386620800_10008200d8009,
     True.intro⟩

public theorem win_186620800_10000200d8021 : Winning 25 0x186620800 0x10000200d8021 :=
  nodePacked 10 1 false
    [(0xf3fef3ec408062d6, .force 27 24 (.force 59 43 (.fork 42 8 58))),
    (0xc000c1019101100, .force 41 56 (.force 1 61 (.force 33 49 (.force 35 34 (.force 38 44 (.force 6 54 (.fork 14 2 50)))))))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620c00_10000200d8029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620c00_10002200d8021,
     True.intro⟩

public theorem win_186620800_10000200d8401 : Winning 25 0x186620800 0x10000200d8401 :=
  nodePacked 5 1 false
    [(0x3310220000002202, .force 37 53 (.force 42 47 (.force 59 8 (.fork 27 24 43)))),
    (0xcceeddfc599051d4, .force 41 56 (.force 1 61 (.fork 9 13 57)))]
    [3, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620820_10000200d8409,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620820_10002200d8401,
     True.intro⟩

public theorem win_186620800_10002200d8001 : Winning 25 0x186620800 0x10002200d8001 :=
  nodePacked 3 1 false
    [(0xeefefdfc599073d6, .fork 41 56 60),
    (0x1100020000000000, .force 27 24 (.force 43 59 (.fork 23 20 63)))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620808_10002200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186620808_10002200d8401,
     True.intro⟩

public theorem win_186620800_1010000200d8001 : Winning 25 0x186620800 0x1010000200d8001 :=
  nodePacked 37 1 false
    [(0xe0ee7bdc599070d6, .force 42 47 (.force 8 59 (.fork 10 9 58))),
    (0x1c00840000000100, .force 52 7 (.force 20 23 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0x200000000000600, .force 5 53 (.force 42 47 (.force 59 8 (.fork 27 24 43))))]
    [3, 5, 33, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010000200d8009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010000200d8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1010002200d8001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2186620800_1110000200d8001,
     True.intro⟩

public theorem win_186640100_10000410b1001 : Winning 25 0x186640100 0x10000410b1001 :=
  nodePacked 36 1 false
    [(0xf7e67bca3800ee6e, .force 20 23 (.force 42 59 (.force 37 47 (.fork 52 4 7)))),
    (0x10802000800090, .force 40 44 (.force 42 59 (.force 10 58 (.force 41 43 (.fork 11 9 56))))),
    (0x800040000000000, .force 20 23 (.force 4 52 (.force 44 40 (.force 38 55 (.force 41 35 (.force 9 57 (.fork 11 10 56)))))))]
    [20, 34, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_387600004_1000018170009,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_387600004_1010018150009,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_387600004_1001000018150009,
     True.intro⟩

public theorem win_186640100_10004400b1001 : Winning 25 0x186640100 0x10004400b1001 :=
  nodePacked 51 1 false
    [(0x77763b2a30906efe, .force 59 42 (.force 63 55 (.force 15 47 (.fork 27 24 39)))),
    (0x8080c4d000008000, .force 24 27 (.force 56 40 (.force 41 11 (.force 57 9 (.fork 60 3 54))))),
    (0x8000000, .force 20 23 (.force 42 59 (.force 37 47 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))))),
    (0x800000000000000, .force 20 23 (.force 24 27 (.force 40 56 (.force 36 44 (.force 52 4 (.force 37 7 (.force 5 53 (.force 13 49 (.force 1 9 (.force 42 47 (.fork 41 43 61)))))))))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000816620800_80002280d8008,
     True.intro⟩

public theorem win_186640100_90000400b1001 : Winning 25 0x186640100 0x90000400b1001 :=
  nodePacked 34 1 false
    [(0xc080001200000006, .force 24 27 (.force 56 40 (.force 41 11 (.force 59 42 (.fork 57 9 58))))),
    (0x3770fbe03890eef8, .force 35 33 (.force 42 59 (.fork 2 50 62))),
    (0x802040000000000, .force 50 2 (.force 24 27 (.force 38 14 (.force 40 56 (.force 44 36 (.fork 35 33 41))))))]
    [24, 35, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_586640100_90000410b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_586640100_90008400b1001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_586640100_d0000400b1001,
     True.intro⟩

public theorem win_186720000_1000038818001 : Winning 25 0x186720000 0x1000038818001 :=
  nodePacked 38 1 false
    [(0xff26ff0e400c6b0e, .force 6 54 (.force 4 55 (.force 52 36 (.fork 7 5 37)))),
    (0x40001000000010, .force 18 30 (.force 50 14 (.force 34 2 (.force 35 33 (.force 41 44 (.force 57 9 (.force 56 11 (.force 59 58 (.fork 42 8 46))))))))),
    (0x9000a0000000c0, .force 51 12 (.force 14 50 (.force 30 18 (.force 46 62 (.force 34 42 (.force 35 33 (.force 3 19 (.fork 41 44 60)))))))),
    (0x1001000, .force 6 54 (.force 4 55 (.force 14 50 (.force 7 5 (.force 10 2 (.fork 52 36 37))))))]
    [5, 10, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2816e40000_80000c1181048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2816e40000_80000c1181208,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2816e40000_90000c1181008,
     True.intro⟩

end TicTacToe.Qubic
