module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_102088214000b_202208aa0024 : Winning 23 0x102088214000b 0x202208aa0024 :=
  nodePacked 53 4 false
    [(0xefdedcd57501ffd0, .fork 60 22 40),
    (0x1000010000400000, .force 9 57 (.force 38 44 (.fork 12 6 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102088214000b_20202208aa0004 : Winning 23 0x102088214000b 0x20202208aa0004 :=
  nodePacked 5 4 false
    [(0xefdedcd57501ffd0, .fork 60 22 40),
    (0x1000010000400000, .fork 9 13 57)]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c50221001_10080000074d0008 : Winning 23 0x1020c50221001 0x10080000074d0008 :=
  nodePacked 27 1 false
    [(0x6db6b9f30090eff6, .force 29 31 (.fork 63 42 46)),
    (0x80004400a0000000, .force 38 44 (.fork 4 8 55))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c58221001_10480000074d0008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c58221001_12080000074d0008,
     True.intro⟩

public theorem win_1020c50221001_10480000064d0008 : Winning 23 0x1020c50221001 0x10480000064d0008 :=
  nodePacked 57 1 false
    [(0xed36edb3a090eee6, .force 38 44 (.fork 4 8 55)),
    (0x80100008000110, .force 24 36 (.force 1 61 (.fork 33 32 49)))]
    [24, 38] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1040ca4411010_880040022e000d,
     transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1040ca4411010_80880040022e0009,
     True.intro⟩

public theorem win_1020c50221001_12080000064d0008 : Winning 23 0x1020c50221001 0x12080000064d0008 :=
  nodePacked 54 1 false
    [(0x2002000308000002, .force 24 36 (.force 4 8 (.fork 38 44 55))),
    (0xcdb4fdf0a090eff4, .force 33 32 (.fork 1 49 61))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1144ac0401800_d100e22004008000,
     True.intro⟩

public theorem win_1021814320008_1000110700001013 : Winning 23 0x1021814320008 0x1000110700001013 :=
  nodePacked 8 2 false
    [(0xeffeece06acceee4, .fork 16 24 31),
    (0x81010000, .force 11 56 (.fork 15 7 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_1022a00606001_e20400408100a : Winning 23 0x1022a00606001 0xe20400408100a :=
  nodePacked 25 2 false
    [(0xfff0dd90f9968db4, .fork 32 16 34),
    (0x500010040, .force 9 57 (.force 53 5 (.fork 63 42 58)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1022a02606001_e20400408120a,
     True.intro⟩

public theorem win_1024004c01828_11800080022200d0 : Winning 23 0x1024004c01828 0x11800080022200d0 :=
  nodePacked 29 0 false
    [(0x6e7eb53fd91de707, .fork 63 43 46),
    (0x8000480000000000, .fork 18 30 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_1024004c01828_11800080222000d0 : Winning 23 0x1024004c01828 0x11800080222000d0 :=
  nodePacked 17 0 false
    [(0xee7efd3d9919e707, .fork 18 30 33),
    (0x240040000, .force 14 50 (.fork 15 13 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024006805028_200c000020702202 : Winning 23 0x1024006805028 0x200c000020702202 :=
  nodePacked 45 0 false
    [(0xdff2ddafd00f8dd5, .fork 24 27 36),
    (0x1009000000, .fork 33 18 37)]
    [] (by decide +kernel)
    True.intro

public theorem win_1024006805028_200c200000702202 : Winning 23 0x1024006805028 0x200c200000702202 :=
  nodePacked 29 0 false
    [(0x5ff295bfd90f8dd5, .fork 63 43 46),
    (0x8000480000000000, .fork 24 27 36)]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623002_202200200700000d : Winning 23 0x1024008623002 0x202200200700000d :=
  nodePacked 57 4 false
    [(0x900000000002b0, .force 15 14 (.force 51 39 (.fork 54 6 60))),
    (0x40000000000040, .force 20 23 (.force 44 35 (.force 60 28 (.force 4 55 (.fork 52 36 56))))),
    (0xdd0cfd9ff09dcd00, .force 4 55 (.force 5 9 (.fork 6 7 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623002_220200200700000d : Winning 23 0x1024008623002 0x220200200700000d :=
  nodePacked 53 4 false
    [(0xd0000000000050, .force 23 20 (.force 31 19 (.force 63 58 (.fork 15 14 47)))),
    (0xdd0cfd9ff09dcfa0, .force 55 4 (.fork 54 6 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623004_202200200700000b : Winning 23 0x1024008623004 0x202200200700000b :=
  nodePacked 57 4 false
    [(0xdd0cfd9ff09d0bb0, .force 6 54 (.fork 14 10 15)),
    (0x40000000000040, .force 55 4 (.force 15 14 (.force 39 51 (.fork 23 7 20)))),
    (0x9000000000c400, .force 54 6 (.force 44 35 (.fork 60 28 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024008623004_220200200700000b : Winning 23 0x1024008623004 0x220200200700000b :=
  nodePacked 53 4 false
    [(0xd0000000000050, .force 42 62 (.force 46 34 (.fork 63 29 58))),
    (0xdd0cfd9ff09dcfa0, .force 54 6 (.fork 55 4 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024404682020_a002002071003 : Winning 23 0x1024404682020 0xa002002071003 :=
  nodePacked 33 2 false
    [(0x4, .force 3 60 (.fork 35 32 44)),
    (0xfff4ed90f990cec0, .fork 35 32 44),
    (0x100900000100, .force 4 55 (.fork 6 7 54))]
    [3, 4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682020_a00200207100b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024604682020_a002002071013,
     True.intro⟩

public theorem win_1024404682020_a002002071011 : Winning 23 0x1024404682020 0xa002002071011 :=
  nodePacked 8 1 false
    [(0xdff4fd9bf990cccc, .fork 1 9 61),
    (0x2000000000000200, .force 56 11 (.fork 60 3 52))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024404682120_a002002071013,
     True.intro⟩

public theorem win_1024442310008_80028044e0081 : Winning 23 0x1024442310008 0x80028044e0081 :=
  nodePacked 52 1 false
    [(0xff66fd83b980ff66, .fork 4 36 55),
    (0x80001000000010, .force 56 60 (.force 57 9 (.force 42 46 (.fork 59 8 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024442310008_180028044e0001 : Winning 23 0x1024442310008 0x180028044e0001 :=
  nodePacked 7 1 false
    [(0xfde6fd83a880ed36, .force 24 28 (.force 12 36 (.fork 9 6 57))),
    (0x200001011001240, .force 11 15 (.force 42 46 (.force 43 40 (.fork 59 8 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024442310080_180028044e0001 : Winning 23 0x1024442310080 0x180028044e0001 :=
  nodePacked 3 1 false
    [(0xfde6fd83a880ed36, .force 24 28 (.force 12 36 (.fork 9 6 57))),
    (0x200001011001240, .force 11 15 (.force 42 46 (.force 43 40 (.fork 59 8 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024808721000_1000102007802011 : Winning 23 0x1024808721000 0x1000102007802011 :=
  nodePacked 49 1 false
    [(0x2000000200000002, .force 51 50 (.force 3 19 (.fork 6 9 54))),
    (0xcffced95f00dcfec, .fork 1 33 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_1024808721000_1002102007800011 : Winning 23 0x1024808721000 0x1002102007800011 :=
  nodePacked 13 1 false
    [(0xe020000000008422, .force 6 54 (.force 3 9 (.force 18 33 (.fork 19 16 51)))),
    (0xd9ced97f00d4984, .force 1 61 (.force 9 5 (.fork 6 3 54))),
    (0x248, .force 15 14 (.force 39 51 (.force 47 43 (.force 63 31 (.force 29 46 (.fork 61 1 45)))))),
    (0x240000000000000, .force 15 14 (.force 61 1 (.force 29 45 (.force 46 63 (.force 42 34 (.force 43 40 (.fork 39 47 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1024808721000_1008102007800011 : Winning 23 0x1024808721000 0x1008102007800011 :=
  nodePacked 33 1 false
    [(0x20000000000000a2, .force 3 18 (.fork 6 9 54)),
    (0xcfb4ed95f00dcf0c, .force 54 6 (.fork 1 49 61)),
    (0x2040, .force 49 1 (.force 34 32 (.force 18 3 (.force 2 50 (.fork 42 46 62)))))]
    [49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024a08721000_100a102007800011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1024a08721000_1048102007800011,
     True.intro⟩

public theorem win_102600022a014_8000010701002b : Winning 23 0x102600022a014 0x8000010701002b :=
  nodePacked 27 6 false
    [(0xff76fd0ee0cc5fc0, .fork 39 36 51),
    (0x8009000000000, .force 12 14 (.force 45 33 (.force 60 30 (.fork 44 28 35))))]
    [20, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102600822a014_8000010711002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102600822a014_8000011701002b,
     True.intro⟩

public theorem win_102600022a014_8000010e01002b : Winning 23 0x102600022a014 0x8000010e01002b :=
  nodePacked 24 6 false
    [(0xff7efd8ef0dc0fc0, .fork 12 14 36),
    (0x1000005000, .force 45 33 (.force 60 30 (.force 52 56 (.force 22 7 (.force 6 54 (.force 61 29 (.fork 62 42 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026006c04040_44200041209208 : Winning 23 0x1026006c04040 0x44200041209208 :=
  nodePacked 60 0 false
    [(0xaaaadd9fb81f2537, .fork 52 7 56),
    (0x10000000000080, .force 11 56 (.force 44 35 (.force 36 39 (.force 40 32 (.force 10 2 (.fork 42 43 58)))))),
    (0x100000000000800, .force 7 52 (.fork 39 36 55))]
    [58, 62] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046026a02001_8002401200429420,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046026a02001_8002401000429422,
     True.intro⟩

public theorem win_1026006c04040_444000041209208 : Winning 23 0x1026006c04040 0x444000041209208 :=
  nodePacked 62 0 false
    [(0xbbbad99db81f2133, .force 45 33 (.fork 2 10 42)),
    (0x40200000c04, .force 7 52 (.fork 39 36 55)),
    (0x80, .force 11 56 (.fork 2 10 42))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_1046026a02002_8002401200429420,
     True.intro⟩

public theorem win_1026006c04040_4044000041209208 : Winning 23 0x1026006c04040 0x4044000041209208 :=
  nodePacked 58 0 false
    [(0xbbbad99db81f2133, .force 45 33 (.fork 10 2 42)),
    (0x40200000c04, .force 7 52 (.fork 39 36 55)),
    (0x80, .force 11 56 (.fork 10 2 42))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_10460a6240200_84004280080b9000,
     True.intro⟩

public theorem win_1026008201604_10000700805b : Winning 23 0x1026008201604 0x10000700805b :=
  nodePacked 7 5 false
    [(0xff6eec0ef00f6920, .force 39 36 (.force 23 55 (.fork 22 20 52))),
    (0x10100100000, .force 52 22 (.force 53 5 (.force 55 54 (.fork 39 23 36)))),
    (0x90009000c00000, .force 45 33 (.force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.force 11 8 (.fork 43 40 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008201604_10000700881b : Winning 23 0x1026008201604 0x10000700881b :=
  nodePacked 7 5 false
    [(0xffaeed9ff09f2120, .force 6 14 (.fork 22 52 54)),
    (0x404040, .force 53 5 (.force 63 58 (.force 33 45 (.force 39 36 (.force 46 29 (.force 55 23 (.force 51 59 (.force 50 49 (.fork 34 18 42))))))))),
    (0x10000000000000, .force 6 14 (.force 33 45 (.force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.fork 22 54 62))))))),
    (0x40000000000000, .force 6 14 (.force 33 45 (.force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.fork 22 52 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008388200_117450021 : Winning 23 0x1026008388200 0x117450021 :=
  nodePacked 30 1 false
    [(0xeffedd9ca0827dde, .fork 45 33 60),
    (0x1000200200000000, .fork 39 36 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026008388200_157410021 : Winning 23 0x1026008388200 0x157410021 :=
  nodePacked 18 1 false
    [(0xfffedd9c00827dd6, .fork 33 3 45),
    (0x200220000008, .force 31 23 (.fork 39 36 51))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10260083c8200_1d7410021,
     True.intro⟩

public theorem win_1026018001501_444150007000010 : Winning 23 0x1026018001501 0x444150007000010 :=
  nodePacked 62 1 false
    [(0xbbb2e80ee0ff6a0e, .force 15 5 (.fork 39 36 51)),
    (0x80090000080a0, .force 32 16 (.force 9 11 (.force 33 45 (.fork 3 6 18)))),
    (0x100000040, .force 36 39 (.force 9 11 (.force 5 15 (.force 1 13 (.fork 21 53 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026018001501_4404150007000010 : Winning 23 0x1026018001501 0x4404150007000010 :=
  nodePacked 54 1 false
    [(0xbbbae89e609ee0a2, .force 32 16 (.force 9 11 (.fork 6 3 22))),
    (0x80210a0c, .force 22 6 (.force 7 52 (.force 15 5 (.fork 39 36 51)))),
    (0x100000040, .force 36 39 (.force 33 45 (.force 3 18 (.force 11 9 (.fork 15 5 7)))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_321410c400009_8040e2602010800,
     True.intro⟩

public theorem win_1026028208101_1110210007110000 : Winning 23 0x1026028208101 0x1110210007110000 :=
  nodePacked 28 1 false
    [(0xee6edc9fc0ce6eee, .fork 4 12 55),
    (0x80000000001010, .force 36 39 (.fork 5 10 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_102609e000008_808e800001408800 : Winning 23 0x102609e000008 0x808e800001408800 :=
  nodePacked 59 0 false
    [(0x77705d9d60bb77f7, .fork 33 18 45),
    (0x200200040000, .force 21 16 (.fork 29 17 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_102609e000008_880e800001408800 : Winning 23 0x102609e000008 0x880e800001408800 :=
  nodePacked 55 0 false
    [(0x77707d9f609e77e7, .fork 21 4 16),
    (0x210010, .fork 33 18 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_1026180200a01_8000800202818128 : Winning 23 0x1026180200a01 0x8000800202818128 :=
  nodePacked 43 1 false
    [(0x77f660847d5674d6, .force 44 35 (.fork 40 36 42)),
    (0x8111800080000, .force 55 4 (.force 56 26 (.force 52 60 (.force 54 53 (.fork 22 6 7))))),
    (0x40000000000, .force 59 27 (.force 44 35 (.fork 36 39 40))),
    (0x800000000000000, .force 42 40 (.force 36 39 (.force 56 26 (.force 52 60 (.fork 4 20 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026180200a01_8000840202018128 : Winning 23 0x1026180200a01 0x8000840202018128 :=
  nodePacked 59 1 false
    [(0x77f660047d5674d6, .force 44 35 (.fork 36 39 40)),
    (0x8119800080000, .force 55 4 (.force 56 26 (.force 52 60 (.force 54 53 (.fork 22 6 7))))),
    (0x800000, .force 43 27 (.force 44 35 (.fork 36 39 40)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_1044428801089_84080026a8014,
     True.intro⟩

public theorem win_1026180200a01_8000880202018128 : Winning 23 0x1026180200a01 0x8000880202018128 :=
  nodePacked 23 1 false
    [(0x777e710c7d5e7446, .force 39 36 (.fork 55 4 7)),
    (0x80009000000090, .force 35 44 (.force 56 26 (.force 60 52 (.fork 20 22 40))))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026180a00a01_80008c0202018128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026180a00a01_8800880202018128,
     True.intro⟩

public theorem win_1026180200a01_8800800202018128 : Winning 23 0x1026180200a01 0x8800800202018128 :=
  nodePacked 42 1 false
    [(0x777660047d5674d6, .force 44 35 (.fork 36 39 40)),
    (0x8119800080000, .force 55 4 (.force 56 26 (.force 52 60 (.force 54 53 (.fork 22 6 7))))),
    (0x800000, .force 43 40 (.force 36 39 (.force 56 26 (.force 52 60 (.fork 4 20 55)))))]
    [43, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066180200a01_8800880202018128,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066180200a01_8880800202018128,
     True.intro⟩

public theorem win_1026424280400_2008008100078021 : Winning 23 0x1026424280400 0x2008008100078021 :=
  nodePacked 27 1 false
    [(0xdbf6b91ad3d07bde, .fork 42 46 58),
    (0x400440000000000, .force 25 24 (.force 28 22 (.fork 31 23 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102642c200400_2008008100078021 : Winning 23 0x102642c200400 0x2008008100078021 :=
  nodePacked 19 1 false
    [(0xdbf6b91ad3d07bde, .fork 42 46 58),
    (0x400440000000000, .force 25 24 (.force 28 22 (.fork 31 23 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102642c200400_20080081000b8021 : Winning 23 0x102642c200400 0x20080081000b8021 :=
  nodePacked 18 1 false
    [(0xdbf6a802d3d07bde, .force 35 44 (.fork 42 46 58)),
    (0x400551800000000, .force 3 33 (.fork 22 30 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026480008409_1048241004210020 : Winning 23 0x1026480008409 0x1048241004210020 :=
  nodePacked 57 1 false
    [(0x4000200040006, .force 11 7 (.fork 9 8 25)),
    (0xedb2d9897bda7bd0, .force 18 33 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026480008409_1208241004210020 : Winning 23 0x1026480008409 0x1208241004210020 :=
  nodePacked 54 1 false
    [(0x4000200040006, .force 7 11 (.fork 22 6 52)),
    (0xedb2d9897bda7bd0, .force 18 33 (.fork 2 1 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_1026808201204_10020700801b : Winning 23 0x1026808201204 0x10020700801b :=
  nodePacked 11 5 false
    [(0x20, .force 10 8 (.force 39 36 (.fork 43 47 59))),
    (0xf7fc6105f0dd60c0, .force 43 59 (.fork 39 36 47)),
    (0x40000000500, .force 5 53 (.force 39 36 (.fork 43 47 59))),
    (0x889000000000, .force 53 5 (.force 10 8 (.force 6 14 (.force 22 54 (.force 63 58 (.force 46 29 (.fork 42 34 62)))))))]
    [17, 49, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808201a04_10020702801b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808201a04_210020700801b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808201a04_80010020700801b,
     True.intro⟩

public theorem win_1026808201204_10020702001b : Winning 23 0x1026808201204 0x10020702001b :=
  nodePacked 49 5 false
    [(0xfff0ed05f0dd6de0, .force 51 50 (.fork 39 15 36)),
    (0x9000008000, .force 50 51 (.force 34 18 (.force 46 42 (.force 63 29 (.fork 53 5 58))))),
    (0x4000000000000, .force 53 5 (.force 63 58 (.force 39 36 (.force 47 43 (.fork 15 31 51)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1028206203804_10000700001822b,
     True.intro⟩

public theorem win_1026808201204_210020700001b : Winning 23 0x1026808201204 0x210020700001b :=
  nodePacked 17 5 false
    [(0x420000000000020, .force 39 36 (.force 15 51 (.force 47 43 (.force 63 31 (.force 46 29 (.fork 42 32 34)))))),
    (0x7bc4640470cd6dc0, .force 39 36 (.force 15 51 (.force 47 43 (.force 63 31 (.fork 53 5 58))))),
    (0x18090000100000, .force 36 39 (.force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.force 62 22 (.force 47 32 (.force 15 31 (.fork 14 13 30))))))))),
    (0x8000000080000000, .force 39 36 (.force 15 51 (.force 14 13 (.force 6 10 (.force 22 54 (.force 42 62 (.fork 43 40 47))))))),
    (0x800100000000, .force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.force 40 43 (.force 62 22 (.force 39 36 (.force 15 51 (.fork 14 13 30))))))))),
    (0x9000000000, .force 53 5 (.force 63 58 (.force 46 29 (.force 42 34 (.force 40 43 (.force 62 22 (.force 47 32 (.force 15 31 (.fork 14 13 30)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1026808221204_210020700801b,
     True.intro⟩

public theorem win_1028004603022_2000007002018209 : Winning 23 0x1028004603022 0x2000007002018209 :=
  nodePacked 7 2 false
    [(0xdf7efd0ff90e4d54, .fork 23 20 55),
    (0x100000, .force 4 6 (.force 30 18 (.force 55 23 (.force 56 11 (.force 60 52 (.force 28 44 (.force 29 31 (.force 63 46 (.force 58 53 (.fork 59 51 57)))))))))),
    (0x800000, .force 30 18 (.force 56 11 (.force 60 52 (.force 28 44 (.force 29 31 (.force 63 46 (.force 58 53 (.force 57 59 (.force 54 51 (.force 62 50 (.fork 42 2 10)))))))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10280046030a2_2080007002018209,
     True.intro⟩

public theorem win_102a0002024c1_12001000009b18 : Winning 23 0x102a0002024c1 0x12001000009b18 :=
  nodePacked 20 1 false
    [(0xff6cfd4fff0f4026, .fork 23 22 55),
    (0x80000000c00000, .force 32 16 (.fork 42 47 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a000604a10_100100b4e8 : Winning 23 0x102a000604a10 0x100100b4e8 :=
  nodePacked 0 1 false
    [(0xfe7afd0ffa9f0106, .force 38 55 (.fork 26 50 56)),
    (0x184004004000000, .force 32 16 (.fork 42 47 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_102a061600001_101820100e108000 : Winning 23 0x102a061600001 0x101820100e108000 :=
  nodePacked 4 1 false
    [(0x65a6994f908f6eee, .force 12 8 (.fork 63 42 46)),
    (0x8800440000000100, .force 5 53 (.force 7 6 (.fork 55 23 38))),
    (0x1000, .force 38 55 (.force 53 5 (.fork 63 42 58)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a061600011_105820100e108000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102a061600011_121820100e108000,
     True.intro⟩

public theorem win_102a061600001_105820000e108000 : Winning 23 0x102a061600001 0x105820000e108000 :=
  nodePacked 57 1 false
    [(0xed06dd0f908f6ffe, .fork 36 12 38),
    (0x1000, .force 38 36 (.force 4 55 (.force 53 5 (.fork 63 42 58)))),
    (0x4000000000, .force 12 36 (.force 4 8 (.fork 63 42 46))),
    (0x80000000000000, .force 53 5 (.fork 36 12 38))]
    [36, 53] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_10aa420600041_800044420082120a,
     transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_10aa420600041_800044420080122a,
     True.intro⟩

public theorem win_102a061600001_121820000e108000 : Winning 23 0x102a061600001 0x121820000e108000 :=
  nodePacked 54 1 false
    [(0xeda6dd0f908f6ffe, .fork 36 12 38),
    (0x1000, .fork 38 6 36),
    (0x4000000000, .force 12 36 (.force 4 8 (.fork 63 42 46)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym65 (by decide +kernel) (by decide +kernel) win_10aa420600201_800044420082104a,
     True.intro⟩

public theorem win_102c001284009_800000e45b000 : Winning 23 0x102c001284009 0x800000e45b000 :=
  nodePacked 30 1 false
    [(0x2002000000000006, .force 37 36 (.force 46 62 (.fork 42 34 63))),
    (0xdff4fd1fb0920ff0, .fork 1 2 61)]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c041284009_800200e45b000,
     True.intro⟩

public theorem win_102c001284009_800200e41b000 : Winning 23 0x102c001284009 0x800200e41b000 :=
  nodePacked 49 1 false
    [(0x2000000040000006, .force 18 33 (.force 35 44 (.force 43 47 (.fork 42 40 63)))),
    (0xdfe4fd1fb0920f70, .fork 1 2 61)]
    [7, 18, 52] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_204800340c019_d007004211080,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_204800340c019_d0070042010a0,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_204800340c019_d007084201080,
     True.intro⟩

public theorem win_102c041280009_800000e45b000 : Winning 23 0x102c041280009 0x800000e45b000 :=
  nodePacked 14 1 false
    [(0x2002000000000006, .force 37 36 (.force 46 62 (.fork 42 34 63))),
    (0xdff4fd1fb0920ff0, .fork 1 2 61)]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102c041284009_800200e45b000,
     True.intro⟩

public theorem win_102c041280009_800000e45d000 : Winning 23 0x102c041280009 0x800000e45d000 :=
  nodePacked 13 1 false
    [(0x2000000000000006, .force 37 36 (.force 53 5 (.fork 63 42 58))),
    (0xdff6fd3fb0920ff0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_102e082220004_a00102444000b : Winning 23 0x102e082220004 0xa00102444000b :=
  nodePacked 30 4 false
    [(0xdff400001999dff0, .force 35 44 (.force 33 45 (.force 32 34 (.fork 47 42 43)))),
    (0x2000640600002000, .force 35 44 (.force 47 43 (.force 63 15 (.fork 53 5 58)))),
    (0x990100000000, .force 45 33 (.force 53 5 (.force 55 4 (.force 52 54 (.fork 60 15 56)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102e0c2220004_a00182444000b,
     True.intro⟩

public theorem win_102e082220004_a00106440000b : Winning 23 0x102e082220004 0xa00106440000b :=
  nodePacked 18 4 false
    [(0x80000008890090, .force 35 44 (.force 34 50 (.fork 33 32 45))),
    (0xff74fd0f1110ff60, .force 19 16 (.force 23 27 (.fork 55 4 7)))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e082220004_a00182440000b : Winning 23 0x102e082220004 0xa00182440000b :=
  nodePacked 19 4 false
    [(0x80000048800090, .force 18 16 (.force 9 57 (.force 34 50 (.force 42 46 (.force 47 32 (.force 53 5 (.fork 63 15 58))))))),
    (0xff74fd071111ff60, .force 23 27 (.fork 55 4 7))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102e0822a0004_a00182444000b,
     True.intro⟩

public theorem win_102e400202c00_408041a04008088 : Winning 23 0x102e400202c00 0x408041a04008088 :=
  nodePacked 19 0 false
    [(0xfbd6f901fbd75055, .force 5 53 (.fork 9 1 8)),
    (0x20000000000322, .force 4 55 (.force 25 49 (.force 17 29 (.force 18 16 (.force 2 50 (.force 6 14 (.fork 22 28 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102e400282800_8041a04008488 : Winning 23 0x102e400282800 0x8041a04008488 :=
  nodePacked 58 0 false
    [(0x8000000000000001, .force 5 53 (.fork 1 9 61)),
    (0x7bd6f901fbd75356, .fork 53 5 63),
    (0x20000000000000, .force 61 1 (.force 29 45 (.fork 25 17 49)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_1041486400482_40000e00804880d,
     True.intro⟩

end TicTacToe.Qubic
