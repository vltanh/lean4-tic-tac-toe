module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_104581008_1010011010101 : Winning 26 0x104581008 0x1010011010101 :=
  nodePacked 56 1 false
    [(0xeefefcfeeaa6e6f6, .fork 41 11 60),
    (0x1000020000000800, .force 51 35 (.force 38 25 (.fork 6 9 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104581008_101000011010101 : Winning 26 0x104581008 0x101000011010101 :=
  nodePacked 40 1 false
    [(0xeea6feb6e8a6e0b6, .force 6 9 (.force 38 54 (.fork 51 25 35))),
    (0x40000002000e40, .force 44 36 (.force 35 51 (.fork 41 38 60))),
    (0x18004800000000, .force 60 41 (.force 9 6 (.force 30 18 (.force 15 45 (.force 23 21 (.force 31 27 (.fork 63 43 47)))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516021008_d0000000d0005,
     True.intro⟩

public theorem win_105481008_1001000010110101 : Winning 26 0x105481008 0x1001000010110101 :=
  nodePacked 40 1 false
    [(0xeee6feb6e0a6eef6, .force 25 27 (.fork 51 35 38)),
    (0xa000000, .force 6 9 (.force 44 36 (.force 38 54 (.fork 35 41 51)))),
    (0x8000800000000, .force 6 9 (.force 30 18 (.force 27 25 (.force 23 31 (.force 36 44 (.force 63 43 (.force 46 29 (.force 14 62 (.fork 38 50 54))))))))),
    (0x4000000000, .force 9 6 (.force 25 27 (.force 41 57 (.force 42 43 (.force 37 47 (.force 33 45 (.fork 35 34 51)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516041008_b0000000b0005,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_516041008_d0000000b0005,
     True.intro⟩

public theorem win_105600101_1842002012000 : Winning 26 0x105600101 0x1842002012000 :=
  nodePacked 49 1 false
    [(0xeefc7adef80edefe, .force 20 23 (.fork 40 56 60)),
    (0x1100010000900000, .force 4 12 (.force 18 30 (.force 38 55 (.force 14 50 (.force 6 54 (.force 10 2 (.fork 5 7 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_105600101_3842002010000 : Winning 26 0x105600101 0x3842002010000 :=
  nodePacked 13 1 false
    [(0xeef07adef80edefe, .force 20 23 (.fork 40 56 60)),
    (0x1100010000900000, .force 4 12 (.force 18 30 (.force 38 55 (.force 6 54 (.force 50 14 (.force 2 34 (.force 1 3 (.fork 5 7 9))))))))]
    [50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_105602101_7842002010000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_105602101_b842002010000,
     True.intro⟩

public theorem win_106081408_9000000070041 : Winning 26 0x106081408 0x9000000070041 :=
  nodePacked 34 1 false
    [(0x7bf0b3ba4060ebb6, .force 27 24 (.force 23 31 (.force 42 58 (.force 63 43 (.fork 46 29 38))))),
    (0xb1900000, .force 35 33 (.force 42 58 (.force 8 59 (.force 9 11 (.force 38 46 (.fork 41 44 57)))))),
    (0x84004c4008000000, .force 22 28 (.force 33 35 (.force 41 60 (.force 37 45 (.force 11 56 (.force 52 7 (.fork 9 8 57)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_506081408_b000000070041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_506081408_d000000070041,
     True.intro⟩

public theorem win_106081408_9000000070201 : Winning 26 0x106081408 0x9000000070201 :=
  nodePacked 34 1 false
    [(0x7bd0b3ba5070e9f6, .force 42 58 (.force 46 38 (.force 63 29 (.force 23 43 (.fork 27 24 31))))),
    (0x40a9800000, .force 33 35 (.force 42 58 (.force 37 47 (.force 41 45 (.fork 22 28 60))))),
    (0x84204c0000000000, .force 28 22 (.force 35 33 (.force 44 60 (.force 40 36 (.force 41 38 (.force 56 11 (.fork 24 8 27)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_506081408_b000000070201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_506081408_d000000070201,
     True.intro⟩

public theorem win_106281008_9020080410001 : Winning 26 0x106281008 0x9020080410001 :=
  nodePacked 14 1 false
    [(0x60804040000262, .force 15 13 (.force 11 7 (.force 27 24 (.force 43 59 (.force 63 23 (.fork 29 17 46)))))),
    (0x7f907d1e01940d94, .force 17 29 (.force 9 6 (.force 13 15 (.force 5 1 (.fork 37 49 53))))),
    (0x200a01800a000, .force 50 38 (.force 6 9 (.force 10 2 (.force 58 42 (.force 62 54 (.force 46 30 (.fork 29 17 63))))))),
    (0x8000000020000000, .force 6 9 (.force 10 2 (.force 15 13 (.force 11 7 (.force 27 24 (.force 59 43 (.fork 42 8 58)))))))]
    [17, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106285008_9020080430001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106285008_d020080410001,
     True.intro⟩

public theorem win_106400441_842000201028 : Winning 26 0x106400441 0x842000201028 :=
  nodePacked 53 1 false
    [(0xff9b7b9ef99fab92, .force 38 54 (.fork 14 2 50)),
    (0x44004000004004, .force 16 48 (.force 24 27 (.fork 28 19 20)))]
    [] (by decide +kernel)
    True.intro

public theorem win_106408402_842000202220 : Winning 26 0x106408402 0x842000202220 :=
  nodePacked 53 0 false
    [(0x45000000005044, .force 27 24 (.force 19 28 (.force 51 39 (.force 30 18 (.force 60 45 (.fork 3 35 41)))))),
    (0x7f927306f09f0998, .force 27 24 (.force 51 39 (.force 38 12 (.force 6 54 (.fork 14 2 50))))),
    (0x808d809000000, .force 19 28 (.force 18 30 (.force 16 17 (.force 0 48 (.force 3 2 (.force 11 7 (.fork 41 56 60)))))))]
    [0, 63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006240200804_104020404440008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1006240200804_1104020404440000,
     True.intro⟩

public theorem win_106408402_20842000002220 : Winning 26 0x106408402 0x20842000002220 :=
  nodePacked 21 0 false
    [(0xffdf7bde600659dd, .force 16 31 (.force 20 23 (.fork 24 27 28))),
    (0x99990000, .force 41 61 (.force 11 56 (.fork 3 7 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_106410021_8021842000200000 : Winning 26 0x106410021 0x8021842000200000 :=
  nodePacked 58 1 false
    [(0x8ce08ce40860cce, .force 24 27 (.fork 28 19 20)),
    (0x7310731029107310, .force 18 30 (.fork 19 28 17)),
    (0x80080000, .force 15 10 (.force 30 18 (.force 60 45 (.force 40 20 (.force 44 36 (.force 12 28 (.force 4 8 (.force 6 7 (.fork 3 9 41))))))))),
    (0x10000000, .force 15 10 (.force 27 24 (.force 51 39 (.force 34 17 (.force 35 33 (.force 3 19 (.force 1 2 (.force 9 13 (.fork 12 6 38)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_14004c00007_b0000e0000200008,
     True.intro⟩

public theorem win_106811008_8000842088080000 : Winning 26 0x106811008 0x8000842088080000 :=
  nodePacked 15 0 false
    [(0x7ff37b9e71560ff6, .force 14 13 (.fork 38 50 51)),
    (0xc004000206000, .force 0 48 (.force 4 8 (.force 5 10 (.fork 6 7 9))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106819008_8000842088080001,
     True.intro⟩

public theorem win_106a08080_8000842080400004 : Winning 26 0x106a08080 0x8000842080400004 :=
  nodePacked 62 0 false
    [(0x3f777b5e701f7f7b, .force 27 24 (.fork 39 51 55)),
    (0x88008009000000, .force 11 3 (.force 41 56 (.force 1 61 (.force 9 57 (.force 5 13 (.fork 10 0 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106a08080_c000842080400000 : Winning 26 0x106a08080 0xc000842080400000 :=
  nodePacked 2 0 false
    [(0xf777b5e701f7f7b, .force 27 24 (.fork 39 51 55)),
    (0x88008009000000, .force 3 11 (.force 0 1 (.force 10 5 (.force 14 6 (.force 48 16 (.force 18 33 (.fork 50 34 38)))))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106a08084_d000842080400000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_106a08084_e000842080400000,
     True.intro⟩

public theorem win_10c008109_8000d0002010800 : Winning 26 0x10c008109 0x8000d0002010800 :=
  nodePacked 41 1 false
    [(0xe7fef0dcb1ba76f6, .force 22 60 (.force 18 30 (.fork 48 33 37))),
    (0x1001002240440000, .force 10 5 (.force 2 1 (.force 12 4 (.fork 6 9 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c008109_8000e0002010800 : Winning 26 0x10c008109 0x8000e0002010800 :=
  nodePacked 40 1 false
    [(0xf0fee0eef0fe64e6, .force 12 4 (.force 24 56 (.fork 36 44 48))),
    (0x501101001001010, .force 51 39 (.force 35 19 (.fork 34 17 33)))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544009005_4000444000414040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544009005_4040444000414000,
     True.intro⟩

public theorem win_10c00a801_802842002000008 : Winning 26 0x10c00a801 0x802842002000008 :=
  nodePacked 8 1 false
    [(0xf7fd7bdef1ff06e6, .fork 12 4 14),
    (0x5010, .fork 10 5 9)]
    [] (by decide +kernel)
    True.intro

public theorem win_10e009001_1064001000500 : Winning 26 0x10e009001 0x1064001000500 :=
  nodePacked 40 1 false
    [(0xeff0a82ae0ef60fe, .force 44 36 (.force 39 51 (.fork 60 20 28))),
    (0x100000, .force 44 36 (.force 14 13 (.force 28 60 (.force 22 19 (.force 30 18 (.force 29 31 (.fork 46 62 63))))))),
    (0x10000000, .force 20 60 (.force 51 39 (.force 34 17 (.force 35 33 (.force 3 19 (.force 11 7 (.force 43 59 (.force 23 63 (.force 22 21 (.force 18 30 (.fork 2 1 50))))))))))),
    (0xe009000000000, .force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44))))]
    [9, 11, 34, 44, 46, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544408009_1064000040444,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544408009_1064000044404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544408009_1074000040404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544408009_1064800040404,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_544408009_10e4000040404,
     moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 39 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_700244b004_a0480040040c9)),
     True.intro⟩

public theorem win_10e408800_100842001000180 : Winning 26 0x10e408800 0x100842001000180 :=
  nodePacked 40 0 false
    [(0xfeff7ade0010767f, .force 18 30 (.force 19 28 (.force 16 17 (.fork 31 21 23)))),
    (0xe0a70000, .force 28 19 (.force 44 36 (.force 12 60 (.fork 51 38 39)))),
    (0x10080000, .force 30 18 (.force 60 45 (.force 41 3 (.force 57 9 (.fork 51 39 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10e408800_108842001000100 : Winning 26 0x10e408800 0x108842001000100 :=
  nodePacked 40 0 false
    [(0xfef77ade200076ff, .force 18 30 (.force 19 28 (.force 31 23 (.fork 16 17 21)))),
    (0xd0bf0000, .force 3 7 (.force 44 36 (.force 41 60 (.force 38 35 (.force 14 50 (.force 12 13 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11e080008_1000001451001 : Winning 26 0x11e080008 0x1000001451001 :=
  nodePacked 36 1 false
    [(0x7776f76660320a46, .force 51 35 (.force 23 31 (.force 39 15 (.force 63 43 (.fork 55 7 59))))),
    (0x880088000064a0, .force 23 31 (.force 40 44 (.force 43 63 (.force 59 11 (.fork 42 8 41))))),
    (0x8800000080808000, .force 35 51 (.force 34 33 (.force 44 40 (.force 38 41 (.force 37 39 (.fork 42 46 47)))))),
    (0x80000000000, .force 35 51 (.force 34 33 (.force 44 40 (.force 38 41 (.force 42 46 (.fork 37 39 47))))))]
    [4, 8] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_354481000_100000305000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_354481000_100000305000d,
     True.intro⟩

public theorem win_11e080008_1001001450001 : Winning 26 0x11e080008 0x1001001450001 :=
  nodePacked 12 1 false
    [(0xfff6ffa6e0b2eff6, .fork 51 35 38),
    (0x8004800000000, .force 6 9 (.force 31 23 (.force 30 29 (.force 60 44 (.force 15 45 (.force 13 14 (.force 47 63 (.fork 37 42 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008099_8000004000210824 : Winning 26 0x180008099 0x8000004000210824 :=
  nodePacked 37 1 false
    [(0xfeadd9c7b9a3742, .force 22 52 (.force 41 60 (.force 48 26 (.fork 33 18 45)))),
    (0x2005020204044000, .force 12 8 (.force 52 22 (.force 20 36 (.force 60 40 (.force 30 45 (.fork 28 29 44)))))),
    (0x5010200000400000, .force 12 8 (.force 13 14 (.force 25 49 (.force 26 48 (.force 27 24 (.force 23 19 (.fork 39 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008099_8000004000210844 : Winning 26 0x180008099 0x8000004000210844 :=
  nodePacked 22 1 false
    [(0x7bee7b9e7b9e7302, .force 10 5 (.force 37 52 (.force 42 47 (.fork 26 48 58)))),
    (0x411842000000020, .force 12 8 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x4000000, .force 52 37 (.force 60 41 (.force 56 48 (.fork 20 36 40))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408099_8000004000210c44,
     True.intro⟩

public theorem win_180208109_800842002002020 : Winning 26 0x180208109 0x800842002002020 :=
  nodePacked 49 1 false
    [(0xf7fc7bde79de5cd4, .fork 16 26 48),
    (0x1000004010200, .force 1 2 (.force 17 33 (.force 51 34 (.force 27 39 (.fork 19 23 35)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_320a208040_1000001043228,
     True.intro⟩

public theorem win_180208109_802842002000020 : Winning 26 0x180208109 0x802842002000020 :=
  nodePacked 13 1 false
    [(0xf7fc7bde79de5ed6, .fork 16 26 48),
    (0x1000004010000, .fork 12 4 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_180209081_10842000400024 : Winning 26 0x180209081 0x10842000400024 :=
  nodePacked 62 1 false
    [(0xbfee7bde7b9e6f5a, .fork 16 26 48),
    (0x1000004010000, .force 14 13 (.force 30 46 (.force 28 29 (.fork 60 44 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180209081_4010842000400020 : Winning 26 0x180209081 0x4010842000400020 :=
  nodePacked 2 1 false
    [(0xbfee7bde7b9e6f5a, .fork 16 26 48),
    (0x1000004010000, .fork 3 1 11)]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8021000002410001 : Winning 26 0x180289008 0x8021000002410001 :=
  nodePacked 58 1 false
    [(0x7bd6ff7675166ff6, .force 51 35 (.fork 27 23 39)),
    (0x8008800000, .force 6 9 (.force 14 13 (.force 2 10 (.force 35 51 (.force 34 33 (.force 50 18 (.force 62 54 (.force 30 46 (.force 26 38 (.force 28 29 (.fork 60 44 45))))))))))),
    (0x8000800000000, .force 23 27 (.force 7 11 (.force 55 39 (.force 4 38 (.fork 6 5 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8021000002c00001 : Winning 26 0x180289008 0x8021000002c00001 :=
  nodePacked 58 1 false
    [(0x31def9fe791608b2, .force 6 9 (.force 26 16 (.force 10 42 (.fork 14 2 13)))),
    (0x4a00020000006004, .force 11 7 (.force 26 16 (.force 9 6 (.fork 10 8 42)))),
    (0x340, .force 14 13 (.force 26 16 (.force 38 50 (.force 42 10 (.force 34 46 (.fork 35 33 51)))))),
    (0x40000000400, .force 6 9 (.force 14 13 (.force 26 16 (.force 38 50 (.force 51 35 (.force 4 55 (.fork 7 5 11))))))),
    (0x4010000, .force 7 11 (.force 35 51 (.force 34 33 (.force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 38 44 (.force 42 46 (.force 47 37 (.fork 43 39 40)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8021008002400001 : Winning 26 0x180289008 0x8021008002400001 :=
  nodePacked 58 1 false
    [(0x334efb5e79166032, .force 11 7 (.force 26 16 (.force 10 42 (.fork 9 6 8)))),
    (0x4890000000800bc4, .force 14 13 (.force 26 16 (.force 38 50 (.force 42 10 (.force 34 46 (.fork 35 33 51)))))),
    (0x40000000400, .force 6 9 (.force 14 13 (.force 26 16 (.force 38 50 (.force 23 27 (.force 4 55 (.fork 7 5 11))))))),
    (0x2004010000, .force 35 51 (.force 34 33 (.force 27 23 (.force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 38 44 (.force 42 46 (.force 43 40 (.fork 11 7 59)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8401000002410001 : Winning 26 0x180289008 0x8401000002410001 :=
  nodePacked 53 1 false
    [(0x7bd6ff7675166ff6, .force 51 35 (.fork 27 23 39)),
    (0x8008808800000, .force 5 37 (.force 13 14 (.fork 9 1 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8401000002c00001 : Winning 26 0x180289008 0x8401000002c00001 :=
  nodePacked 53 1 false
    [(0x40004000006006, .force 7 11 (.force 6 9 (.fork 5 4 37))),
    (0x7b9eff9e7d170990, .force 13 14 (.force 9 6 (.fork 5 1 37))),
    (0x660, .force 35 51 (.force 34 33 (.force 26 16 (.force 11 7 (.force 41 56 (.force 38 44 (.fork 14 13 50))))))),
    (0x2000000000, .force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 26 16 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180289008_8401008002400001 : Winning 26 0x180289008 0x8401008002400001 :=
  nodePacked 53 1 false
    [(0x79defd5e7d976006, .force 7 11 (.force 6 9 (.fork 5 4 37))),
    (0x200020000000990, .force 13 14 (.force 9 6 (.fork 5 1 37))),
    (0x660, .force 35 51 (.force 11 7 (.force 23 27 (.force 14 13 (.force 26 16 (.force 41 56 (.fork 38 44 50))))))),
    (0x2000000000, .force 13 14 (.force 9 6 (.force 1 5 (.force 41 61 (.force 26 16 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040100b_8001842000008004 : Winning 26 0x18040100b 0x8001842000008004 :=
  nodePacked 26 4 false
    [(0x4bde79de7b9e6ff0, .force 21 16 (.fork 41 60 61)),
    (0x3000020000210000, .force 6 9 (.force 30 18 (.force 28 29 (.force 38 54 (.fork 25 19 51)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18440100b_8021842000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18440100b_8401842000008004,
     True.intro⟩

public theorem win_180405009_8001842000008004 : Winning 26 0x180405009 0x8001842000008004 :=
  nodePacked 26 1 false
    [(0x7b9a7b9e7bbf2db2, .force 6 9 (.fork 38 50 54)),
    (0x44004000000240, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184405009_8021842000008004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184405009_8401842000008004,
     True.intro⟩

public theorem win_180405009_8001842000008200 : Winning 26 0x180405009 0x8001842000008200 :=
  nodePacked 26 1 false
    [(0x6bde69de0bbb2df6, .force 30 18 (.force 28 29 (.fork 60 41 44))),
    (0x1000120070040000, .force 21 16 (.force 38 50 (.fork 4 8 55)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184405009_8021842000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184405009_8401842000008200,
     True.intro⟩

public theorem win_180408019_40042140c0 : Winning 26 0x180408019 0x40042140c0 :=
  nodePacked 50 1 false
    [(0x6, .force 10 5 (.force 12 8 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 60 41 45)))))),
    (0xc02084b000000420, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19)))),
    (0x3fdb7b0e7b9e3b00, .force 47 63 (.force 42 37 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408019_40040042100c0 : Winning 26 0x180408019 0x40040042100c0 :=
  nodePacked 14 1 false
    [(0xfffbffbe7b9e0e26, .fork 12 8 13),
    (0x3100, .force 2 1 (.force 47 63 (.fork 42 37 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408019_80004004214040 : Winning 26 0x180408019 0x80004004214040 :=
  nodePacked 50 1 false
    [(0xff5bff1e7b1e2006, .force 10 5 (.force 11 7 (.fork 8 9 12))),
    (0x2000a000801fa0, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408019_84004004210040 : Winning 26 0x180408019 0x84004004210040 :=
  nodePacked 14 1 false
    [(0xff7bffbe7b9e0ea6, .fork 12 8 13),
    (0x3100, .force 2 1 (.force 47 63 (.fork 42 37 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408109_800842002002004 : Winning 26 0x180408109 0x800842002002004 :=
  nodePacked 49 1 false
    [(0xf7fd7bde7dbf5052, .force 11 7 (.fork 10 5 9)),
    (0xea0, .force 48 16 (.force 33 18 (.force 51 50 (.fork 34 17 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408109_800842002002080 : Winning 26 0x180408109 0x800842002002080 :=
  nodePacked 49 1 false
    [(0x1000200070006, .force 10 5 (.force 9 11 (.fork 12 4 6))),
    (0xf7fc7bdc7db85e70, .force 1 2 (.force 48 16 (.fork 33 17 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408109_802842002000004 : Winning 26 0x180408109 0x802842002000004 :=
  nodePacked 13 1 false
    [(0xf7fd7bde7dbf0ee2, .fork 12 4 14),
    (0x5010, .force 11 7 (.fork 10 5 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_180408109_802842002000080 : Winning 26 0x180408109 0x802842002000080 :=
  nodePacked 13 1 false
    [(0xf7fd7bde7dbf0e66, .fork 12 4 14),
    (0x5010, .force 1 2 (.fork 5 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_842002000182 : Winning 26 0x18040a009 0x842002000182 :=
  nodePacked 59 2 false
    [(0xe3fc59dc30b85a74, .force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0x40300004d070400, .force 12 14 (.force 60 41 (.force 40 20 (.fork 44 28 36)))),
    (0x1000220200000000, .force 16 48 (.force 21 26 (.force 23 20 (.force 27 19 (.fork 43 11 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_2842002000104 : Winning 26 0x18040a009 0x2842002000104 :=
  nodePacked 59 1 false
    [(0x400000204025662, .force 11 7 (.force 27 43 (.force 19 23 (.fork 51 35 39)))),
    (0xf3fd7bdc79bd0890, .force 5 10 (.force 9 1 (.fork 12 6 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_2842002000180 : Winning 26 0x18040a009 0x2842002000180 :=
  nodePacked 59 1 false
    [(0x626, .force 12 14 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 60 20 41))))),
    (0xf7fd7bde7dbf5850, .force 1 2 (.fork 5 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_800842002000082 : Winning 26 0x18040a009 0x800842002000082 :=
  nodePacked 8 2 false
    [(0xf7ff7bde7dbf0e64, .fork 12 4 14),
    (0x5010, .force 16 48 (.force 26 21 (.force 30 18 (.fork 60 41 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_802842002000004 : Winning 26 0x18040a009 0x802842002000004 :=
  nodePacked 8 1 false
    [(0xf7fd7bde7dbf0ee2, .fork 12 4 14),
    (0x5010, .force 11 7 (.fork 10 5 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040a009_802842002000080 : Winning 26 0x18040a009 0x802842002000080 :=
  nodePacked 8 1 false
    [(0xf7fd7bde7dbf0e66, .fork 12 4 14),
    (0x5010, .force 1 2 (.fork 5 9 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040c009_4004004210050 : Winning 26 0x18040c009 0x4004004210050 :=
  nodePacked 55 1 false
    [(0x7e7b753e7b1e3726, .force 7 11 (.force 63 47 (.fork 23 39 43))),
    (0x81008a8000800880, .force 5 10 (.force 1 2 (.fork 13 9 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040c009_84004004210040 : Winning 26 0x18040c009 0x84004004210040 :=
  nodePacked 4 1 false
    [(0xff7bffbe7b9e0ea6, .fork 12 8 13),
    (0x3100, .force 2 1 (.force 47 63 (.fork 42 37 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184001809_8021842000008000 : Winning 26 0x184001809 0x8021842000008000 :=
  nodePacked 58 1 false
    [(0x7bde7bde7bdf6086, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 21 16 (.force 41 56 (.fork 1 2 61)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_14004c00403_b0000e0000200008,
     True.intro⟩

public theorem win_184001809_8401842000008000 : Winning 26 0x184001809 0x8401842000008000 :=
  nodePacked 53 1 false
    [(0x7bde7bde7bff60a6, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 21 16 (.force 1 2 (.fork 41 56 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184029008_80010000002d0001 : Winning 26 0x184029008 0x80010000002d0001 :=
  nodePacked 42 1 false
    [(0x7bdefbfe7bd06006, .force 11 7 (.force 9 6 (.fork 10 8 58))),
    (0xff0, .force 14 13 (.force 38 50 (.force 37 47 (.force 39 36 (.fork 51 25 27))))),
    (0x20000000000000, .force 58 10 (.force 11 7 (.force 37 47 (.force 41 56 (.force 45 33 (.fork 60 22 30))))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20812049001_12080000004b0008,
     True.intro⟩

public theorem win_184029008_80010400000d0001 : Winning 26 0x184029008 0x80010400000d0001 :=
  nodePacked 21 1 false
    [(0x7bd6fb3e40c06ff6, .force 25 29 (.force 27 24 (.fork 51 38 39))),
    (0x800c03b100000, .force 9 6 (.force 11 7 (.force 41 56 (.force 1 61 (.fork 13 5 14)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184229008_80210400000d0001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184229008_84010400000d0001,
     True.intro⟩

public theorem win_184029008_80210000000d0001 : Winning 26 0x184029008 0x80210000000d0001 :=
  nodePacked 58 1 false
    [(0x6666, .force 11 7 (.force 41 56 (.force 60 22 (.force 28 44 (.fork 30 29 45))))),
    (0x7bdefbfe7bd00990, .force 14 13 (.force 6 9 (.fork 10 2 42))),
    (0x200000, .force 42 10 (.force 11 7 (.force 41 56 (.force 40 43 (.force 44 36 (.fork 60 22 28))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_28103205000_4117004008000,
     True.intro⟩

public theorem win_184029008_84010000000d0001 : Winning 26 0x184029008 0x84010000000d0001 :=
  nodePacked 53 1 false
    [(0x60cec9de0b906776, .force 11 7 (.force 41 56 (.force 60 22 (.force 28 44 (.fork 30 29 45))))),
    (0x1b10020000000880, .force 9 6 (.force 13 14 (.force 5 1 (.force 21 37 (.force 25 29 (.force 27 24 (.fork 51 38 39))))))),
    (0x302070400000, .force 11 7 (.force 9 6 (.force 41 56 (.force 14 13 (.force 38 50 (.fork 25 51 57))))))]
    [21, 42] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006240200804_104020404440008,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1006240200804_1104020404440000,
     True.intro⟩

public theorem win_184c00408_1002000218021 : Winning 26 0x184c00408 0x1002000218021 :=
  nodePacked 53 1 false
    [(0x6bdef0de7b1e7bd6, .force 42 58 (.force 43 63 (.fork 41 40 60))),
    (0x1400070000000000, .force 63 43 (.force 30 18 (.force 28 29 (.fork 19 25 27)))),
    (0x8000080000000000, .force 42 58 (.force 30 18 (.force 19 27 (.fork 28 25 29))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186408020_20842000280001 : Winning 26 0x186408020 0x20842000280001 :=
  nodePacked 63 1 false
    [(0xfdf19dc09902ece, .force 30 18 (.force 29 28 (.force 60 45 (.force 46 12 (.fork 62 14 61))))),
    (0x7000020200004110, .force 27 24 (.force 30 18 (.force 29 28 (.force 12 46 (.fork 51 38 39))))),
    (0x30001000, .force 27 24 (.force 30 18 (.force 51 39 (.force 60 45 (.force 57 54 (.fork 41 3 9)))))),
    (0x600040070000, .force 27 24 (.force 51 39 (.force 38 12 (.force 54 6 (.force 50 14 (.force 62 58 (.fork 60 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18800a009_842002004102 : Winning 26 0x18800a009 0x842002004102 :=
  nodePacked 59 2 false
    [(0xf7ff73de75ff1674, .fork 11 7 43),
    (0x80000000880, .force 19 23 (.fork 51 35 39))]
    [] (by decide +kernel)
    True.intro

public theorem win_18800a009_800842002004002 : Winning 26 0x18800a009 0x800842002004002 :=
  nodePacked 8 2 false
    [(0xf7f77b5675771ef4, .force 19 23 (.fork 51 35 39)),
    (0x8008800880000, .force 11 7 (.fork 10 5 9))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
