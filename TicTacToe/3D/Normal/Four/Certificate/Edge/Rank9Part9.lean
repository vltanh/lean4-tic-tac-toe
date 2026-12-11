module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_6000629204_100010200203b : Winning 24 0x6000629204 0x100010200203b :=
  nodePacked 16 6 false
    [(0x4000000000040, .force 7 52 (.force 26 31 (.fork 18 19 30))),
    (0xffbaff9c79980980, .force 6 54 (.force 14 10 (.fork 26 31 50))),
    (0x40000284004400, .force 18 19 (.force 34 50 (.fork 42 46 62)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000639204_100010204203b,
     True.intro⟩

public theorem win_6000629204_100020200203b : Winning 24 0x6000629204 0x100020200203b :=
  nodePacked 18 6 false
    [(0x80008c4080040, .force 7 52 (.force 42 62 (.fork 34 46 50))),
    (0x80, .force 6 54 (.force 26 30 (.fork 16 19 31))),
    (0xfff6ff9539904d00, .force 16 19 (.fork 26 30 31))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6000669204_100020201203b,
     True.intro⟩

public theorem win_600062b004_100000201403b : Winning 24 0x600062b004 0x100000201403b :=
  nodePacked 32 6 false
    [(0x4000000000000040, .force 7 52 (.force 20 23 (.force 36 39 (.force 44 40 (.force 41 35 (.force 60 28 (.fork 45 30 33))))))),
    (0xbfbe7b9cfd980f80, .force 6 54 (.fork 42 47 62)),
    (0x40840000000000, .force 36 39 (.force 44 40 (.force 60 28 (.force 45 30 (.fork 41 33 35)))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_610062b004_100000205403b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_610062b004_100020201403b,
     True.intro⟩

public theorem win_600062b004_100000204403b : Winning 24 0x600062b004 0x100000204403b :=
  nodePacked 33 6 false
    [(0x40, .force 7 52 (.force 42 62 (.force 32 47 (.fork 34 35 46)))),
    (0xb2002200b0000280, .force 6 54 (.force 42 62 (.force 32 47 (.fork 34 35 46)))),
    (0xdfed99c0d980d00, .force 45 41 (.force 61 29 (.force 60 30 (.fork 62 42 63)))),
    (0x4000040040000000, .force 39 36 (.force 27 51 (.force 41 45 (.force 35 44 (.force 47 43 (.force 31 63 (.fork 23 19 20)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_620062b004_100000205403b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_620062b004_100010204403b,
     True.intro⟩

public theorem win_600062b004_100010200403b : Winning 24 0x600062b004 0x100010200403b :=
  nodePacked 16 6 false
    [(0x400e440c00000040, .force 7 52 (.force 26 31 (.fork 18 19 30))),
    (0x80080, .force 6 54 (.force 31 26 (.force 63 47 (.force 46 29 (.fork 42 34 62))))),
    (0xbff0bb92fd900f00, .force 18 19 (.force 34 50 (.fork 42 46 62)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600063b004_100010204403b,
     True.intro⟩

public theorem win_600062b004_100020200403b : Winning 24 0x600062b004 0x100020200403b :=
  nodePacked 18 6 false
    [(0x40000040, .force 7 52 (.force 34 50 (.fork 42 46 62))),
    (0x8000884080080, .force 6 54 (.force 42 62 (.fork 34 46 50))),
    (0xfff6ff9539900f00, .force 16 19 (.fork 26 30 31))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_600066b004_100020201403b,
     True.intro⟩

public theorem win_60024c1810_90080140080c8 : Winning 24 0x60024c1810 0x90080140080c8 :=
  nodePacked 27 0 false
    [(0x7770ff1f61036727, .force 21 55 (.fork 23 20 31)),
    (0x8004000080300000, .force 49 13 (.force 8 0 (.fork 59 42 43))),
    (0x800000, .force 55 21 (.force 8 0 (.fork 59 42 43))),
    (0x880000000000000, .force 23 31 (.force 17 16 (.fork 21 20 29)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6005238180_d001082001031,
     True.intro⟩

public theorem win_60024c1810_b0000140080c8 : Winning 24 0x60024c1810 0xb0000140080c8 :=
  nodePacked 50 0 false
    [(0x7770ff1fc1106727, .force 21 55 (.fork 17 16 29)),
    (0x8080000020a30000, .force 34 2 (.force 42 46 (.fork 8 0 59))),
    (0x800000008000000, .force 39 36 (.force 17 16 (.fork 21 29 55)))]
    [39] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10028064140c0_180040080cb008,
     True.intro⟩

public theorem win_60024d8001_8040014220488 : Winning 24 0x60024d8001 0x8040014220488 :=
  nodePacked 58 1 false
    [(0xfb74fb0ee8100b76, .force 48 32 (.force 36 39 (.force 12 24 (.fork 13 14 49)))),
    (0x9000005000, .force 49 13 (.force 48 32 (.force 6 54 (.force 53 63 (.force 57 61 (.force 41 9 (.force 45 33 (.force 60 30 (.fork 56 52 59))))))))),
    (0x2000000002000, .force 36 39 (.force 48 32 (.force 12 24 (.force 4 8 (.force 52 20 (.force 54 6 (.fork 53 55 63))))))),
    (0x80000000800000, .force 48 32 (.force 13 49 (.force 12 14 (.fork 36 24 39)))),
    (0x1000000, .force 36 39 (.force 13 49 (.force 12 14 (.force 48 32 (.force 53 63 (.force 4 8 (.force 52 20 (.fork 54 6 55)))))))),
    (0x100000000, .force 36 39 (.force 13 49 (.force 12 14 (.force 48 24 (.force 53 63 (.force 4 8 (.force 52 20 (.fork 54 6 55))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_1028004603022_2000007002018209,
     True.intro⟩

public theorem win_60024d8001_8040114220408 : Winning 24 0x60024d8001 0x8040114220408 :=
  nodePacked 58 1 false
    [(0xfb65fb0ee9000066, .force 36 39 (.force 52 7 (.force 4 20 (.force 12 8 (.fork 13 14 49))))),
    (0x90000000000990, .force 36 39 (.force 13 49 (.force 12 14 (.force 48 24 (.force 63 53 (.force 29 46 (.force 61 45 (.force 62 60 (.fork 54 6 50))))))))),
    (0x2000000007200, .force 36 39 (.force 52 7 (.force 20 4 (.force 60 40 (.force 48 56 (.force 53 63 (.fork 54 6 55))))))),
    (0x9000900000, .force 7 52 (.force 6 54 (.force 4 5 (.force 12 8 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60024d8001_8048014220408 : Winning 24 0x60024d8001 0x8048014220408 :=
  nodePacked 58 1 false
    [(0x7306f31ee9107b36, .force 48 32 (.force 53 63 (.force 52 7 (.fork 54 6 55)))),
    (0x40000000000040, .force 48 32 (.force 53 63 (.force 52 7 (.force 49 13 (.force 56 60 (.fork 57 59 61)))))),
    (0x10000000000080, .force 48 32 (.force 54 6 (.force 63 53 (.force 31 47 (.force 62 50 (.force 13 49 (.force 61 60 (.force 29 45 (.fork 12 14 46))))))))),
    (0x88a0080100800000, .force 7 52 (.force 13 49 (.force 12 14 (.force 4 8 (.fork 6 5 54))))),
    (0x1000000000000, .force 7 52 (.force 6 54 (.force 4 5 (.force 12 8 (.fork 13 14 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002708204_8100080242b : Winning 24 0x6002708204 0x8100080242b :=
  nodePacked 63 4 false
    [(0x3fff738e7d0f59d0, .force 42 62 (.fork 47 31 32)),
    (0x4000840180000000, .force 55 4 (.fork 51 12 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_6002708204_800000100080242b : Winning 24 0x6002708204 0x800000100080242b :=
  nodePacked 43 4 false
    [(0x3dfff08ffd0f59d0, .force 41 57 (.fork 42 40 62)),
    (0x4200070000000000, .force 28 19 (.force 16 24 (.fork 26 31 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6005402860_4100100004d088 : Winning 24 0x6005402860 0x4100100004d088 :=
  nodePacked 33 0 false
    [(0xffbcff8df0bb0717, .fork 25 27 49),
    (0x200000a000000, .fork 41 45 56)]
    [] (by decide +kernel)
    True.intro

public theorem win_6005628100_1000042115011 : Winning 24 0x6005628100 0x1000042115011 :=
  nodePacked 32 1 false
    [(0xaefeae0eb88c2eee, .force 36 39 (.fork 40 44 56)),
    (0x1000000000, .force 52 7 (.force 42 47 (.force 10 58 (.force 11 9 (.fork 56 40 41))))),
    (0x100108000000000, .force 42 47 (.force 10 58 (.force 11 9 (.fork 7 3 52)))),
    (0x1000000000000000, .force 40 56 (.force 52 7 (.fork 36 39 44)))]
    [40, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6105628100_1010042115011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6105628100_1400042115011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6105628100_4001000042115011,
     True.intro⟩

public theorem win_6005628100_1008042105011 : Winning 24 0x6005628100 0x1008042105011 :=
  nodePacked 60 1 false
    [(0xaeeebc0f088c26e6, .force 16 31 (.force 56 40 (.fork 41 3 11))),
    (0x8, .force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49)))),
    (0x1000110b0000800, .force 52 7 (.force 41 3 (.force 1 61 (.fork 33 45 49))))]
    [16, 41, 46, 52, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_84000012c010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_840200124010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_841000124010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_c40000124010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_10840000124010d,
     True.intro⟩

public theorem win_6005628100_1010042105011 : Winning 24 0x6005628100 0x1010042105011 :=
  nodePacked 60 1 false
    [(0xadeeb08f088c2466, .force 16 31 (.force 3 41 (.fork 7 11 52))),
    (0xe00b0000a08, .force 39 36 (.force 52 7 (.force 51 27 (.fork 54 6 57)))),
    (0x210000000000080, .force 36 39 (.force 41 3 (.force 1 61 (.fork 33 45 49)))),
    (0x1000000000, .force 52 7 (.force 41 3 (.force 33 45 (.fork 1 49 61))))]
    [16, 46, 62] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_80002012c010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_801020124010d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1044006c21002_10800020124010d,
     True.intro⟩

public theorem win_6005628100_1400042105011 : Winning 24 0x6005628100 0x1400042105011 :=
  nodePacked 62 1 false
    [(0x100b88900000002, .force 16 31 (.force 54 6 (.force 58 50 (.fork 42 2 10)))),
    (0x4c, .force 40 56 (.force 36 39 (.force 32 44 (.force 31 16 (.fork 47 42 63))))),
    (0x2efe0206988c2aa0, .force 36 39 (.force 42 2 (.force 32 47 (.fork 40 44 56)))),
    (0x40000000400, .force 36 39 (.force 7 52 (.force 11 3 (.fork 56 40 41)))),
    (0x1000000000, .force 52 7 (.force 5 53 (.force 54 6 (.force 58 50 (.fork 42 2 10))))),
    (0x1000000000000000, .force 40 56 (.force 52 7 (.force 42 2 (.force 32 47 (.fork 36 39 44)))))]
    [16, 29, 40, 63] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826000030_70020b301,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826000030_700229301,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826000030_700209341,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_1062826000030_8000700209301,
     True.intro⟩

public theorem win_6005628100_4001000042105011 : Winning 24 0x6005628100 0x4001000042105011 :=
  nodePacked 46 1 false
    [(0xaefe2202b88c2eee, .force 36 39 (.force 42 34 (.force 32 47 (.fork 40 44 56)))),
    (0x40500000000, .force 16 31 (.force 7 52 (.force 36 39 (.force 11 3 (.fork 56 40 41))))),
    (0x100988800000000, .force 42 34 (.force 10 58 (.force 11 9 (.fork 7 3 52)))),
    (0x1000000000, .force 52 7 (.force 42 34 (.force 10 58 (.force 11 9 (.fork 56 40 41))))),
    (0x1000000000000000, .force 40 56 (.force 52 7 (.force 42 34 (.force 32 47 (.fork 36 39 44)))))]
    [16, 40] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a043604008_108000003480b080,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2a043604008_108040002480b080,
     True.intro⟩

public theorem win_6006300144_8100080121b : Winning 24 0x6006300144 0x8100080121b :=
  nodePacked 63 5 false
    [(0x20, .force 13 49 (.fork 14 10 50)),
    (0x7fdaf78ff84fa880, .force 5 53 (.fork 14 10 50)),
    (0x25000000004400, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.fork 14 10 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_6006300144_800000100080121b : Winning 24 0x6006300144 0x800000100080121b :=
  nodePacked 43 5 false
    [(0x20, .force 13 49 (.fork 14 10 50)),
    (0x7bdab78fd84fa880, .force 5 53 (.fork 14 10 50)),
    (0x425000000004400, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.fork 14 10 50)),
    (0x400000000000, .force 29 17 (.fork 14 10 50))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00822_100000804010848d,
     True.intro⟩

public theorem win_6006300304_100080107b : Winning 24 0x6006300304 0x100080107b :=
  nodePacked 7 10 false
    [(0x400, .force 15 48 (.force 24 27 (.fork 16 28 31))),
    (0xc01040000000800, .force 24 27 (.fork 16 28 31)),
    (0x73fef38ff84fe000, .force 10 11 (.fork 42 58 59)),
    (0x1000000, .force 48 15 (.force 10 11 (.fork 42 58 59)))]
    [43, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300384_8100080107b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6006300384_800000100080107b,
     True.intro⟩

public theorem win_6006300304_8100080105b : Winning 24 0x6006300304 0x8100080105b :=
  nodePacked 63 5 false
    [(0x880, .force 5 53 (.force 16 31 (.fork 24 27 28))),
    (0x77fff78f6046e400, .force 24 27 (.fork 16 28 31)),
    (0x800000099090000, .force 48 15 (.fork 53 5 58))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_1044046202280_40020004dc48,
     True.intro⟩

public theorem win_6006300304_800000100080105b : Winning 24 0x6006300304 0x800000100080105b :=
  nodePacked 43 5 false
    [(0x98090080, .force 5 53 (.force 11 10 (.fork 41 56 57))),
    (0x7fffb78f4046ec00, .force 24 27 (.fork 16 28 31)),
    (0x1000000, .force 48 15 (.force 59 42 (.fork 11 10 27))),
    (0x400000000000, .force 29 17 (.force 11 10 (.fork 27 24 59)))]
    [5, 29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080001080ed,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_16006c00c02_10000080401080ad,
     True.intro⟩

public theorem win_6006304014_84008041801003 : Winning 24 0x6006304014 0x84008041801003 :=
  nodePacked 7 3 false
    [(0xff6aff0fb80faf68, .fork 52 22 36),
    (0x10001000400000, .force 48 15 (.fork 6 5 10)),
    (0x1000000000000, .force 36 52 (.fork 5 6 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400601_4140018001118 : Winning 24 0x6007400601 0x4140018001118 :=
  nodePacked 60 1 false
    [(0xeffaeb9fe0bf68c6, .fork 15 5 48),
    (0x1000000008020, .force 57 41 (.fork 54 6 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007400601_1004040018001118 : Winning 24 0x6007400601 0x1004040018001118 :=
  nodePacked 44 1 false
    [(0xeffaeb9fe0bf68c6, .fork 15 5 48),
    (0x1000000008020, .fork 41 35 57)]
    [] (by decide +kernel)
    True.intro

public theorem win_6007508001_1001000018217000 : Winning 24 0x6007508001 0x1001000018217000 :=
  nodePacked 44 1 false
    [(0xefeeef0fe08e0f6e, .force 52 7 (.fork 36 4 39)),
    (0x9000000090, .force 41 35 (.force 9 57 (.force 10 5 (.fork 11 8 56))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806468001_b000040290888,
     True.intro⟩

public theorem win_6007508001_1001008008215020 : Winning 24 0x6007508001 0x1001008008215020 :=
  nodePacked 41 1 false
    [(0xe0fee01fe08e24de, .force 56 11 (.force 8 40 (.force 59 42 (.fork 57 9 58)))),
    (0xc001d0000000b00, .force 28 19 (.force 13 49 (.force 45 33 (.force 29 61 (.fork 30 18 31))))),
    (0x200000010000000, .force 44 35 (.force 52 7 (.force 56 11 (.force 40 8 (.fork 36 4 32))))),
    (0x100000000000000, .force 52 7 (.force 44 35 (.force 36 4 (.force 6 54 (.force 32 40 (.force 47 42 (.fork 45 33 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6007508001_1001008008215400 : Winning 24 0x6007508001 0x1001008008215400 :=
  nodePacked 42 1 false
    [(0x12000000088a, .force 28 19 (.force 47 32 (.force 31 63 (.fork 30 18 29)))),
    (0xe000400040000004, .force 6 54 (.force 8 59 (.force 7 52 (.force 56 40 (.fork 11 3 41))))),
    (0xeeea91fa08e2370, .force 2 62 (.force 3 1 (.fork 7 11 52))),
    (0x100000000000000, .force 52 7 (.force 30 18 (.force 47 32 (.force 31 63 (.fork 28 19 29)))))]
    [28, 52] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2600ea01008_800800108148a200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2600ea01008_808800100148a200,
     True.intro⟩

public theorem win_6007508001_1001008018215000 : Winning 24 0x6007508001 0x1001008018215000 :=
  nodePacked 44 1 false
    [(0x6ace0b1ae08e2bde, .force 10 5 (.force 42 58 (.force 46 34 (.fork 47 32 45)))),
    (0x420, .force 18 30 (.force 41 35 (.force 33 45 (.force 49 13 (.force 1 17 (.force 2 3 (.force 34 50 (.fork 42 46 62)))))))),
    (0x8520e40500000000, .force 52 7 (.force 5 10 (.force 13 49 (.force 9 1 (.fork 41 35 57)))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22806468001_b200040290808,
     True.intro⟩

public theorem win_6007508001_1011000008217000 : Winning 24 0x6007508001 0x1011000008217000 :=
  nodePacked 56 1 false
    [(0xc00040000000622, .force 36 39 (.force 40 8 (.force 44 32 (.fork 41 11 35)))),
    (0xe2eeea9fe08e08dc, .force 8 40 (.force 10 5 (.fork 42 58 59))),
    (0x110000000100, .force 28 19 (.force 6 54 (.force 5 10 (.force 7 4 (.fork 11 3 41)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1042004601c40_40000410001c08d,
     True.intro⟩

public theorem win_6007508001_1011008008215000 : Winning 24 0x6007508001 0x1011008008215000 :=
  nodePacked 56 1 false
    [(0xe2eeea1fe08e2ade, .force 8 40 (.force 10 5 (.fork 42 58 59))),
    (0x420, .force 8 40 (.force 59 42 (.force 41 11 (.fork 57 9 58)))),
    (0xc00150000000100, .force 28 19 (.force 6 54 (.force 11 41 (.force 5 10 (.fork 7 3 4)))))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym170 (by decide +kernel) (by decide +kernel) win_1042004601c40_42000400001c08d,
     True.intro⟩

public theorem win_6010039041_10000000a7204020 : Winning 24 0x6010039041 0x10000000a7204020 :=
  nodePacked 27 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6011029041_100000002e214020 : Winning 24 0x6011029041 0x100000002e214020 :=
  nodePacked 31 1 false
    [(0xeffeff0f40dc2f9e, .fork 36 39 48),
    (0x1009000000000, .force 47 63 (.force 42 32 (.fork 34 46 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6014231008_1020182480201 : Winning 24 0x6014231008 0x1020182480201 :=
  nodePacked 57 1 false
    [(0xfd6efd0e6004ede6, .force 4 55 (.force 20 24 (.fork 36 39 52))),
    (0x90000001100010, .force 60 44 (.force 14 50 (.force 51 54 (.force 15 13 (.fork 39 27 36))))),
    (0x9000000000, .force 4 55 (.force 14 50 (.force 15 13 (.force 7 11 (.fork 5 6 53)))))]
    [23, 27] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623002_202200200700000d,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_1024008623002_220200200700000d,
     True.intro⟩

public theorem win_6014231008_1020182c80001 : Winning 24 0x6014231008 0x1020182c80001 :=
  nodePacked 27 1 false
    [(0xfd6efd0e6004ed66, .force 4 55 (.force 20 24 (.fork 36 39 52))),
    (0x290009001100090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601c231008_1020182c80201,
     True.intro⟩

public theorem win_6014231008_102018a480001 : Winning 24 0x6014231008 0x102018a480001 :=
  nodePacked 23 1 false
    [(0xfd7efd0e6114ed66, .force 55 4 (.fork 39 7 36)),
    (0x280009000000090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014a31008_102018a480201,
     True.intro⟩

public theorem win_6014a21008_102008a480201 : Winning 24 0x6014a21008 0x102008a480201 :=
  nodePacked 57 1 false
    [(0xfd7efd0e6114ed66, .force 39 36 (.fork 55 4 7)),
    (0x80009000000090, .force 60 44 (.force 63 43 (.force 61 62 (.fork 53 5 49))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3028024601020_200020700200200b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3028024601020_200020700200200d,
     True.intro⟩

public theorem win_6014a21008_102008a490001 : Winning 24 0x6014a21008 0x102008a490001 :=
  nodePacked 32 1 false
    [(0xfd7efd0e6114ed66, .force 39 36 (.fork 55 4 7)),
    (0x280009000000090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6114a21008_102008a490201,
     True.intro⟩

public theorem win_6014a21008_102018a480001 : Winning 24 0x6014a21008 0x102018a480001 :=
  nodePacked 16 1 false
    [(0xfd7efd0e6114ed66, .force 55 4 (.fork 39 7 36)),
    (0x280009000000090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6014a31008_102018a480201,
     True.intro⟩

public theorem win_6018019041_1000000087224020 : Winning 24 0x6018019041 0x1000000087224020 :=
  nodePacked 29 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 46 63 (.force 42 34 (.fork 32 47 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018019041_10000000a7204020 : Winning 24 0x6018019041 0x10000000a7204020 :=
  nodePacked 17 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018029041_1000000027214020 : Winning 24 0x6018029041 0x1000000027214020 :=
  nodePacked 31 1 false
    [(0xeff7ff1b40dc2f9e, .fork 51 34 39),
    (0x8008400000000, .force 23 19 (.force 63 47 (.fork 3 9 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018029041_10000000a7204020 : Winning 24 0x6018029041 0x10000000a7204020 :=
  nodePacked 16 1 false
    [(0xeff7ff0f40dc2f9e, .fork 39 36 51),
    (0x8009000000000, .force 3 9 (.force 7 11 (.fork 22 52 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_60180380a0_4080e6204000 : Winning 24 0x60180380a0 0x4080e6204000 :=
  nodePacked 62 0 false
    [(0x3fafbf1f019c2f0f, .force 22 52 (.fork 6 4 54)),
    (0x50000000400050, .force 18 19 (.force 3 11 (.force 48 33 (.fork 0 10 32))))]
    [12, 63] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849300_900008c0b2001,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849300_90000882b2001,
     True.intro⟩

public theorem win_60180380a0_40000080e6204000 : Winning 24 0x60180380a0 0x40000080e6204000 :=
  nodePacked 46 0 false
    [(0xbfafbf1f019c3f0f, .force 22 52 (.fork 6 4 54)),
    (0x50000000400050, .force 18 19 (.force 3 11 (.force 48 33 (.fork 0 10 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018349000_47400071 : Winning 24 0x6018349000 0x47400071 :=
  nodePacked 7 1 false
    [(0xfff7ff0fa08b6f0e, .fork 39 36 51),
    (0x8009000000000, .force 44 60 (.force 3 11 (.force 41 35 (.fork 33 45 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018349000_474000b1 : Winning 24 0x6018349000 0x474000b1 :=
  nodePacked 6 1 false
    [(0xfff7ff0fa08b6f0e, .fork 39 36 51),
    (0x8009000000000, .force 44 60 (.force 41 35 (.force 33 45 (.fork 3 9 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6018438020_4000e6244000 : Winning 24 0x6018438020 0x4000e6244000 :=
  nodePacked 62 0 false
    [(0x3ff7bf0f01982fdf, .fork 39 36 51),
    (0x8009000000000, .force 7 52 (.fork 6 4 54))]
    [12, 63] (by decide +kernel)
    ⟨transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849108_900088c0b0001,
     transportedSparse sym56 (by decide +kernel) (by decide +kernel) win_2000502849108_90008882b0001,
     True.intro⟩

public theorem win_6018438020_40000000e6244000 : Winning 24 0x6018438020 0x40000000e6244000 :=
  nodePacked 46 0 false
    [(0xbff7bf0f01983fdf, .fork 39 36 51),
    (0x8009000000000, .force 7 52 (.fork 6 4 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_601c221008_1020082c80201 : Winning 24 0x601c221008 0x1020082c80201 :=
  nodePacked 57 1 false
    [(0xedb6ed0e61146df6, .force 60 44 (.force 51 54 (.fork 39 15 36))),
    (0x9000008000, .force 55 4 (.force 60 44 (.force 54 51 (.fork 53 5 52)))),
    (0x1040100000000000, .force 39 36 (.force 14 50 (.fork 15 13 51))),
    (0x8000000000000, .force 5 53 (.force 4 55 (.force 7 6 (.force 15 11 (.fork 14 13 50)))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3228004601020_200000702200200b,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_3228004601020_200000702200200d,
     True.intro⟩

public theorem win_601c221008_1020082c90001 : Winning 24 0x601c221008 0x1020082c90001 :=
  nodePacked 32 1 false
    [(0xed7eec0e6114ed76, .force 36 39 (.fork 44 40 60)),
    (0x1280119000000080, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_611c221008_1020082c90201,
     True.intro⟩

public theorem win_601c221008_1020182c80001 : Winning 24 0x601c221008 0x1020182c80001 :=
  nodePacked 16 1 false
    [(0xfd6efd0e6004ed66, .force 4 55 (.force 20 24 (.fork 36 39 52))),
    (0x290009001100090, .force 9 6 (.force 5 53 (.force 13 1 (.fork 14 15 50))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601c231008_1020182c80201,
     True.intro⟩

public theorem win_6021099100_8eb02010 : Winning 24 0x6021099100 0x8eb02010 :=
  nodePacked 22 0 false
    [(0xfffeff0f50064eef, .fork 36 39 48),
    (0x1000000000, .force 52 7 (.force 56 40 (.force 60 48 (.force 44 28 (.fork 41 3 35))))),
    (0x1008000000000, .force 6 54 (.force 3 9 (.fork 7 11 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6021819100_9e282010 : Winning 24 0x6021819100 0x9e282010 :=
  nodePacked 22 0 false
    [(0xfffeff0f40164eef, .fork 36 39 48),
    (0x1009000000000, .force 6 54 (.force 63 46 (.fork 3 9 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_6023308008_1201004463000 : Winning 24 0x6023308008 0x1201004463000 :=
  nodePacked 30 0 false
    [(0xfffedf8f08804ff7, .fork 28 16 31),
    (0x80000, .force 16 28 (.force 4 55 (.force 7 11 (.fork 5 6 53)))),
    (0x90000000, .force 4 55 (.force 7 11 (.fork 5 6 53)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6063308008_1201004473000,
     True.intro⟩

public theorem win_6023308008_1201044423000 : Winning 24 0x6023308008 0x1201044423000 :=
  nodePacked 18 0 false
    [(0xfe5edd8f98894707, .force 4 55 (.force 7 11 (.fork 5 6 53))),
    (0x1800200000008d0, .force 5 53 (.force 0 10 (.force 2 1 (.force 34 50 (.fork 42 46 63))))),
    (0x20000000000020, .force 7 11 (.force 55 4 (.force 23 39 (.force 63 43 (.force 47 31 (.fork 42 0 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_6023604008_100000001482b080 : Winning 24 0x6023604008 0x100000001482b080 :=
  nodePacked 44 0 false
    [(0xe2c8000000000447, .force 39 36 (.force 35 41 (.force 47 43 (.force 42 32 (.fork 46 34 45))))),
    (0xd37cd17881d0b30, .force 6 54 (.force 41 35 (.force 1 61 (.fork 2 0 10)))),
    (0x28800000000, .force 55 4 (.force 6 54 (.force 2 10 (.force 42 62 (.fork 0 1 63)))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22802e41800_800002c18a088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_22802e41800_800802418a088,
     True.intro⟩

public theorem win_6025c00220_8001481000041048 : Winning 24 0x6025c00220 0x8001481000041048 :=
  nodePacked 33 0 false
    [(0x7bdeb78dda0bed97, .fork 21 20 53),
    (0x300000, .force 25 27 (.fork 13 1 49)),
    (0x400000000000000, .force 53 21 (.force 13 1 (.fork 45 41 61)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_6225c00220_8021481000041048,
     True.intro⟩

public theorem win_6025c00220_8021481000001048 : Winning 24 0x6025c00220 0x8021481000001048 :=
  nodePacked 58 0 false
    [(0x400200004a006007, .force 7 52 (.force 55 39 (.fork 21 4 20))),
    (0x3bdcb78f903b8d90, .force 18 30 (.force 13 1 (.fork 25 27 49)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_1c443600400_1048200008128021,
     True.intro⟩

public theorem win_602cc01004_800800220c441 : Winning 24 0x602cc01004 0x800800220c441 :=
  nodePacked 5 1 false
    [(0x3ff7bb1bd11d2b9a, .force 42 62 (.fork 46 34 63)),
    (0x4000040000000000, .force 63 46 (.force 30 18 (.fork 31 19 28))),
    (0x8000400000000000, .force 42 62 (.force 30 18 (.fork 31 19 28)))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602cc01024_800800222c441,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_602cc01024_800840220c441,
     True.intro⟩

public theorem win_602cc01004_800800220c460 : Winning 24 0x602cc01004 0x800800220c460 :=
  nodePacked 0 1 false
    [(0xffe7ff1f01132b1a, .force 7 52 (.force 30 18 (.fork 31 19 28))),
    (0x100000d00c0080, .force 4 8 (.force 42 62 (.fork 46 34 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_602cc01800_800800228c088 : Winning 24 0x602cc01800 0x800800228c088 :=
  nodePacked 35 0 false
    [(0xfef7ed17d1172777, .fork 41 44 56),
    (0x20000000000, .force 6 54 (.force 30 18 (.force 46 63 (.force 42 34 (.force 28 31 (.force 47 32 (.fork 44 45 60))))))),
    (0x100000000000, .force 43 59 (.force 41 56 (.force 42 40 (.fork 46 34 63)))),
    (0x100000000000000, .force 43 59 (.force 41 44 (.force 42 40 (.fork 46 34 63))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
