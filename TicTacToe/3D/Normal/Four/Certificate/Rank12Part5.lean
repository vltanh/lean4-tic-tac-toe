module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank13

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1046028208249_8000421007001c82 : Winning 21 0x1046028208249 0x8000421007001c82 :=
  nodePacked 56 2 false
    [(0x7efe398ed0de6134, .fork 32 16 47),
    (0x800100010000, .force 53 5 (.force 55 4 (.fork 52 54 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046028208249_8100421007001482 : Winning 21 0x1046028208249 0x8100421007001482 :=
  nodePacked 11 2 false
    [(0x7efe388ed0de6034, .fork 32 16 47),
    (0x800100010000, .force 53 5 (.force 55 4 (.fork 54 22 52)))]
    [8, 40] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046028208a49_8100421007001582,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046028208a49_8100431007001482,
     True.intro⟩

public theorem win_1046082008d0a_8000201042122b1 : Winning 21 0x1046082008d0a 0x8000201042122b1 :=
  nodePacked 6 2 false
    [(0x4040000000404004, .force 51 12 (.fork 39 27 36)),
    (0xb7bef99e799e1000, .force 2 14 (.fork 22 54 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046082008d0a_8000201042122e1 : Winning 21 0x1046082008d0a 0x8000201042122e1 :=
  nodePacked 4 2 false
    [(0xf7f6f90e71de4004, .force 51 12 (.fork 39 27 36)),
    (0x8009000001000, .force 18 33 (.force 34 46 (.force 2 50 (.force 22 62 (.force 19 28 (.force 23 27 (.fork 63 43 47))))))),
    (0x8000000, .force 36 39 (.fork 12 24 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_10462804a1404_4008000d44214009 : Winning 21 0x10462804a1404 0x4008000d44214009 :=
  nodePacked 46 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001000000, .force 49 1 (.fork 25 13 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_10462804a1404_4008400d04214009 : Winning 21 0x10462804a1404 0x4008400d04214009 :=
  nodePacked 30 1 false
    [(0xbff6bb900994abf2, .fork 28 25 29),
    (0x32000000, .fork 36 24 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_10462c0421404_4008400d04214009 : Winning 21 0x10462c0421404 0x4008400d04214009 :=
  nodePacked 19 1 false
    [(0xbff6bb900994abf2, .fork 28 25 29),
    (0x32000000, .fork 36 24 39)]
    [] (by decide +kernel)
    True.intro

public theorem win_10480844a1281_808002a248d08 : Winning 21 0x10480844a1281 0x808002a248d08 :=
  nodePacked 59 1 false
    [(0x77e6735e51106076, .force 32 16 (.fork 37 47 52)),
    (0x800100010000, .force 37 52 (.fork 36 24 38)),
    (0x8010000000000000, .force 23 55 (.force 32 16 (.force 36 24 (.fork 37 38 47))))]
    [23, 37] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_14046081861009_b001014790014,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_14046081861009_800b001014710014,
     True.intro⟩

public theorem win_10480844a1281_80800002a248d08 : Winning 21 0x10480844a1281 0x80800002a248d08 :=
  nodePacked 43 1 false
    [(0x7766735e51906076, .force 32 16 (.fork 37 47 52)),
    (0x8000800100010000, .force 55 23 (.force 37 52 (.fork 36 24 38))),
    (0x10002000000000, .force 32 16 (.force 36 24 (.fork 40 41 44)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80844a1281_88800002a248d08,
     True.intro⟩

public theorem win_1048184434408_440c000e08288001 : Winning 21 0x1048184434408 0x440c000e08288001 :=
  nodePacked 54 1 false
    [(0xbbb2fb3073903bb2, .fork 6 2 38),
    (0x4000000044, .force 18 30 (.force 37 47 (.force 52 7 (.fork 60 41 56)))),
    (0x40000, .force 2 6 (.force 37 47 (.force 52 7 (.fork 60 41 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1048000018878401 : Winning 21 0x10484c4581020 0x1048000018878401 :=
  nodePacked 57 1 false
    [(0xadb6bb3b23202bda, .force 46 38 (.fork 62 2 14)),
    (0x4000400000004004, .force 36 24 (.force 52 4 (.fork 37 7 38))),
    (0x4000000000, .force 36 24 (.force 52 4 (.force 37 7 (.force 32 47 (.force 40 44 (.force 33 35 (.fork 41 43 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1048001018078401 : Winning 21 0x10484c4581020 0x1048001018078401 :=
  nodePacked 57 1 false
    [(0xadb6bb2b23a02bda, .force 46 38 (.fork 62 2 14)),
    (0x4000404000004004, .force 21 23 (.force 53 37 (.force 58 63 (.force 61 49 (.force 59 56 (.force 25 8 (.fork 41 1 9)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1048001028078401 : Winning 21 0x10484c4581020 0x1048001028078401 :=
  nodePacked 57 1 false
    [(0xadb6bb2b11802bda, .force 46 38 (.fork 62 2 14)),
    (0x404000204004, .force 25 28 (.force 59 8 (.force 56 58 (.fork 41 9 11)))),
    (0x4000000002000000, .force 21 23 (.force 38 46 (.force 4 55 (.force 7 6 (.fork 37 52 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1208000018878401 : Winning 21 0x10484c4581020 0x1208000018878401 :=
  nodePacked 54 1 false
    [(0xedb6fb0b22206b9e, .force 36 24 (.fork 38 6 37)),
    (0x40, .force 36 24 (.fork 38 37 46)),
    (0x5001000000, .force 62 2 (.force 58 50 (.force 63 53 (.fork 46 14 29)))),
    (0x2000000000, .force 36 24 (.fork 38 6 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1208001018078401 : Winning 21 0x10484c4581020 0x1208001018078401 :=
  nodePacked 54 1 false
    [(0xedb6bb2b23a06b9e, .fork 38 6 46),
    (0x404000000040, .force 21 23 (.force 53 37 (.force 58 63 (.fork 62 2 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10484c4581020_1208001028078401 : Winning 21 0x10484c4581020 0x1208001028078401 :=
  nodePacked 54 1 false
    [(0xedb6bb2b01a06b9e, .force 25 28 (.fork 38 6 46)),
    (0x404012000040, .force 21 23 (.force 53 37 (.force 58 63 (.fork 62 2 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048884434408_440c000708288001 : Winning 21 0x1048884434408 0x440c000708288001 :=
  nodePacked 54 1 false
    [(0xbbb2fb3073903bb2, .fork 6 2 38),
    (0x4000000044, .force 18 30 (.force 43 47 (.fork 41 40 60))),
    (0x40000, .force 2 6 (.force 43 47 (.fork 41 40 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064462248004_4044400804427001 : Winning 21 0x1064462248004 0x4044400804427001 :=
  nodePacked 58 1 false
    [(0xb0000000000036a, .force 4 55 (.force 31 28 (.fork 63 47 53))),
    (0x10, .force 8 59 (.force 63 53 (.fork 31 28 47))),
    (0xb0bab9b399990c80, .force 57 9 (.fork 59 8 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1064462248004_4404400804427001 : Winning 21 0x1064462248004 0x4404400804427001 :=
  nodePacked 54 1 false
    [(0xa9b209b399990cea, .force 60 45 (.fork 57 9 51)),
    (0x1000300000000010, .force 8 59 (.force 3 33 (.force 11 7 (.fork 9 10 57)))),
    (0x208800000000300, .force 4 55 (.force 45 60 (.fork 33 3 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1067890500002_1000118104211019 : Winning 21 0x1067890500002 0x1000118104211019 :=
  nodePacked 8 2 false
    [(0xe7fee8066986eca4, .fork 25 19 59),
    (0x200, .force 6 54 (.fork 25 19 59)),
    (0x800000002080000, .force 46 34 (.force 62 2 (.fork 30 14 29)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1067890500102_1000118104211059,
     True.intro⟩

public theorem win_1067890500002_1000118104211049 : Winning 21 0x1067890500002 0x1000118104211049 :=
  nodePacked 9 2 false
    [(0xedeee8066986eda4, .force 4 52 (.fork 25 19 57)),
    (0x210000002080000, .force 13 5 (.force 29 30 (.fork 45 33 61)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1067890500202_1000118104211059,
     True.intro⟩

public theorem win_1080c1e610002_88080002818e0009 : Winning 21 0x1080c1e610002 0x88080002818e0009 :=
  nodePacked 55 2 false
    [(0x77665316010ffe4, .force 47 39 (.force 41 61 (.fork 38 4 44))),
    (0x7000124000000010, .force 47 39 (.force 37 15 (.force 5 53 (.fork 13 9 49)))),
    (0x808000000000, .force 15 37 (.force 41 61 (.fork 38 4 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10820424d1081_80100201b4820808 : Winning 21 0x10820424d1081 0x80100201b4820808 :=
  nodePacked 56 1 false
    [(0x7eee74ce08206666, .force 8 4 (.fork 24 36 40)),
    (0x11001100110, .force 49 13 (.fork 51 38 50))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_312d124004009_8004c9280201b000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_312d124004009_8004c92882013000,
     True.intro⟩

public theorem win_10820424d1081_80100201b4828008 : Winning 21 0x10820424d1081 0x80100201b4828008 :=
  nodePacked 47 1 false
    [(0x7eee750608306776, .force 36 24 (.fork 39 35 38)),
    (0x9801000000, .force 49 13 (.fork 51 38 50)),
    (0x4000000000, .force 49 13 (.force 8 4 (.force 42 59 (.force 2 62 (.fork 50 34 51)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_112d1a4004009_8004c9280201b000,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_112d1a4004009_8006c92802019000,
     True.intro⟩

public theorem win_10820424d1081_80108201b4820008 : Winning 21 0x10820424d1081 0x80108201b4820008 :=
  nodePacked 15 1 false
    [(0x7eec75de09300776, .fork 13 14 49),
    (0x2000000006000, .force 4 8 (.fork 5 6 10))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10820424d9081_80108201b4820808,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10820424d9081_81108201b4820008,
     True.intro⟩

public theorem win_10820424d1081_81100201b4820008 : Winning 21 0x10820424d1081 0x81100201b4820008 :=
  nodePacked 11 1 false
    [(0x76ee71de01306666, .force 59 27 (.fork 8 4 42)),
    (0x800040008000110, .force 49 13 (.fork 51 38 50))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10820424d1881_81100201b4828008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10820424d1881_81108201b4820008,
     True.intro⟩

public theorem win_1088896620800_88202288d8008 : Winning 21 0x1088896620800 0x88202288d8008 :=
  nodePacked 37 0 false
    [(0xeee6650540106777, .force 36 38 (.force 12 24 (.force 52 7 (.fork 60 44 56)))),
    (0x1110100001000080, .force 53 5 (.force 58 63 (.force 38 36 (.force 50 14 (.fork 54 6 62))))),
    (0x5000001000, .force 13 49 (.force 52 7 (.force 53 5 (.force 60 56 (.force 63 58 (.force 62 61 (.fork 42 0 2)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108a086200c14_88808000008180ab : Winning 21 0x108a086200c14 0x88808000008180ab :=
  nodePacked 51 6 false
    [(0x7476755f795e7040, .force 9 8 (.fork 41 56 57)),
    (0x300020000000300, .force 13 49 (.fork 38 12 36))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c00e4401850_800000c012a4c088 : Winning 21 0x10c00e4401850 0x800000c012a4c088 :=
  nodePacked 55 0 false
    [(0x7e76f02f000a2727, .force 36 24 (.fork 41 40 56)),
    (0x108030001110000, .force 27 59 (.force 8 0 (.fork 10 9 58)))]
    [27, 36] (by decide +kernel)
    ⟨transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_11c08a6004448_8400e24040409804,
     transportedSparse sym99 (by decide +kernel) (by decide +kernel) win_11c08a6004448_8400e24200409804,
     True.intro⟩

public theorem win_10c00e4401850_8080004012a4c088 : Winning 21 0x10c00e4401850 0x8080004012a4c088 :=
  nodePacked 39 0 false
    [(0x7676f03f091b2727, .fork 41 40 56),
    (0x108030000000000, .force 59 27 (.force 10 58 (.fork 8 0 9)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80e4401850_8880004012a4c088,
     True.intro⟩

public theorem win_10c20a6004448_8400d14000409804 : Winning 21 0x10c20a6004448 0x8400d14000409804 :=
  nodePacked 45 0 false
    [(0x4bfc008c49bf03b3, .force 41 33 (.fork 13 49 61)),
    (0x3002000200002000, .force 28 30 (.fork 21 16 17))]
    [28, 32, 36, 41] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_10ca0e4401840_88c0000012a4c088,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_10ca0e4401840_80d0000012a4c088,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_10ca0e4401840_80e0000012a4c088,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_10ca0e4401840_80c0004012a4c088,
     True.intro⟩

public theorem win_10c20a6004448_8400e14000409804 : Winning 21 0x10c20a6004448 0x8400e14000409804 :=
  nodePacked 44 0 false
    [(0x7bfe029f099c23b3, .force 30 28 (.fork 21 16 17)),
    (0x10230000, .force 27 24 (.force 49 13 (.force 51 50 (.fork 19 23 35))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11c20a6004448_8400e14040409804,
     True.intro⟩

public theorem win_10c80844a1081_80800002a248d08 : Winning 21 0x10c80844a1081 0x80800002a248d08 :=
  nodePacked 9 1 false
    [(0x7766735e51906076, .force 32 16 (.fork 37 47 52)),
    (0x8000800100010000, .force 55 23 (.force 37 52 (.fork 36 24 38))),
    (0x10002000000000, .force 32 16 (.force 36 24 (.fork 40 41 44)))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80844a1281_88800002a248d08,
     True.intro⟩

public theorem win_10c80844a1081_88800002a248c08 : Winning 21 0x10c80844a1081 0x88800002a248c08 :=
  nodePacked 63 1 false
    [(0x7766f30f50916066, .force 36 24 (.fork 37 38 52)),
    (0x10003001000000, .force 62 2 (.force 60 61 (.fork 40 20 41)))]
    [4, 8, 9, 38] (by decide +kernel)
    ⟨transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_2026094168009_d00100be80082,
     transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_2026094168009_d00800be80082,
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_202e094168009_8d00100be80082),
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym159 (by decide +kernel) (by decide +kernel) win_2027094168009_d00800be81082),
     True.intro⟩

public theorem win_10c80e4401840_8080004012a4c088 : Winning 21 0x10c80e4401840 0x8080004012a4c088 :=
  nodePacked 4 0 false
    [(0x7676f03f091b2727, .fork 41 40 56),
    (0x108030000000000, .force 59 27 (.force 10 58 (.fork 8 0 9)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c80e4401850_8880004012a4c088,
     True.intro⟩

public theorem win_10c80e4401840_8880000012a4c088 : Winning 21 0x10c80e4401840 0x8880000012a4c088 :=
  nodePacked 51 0 false
    [(0x7676f03f091b2727, .fork 41 40 56),
    (0x100030000000010, .force 38 54 (.fork 36 24 37))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_204209412108b_900020be88024,
     True.intro⟩

public theorem win_10e3082100508_180011010c211801 : Winning 21 0x10e3082100508 0x180011010c211801 :=
  nodePacked 28 1 false
    [(0xe7fec0cc61cae2f6, .fork 33 18 45),
    (0x200200040000, .force 52 4 (.fork 22 7 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_11840a4404a04_8004e00040849048 : Winning 21 0x11840a4404a04 0x8004e00040849048 :=
  nodePacked 60 0 false
    [(0x6efa05b71b3b25b3, .fork 41 35 56),
    (0x100020800000000, .force 42 62 (.fork 10 8 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_11860a0402290_8010e01040809048 : Winning 21 0x11860a0402290 0x8010e01040809048 :=
  nodePacked 60 0 false
    [(0x2dec05871d3f0d27, .force 25 49 (.fork 41 35 57)),
    (0x202020802000000, .force 5 1 (.fork 21 53 55))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_1480084682a05_800000002085d4e8,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_1480084682a05_800000002085d478,
     True.intro⟩

public theorem win_11c00a6004448_8400e04040409804 : Winning 21 0x11c00a6004448 0x8400e04040409804 :=
  nodePacked 60 0 false
    [(0x6bfe03bf199c23b3, .fork 21 16 17),
    (0x230000, .force 24 27 (.force 8 59 (.fork 56 40 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_120849070040c_10080002488a8023 : Winning 21 0x120849070040c 0x10080002488a8023 :=
  nodePacked 49 4 false
    [(0xedb4df79220459d0, .fork 16 24 26),
    (0x5010000, .force 18 50 (.force 42 62 (.force 38 46 (.force 14 6 (.force 4 55 (.fork 36 37 52))))))]
    [9, 13, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2424318808188_2800bc2002482800,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2424318808188_800bc2022482800,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2424318808188_800bc2002482804,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_2424318808188_4800bc2002482800,
     True.intro⟩

public theorem win_120849070040c_100a0002488a8021 : Winning 21 0x120849070040c 0x100a0002488a8021 :=
  nodePacked 1 4 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x5010000, .force 18 50 (.force 14 6 (.force 42 62 (.force 38 46 (.force 4 55 (.fork 36 37 52))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040e_104a0002488a8021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_120849070040e_120a0002488a8021,
     True.intro⟩

public theorem win_120849070040c_10480002488a8021 : Winning 21 0x120849070040c 0x10480002488a8021 :=
  nodePacked 57 1 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x10000, .force 18 50 (.force 6 14 (.force 12 9 (.force 36 24 (.force 38 37 (.fork 42 46 62)))))),
    (0x5000000, .force 14 6 (.force 42 62 (.force 38 46 (.force 4 55 (.fork 36 37 52)))))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28481014458a00_84010080e18010c8,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28481014458a00_84810080e1801048,
     True.intro⟩

public theorem win_120849070040c_12080002488a8021 : Winning 21 0x120849070040c 0x12080002488a8021 :=
  nodePacked 54 1 false
    [(0xedb4df7922047bd0, .fork 16 24 26),
    (0x5010000, .force 18 50 (.fork 6 14 38))]
    [1, 49] (by decide +kernel)
    ⟨transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_202431880818c_4800bc2002482800,
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_202431880818c_4800dc2002482800,
     True.intro⟩

public theorem win_120c090720408_1008021048898021 : Winning 21 0x120c090720408 0x1008021048898021 :=
  nodePacked 57 1 false
    [(0x2022000022000202, .force 18 33 (.force 6 54 (.force 2 14 (.force 34 50 (.fork 42 46 62))))),
    (0xcdd4dd2d050059d4, .force 33 18 (.force 49 1 (.force 61 53 (.fork 29 13 25)))),
    (0x2000, .force 6 54 (.force 14 2 (.force 9 12 (.force 8 11 (.force 26 50 (.force 25 29 (.fork 42 58 59))))))),
    (0x200040000, .force 29 25 (.force 6 54 (.force 12 9 (.force 63 46 (.force 53 58 (.fork 61 13 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c090720408_10480000488d8021 : Winning 21 0x120c090720408 0x10480000488d8021 :=
  nodePacked 57 1 false
    [(0xed26df0f27007bc6, .force 36 37 (.fork 4 52 55)),
    (0x90000000000010, .force 25 29 (.force 37 36 (.fork 41 9 33))),
    (0x3000000000, .force 29 25 (.force 61 13 (.force 49 53 (.fork 1 33 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c090720408_1048000068898021 : Winning 21 0x120c090720408 0x1048000068898021 :=
  nodePacked 57 1 false
    [(0xed26df0f07047bc6, .force 36 37 (.fork 4 52 55)),
    (0x90001000000010, .force 33 18 (.force 1 49 (.fork 41 37 61))),
    (0x2000000000, .force 33 18 (.force 1 49 (.force 41 61 (.force 35 44 (.force 34 32 (.force 43 47 (.fork 42 40 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c090720408_1048000248898021 : Winning 21 0x120c090720408 0x1048000248898021 :=
  nodePacked 57 1 false
    [(0xed26df0d27047bc6, .force 36 37 (.fork 4 52 55)),
    (0x90003000000010, .force 25 29 (.force 9 41 (.force 6 12 (.force 8 11 (.force 14 2 (.force 26 50 (.fork 42 58 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c090720408_1048000249888021 : Winning 21 0x120c090720408 0x1048000249888021 :=
  nodePacked 57 1 false
    [(0xed26df0d20057bc6, .force 36 37 (.fork 4 52 55)),
    (0x4000010, .force 25 29 (.force 37 36 (.force 49 13 (.force 61 53 (.fork 41 1 9))))),
    (0x90003002000000, .force 26 16 (.force 14 50 (.force 2 6 (.fork 42 58 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_120c090720408_1048020048898021 : Winning 21 0x120c090720408 0x1048020048898021 :=
  nodePacked 57 1 false
    [(0xed26dd0f27047bc6, .force 36 37 (.fork 4 52 55)),
    (0x90003000000010, .force 29 25 (.force 33 18 (.force 49 1 (.fork 61 13 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_122c481420009_104800004e258002 : Winning 21 0x122c481420009 0x104800004e258002 :=
  nodePacked 57 2 false
    [(0xedb6dd0930987ff4, .fork 37 33 36),
    (0x3200000000, .force 44 35 (.fork 46 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_12840a4404a04_8004d00010849048 : Winning 21 0x12840a4404a04 0x8004d00010849048 :=
  nodePacked 60 0 false
    [(0x6eea05bf4b3b25b3, .fork 56 41 52),
    (0x110020000000000, .force 42 62 (.fork 10 8 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_12ae180400041_8040811a00219008 : Winning 21 0x12ae180400041 0x8040811a00219008 :=
  nodePacked 19 1 false
    [(0x7f2e140457160736, .force 23 27 (.fork 7 52 55)),
    (0x8800800, .force 7 52 (.force 25 28 (.force 9 57 (.force 13 49 (.fork 5 1 4))))),
    (0x10000000000000, .force 25 28 (.force 27 23 (.force 11 59 (.fork 26 24 56))))]
    [7, 13, 14, 29, 46, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ae180480041_8040811a00219088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ae180480041_8040811a0021b008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ae180480041_8040811a0021d008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ae180480041_8040811a20219008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12ae180480041_8040c11a00219008,
     moveForcesPacked 52 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_324442001848b_4402302621a24),
     True.intro⟩

public theorem win_12ec182400100_890891020d008000 : Winning 21 0x12ec182400100 0x890891020d008000 :=
  nodePacked 55 0 false
    [(0x400000000211011, .force 57 9 (.force 37 36 (.fork 7 23 52))),
    (0x7076403c709e6eee, .force 4 21 (.fork 0 12 16))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_2142066384008_100022021083b022,
     True.intro⟩

public theorem win_20011065a400c_200d000411051011 : Winning 21 0x20011065a400c 0x200d000411051011 :=
  nodePacked 8 1 false
    [(0x97f0eaeae8a0aee2, .force 44 40 (.fork 42 59 62)),
    (0x4800150000000000, .force 60 41 (.fork 21 23 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001586640108_d0008411b1001 : Winning 21 0x2001586640108 0xd0008411b1001 :=
  nodePacked 28 1 false
    [(0x67707ac22880cef6, .force 42 59 (.fork 37 13 47)),
    (0x800842000002000, .force 40 44 (.force 41 60 (.force 57 9 (.fork 61 1 53)))),
    (0x8080010000000000, .force 60 41 (.force 37 13 (.fork 42 47 59))),
    (0x1000000000000000, .force 40 44 (.force 37 13 (.fork 42 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001586780100_9000211871011 : Winning 21 0x2001586780100 0x9000211871011 :=
  nodePacked 3 1 false
    [(0xf7f46ac868000ee6, .force 44 40 (.force 37 13 (.fork 42 47 59))),
    (0x80084200000e000, .force 44 40 (.force 41 60 (.force 57 9 (.fork 61 1 53)))),
    (0x110000000000, .force 60 41 (.force 37 13 (.fork 42 47 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001586780100_9100011871011 : Winning 21 0x2001586780100 0x9100011871011 :=
  nodePacked 60 1 false
    [(0xe7f46bc868000ee6, .force 37 13 (.fork 42 47 59)),
    (0x8, .force 33 35 (.force 42 59 (.fork 37 13 47))),
    (0x800842000002000, .force 33 35 (.force 41 3 (.force 9 57 (.fork 11 10 56)))),
    (0x20000c000, .force 3 41 (.force 42 59 (.fork 37 13 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408699204_800020706202b : Winning 21 0x2002408699204 0x800020706202b :=
  nodePacked 48 4 false
    [(0xfff4ffd970004dd0, .fork 23 20 31),
    (0x80900000, .force 42 62 (.force 32 47 (.force 38 46 (.force 36 39 (.force 44 40 (.force 60 28 (.fork 52 7 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20041467a0004_d0006b0850001 : Winning 21 0x20041467a0004 0xd0006b0850001 :=
  nodePacked 3 1 false
    [(0xbbb07b980900dff2, .force 42 62 (.fork 37 13 47)),
    (0x4440842000002000, .force 41 60 (.force 57 9 (.fork 61 1 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20060016d9004_100061e02004b : Winning 21 0x20060016d9004 0x100061e02004b :=
  nodePacked 51 4 false
    [(0x90009000900090, .force 14 13 (.force 62 42 (.force 30 46 (.force 60 45 (.force 57 54 (.fork 53 5 61)))))),
    (0xff64ff00e0006f20, .force 4 55 (.force 52 7 (.fork 20 23 36)))]
    [32, 35] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20060058e9009_d0002b2710080,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_20060058e9009_d0002d2710080,
     True.intro⟩

public theorem win_2006018169009_d000282e90080 : Winning 21 0x2006018169009 0xd000282e90080 :=
  nodePacked 26 1 false
    [(0xeff0ee0d61006f76, .force 39 36 (.fork 60 40 44)),
    (0x1000111000000000, .force 2 1 (.force 10 5 (.fork 6 9 14)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200601c169009_d008282e90080,
     True.intro⟩

public theorem win_2006018169009_d008282e80080 : Winning 21 0x2006018169009 0xd008282e80080 :=
  nodePacked 55 1 false
    [(0xef70ee1d61006f76, .fork 60 40 44),
    (0x1000110004000000, .force 16 24 (.force 6 9 (.force 2 1 (.fork 14 10 13))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2006408699204_800028706202b,
     True.intro⟩

public theorem win_200601c168009_d008082e90080 : Winning 21 0x200601c168009 0xd008082e90080 :=
  nodePacked 55 1 false
    [(0x200000006, .force 60 40 (.force 30 45 (.force 12 44 (.force 14 13 (.force 46 62 (.force 42 34 (.fork 10 5 58))))))),
    (0xff70ff1d61007f70, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
