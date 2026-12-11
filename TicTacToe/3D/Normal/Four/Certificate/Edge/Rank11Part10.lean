module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10a6020700204_800044100080105b : Winning 22 0x10a6020700204 0x800044100080105b :=
  nodePacked 8 5 false
    [(0x7deeb18fdd0dec20, .force 7 52 (.fork 25 17 57)),
    (0x210000002020080, .force 5 53 (.force 11 10 (.fork 26 15 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10aa420600041_800044420080122a : Winning 22 0x10aa420600041 0x800044420080122a :=
  nodePacked 13 2 false
    [(0x7ffcb119dd1dcd94, .fork 25 17 49),
    (0x20000, .force 49 25 (.force 51 50 (.fork 15 26 27))),
    (0x2000000, .force 51 17 (.force 49 50 (.fork 15 26 27))),
    (0x2000000000000, .fork 17 25 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_10aa420600041_800044420082120a : Winning 22 0x10aa420600041 0x800044420082120a :=
  nodePacked 49 2 false
    [(0x7fc4b119dd1ded04, .force 5 53 (.fork 7 4 52)),
    (0x30000002000090, .force 51 50 (.fork 15 26 27)),
    (0x20, .force 13 25 (.force 51 50 (.fork 15 26 27))),
    (0x8000000000000, .force 25 13 (.force 5 53 (.fork 15 10 26)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10aa420600201_800044420082104a : Winning 22 0x10aa420600201 0x800044420082104a :=
  nodePacked 49 2 false
    [(0x7dfcb119dd1dcdb4, .fork 25 13 57),
    (0x200000002002000, .force 51 50 (.fork 15 26 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c00a1080219_80000004e270900 : Winning 22 0x10c00a1080219 0x80000004e270900 :=
  nodePacked 22 1 false
    [(0xe7fef0ff1090f4e6, .fork 41 40 60),
    (0x1000010000000000, .fork 12 6 36)]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c00a1480219_80002004e270900,
     True.intro⟩

public theorem win_10c00a1080219_80002000e270900 : Winning 22 0x10c00a1080219 0x80002000e270900 :=
  nodePacked 56 1 false
    [(0xd6fef1ef00d0e4a4, .force 30 28 (.fork 12 6 36)),
    (0x2000001010001040, .force 1 2 (.force 5 13 (.force 63 23 (.fork 15 10 47))))]
    [1, 30] (by decide +kernel)
    ⟨transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_10c81460a0084_808000e08048c09,
     transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_10c81460a0084_888000e08048809,
     True.intro⟩

public theorem win_10c14c4421000_800040002324c088 : Winning 22 0x10c14c4421000 0x800040002324c088 :=
  nodePacked 11 0 false
    [(0x7efeb0eb18992777, .fork 41 40 56),
    (0x100030000000000, .force 10 58 (.force 0 51 (.fork 8 4 9)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c14c4421000_800040002324c808 : Winning 22 0x10c14c4421000 0x800040002324c808 :=
  nodePacked 7 0 false
    [(0x7fee330218992777, .force 37 52 (.force 47 32 (.fork 39 35 38))),
    (0x80c900000000, .force 52 37 (.force 4 20 (.fork 0 8 51))),
    (0x10002000000000, .force 0 51 (.force 32 16 (.fork 40 41 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10ec041082008_a01200e448080 : Winning 22 0x10ec041082008 0xa01200e448080 :=
  nodePacked 52 0 false
    [(0xffe46017b0b35f77, .fork 35 44 47),
    (0x900800000000, .force 46 34 (.force 63 23 (.fork 12 29 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10ec041082008_1a01200e448000 : Winning 22 0x10ec041082008 0x1a01200e448000 :=
  nodePacked 7 0 false
    [(0xffe46017b0b35f77, .fork 35 44 47),
    (0x900800000000, .fork 23 55 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_1118480201809_80008e4900028010 : Winning 22 0x1118480201809 0x80008e4900028010 :=
  nodePacked 37 1 false
    [(0x6ffe60126fcd67e6, .fork 60 20 28),
    (0x1000000010100000, .force 2 1 (.fork 18 33 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1144ac0401800_d100e22004008000 : Winning 22 0x1144ac0401800 0xd100e22004008000 :=
  nodePacked 61 0 false
    [(0xefe08803abf67ff, .force 32 34 (.fork 36 24 40)),
    (0x11501000000, .force 28 29 (.fork 25 19 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_11c42c0401800_d100e22004008000 : Winning 22 0x11c42c0401800 0xd100e22004008000 :=
  nodePacked 61 0 false
    [(0xebe019d3bbb65b7, .force 3 18 (.fork 6 9 54)),
    (0x40000000040248, .force 28 29 (.fork 25 19 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000416c21009_d0010011d0014 : Winning 22 0x2000416c21009 0xd0010011d0014 :=
  nodePacked 52 1 false
    [(0xffe0ffcbe820cf62, .fork 37 7 13),
    (0x2000002080, .fork 60 41 44)]
    [] (by decide +kernel)
    True.intro

public theorem win_2000506849300_90400882b2001 : Winning 22 0x2000506849300 0x90400882b2001 :=
  nodePacked 63 1 false
    [(0x7ff4f3fa71504cb6, .fork 3 6 43),
    (0x80000000048, .force 35 33 (.force 11 10 (.fork 41 56 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200210460920a_d020002032841 : Winning 22 0x200210460920a 0xd020002032841 :=
  nodePacked 34 2 false
    [(0x4000504800084404, .force 18 30 (.force 47 42 (.force 63 31 (.fork 23 20 43)))),
    (0xbff02992b99001b0, .force 42 47 (.force 46 38 (.force 62 2 (.fork 30 14 18)))),
    (0x840040000000, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200250460920a_d020002072841,
     True.intro⟩

public theorem win_2002a82610401_4290400040e2008 : Winning 22 0x2002a82610401 0x4290400040e2008 :=
  nodePacked 63 1 false
    [(0x7bd47bd579905bd6, .fork 15 5 47),
    (0x800000008020, .force 41 45 (.force 20 23 (.force 60 40 (.fork 61 1 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004204209388_222822002870 : Winning 22 0x2004204209388 0x222822002870 :=
  nodePacked 61 0 false
    [(0xdff0dd95d9db0407, .force 48 18 (.fork 50 14 51)),
    (0xd000000044000, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.force 20 22 (.force 60 62 (.fork 0 40 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004204209388_322022002870 : Winning 22 0x2004204209388 0x322022002870 :=
  nodePacked 61 0 false
    [(0xdff00d9dd9db0407, .force 48 18 (.fork 50 14 51)),
    (0xc000000004000, .force 18 48 (.force 17 1 (.fork 16 19 31))),
    (0x1000000040000, .force 1 17 (.force 0 2 (.force 63 42 (.fork 31 16 47))))]
    [46, 47] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_398420420000d_104073501040002,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_398420420000d_104073500040102,
     True.intro⟩

public theorem win_2004204209388_722002002870 : Winning 22 0x2004204209388 0x722002002870 :=
  nodePacked 47 0 false
    [(0x5ffd0d9d59de4407, .fork 31 16 63),
    (0x8000000080010000, .force 48 18 (.fork 50 14 51))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20240140291a1_2020e2202e10,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20240140291a1_20000020e2202e10,
     True.intro⟩

public theorem win_2004204209388_b22002002870 : Winning 22 0x2004204209388 0xb22002002870 :=
  nodePacked 46 0 false
    [(0x8000000400000001, .force 48 18 (.fork 50 14 51)),
    (0x5ffd0999d9df4406, .force 42 34 (.fork 63 0 29)),
    (0x2000000000000000, .force 29 63 (.force 48 18 (.fork 50 14 51)))]
    [29, 42] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20240440291a1_2020b2202e10,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20240440291a1_20b2602e10,
     True.intro⟩

public theorem win_2004204209388_2000222802002870 : Winning 22 0x2004204209388 0x2000222802002870 :=
  nodePacked 29 0 false
    [(0xdff0dd95d9db0407, .force 48 18 (.fork 50 14 51)),
    (0xd000000044000, .force 31 16 (.fork 63 46 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004204209388_2000322002002870 : Winning 22 0x2004204209388 0x2000322002002870 :=
  nodePacked 29 0 false
    [(0x5ffd0d9d59de4407, .force 31 16 (.fork 63 46 47)),
    (0x8000000080010000, .force 48 18 (.fork 50 14 51)),
    (0x800000000000, .force 46 63 (.force 48 18 (.fork 50 14 51)))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004224209388_2000722002002870,
     True.intro⟩

public theorem win_2004802609405_d0400040c4128 : Winning 22 0x2004802609405 0xd0400040c4128 :=
  nodePacked 33 1 false
    [(0x20000002, .force 41 44 (.fork 37 13 45)),
    (0xfff0fbb5d9912ad0, .fork 17 1 29)]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004a02609405_d0400040e4128,
     True.intro⟩

public theorem win_2004802609405_d040204084128 : Winning 22 0x2004802609405 0xd040204084128 :=
  nodePacked 18 1 false
    [(0x2220000000002202, .force 44 41 (.force 60 28 (.fork 20 23 40))),
    (0xddd0e9b5f99308d0, .force 41 44 (.force 57 9 (.fork 61 1 53))),
    (0x120000000000, .force 4 55 (.force 20 23 (.force 52 36 (.fork 37 7 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a001e05808_d02400e108200 : Winning 22 0x200a001e05808 0xd02400e108200 :=
  nodePacked 57 0 false
    [(0xfd60ed17f00f2577, .fork 7 52 55),
    (0x90000000000080, .fork 53 5 61)]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_30ec041084008_801200e44b080,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_30ec041084008_1801200e44b000,
     True.intro⟩

public theorem win_200a001e05808_d02480e108000 : Winning 22 0x200a001e05808 0xd02480e108000 :=
  nodePacked 44 0 false
    [(0xfd60ed17f00f2577, .fork 7 52 55),
    (0x290000000000080, .force 9 6 (.force 63 43 (.force 8 10 (.fork 0 4 42))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_207808300c011_d087004211020,
     True.intro⟩

public theorem win_200a001e05808_d12400e108000 : Winning 22 0x200a001e05808 0xd12400e108000 :=
  nodePacked 35 0 false
    [(0xfd60ed17f00f2577, .fork 7 52 55),
    (0x290000000000080, .force 9 6 (.fork 43 47 63))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a801e05808_d12400e108200,
     True.intro⟩

public theorem win_200c000429928_80202022a020d0 : Winning 22 0x200c000429928 0x80202022a020d0 :=
  nodePacked 61 0 false
    [(0x1000020000000601, .force 33 1 (.force 48 18 (.fork 51 27 50))),
    (0xcf7ddd1fdd1d4006, .force 41 60 (.fork 10 0 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c000429928_2080002022a020d0 : Winning 22 0x200c000429928 0x2080002022a020d0 :=
  nodePacked 45 0 false
    [(0x200000603, .force 41 60 (.force 35 44 (.fork 51 19 27))),
    (0xdf7ddf1ddd1d4004, .force 1 33 (.fork 10 0 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_20164004c9080_1019121b00000008 : Winning 22 0x20164004c9080 0x1019121b00000008 :=
  nodePacked 56 0 false
    [(0xeca4ec80fda00f67, .force 16 17 (.fork 13 14 25)),
    (0x200000002026000, .force 54 6 (.force 2 50 (.fork 42 46 62)))]
    [4, 16, 20, 54] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a20_10101011004090d8,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a20_10101010004091d8,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a20_10101110004090d8,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_9026810104a20_10103010004090d8,
     True.intro⟩

public theorem win_2020527088010_d000208071101 : Winning 22 0x2020527088010 0xd000208071101 :=
  nodePacked 3 1 false
    [(0xfef0fdf8d0f06666, .fork 11 7 56),
    (0x100000000000880, .fork 22 28 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_202810360c004_d007004011011 : Winning 22 0x202810360c004 0xd007004011011 :=
  nodePacked 8 1 false
    [(0xb7f0f90af80c2eea, .force 20 23 (.fork 42 59 62)),
    (0x4800040400800000, .force 17 29 (.fork 1 33 61))]
    [17, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c104_d007004031011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c104_d007004111011,
     True.intro⟩

public theorem win_202810360c004_d007004011101 : Winning 22 0x202810360c004 0xd007004011101 :=
  nodePacked 4 1 false
    [(0xa000400220000002, .force 6 10 (.force 7 5 (.fork 3 11 60))),
    (0x5ff0bd0cd89c2ee8, .force 17 29 (.fork 1 33 61))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202810360c014_d007004031101,
     True.intro⟩

public theorem win_202810360c004_d007004031001 : Winning 22 0x202810360c004 0xd007004031001 :=
  nodePacked 34 1 false
    [(0x2220000000040202, .force 19 28 (.force 23 20 (.force 7 55 (.fork 3 11 60)))),
    (0xddd0fd0af8902ce8, .force 61 1 (.fork 57 9 53))]
    [4, 8, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d007004031011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d007004031101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d0070040b1001,
     True.intro⟩

public theorem win_202850260c004_d007004031001 : Winning 22 0x202850260c004 0xd007004031001 :=
  nodePacked 24 1 false
    [(0x2220000000040202, .force 19 28 (.force 23 20 (.force 7 55 (.fork 3 11 60)))),
    (0xddd0fd0af8902ce8, .force 61 1 (.fork 57 9 53))]
    [4, 8, 19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d007004031011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d007004031101,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c004_d0070040b1001,
     True.intro⟩

public theorem win_202850260c004_d0070040b0001 : Winning 22 0x202850260c004 0xd0070040b0001 :=
  nodePacked 18 1 false
    [(0xedb0fd02f9900db2, .force 12 13 (.force 9 57 (.fork 3 6 60))),
    (0x1240000000002248, .force 35 33 (.force 43 47 (.fork 42 40 62))),
    (0x800000000, .force 3 60 (.force 57 9 (.fork 61 1 53)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850264c004_d0070040b1001,
     True.intro⟩

public theorem win_2040224009291_2100222003002d00 : Winning 22 0x2040224009291 0x2100222003002d00 :=
  nodePacked 40 1 false
    [(0x2006a, .force 21 63 (.force 31 16 (.force 28 30 (.fork 60 20 44)))),
    (0xdefdd8ddd8fd4004, .force 1 17 (.fork 6 3 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040224009291_2100232002002d00 : Winning 22 0x2040224009291 0x2100232002002d00 :=
  nodePacked 24 1 false
    [(0x2006a, .force 21 63 (.force 16 31 (.fork 48 32 36))),
    (0xdefdd8ddd8fd4004, .force 1 17 (.fork 6 3 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_2040816c41001_d001041190018 : Winning 22 0x2040816c41001 0xd001041190018 :=
  nodePacked 52 1 false
    [(0xffe0fbc7a822cf66, .fork 37 7 13),
    (0x2000002080, .force 62 2 (.force 63 21 (.fork 60 44 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2046422308008_29408200422081 : Winning 22 0x2046422308008 0x29408200422081 :=
  nodePacked 63 1 false
    [(0x7fd433185d0c5f76, .force 23 43 (.fork 47 31 32)),
    (0x10000, .force 32 47 (.force 55 4 (.force 43 23 (.force 41 40 (.force 61 1 (.force 60 62 (.force 30 45 (.force 44 35 (.fork 28 12 31))))))))),
    (0x80000800000, .force 55 4 (.fork 47 31 32)),
    (0x800080000000, .force 43 23 (.force 55 4 (.force 41 40 (.force 61 1 (.force 60 62 (.force 44 35 (.force 12 28 (.fork 9 6 57))))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1084181404101041,
     True.intro⟩

public theorem win_2046422308008_29408200422801 : Winning 22 0x2046422308008 0x29408200422801 :=
  nodePacked 63 1 false
    [(0x7fd43b185d8c57f6, .fork 47 31 32),
    (0x10000, .force 32 47 (.force 43 23 (.force 41 40 (.force 61 1 (.force 60 62 (.force 30 45 (.force 44 35 (.fork 28 12 31)))))))),
    (0x800080000000, .force 43 23 (.force 41 40 (.force 61 1 (.force 60 62 (.force 44 35 (.force 9 57 (.fork 12 6 28)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1082181404101041,
     True.intro⟩

public theorem win_2046422308008_29408300422001 : Winning 22 0x2046422308008 0x29408300422001 :=
  nodePacked 16 1 false
    [(0x7bd4bb18408c5ff6, .force 24 28 (.fork 26 27 31)),
    (0x19000000, .force 8 59 (.force 11 7 (.force 26 31 (.fork 10 9 58)))),
    (0x84000000, .force 8 59 (.force 11 7 (.force 9 10 (.force 6 12 (.force 24 28 (.force 40 56 (.fork 41 43 57)))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2046422318008_429408300422001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2046422318008_8029408300422001,
     True.intro⟩

public theorem win_2046422308008_29428200422001 : Winning 22 0x2046422308008 0x29428200422001 :=
  nodePacked 63 1 false
    [(0x7fd439185d8c5ff6, .fork 47 31 32),
    (0x10000, .force 32 47 (.force 43 23 (.force 59 8 (.fork 11 7 27)))),
    (0x800080000000, .force 59 8 (.force 43 23 (.fork 11 7 27)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080183404101041,
     True.intro⟩

public theorem win_2046422308008_a9408200422001 : Winning 22 0x2046422308008 0xa9408200422001 :=
  nodePacked 63 1 false
    [(0x7f043b185d8c5776, .force 7 11 (.fork 47 31 32)),
    (0x880, .force 23 43 (.fork 47 31 32)),
    (0x10000, .force 32 47 (.force 43 23 (.force 7 11 (.force 41 40 (.force 61 1 (.force 60 62 (.force 30 45 (.force 44 35 (.fork 28 12 31))))))))),
    (0x800080000000, .force 59 8 (.force 43 23 (.force 7 11 (.force 41 40 (.force 61 1 (.force 60 62 (.force 44 35 (.force 9 57 (.fork 12 6 28)))))))))]
    [32, 52, 54] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080181404101045,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080081404105045,
     transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080081404101445,
     True.intro⟩

public theorem win_2046422308008_229408200422001 : Winning 22 0x2046422308008 0x229408200422001 :=
  nodePacked 60 1 false
    [(0x69d40b180d8c5ff6, .force 30 45 (.force 31 28 (.fork 47 32 63))),
    (0x10000, .force 32 47 (.force 11 7 (.force 59 8 (.force 43 27 (.force 41 40 (.force 61 1 (.fork 63 23 62))))))),
    (0xb000d0000000, .force 11 7 (.force 59 8 (.force 43 27 (.force 41 40 (.force 61 1 (.fork 63 23 62))))))]
    [32, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9070012e08020_1200082061181101,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9070012e08020_1200482061181001,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_9070012e08020_9200082061181001,
     True.intro⟩

public theorem win_2046422308008_429408200422001 : Winning 22 0x2046422308008 0x429408200422001 :=
  nodePacked 63 1 false
    [(0x7bd43b185d8c5ff6, .fork 47 31 32),
    (0x10000, .force 32 47 (.force 43 23 (.force 59 8 (.fork 11 7 27)))),
    (0x800080000000, .force 59 8 (.force 43 23 (.fork 11 7 27)))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080181404101241,
     True.intro⟩

public theorem win_2046422308008_829408200422001 : Winning 22 0x2046422308008 0x829408200422001 :=
  nodePacked 63 1 false
    [(0x77d43b185d8c5ff6, .fork 47 31 32),
    (0x80010000, .force 32 47 (.force 43 23 (.force 40 41 (.force 7 11 (.force 4 55 (.fork 36 44 52)))))),
    (0x800000000000, .force 43 23 (.force 41 40 (.force 7 11 (.force 4 55 (.force 6 5 (.fork 9 12 57))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00018_1080181404101043,
     True.intro⟩

public theorem win_2046422308008_8029408200422001 : Winning 22 0x2046422308008 0x8029408200422001 :=
  nodePacked 58 1 false
    [(0x7354bb18408c5bf6, .force 26 10 (.force 16 31 (.fork 24 27 28))),
    (0x4000400, .force 11 7 (.force 59 8 (.force 43 27 (.force 41 40 (.fork 57 9 56))))),
    (0x10000, .force 32 47 (.force 11 7 (.force 10 26 (.fork 8 9 59)))),
    (0x80000099000000, .force 59 8 (.force 56 57 (.force 26 10 (.fork 11 7 41)))),
    (0x800000000000000, .force 55 4 (.force 26 10 (.force 16 31 (.fork 24 27 28))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym70 (by decide +kernel) (by decide +kernel) win_9074040e00210_1080181404101049,
     True.intro⟩

public theorem win_204800340c019_d0070042010a0 : Winning 22 0x204800340c019 0xd0070042010a0 :=
  nodePacked 53 1 false
    [(0x4000000000000006, .force 57 61 (.fork 41 9 60)),
    (0xbfd0fb0f789e2f40, .fork 2 1 62)]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_302c041284009_800200e45b080,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_302c041284009_1800200e45b000,
     True.intro⟩

public theorem win_204800340c019_d007004211080 : Winning 22 0x204800340c019 0xd007004211080 :=
  nodePacked 31 1 false
    [(0x4020000000000006, .force 5 10 (.force 8 59 (.force 40 56 (.fork 41 43 60)))),
    (0xbfd0fb0f789e2f40, .fork 2 1 62)]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204808340c019_d0070042110a0,
     True.intro⟩

public theorem win_204800340c019_d007084201080 : Winning 22 0x204800340c019 0xd007084201080 :=
  nodePacked 16 1 false
    [(0xffd0fb0f68862f46, .fork 28 19 20),
    (0x20000010180000, .force 5 10 (.fork 2 1 62))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204800341c019_d0070842010a0,
     True.intro⟩

public theorem win_204a441021009_d00000e4c8004 : Winning 22 0x204a441021009 0xd00000e4c8004 :=
  nodePacked 28 1 false
    [(0xfff0bb0b20316ff2, .fork 38 36 46),
    (0x401000800000, .force 31 29 (.force 20 16 (.fork 60 40 44)))]
    [31, 38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a451021009_d00008e4c8004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a451021009_d00400e4c8004,
     True.intro⟩

public theorem win_204a441021009_d00001e448004 : Winning 22 0x204a441021009 0xd00001e448004 :=
  nodePacked 19 1 false
    [(0xfff0bb0ba0b16ff2, .fork 38 36 46),
    (0x401000000000, .force 33 1 (.fork 32 35 47))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a4410a1009_d00401e448004,
     True.intro⟩

public theorem win_204a441021009_d00400e448004 : Winning 22 0x204a441021009 0xd00400e448004 :=
  nodePacked 14 1 false
    [(0x40800b00000002, .force 6 9 (.force 63 21 (.fork 46 29 62))),
    (0xffb07b10a0b12fb0, .force 33 1 (.fork 32 35 47))]
    [6, 19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a441025009_d00400e448044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a441025009_d00400e4c8004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a441025009_d00401e448004,
     True.intro⟩

public theorem win_204a441081009_d00400e448004 : Winning 22 0x204a441081009 0xd00400e448004 :=
  nodePacked 14 1 false
    [(0x3bb0bb1b90932fb2, .force 46 62 (.fork 63 21 29)),
    (0x200000, .force 46 62 (.force 47 32 (.force 43 35 (.fork 63 23 29)))),
    (0x20000000, .force 46 62 (.force 47 32 (.force 43 35 (.fork 63 21 23)))),
    (0xc440400000000000, .force 6 9 (.force 47 32 (.force 43 35 (.force 8 4 (.fork 40 41 56)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204a441085009_d00400e448044,
     True.intro⟩

public theorem win_206001400188b_10000200268a224 : Winning 22 0x206001400188b 0x10000200268a224 :=
  nodePacked 53 4 false
    [(0xeedde0dfc9054550, .force 40 43 (.fork 60 20 44)),
    (0x1000190020000000, .force 17 33 (.force 51 34 (.force 58 10 (.fork 48 50 63))))]
    [17, 20, 23] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3164010801091_1010003802702120,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3164010801091_1010003802722100,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3164010801091_1010003822702100,
     True.intro⟩

public theorem win_2061804609020_800e00a0a2009 : Winning 22 0x2061804609020 0x800e00a0a2009 :=
  nodePacked 34 1 false
    [(0x2, .force 2 62 (.fork 18 30 50)),
    (0x4, .force 1 61 (.force 32 33 (.fork 40 43 44))),
    (0xbff1f90331114fd0, .force 18 30 (.fork 2 50 62)),
    (0x40000, .force 16 31 (.force 23 20 (.force 40 43 (.fork 32 33 44)))),
    (0x800000, .force 31 16 (.force 18 30 (.fork 2 50 62))),
    (0x40040000c0000000, .force 23 20 (.force 32 33 (.fork 40 43 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2061804609020_800e40a082009 : Winning 22 0x2061804609020 0x800e40a082009 :=
  nodePacked 17 1 false
    [(0x2000000200000002, .force 2 62 (.force 31 16 (.force 58 10 (.force 63 47 (.fork 48 24 53))))),
    (0xdff5f90171154fd4, .fork 1 33 61),
    (0x800000, .force 31 16 (.fork 1 33 61)),
    (0x80000000, .force 23 20 (.fork 1 33 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2062092140208_201080144e12000 : Winning 22 0x2062092140208 0x201080144e12000 :=
  nodePacked 0 1 false
    [(0x200200020006, .force 60 40 (.fork 12 6 44)),
    (0xfdfcd1dc2908ddf0, .force 1 2 (.fork 33 17 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_2062092840208_201080144712000 : Winning 22 0x2062092840208 0x201080144712000 :=
  nodePacked 0 1 false
    [(0x200200020006, .force 12 6 (.fork 8 4 59)),
    (0xfdfcd1dc2908ddf0, .force 1 2 (.fork 33 17 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620c0180409_1011000204670002 : Winning 22 0x20620c0180409 0x1011000204670002 :=
  nodePacked 56 2 false
    [(0xe4ecf9dd3980d0d4, .force 25 13 (.force 8 59 (.fork 9 11 57))),
    (0xa00000002002b20, .force 29 28 (.force 43 40 (.fork 23 27 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620c0180409_1101000204670002 : Winning 22 0x20620c0180409 0x1101000204670002 :=
  nodePacked 52 2 false
    [(0xe0a4f9dd3980d0f4, .force 25 13 (.force 9 57 (.fork 8 11 59))),
    (0xe48000002002b00, .force 29 28 (.force 47 32 (.fork 15 5 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20620c0181401_100010020467000a : Winning 22 0x20620c0181401 0x100010020467000a :=
  nodePacked 48 2 false
    [(0xeff0e99d3980c9d4, .force 25 13 (.fork 51 38 50)),
    (0xc004002002220, .force 29 28 (.force 4 8 (.fork 36 24 52)))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
