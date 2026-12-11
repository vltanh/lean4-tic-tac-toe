module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_180008019_8000004000210480 : Winning 27 0x180008019 0x8000004000210480 :=
  nodePacked 48 1 false
    [(0xe000e00064046, .force 12 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))),
    (0x7ff0ffb07fd83b20, .force 1 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008109_800842002002000 : Winning 27 0x180008109 0x800842002002000 :=
  nodePacked 49 1 false
    [(0xf7ed7bde7dbf5056, .force 11 7 (.fork 10 5 9)),
    (0x10000000400ea0, .force 48 16 (.force 33 18 (.fork 1 2 17)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180008109_802842002000000 : Winning 27 0x180008109 0x802842002000000 :=
  nodePacked 13 1 false
    [(0xf7fd7bde7dff0ee6, .fork 12 4 14),
    (0x5010, .force 5 10 (.fork 1 2 9))]
    [] (by decide +kernel)
    True.intro

public theorem win_180208009_842002000120 : Winning 27 0x180208009 0x842002000120 :=
  nodePacked 59 1 false
    [(0xf7fc7bde79de5ed6, .fork 16 26 48),
    (0x1000004010000, .force 11 7 (.force 27 43 (.force 19 23 (.fork 51 35 39))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2241608000_10010000410c8,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2241608000_1001000041288,
     True.intro⟩

public theorem win_180208009_842002002020 : Winning 27 0x180208009 0x842002002020 :=
  nodePacked 49 1 false
    [(0xf7fc7bde79de5cd4, .fork 16 26 48),
    (0x1000004010200, .force 1 2 (.force 17 33 (.force 51 34 (.force 27 39 (.fork 19 23 35)))))]
    [1, 8, 59] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2240608200_10000000410e8,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2240608200_10010000410c8,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2240608200_10000010410c8,
     True.intro⟩

public theorem win_180208009_2842002000020 : Winning 27 0x180208009 0x2842002000020 :=
  nodePacked 13 1 false
    [(0xf7fc7bde79de5ed6, .fork 16 26 48),
    (0x1000004010000, .force 12 14 (.force 1 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 38 54 (.fork 4 8 55)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_180209081_10842000400024,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_180209081_4010842000400020,
     True.intro⟩

public theorem win_180208009_800842002000020 : Winning 27 0x180208009 0x800842002000020 :=
  nodePacked 8 1 false
    [(0xf7fc7bde79de5ed6, .fork 16 26 48),
    (0x1000004010000, .force 1 2 (.force 4 12 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 55 38 39)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180208109_800842002002020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180208109_802842002000020,
     True.intro⟩

public theorem win_180400049_40004210404 : Winning 27 0x180400049 0x40004210404 :=
  nodePacked 58 1 false
    [(0x2110011001100a12, .force 38 54 (.force 41 60 (.force 35 44 (.force 34 33 (.fork 51 17 19))))),
    (0xcaefe8ee6a8ee1a0, .force 60 41 (.force 40 20 (.force 44 36 (.fork 12 9 28)))),
    (0x1000, .force 54 38 (.force 60 41 (.force 51 57 (.force 35 19 (.fork 34 17 33))))),
    (0x1000100010000000, .force 38 54 (.force 12 9 (.force 51 25 (.force 35 19 (.fork 34 17 33))))),
    (0x20000000000, .force 38 54 (.force 12 9 (.force 25 51 (.force 28 19 (.force 29 30 (.force 63 46 (.force 48 53 (.force 36 24 (.fork 44 40 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180400049_400040004210004 : Winning 27 0x180400049 0x400040004210004 :=
  nodePacked 10 1 false
    [(0xfbfefbde7b9e6802, .force 5 15 (.force 4 7 (.fork 12 8 9))),
    (0x10020000083b0, .force 38 54 (.force 41 60 (.force 35 44 (.force 34 33 (.fork 51 17 19))))),
    (0x1000, .force 54 38 (.force 60 41 (.force 51 57 (.force 35 19 (.fork 34 17 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180400049_8001842000008000 : Winning 27 0x180400049 0x8001842000008000 :=
  nodePacked 26 1 false
    [(0x6bde78de7b0e7fb6, .force 21 16 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000b10000, .force 2 1 (.force 14 10 (.fork 38 50 54)))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400049_8021842000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184400049_8401842000008000,
     True.intro⟩

public theorem win_180408009_4004210050 : Winning 27 0x180408009 0x4004210050 :=
  nodePacked 55 1 false
    [(0x7f7b77367b1e3706, .force 63 47 (.force 23 43 (.fork 7 11 39))),
    (0x8000800000000020, .force 7 11 (.force 39 23 (.force 51 27 (.force 35 19 (.fork 34 17 33))))),
    (0x88800800880, .force 5 10 (.force 2 1 (.force 47 63 (.fork 42 37 62))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2240600201_1001000041058,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2240600201_1000001041058,
     True.intro⟩

public theorem win_180408009_4004214040 : Winning 27 0x180408009 0x4004214040 :=
  nodePacked 50 1 false
    [(0x6000020000000006, .force 10 5 (.force 47 63 (.force 37 42 (.fork 7 11 52)))),
    (0x1f7b799e7b9e3fa0, .force 2 1 (.force 47 63 (.fork 42 37 62))),
    (0x8000842000000000, .force 2 1 (.force 34 18 (.force 35 33 (.fork 51 17 19))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2241600001_1001000041058,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2241600001_1001000041218,
     True.intro⟩

public theorem win_180408009_842002000104 : Winning 27 0x180408009 0x842002000104 :=
  nodePacked 59 1 false
    [(0xf775705675375672, .force 11 7 (.force 27 43 (.force 19 23 (.fork 51 35 39)))),
    (0x88098808880880, .force 16 48 (.force 26 21 (.force 30 18 (.fork 60 41 45)))),
    (0x20000000000, .force 11 7 (.force 43 27 (.force 23 63 (.force 21 20 (.fork 16 26 48)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_502c400008_8401400001001040,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_502c400008_8021400001001040,
     True.intro⟩

public theorem win_180408009_842002000180 : Winning 27 0x180408009 0x842002000180 :=
  nodePacked 59 1 false
    [(0xe3fc59dc30ba5a76, .force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45)))),
    (0x140022004d000400, .force 48 16 (.force 33 18 (.force 34 35 (.force 1 2 (.fork 17 49 51))))),
    (0x1000200050000, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 27 19 (.fork 43 11 63))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_502c400008_8401400001041000,
     transportedSparse sym190 (by decide +kernel) (by decide +kernel) win_502c400008_8021400001041000,
     True.intro⟩

public theorem win_180408009_842002002004 : Winning 27 0x180408009 0x842002002004 :=
  nodePacked 49 1 false
    [(0xf7f07bd07db05ef2, .force 48 16 (.force 51 50 (.force 35 19 (.fork 34 17 33)))),
    (0x1000000010000, .force 7 11 (.force 5 10 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 34 17 33)))))))),
    (0xc000e000e0000, .force 11 7 (.force 16 48 (.force 41 60 (.fork 26 21 56))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248600001_1048208000108000,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248600001_1208208000108000,
     True.intro⟩

public theorem win_180408009_842002002080 : Winning 27 0x180408009 0x842002002080 :=
  nodePacked 49 1 false
    [(0x200060006, .force 16 48 (.force 21 26 (.force 20 23 (.fork 60 40 41)))),
    (0xf7fc7bdc7db85e70, .force 1 2 (.force 48 16 (.fork 33 17 18))),
    (0x1000000010000, .force 1 2 (.force 17 33 (.force 51 34 (.force 19 35 (.fork 27 23 39)))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248600001_1048208000008020,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248600001_1208208000008020,
     True.intro⟩

public theorem win_180408009_862000010080 : Winning 27 0x180408009 0x862000010080 :=
  nodePacked 33 1 false
    [(0xa000c02022006, .force 10 5 (.force 18 48 (.force 30 26 (.force 60 45 (.force 40 20 (.force 44 36 (.fork 28 12 29))))))),
    (0xfff570d07dbc5f70, .force 1 2 (.force 17 49 (.fork 34 35 51)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380408009_872000010080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_380408009_8e2000010080,
     True.intro⟩

public theorem win_180408009_2842002000004 : Winning 27 0x180408009 0x2842002000004 :=
  nodePacked 13 1 false
    [(0x400000200025662, .force 11 7 (.force 41 60 (.force 26 56 (.fork 16 21 48)))),
    (0xf3fd7bdc79bd0890, .force 5 10 (.force 9 1 (.fork 12 6 14))),
    (0x4000000, .force 11 7 (.force 12 14 (.force 8 4 (.fork 9 6 10))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040a009_2842002000104,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040a009_802842002000004,
     True.intro⟩

public theorem win_180408009_2842002000080 : Winning 27 0x180408009 0x2842002000080 :=
  nodePacked 13 1 false
    [(0x626, .force 12 14 (.force 48 16 (.force 36 24 (.force 40 44 (.fork 60 20 41))))),
    (0xf7fd7bde7dbf5850, .force 1 2 (.fork 5 9 10))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040a009_2842002000180,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040a009_802842002000080,
     True.intro⟩

public theorem win_180408009_4004004210040 : Winning 27 0x180408009 0x4004004210040 :=
  nodePacked 14 1 false
    [(0x7e6b799e7b9e3726, .force 7 11 (.force 37 52 (.fork 47 42 63))),
    (0x8110862000000880, .force 1 2 (.force 13 12 (.fork 5 9 10)))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c009_4004004210050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c009_84004004210040,
     True.intro⟩

public theorem win_180408009_80004004210040 : Winning 27 0x180408009 0x80004004210040 :=
  nodePacked 4 1 false
    [(0xe000862000000006, .force 8 12 (.force 11 7 (.fork 10 5 9))),
    (0x1f7b799e7b9e3fa0, .force 2 1 (.force 42 62 (.fork 47 37 63)))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408019_80004004214040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408019_84004004210040,
     True.intro⟩

public theorem win_180408009_800842002000004 : Winning 27 0x180408009 0x800842002000004 :=
  nodePacked 8 1 false
    [(0xf7fd7bde7dbf5052, .force 11 7 (.fork 10 5 9)),
    (0xca0, .force 12 4 (.force 60 41 (.force 44 28 (.fork 40 20 36)))),
    (0x200, .force 7 11 (.force 4 12 (.fork 5 6 10)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408109_800842002002004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408109_802842002000004,
     True.intro⟩

public theorem win_180408009_800842002000080 : Winning 27 0x180408009 0x800842002000080 :=
  nodePacked 8 1 false
    [(0xf7dd73de759f4006, .force 10 5 (.force 9 11 (.fork 12 4 6))),
    (0x20080008001e70, .force 41 60 (.force 1 2 (.force 21 61 (.fork 16 26 48)))),
    (0x200000, .force 12 4 (.force 1 2 (.force 9 6 (.fork 5 10 13))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408109_800842002002080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_180408109_802842002000080,
     True.intro⟩

public theorem win_180408009_1000842000010080 : Winning 27 0x180408009 0x1000842000010080 :=
  nodePacked 51 1 false
    [(0xeff77bd07fb07f76, .force 34 17 (.fork 35 19 33)),
    (0xe000e0000, .force 2 1 (.force 10 5 (.force 6 14 (.force 38 54 (.fork 12 9 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180409008_842004000480 : Winning 27 0x180409008 0x842004000480 :=
  nodePacked 58 0 false
    [(0xeaff00940bbf6377, .force 60 41 (.force 28 44 (.fork 30 29 45))),
    (0x800, .force 14 13 (.force 41 60 (.force 9 6 (.force 25 57 (.force 19 28 (.force 27 23 (.fork 51 35 38))))))),
    (0x1100710270000000, .force 6 9 (.force 38 54 (.force 51 25 (.force 27 39 (.fork 19 23 35))))),
    (0x80800000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 30 29 (.fork 60 41 44)))))),
    (0x4000000000, .force 14 13 (.force 41 60 (.force 9 6 (.force 25 57 (.force 19 28 (.force 27 23 (.fork 51 35 39))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 30 29 (.fork 60 44 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180409008_400842004000080 : Winning 27 0x180409008 0x400842004000080 :=
  nodePacked 10 0 false
    [(0xfbff7bde7bbf0933, .force 6 9 (.fork 14 2 13)),
    (0x6244, .force 60 41 (.force 28 44 (.fork 30 29 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_180601008_842010110000 : Winning 27 0x180601008 0x842010110000 :=
  nodePacked 24 0 false
    [(0xe5b569966c80ccb7, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x480048020e0240, .force 41 60 (.force 1 61 (.force 0 2 (.force 8 4 (.force 40 56 (.fork 36 44 48)))))),
    (0x1a02120000002100, .force 48 36 (.force 33 18 (.force 6 9 (.force 35 34 (.force 38 54 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184088008_9000000070001 : Winning 27 0x184088008 0x9000000070001 :=
  nodePacked 34 1 false
    [(0x7ff077fa73707ff6, .force 63 47 (.fork 23 27 43)),
    (0x8000880008800000, .force 11 7 (.force 33 35 (.force 41 56 (.force 60 22 (.fork 45 30 37)))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_266008002_2020222000202000,
     transportedSparse sym158 (by decide +kernel) (by decide +kernel) win_266008002_2000222000202020,
     True.intro⟩

public theorem win_184c00008_1002000018021 : Winning 27 0x184c00008 0x1002000018021 :=
  nodePacked 10 1 false
    [(0xffdeffde01107bd6, .force 30 18 (.force 28 29 (.fork 19 25 27))),
    (0x3a0e0000, .force 41 60 (.force 42 58 (.fork 43 40 63))),
    (0x20000040000000, .force 21 20 (.force 42 58 (.force 63 43 (.force 60 41 (.fork 62 2 61)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_184c00408_1002000218021,
     True.intro⟩

public theorem win_184c00008_1002000018401 : Winning 27 0x184c00008 0x1002000018401 :=
  nodePacked 5 1 false
    [(0xfffeffde01307bd6, .force 30 18 (.force 28 29 (.fork 19 25 27))),
    (0x80e0000, .force 21 20 (.force 43 63 (.force 41 60 (.force 40 42 (.force 44 36 (.force 38 35 (.force 4 55 (.fork 6 7 54)))))))),
    (0x72000000, .force 27 19 (.force 43 63 (.force 11 59 (.fork 41 56 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188008088_842000810800 : Winning 27 0x188008088 0x842000810800 :=
  nodePacked 0 1 false
    [(0xfff77b0077707776, .force 51 39 (.force 35 19 (.fork 34 17 33))),
    (0x800de000e0000, .force 5 10 (.force 6 4 (.force 9 12 (.fork 1 2 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188009008_8420000b0000 : Winning 27 0x188009008 0x8420000b0000 :=
  nodePacked 18 0 false
    [(0xfbf4590c70f06bf5, .force 48 33 (.force 24 36 (.force 25 26 (.fork 51 38 39)))),
    (0x40322d207000002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13))))),
    (0x8000000000400, .force 48 33 (.force 24 36 (.force 26 25 (.force 22 30 (.force 41 60 (.fork 11 7 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_188009008_8420000d0000 : Winning 27 0x188009008 0x8420000d0000 :=
  nodePacked 17 0 false
    [(0x6645, .force 11 7 (.force 43 59 (.force 63 23 (.force 29 46 (.force 25 21 (.fork 51 38 39)))))),
    (0x7fff7bde77d00002, .force 6 9 (.force 7 11 (.force 5 4 (.force 10 0 (.fork 14 2 13))))),
    (0x8000000000200990, .force 13 14 (.force 9 6 (.force 5 1 (.force 51 39 (.fork 0 10 34))))),
    (0x20, .force 6 9 (.force 51 39 (.force 34 0 (.force 35 33 (.force 38 25 (.force 22 54 (.fork 41 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18c048000_1800240010001 : Winning 27 0x18c048000 0x1800240010001 :=
  nodePacked 11 1 false
    [(0xff767f7433727776, .force 3 7 (.force 19 23 (.fork 51 35 39))),
    (0x88008800880088, .force 25 24 (.force 41 56 (.force 9 57 (.force 8 10 (.fork 59 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2000c8009_201000800420002 : Winning 27 0x2000c8009 0x201000800420002 :=
  nodePacked 63 2 false
    [(0x7dfe777577317ff4, .force 31 47 (.fork 23 27 43)),
    (0x88008800000, .force 11 7 (.force 21 42 (.force 5 10 (.force 37 53 (.force 41 45 (.force 26 56 (.fork 31 16 47))))))),
    (0x800080000000, .force 11 7 (.force 43 23 (.force 59 27 (.force 10 5 (.force 21 42 (.force 55 51 (.force 4 38 (.fork 8 9 12))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020100b_1022000028004 : Winning 27 0x20020100b 0x1022000028004 :=
  nodePacked 26 4 false
    [(0x110, .force 31 16 (.force 63 42 (.force 29 46 (.force 28 30 (.force 60 44 (.force 23 43 (.force 40 20 (.force 19 27 (.force 25 22 (.force 62 61 (.fork 51 35 38))))))))))),
    (0xee0, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 35 32 (.fork 51 19 25)))))),
    (0x7bfef9ddfbdd6000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 63)))),
    (0x8400040000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 31 16 (.force 38 55 (.force 22 54 (.force 23 20 (.force 19 27 (.fork 25 28 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020100d_1000000440048002 : Winning 27 0x20020100d 0x1000000440048002 :=
  nodePacked 45 4 false
    [(0x110, .force 9 6 (.force 41 37 (.force 25 57 (.force 29 17 (.fork 63 42 46))))),
    (0x200220000002e0, .force 63 42 (.force 4 8 (.force 38 55 (.force 29 46 (.fork 25 17 51))))),
    (0xefdfddd9bb9b6c00, .force 4 8 (.force 37 41 (.force 5 53 (.fork 6 7 9))))]
    [22, 26] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000909808_10000b0008000081,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000909808_10000d0008000081,
     True.intro⟩

public theorem win_20020100d_1000200400048002 : Winning 27 0x20020100d 0x1000200400048002 :=
  nodePacked 30 4 false
    [(0xfff9bf99fdb09b0, .force 63 42 (.force 46 29 (.force 14 62 (.fork 6 9 10)))),
    (0x6000000000006640, .force 4 8 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51))))),
    (0x8000440020000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.force 52 36 (.fork 7 5 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201089_44400028010 : Winning 27 0x200201089 0x44400028010 :=
  nodePacked 46 1 false
    [(0x6fef90899f0d6f66, .force 63 29 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 37 45 52))))),
    (0x9010091060900000, .force 9 6 (.force 1 2 (.force 5 13 (.force 37 53 (.fork 41 45 61))))),
    (0x222000400000, .force 6 9 (.force 2 1 (.force 14 10 (.force 29 63 (.force 30 62 (.force 31 28 (.force 48 18 (.fork 16 26 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201089_444000028010 : Winning 27 0x200201089 0x444000028010 :=
  nodePacked 34 1 false
    [(0xfffebbb0ffd06f66, .force 48 18 (.fork 32 16 35)),
    (0x10009000d0000, .force 1 2 (.force 41 61 (.force 22 60 (.fork 37 45 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201089_80044400008010 : Winning 27 0x200201089 0x80044400008010 :=
  nodePacked 46 1 false
    [(0x80a800082020106, .force 63 29 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 37 45 52))))),
    (0x77753bb95ddd6e60, .force 29 63 (.force 17 25 (.fork 1 2 49))),
    (0x8000000020000000, .force 9 6 (.force 1 2 (.force 5 13 (.force 37 53 (.fork 41 45 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201089_80444000008010 : Winning 27 0x200201089 0x80444000008010 :=
  nodePacked 34 1 false
    [(0x5000000040006, .force 51 17 (.fork 35 19 32)),
    (0xff7abbb9ffdb6f60, .force 2 1 (.fork 18 48 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201809_2220004000a0 : Winning 27 0x200201809 0x2220004000a0 :=
  nodePacked 52 1 false
    [(0xffeeddcdfe8be646, .force 4 8 (.force 36 20 (.fork 48 18 24))),
    (0x1001001140110, .force 6 9 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201809_222040008020 : Winning 27 0x200201809 0x222040008020 :=
  nodePacked 60 1 false
    [(0xeffeddddbbdf6006, .force 9 6 (.fork 8 4 10)),
    (0x7d0, .force 1 2 (.force 17 49 (.force 51 34 (.fork 25 29 38))))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5006604008_700200000b080),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5002604008_200200400b080,
     True.intro⟩

public theorem win_200201809_1222000008020 : Winning 27 0x200201809 0x1222000008020 :=
  nodePacked 26 1 false
    [(0xeffeddddbbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x7d0, .force 1 2 (.force 17 49 (.force 51 34 (.fork 25 29 38))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201809_1222040008020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204201809_1001222000008020,
     True.intro⟩

public theorem win_200201809_102220000000a0 : Winning 27 0x200201809 0x102220000000a0 :=
  nodePacked 22 1 false
    [(0x7fefd1ddff0fe646, .force 4 8 (.force 23 20 (.fork 63 42 43))),
    (0x80000c0000900110, .force 6 9 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200201809_1000222000008020 : Winning 27 0x200201809 0x1000222000008020 :=
  nodePacked 30 1 false
    [(0xeffeddddbbdf6006, .force 8 4 (.fork 9 6 10)),
    (0x40007d0, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240201809_1001222000008020,
     True.intro⟩

public theorem win_200203009_222000000028002 : Winning 27 0x200203009 0x222000000028002 :=
  nodePacked 61 2 false
    [(0x5ddd9bfddfdd4ff4, .force 63 42 (.fork 29 45 46)),
    (0x8000640020000000, .force 4 8 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200203009_1000020040008042 : Winning 27 0x200203009 0x1000020040008042 :=
  nodePacked 45 2 false
    [(0x4fff99fd9fdf4fb4, .force 29 61 (.fork 63 42 46)),
    (0xa000440020000000, .force 4 8 (.force 48 18 (.force 32 16 (.force 38 55 (.force 34 35 (.fork 51 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200203009_1000220000008042 : Winning 27 0x200203009 0x1000220000008042 :=
  nodePacked 30 2 false
    [(0xeefeddec0aca47b4, .force 48 18 (.force 16 32 (.force 31 26 (.force 28 29 (.fork 24 20 36))))),
    (0x1010011b5150800, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200203009_2022000000028002 : Winning 27 0x200203009 0x2022000000028002 :=
  nodePacked 57 2 false
    [(0xdd55fdbdfddd4ca4, .force 9 6 (.force 25 41 (.force 4 8 (.fork 38 51 55)))),
    (0x88024002000350, .force 63 42 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 23 22 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208019_222000400180 : Winning 27 0x200208019 0x222000400180 :=
  nodePacked 52 1 false
    [(0xeeeedccdba8b7666, .force 48 18 (.force 60 56 (.fork 20 36 40))),
    (0x1101011045140800, .force 38 55 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 12 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208019_222004001800 : Winning 27 0x200208019 0x222004001800 :=
  nodePacked 56 1 false
    [(0xb001c030f2006, .force 5 10 (.force 6 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xfef4ddc1f8d047e0, .force 18 48 (.force 1 2 (.force 17 49 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208019_10222000000180 : Winning 27 0x200208019 0x10222000000180 :=
  nodePacked 22 1 false
    [(0x7fefd1ddff0f7e66, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 2 1 (.force 10 5 (.force 6 14 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200208019_100222000001800 : Winning 27 0x200208019 0x100222000001800 :=
  nodePacked 26 1 false
    [(0x7affd9ddfbdf63c6, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 16 31 (.fork 48 18 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209003_222000400018 : Winning 27 0x200209003 0x222000400018 :=
  nodePacked 60 2 false
    [(0xefefddddff9f0944, .force 13 14 (.fork 5 9 10)),
    (0x6620, .force 63 42 (.force 29 46 (.fork 17 25 49)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601a00_1000220020008088,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601a00_1000020060008088,
     True.intro⟩

public theorem win_200209003_1000222000000018 : Winning 27 0x200209003 0x1000222000000018 :=
  nodePacked 22 2 false
    [(0xefffddddff9f09c4, .force 5 10 (.fork 13 9 14)),
    (0x6620, .force 63 42 (.force 29 46 (.fork 17 25 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_222000400028 : Winning 27 0x200209081 0x222000400028 :=
  nodePacked 60 1 false
    [(0x67779995dd956e46, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x110, .force 14 13 (.force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 26 50 (.fork 31 16 47))))))),
    (0x88884048220a0000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x40000000000, .force 44 28 (.force 40 20 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_222000400108 : Winning 27 0x200209081 0x222000400108 :=
  nodePacked 60 1 false
    [(0xa8a0004020a6006, .force 5 10 (.force 20 40 (.force 28 44 (.force 42 63 (.force 24 16 (.force 36 48 (.fork 4 6 52))))))),
    (0x4000000010, .force 20 40 (.force 14 13 (.force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 28 24 44))))))),
    (0xe60, .force 44 28 (.force 14 13 (.force 63 42 (.force 40 20 (.force 31 47 (.force 32 36 (.fork 16 26 48))))))),
    (0xe575d999ed950000, .force 5 10 (.force 4 6 (.force 38 55 (.force 51 25 (.force 17 34 (.force 1 49 (.fork 13 9 14))))))),
    (0x40010000000, .force 5 10 (.force 4 6 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.fork 13 9 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_222004000820 : Winning 27 0x200209081 0x222004000820 :=
  nodePacked 56 1 false
    [(0x7677999dd9dd604e, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x10, .force 13 14 (.force 63 42 (.force 29 46 (.force 17 25 (.force 1 49 (.force 3 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))))),
    (0x100, .force 63 42 (.force 29 46 (.force 25 17 (.force 38 51 (.force 55 4 (.force 23 39 (.force 22 20 (.force 28 19 (.fork 31 30 47))))))))),
    (0x404000000600, .force 8 4 (.force 24 40 (.force 42 63 (.force 25 59 (.force 17 29 (.force 1 49 (.force 3 2 (.fork 48 18 36)))))))),
    (0x22020000, .force 13 14 (.force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 32 35 (.force 48 16 (.force 52 60 (.fork 36 20 24))))))))),
    (0x40000000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 1 49 (.force 3 2 (.force 48 18 (.force 52 60 (.fork 36 20 24))))))))),
    (0x8000000000000, .force 13 14 (.force 8 4 (.force 24 40 (.force 48 36 (.force 3 18 (.force 1 2 (.force 17 49 (.force 29 25 (.fork 63 42 46))))))))),
    (0x8880000000000000, .force 14 13 (.force 8 4 (.force 24 40 (.force 48 36 (.force 32 16 (.force 3 18 (.force 1 2 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_80222004000800 : Winning 27 0x200209081 0x80222004000800 :=
  nodePacked 56 1 false
    [(0xfe7fddddfbdf600e, .force 4 8 (.fork 5 6 10)),
    (0x110, .force 10 5 (.force 63 42 (.force 29 46 (.force 14 13 (.force 2 6 (.force 1 3 (.fork 17 25 49))))))),
    (0x660, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_100222000000820 : Winning 27 0x200209081 0x100222000000820 :=
  nodePacked 26 1 false
    [(0x7eff59dd7bde675e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 4 8 (.force 38 55 (.fork 14 13 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_180222000000800 : Winning 27 0x200209081 0x180222000000800 :=
  nodePacked 26 1 false
    [(0x7e7f59dd7bde677e, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 4 6 8))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209081_1000222000000028 : Winning 27 0x200209081 0x1000222000000028 :=
  nodePacked 22 1 false
    [(0xef7fdd1dff0f6e46, .force 4 8 (.force 23 20 (.fork 55 38 39))),
    (0x80008000900110, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0x4000000000, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
