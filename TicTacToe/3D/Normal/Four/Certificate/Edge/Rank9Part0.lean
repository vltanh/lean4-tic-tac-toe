module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_22a9284_820202000202b : Winning 24 0x22a9284 0x820202000202b :=
  nodePacked 61 4 false
    [(0xdff6dddd41004d50, .force 16 18 (.force 31 26 (.force 22 28 (.fork 23 20 27)))),
    (0x1000204050000, .force 41 57 (.force 22 28 (.force 42 62 (.force 59 8 (.force 43 40 (.force 27 11 (.fork 23 20 31))))))),
    (0xd00000, .force 16 18 (.force 26 31 (.force 27 24 (.force 41 57 (.force 11 56 (.force 8 10 (.fork 59 42 43))))))),
    (0x8000000, .force 28 22 (.force 16 18 (.force 24 20 (.force 26 31 (.force 60 44 (.force 48 36 (.force 41 57 (.fork 56 11 52)))))))),
    (0x10000000, .force 16 18 (.force 31 26 (.force 63 47 (.force 62 60 (.force 23 27 (.fork 22 20 42)))))),
    (0x80000000, .force 28 22 (.force 16 18 (.force 24 20 (.force 26 27 (.force 60 44 (.force 48 36 (.force 41 57 (.fork 56 11 52))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_24a21040d_b0400044e0002,
     True.intro⟩

public theorem win_22a9284_200800202000202b : Winning 24 0x22a9284 0x200800202000202b :=
  nodePacked 45 4 false
    [(0xcff7cfdf8d954d50, .force 28 22 (.fork 60 30 44)),
    (0x400000, .force 16 18 (.force 26 31 (.force 24 27 (.force 28 20 (.fork 60 30 44))))),
    (0x10000000, .force 16 18 (.force 31 26 (.force 23 27 (.force 55 39 (.force 38 4 (.force 47 63 (.force 44 46 (.fork 41 35 57)))))))),
    (0x1000100040000000, .force 16 18 (.force 31 26 (.force 22 28 (.fork 23 20 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244d013_4006004082144 : Winning 24 0x244d013 0x4006004082144 :=
  nodePacked 60 3 false
    [(0x100010009b00008, .force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))),
    (0xcefbfc0f70030ea0, .force 20 40 (.force 21 23 (.fork 41 3 61))),
    (0x2000020080000000, .force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2022e4c001_80884000c0121400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2022e4c001_88084000c0121400,
     True.intro⟩

public theorem win_244d013_4006014002144 : Winning 24 0x244d013 0x4006014002144 :=
  nodePacked 21 3 false
    [(0x7ffbbb0fc9990ea8, .force 29 17 (.fork 63 42 46)),
    (0x8000440020020000, .force 20 23 (.force 60 40 (.fork 41 3 61)))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_264d013_4007014002144,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_264d013_400e014002144,
     True.intro⟩

public theorem win_244d013_4007004002144 : Winning 24 0x244d013 0x4007004002144 :=
  nodePacked 39 3 false
    [(0xfff3ff0be1b00ea8, .force 19 28 (.force 51 27 (.fork 17 16 34))),
    (0x8000408030000, .force 28 19 (.force 60 44 (.force 30 45 (.force 46 62 (.fork 29 31 63))))),
    (0x10080000, .force 51 27 (.force 17 34 (.force 21 29 (.force 23 20 (.force 55 7 (.fork 63 42 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244d013_400e004002144 : Winning 24 0x244d013 0x400e004002144 :=
  nodePacked 36 3 false
    [(0xfffaff0ee8b00ea8, .force 19 28 (.force 16 17 (.fork 48 24 32))),
    (0x10001110b0000, .force 20 52 (.force 21 23 (.force 41 61 (.fork 60 3 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260914a_100220001022b0 : Winning 24 0x260914a 0x100220001022b0 :=
  nodePacked 36 0 false
    [(0xffa7dd8dfd8f4c05, .fork 38 51 54),
    (0x48004000000000, .force 42 59 (.fork 2 0 62))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260921c_20070000220e2,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20260921c_200e0000220e2,
     True.intro⟩

public theorem win_260914a_100222000022b0 : Winning 24 0x260914a 0x100222000022b0 :=
  nodePacked 45 0 false
    [(0xffa7dd8dfd8f4c05, .fork 38 51 54),
    (0x48005000000000, .force 20 23 (.force 0 2 (.fork 42 59 63)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20620a419_100222001000b22,
     True.intro⟩

public theorem win_260914a_102220000022b0 : Winning 24 0x260914a 0x102220000022b0 :=
  nodePacked 33 0 false
    [(0xffa7dd8ddd8d4c05, .force 29 17 (.fork 38 51 54)),
    (0x48005000020000, .force 20 23 (.force 0 2 (.fork 42 59 63)))]
    [20, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220001022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220200022b0,
     True.intro⟩

public theorem win_2a89083_8088002800002228 : Winning 24 0x2a89083 0x8088002800002228 :=
  nodePacked 59 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x10500000, .fork 8 4 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_2a89281_808800280000202a : Winning 24 0x2a89281 0x808800280000202a :=
  nodePacked 59 2 false
    [(0x7777ffd7ed074d54, .fork 22 20 28),
    (0x10500000, .fork 8 4 42)]
    [] (by decide +kernel)
    True.intro

public theorem win_10421810d_1042080441802 : Winning 24 0x10421810d 0x1042080441802 :=
  nodePacked 24 4 false
    [(0xeeeefade6a8a6670, .force 40 56 (.fork 20 28 60)),
    (0x1100010000100000, .force 27 25 (.force 51 39 (.force 34 17 (.fork 35 19 33)))),
    (0x10000000, .force 5 10 (.force 25 27 (.force 40 56 (.force 44 36 (.force 60 20 (.force 17 29 (.force 30 45 (.force 51 34 (.force 57 54 (.force 41 9 (.fork 35 19 38)))))))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104259105_1042083006018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_104259105_3042083004018,
     True.intro⟩

public theorem win_10440901b_248002101c4 : Winning 24 0x10440901b 0x248002101c4 :=
  nodePacked 44 5 false
    [(0x21002240040420, .force 14 13 (.force 60 28 (.fork 40 20 36))),
    (0xffdeed94bb9a6a00, .force 10 5 (.force 18 30 (.fork 48 33 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440901b_1240002101c4 : Winning 24 0x10440901b 0x1240002101c4 :=
  nodePacked 35 5 false
    [(0x401842000000420, .force 14 13 (.force 51 19 (.fork 34 17 33))),
    (0xfbfe6996fb9e6a00, .force 10 5 (.force 37 48 (.fork 42 47 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10450901c_1011004000014441 : Winning 24 0x10450901c 0x1011004000014441 :=
  nodePacked 56 1 false
    [(0xeeeefdbefbae2322, .fork 11 7 41),
    (0x20000000880, .force 23 21 (.force 63 43 (.force 47 31 (.fork 42 37 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104509418_1011004000014045 : Winning 24 0x104509418 0x1011004000014045 :=
  nodePacked 56 1 false
    [(0xeeeefdbefbae2322, .fork 11 7 41),
    (0x20000000880, .force 23 21 (.force 42 58 (.force 63 43 (.fork 47 31 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e70001_10406c2180000 : Winning 24 0x104e70001 0x10406c2180000 :=
  nodePacked 38 1 false
    [(0xf70efb080900fe2e, .force 55 4 (.force 7 39 (.force 54 6 (.fork 52 37 53)))),
    (0x10, .force 6 54 (.force 14 50 (.force 2 10 (.force 3 1 (.force 43 63 (.force 41 60 (.force 44 35 (.force 36 40 (.force 39 37 (.force 7 55 (.fork 11 15 56))))))))))),
    (0x3000b000000080, .force 14 50 (.force 6 54 (.force 2 10 (.force 3 1 (.force 12 9 (.fork 4 8 55)))))),
    (0x40000000000000, .force 55 4 (.force 39 7 (.force 36 37 (.force 44 40 (.force 41 35 (.force 1 61 (.fork 3 2 60))))))),
    (0x80000000000000, .force 6 54 (.force 14 50 (.force 10 2 (.force 5 15 (.force 7 4 (.fork 37 52 53))))))]
    [6, 8, 28, 29, 59] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002627220_22024020108442,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002627220_22124020008442,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002627220_2022024020008442,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002627220_222024020008442,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2002627220_22024820008442,
     True.intro⟩

public theorem win_10642900a_b020000052801 : Winning 24 0x10642900a 0xb020000052801 :=
  nodePacked 50 2 false
    [(0xffb0fdbef9b805b4, .force 38 14 (.fork 6 9 54)),
    (0x40004000004240, .force 28 19 (.force 29 21 (.force 63 46 (.fork 31 30 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108608c09_600041100b4 : Winning 24 0x108608c09 0x600041100b4 :=
  nodePacked 6 1 false
    [(0xf7eff1eee08e6002, .force 43 59 (.fork 9 8 12)),
    (0x800000002001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [24, 28, 36, 43, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c49_600051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c49_600141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c49_610041100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c49_e00041100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c49_100600041100b4,
     True.intro⟩

public theorem win_108608c09_600041100e4 : Winning 24 0x108608c09 0x600041100e4 :=
  nodePacked 4 1 false
    [(0xf7fff1fee28e6002, .force 43 59 (.fork 8 9 12)),
    (0x800000000001300, .force 51 39 (.force 34 17 (.fork 35 19 33)))]
    [24, 28, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c19_600051100e4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c19_600141100e4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108608c19_e00041100e4,
     True.intro⟩

public theorem win_108608c09_600051100a4 : Winning 24 0x108608c09 0x600051100a4 :=
  nodePacked 28 1 false
    [(0xf5f7f076e0867002, .force 19 25 (.fork 51 35 39)),
    (0xa00000002000300, .force 51 39 (.force 34 17 (.fork 35 19 33))),
    (0x10000080000, .force 43 59 (.force 39 51 (.force 63 23 (.fork 47 31 35)))),
    (0x8008800000000, .force 19 25 (.force 23 31 (.fork 43 59 63)))]
    [4, 6, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c09_600051100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c09_600051100e4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_118608c09_e00051100a4,
     True.intro⟩

public theorem win_108608c09_600141100a4 : Winning 24 0x108608c09 0x600141100a4 :=
  nodePacked 24 1 false
    [(0xff77f070e2007302, .force 51 39 (.force 34 17 (.fork 35 19 33))),
    (0x880086008e0000, .force 8 9 (.force 40 56 (.force 36 44 (.fork 12 4 48)))),
    (0x10800000000, .force 43 59 (.force 51 39 (.force 17 34 (.force 9 8 (.force 25 29 (.fork 12 6 38))))))]
    [4, 6, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c09_600141100b4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c09_600141100e4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_109608c09_e00141100a4,
     True.intro⟩

public theorem win_108608c09_e00041100a4 : Winning 24 0x108608c09 0xe00041100a4 :=
  nodePacked 40 1 false
    [(0xff77f070e2007302, .force 51 39 (.force 35 19 (.fork 34 17 33))),
    (0x880086008e0000, .force 8 9 (.force 24 56 (.force 36 44 (.fork 12 4 48)))),
    (0x800000000, .force 9 8 (.force 6 12 (.force 36 44 (.force 38 54 (.fork 39 37 51)))))]
    [4, 6, 24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d401_444004032122,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d401_444004032320,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d401_444004072120,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_54220d401_4440040b2120,
     True.intro⟩

public theorem win_126e10008_80008420d0120000 : Winning 24 0x126e10008 0x80008420d0120000 :=
  nodePacked 15 0 false
    [(0x3421020000000007, .force 7 11 (.force 27 24 (.fork 39 51 55))),
    (0x4bde79de090c7ff0, .force 0 48 (.force 1 2 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040806b_802002206484 : Winning 24 0x18040806b 0x802002206484 :=
  nodePacked 49 4 false
    [(0xfffc7fdc5d981b10, .force 48 16 (.fork 33 17 18)),
    (0x1000200010000, .force 60 41 (.force 45 30 (.force 40 20 (.force 44 36 (.fork 12 9 28))))),
    (0x20040000, .force 17 33 (.force 48 16 (.fork 51 34 50)))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248e00091_18209000188028,
     True.intro⟩

public theorem win_18040806b_802002224484 : Winning 24 0x18040806b 0x802002224484 :=
  nodePacked 29 4 false
    [(0xfffd7fde5d9d0910, .fork 9 12 13),
    (0x1200, .force 30 28 (.fork 60 41 45)),
    (0x2000000000000, .force 13 9 (.force 30 28 (.fork 60 41 45)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182809231_802000702d80,
     True.intro⟩

public theorem win_18040806b_802022204484 : Winning 24 0x18040806b 0x802022204484 :=
  nodePacked 17 4 false
    [(0xfffd7fde5d9d0910, .fork 9 12 13),
    (0x3200, .force 49 33 (.force 48 16 (.fork 51 34 50))),
    (0x2000000000000, .force 13 9 (.force 34 51 (.force 48 16 (.fork 33 18 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040c02b_8020022024c4 : Winning 24 0x18040c02b 0x8020022024c4 :=
  nodePacked 49 4 false
    [(0xfffc7fdc5d981b10, .force 48 16 (.fork 33 17 18)),
    (0x1000020010000, .force 17 33 (.force 51 34 (.force 19 35 (.fork 27 23 39)))),
    (0x200040000, .force 48 16 (.force 50 51 (.force 60 41 (.force 45 30 (.force 56 52 (.force 40 20 (.force 36 44 (.fork 24 8 12))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_3248e00081_18208000188038,
     True.intro⟩

public theorem win_18040c02b_8020022204c4 : Winning 24 0x18040c02b 0x8020022204c4 :=
  nodePacked 29 4 false
    [(0xffff7fde5d9d0910, .fork 13 9 12),
    (0x1200, .force 30 28 (.fork 60 41 45))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182809831_802000702780,
     True.intro⟩

public theorem win_18040c02b_8020222004c4 : Winning 24 0x18040c02b 0x8020222004c4 :=
  nodePacked 17 4 false
    [(0xffff7fde5d9d0910, .fork 13 9 12),
    (0x3200, .force 49 33 (.force 48 16 (.fork 51 34 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040c099_8000004000210d44 : Winning 24 0x18040c099 0x8000004000210d44 :=
  nodePacked 9 1 false
    [(0x1100d3004000002, .force 41 60 (.force 25 57 (.force 19 28 (.force 27 23 (.fork 51 35 39))))),
    (0x4eefe0867a8e3020, .force 60 41 (.force 20 40 (.fork 52 36 37))),
    (0x801100000, .force 12 13 (.force 37 52 (.force 26 48 (.force 30 18 (.force 28 29 (.fork 60 41 44)))))),
    (0x20000000000, .force 12 13 (.force 37 52 (.force 26 48 (.force 30 18 (.force 28 29 (.fork 60 44 45)))))),
    (0x100000000000, .force 12 13 (.force 37 52 (.force 26 48 (.force 30 18 (.force 28 29 (.fork 60 41 45)))))),
    (0x3000000000000000, .force 13 12 (.force 1 5 (.force 37 52 (.force 42 47 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18042802b_8020222004c4 : Winning 24 0x18042802b 0x8020222004c4 :=
  nodePacked 14 4 false
    [(0xffff7fde5d9d0910, .fork 13 9 12),
    (0x3200, .force 49 33 (.force 48 16 (.fork 51 34 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18042802b_802022204484 : Winning 24 0x18042802b 0x802022204484 :=
  nodePacked 6 4 false
    [(0xfffd7fde5d9d0910, .fork 9 12 13),
    (0x3200, .force 49 33 (.force 48 16 (.fork 51 34 50))),
    (0x2000000000000, .force 13 9 (.force 34 51 (.force 48 16 (.fork 33 18 35))))]
    [] (by decide +kernel)
    True.intro

public theorem win_182809031_802000702580 : Winning 24 0x182809031 0x802000702580 :=
  nodePacked 52 1 false
    [(0xffe77f1e7507404e, .force 27 19 (.fork 51 38 39)),
    (0x800c008080000, .force 48 16 (.force 60 56 (.force 28 44 (.fork 30 29 45))))]
    [9, 11] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2a48e00081_18208000188038,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2a48e00081_18209000188028,
     True.intro⟩

public theorem win_182809031_802000702700 : Winning 24 0x182809031 0x802000702700 :=
  nodePacked 11 1 false
    [(0xffff7fde7d0f4006, .fork 7 3 6),
    (0x48, .force 27 19 (.fork 51 38 39))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182809831_802000702780,
     True.intro⟩

public theorem win_182809031_802000702d00 : Winning 24 0x182809031 0x802000702d00 :=
  nodePacked 9 1 false
    [(0xffef7fde7d0f4006, .fork 6 3 7),
    (0x48, .force 27 19 (.fork 51 38 39)),
    (0x10000000000000, .force 7 6 (.force 27 19 (.fork 51 38 39)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_182809231_802000702d80,
     True.intro⟩

public theorem win_186400429_8021842000a08000 : Winning 24 0x186400429 0x8021842000a08000 :=
  nodePacked 58 1 false
    [(0x7bde7bde09137bd6, .force 30 18 (.fork 28 19 29)),
    (0x700c0000, .force 1 2 (.force 9 13 (.fork 41 57 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20020b388_222002004870 : Winning 24 0x20020b388 0x222002004870 :=
  nodePacked 26 0 false
    [(0x7777005c71560003, .force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x180010000, .force 18 48 (.force 22 30 (.force 23 20 (.force 39 55 (.force 51 27 (.force 35 19 (.fork 43 47 63))))))),
    (0x888018008080000, .force 18 48 (.force 22 30 (.force 31 16 (.force 63 47 (.fork 23 20 43))))),
    (0x8000dc0000800000, .force 16 31 (.force 48 18 (.force 24 36 (.force 40 56 (.force 20 28 (.fork 0 32 60))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20420b388_222002004874,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20420b388_222002004c70,
     True.intro⟩

public theorem win_20220914a_2220004022b0 : Winning 24 0x20220914a 0x2220004022b0 :=
  nodePacked 52 0 false
    [(0x8800440000020001, .force 48 18 (.force 24 36 (.fork 56 40 60))),
    (0x77ef99dddd9d4c04, .force 29 17 (.force 42 59 (.fork 63 0 46)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200100060921c_e0028020e2,
     True.intro⟩

public theorem win_20220914a_2220200022b0 : Winning 24 0x20220914a 0x2220200022b0 :=
  nodePacked 61 0 false
    [(0x8800040000000005, .force 49 17 (.force 48 18 (.fork 51 38 50))),
    (0x57efd9dddd9f4c00, .force 0 2 (.fork 42 59 63))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2000416c20009_d0000011d1004,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2000416c20009_d0010011d0004,
     True.intro⟩

public theorem win_20220914a_102220000022b0 : Winning 24 0x20220914a 0x102220000022b0 :=
  nodePacked 22 0 false
    [(0xffa7dd8ddd8d4c05, .force 29 17 (.fork 38 51 54)),
    (0x48005000020000, .force 20 23 (.force 0 2 (.fork 42 59 63)))]
    [20, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220001022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220200022b0,
     True.intro⟩

public theorem win_20220a419_222004000b22 : Winning 24 0x20220a419 0x222004000b22 :=
  nodePacked 56 2 false
    [(0xfe77dd9df9df00c4, .force 12 14 (.fork 38 51 55)),
    (0x88004000005000, .force 29 17 (.force 48 18 (.force 16 32 (.force 60 52 (.force 20 40 (.force 28 24 (.fork 22 19 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220a419_100222000000b22 : Winning 24 0x20220a419 0x100222000000b22 :=
  nodePacked 26 2 false
    [(0x7affd8ddf8df50c4, .fork 42 58 63),
    (0x8400050000000000, .force 24 27 (.force 12 14 (.fork 38 51 55)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620a419_100222001000b22,
     True.intro⟩

public theorem win_202609148_102220000022b0 : Winning 24 0x202609148 0x102220000022b0 :=
  nodePacked 1 0 false
    [(0xffa7dd8ddd8d4c05, .force 29 17 (.fork 38 51 54)),
    (0x48005000020000, .force 20 23 (.force 0 2 (.fork 42 59 63)))]
    [20, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220001022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260914a_102220200022b0,
     True.intro⟩

public theorem win_202609148_102220001002b0 : Winning 24 0x202609148 0x102220001002b0 :=
  nodePacked 36 0 false
    [(0xffeeddcdfc8b4c05, .fork 48 18 24),
    (0x1000001040002, .force 13 14 (.fork 38 51 54))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1202609148_102220001022b0,
     True.intro⟩

public theorem win_20260920c_20060000220e2 : Winning 24 0x20260920c 0x20060000220e2 :=
  nodePacked 4 0 false
    [(0xedfdfd0dfd9d4d01, .fork 41 57 60),
    (0x1200020000000000, .force 42 62 (.fork 8 0 59))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260921c_20070000220e2,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20260921c_200e0000220e2,
     True.intro⟩

public theorem win_20260920c_2007000022062 : Winning 24 0x20260920c 0x2007000022062 :=
  nodePacked 39 0 false
    [(0xedfdfd0dfd9d4d01, .fork 41 57 60),
    (0x1200020000000010, .force 7 11 (.fork 23 20 55))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1404609403_400e000044074,
     True.intro⟩

public theorem win_20260920c_200e000022062 : Winning 24 0x20260920c 0x200e000022062 :=
  nodePacked 36 0 false
    [(0xfffcff0dfc994d01, .fork 48 18 24),
    (0x1000001040010, .force 7 11 (.fork 41 57 60))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1202609148_102220001022b0,
     True.intro⟩

public theorem win_203408819_111222000000380 : Winning 24 0x203408819 0x111222000000380 :=
  nodePacked 60 1 false
    [(0xeeeedcddeca67466, .force 28 19 (.fork 20 16 40)),
    (0x10010190000, .force 1 2 (.force 17 49 (.force 27 26 (.fork 51 34 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204309188_111222000000830 : Winning 24 0x204309188 0x111222000000830 :=
  nodePacked 60 0 false
    [(0xeeeecddd6ace6647, .force 16 31 (.fork 28 24 44)),
    (0x100091010000, .force 0 40 (.force 23 22 (.fork 63 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600c829_400260020002680 : Winning 24 0x20600c829 0x400260020002680 :=
  nodePacked 61 1 false
    [(0xdbfed0ddd9fb1156, .fork 48 18 37),
    (0x1002000040000, .force 27 24 (.force 51 39 (.fork 38 12 50)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_102088214000b_20202208aa0004,
     transportedSparse sym135 (by decide +kernel) (by decide +kernel) win_102088214000b_202208aa0024,
     True.intro⟩

public theorem win_20600c829_400270000002680 : Winning 24 0x20600c829 0x400270000002680 :=
  nodePacked 43 1 false
    [(0xdbfed0ddd9fb1156, .fork 48 18 37),
    (0x1002000040000, .fork 27 24 59)]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6000125219_40200020e02160,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_6000125219_2040000020e02160,
     True.intro⟩

public theorem win_20600c829_4002e0000002680 : Winning 24 0x20600c829 0x4002e0000002680 :=
  nodePacked 40 1 false
    [(0xdbfed0ddd9fb1156, .fork 48 18 37),
    (0x1002000040000, .force 27 24 (.force 38 50 (.fork 51 12 39)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140440d821_40044c0008024c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140440d821_48044c0000024c0,
     True.intro⟩

public theorem win_20600c829_2400260000002680 : Winning 24 0x20600c829 0x2400260000002680 :=
  nodePacked 29 1 false
    [(0xdbded0ddd9dd1156, .force 21 17 (.fork 37 48 53)),
    (0x21002000220000, .force 1 2 (.force 27 24 (.force 38 50 (.fork 51 12 39))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600c829_2400270000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22600c829_24002e0000002680,
     True.intro⟩

public theorem win_206208419_100222000000b22 : Winning 24 0x206208419 0x100222000000b22 :=
  nodePacked 13 2 false
    [(0x7affd8ddf8df50c4, .fork 42 58 63),
    (0x8400050000000000, .force 24 27 (.force 12 14 (.fork 38 51 55)))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20620a419_100222001000b22,
     True.intro⟩

public theorem win_206208419_100222001000b20 : Winning 24 0x206208419 0x100222001000b20 :=
  nodePacked 40 1 false
    [(0x7affd8ddf8df50c4, .fork 42 58 63),
    (0x8400040000002000, .force 1 2 (.fork 17 29 49))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404609403_400e000044074,
     True.intro⟩

public theorem win_2062a002a_3022020018401 : Winning 24 0x2062a002a 0x3022020018401 :=
  nodePacked 32 2 false
    [(0xfff0fdd0d9d47bd4, .fork 35 34 51),
    (0x4000400000000, .force 51 35 (.force 9 13 (.fork 12 6 38))),
    (0x800000000, .force 27 24 (.force 23 31 (.fork 22 20 28)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3062a002a_b022020018401,
     True.intro⟩

public theorem win_2062a002a_b022020008401 : Winning 24 0x2062a002a 0xb022020008401 :=
  nodePacked 50 2 false
    [(0xfff0fd5d51d07bd4, .fork 16 18 31),
    (0x8000040000, .force 27 24 (.fork 31 16 23)),
    (0x80000000, .force 16 18 (.force 28 22 (.fork 24 20 27)))]
    [16, 27] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_210a2e000a_b008024418001,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_210a2e000a_9008024418021,
     True.intro⟩

public theorem win_2062a040a_3022020018021 : Winning 24 0x2062a040a 0x3022020018021 :=
  nodePacked 32 2 false
    [(0xfff0fdd0d9d47bd4, .fork 35 34 51),
    (0xc00000000, .force 27 24 (.force 23 31 (.fork 22 20 28))),
    (0x4000000000000, .force 51 35 (.force 27 24 (.force 23 31 (.fork 22 20 28))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_3062a040a_b022020018021,
     True.intro⟩

public theorem win_2062a040a_b022020008021 : Winning 24 0x2062a040a 0xb022020008021 :=
  nodePacked 50 2 false
    [(0xfff0fd5d51d07bd4, .fork 16 18 31),
    (0x8000040000, .force 27 24 (.fork 31 16 23)),
    (0x80000000, .force 14 38 (.force 2 6 (.fork 18 16 34)))]
    [16, 27] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200a2001ea_2800c00040b011,
     transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_200a2001ea_2800c000429011,
     True.intro⟩

public theorem win_20649a001_b040810240008 : Winning 24 0x20649a001 0xb040810240008 :=
  nodePacked 50 1 false
    [(0xfff0fbb5e9920ff6, .fork 14 12 38),
    (0x4000005000, .force 24 27 (.force 5 10 (.force 9 1 (.force 41 57 (.force 56 11 (.force 40 8 (.force 60 20 (.fork 45 30 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20ec11002_100041114000d : Winning 24 0x20ec11002 0x100041114000d :=
  nodePacked 50 4 false
    [(0xeff2feb9e028aff0, .fork 38 14 51),
    (0x8004000004000, .force 17 49 (.fork 21 29 31)),
    (0x20000, .force 51 38 (.fork 31 19 21))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100e000c04212_1001100010144d,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_100e000c04212_101000100010144d,
     True.intro⟩

public theorem win_20ec11002_101001114000d : Winning 24 0x20ec11002 0x101001114000d :=
  nodePacked 60 4 false
    [(0xeefafef96002eef0, .fork 31 19 21),
    (0x80280000, .force 49 17 (.force 13 37 (.force 51 38 (.fork 15 14 39))))]
    [8, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1008066280081_800020807880a,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1008066280081_8080208078808,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1008066280081_808000208078808,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1008066280081_a000208078808,
     True.intro⟩

public theorem win_20ec11002_500001114000d : Winning 24 0x20ec11002 0x500001114000d :=
  nodePacked 34 4 false
    [(0xeff2feb96002eff0, .force 51 38 (.fork 31 19 21)),
    (0x8004080280000, .force 49 17 (.force 37 13 (.force 41 45 (.force 11 56 (.force 9 57 (.force 8 10 (.fork 59 42 43)))))))]
    [40, 60] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_607388004_a08008882000b,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_607388004_800a00008882000b,
     True.intro⟩

end TicTacToe.Qubic
