module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100800a702054_8008000181122b : Winning 22 0x100800a702054 0x8008000181122b :=
  nodePacked 63 7 false
    [(0x80, .force 15 51 (.force 52 36 (.fork 37 26 49))),
    (0x7f66f743f0044d00, .force 15 51 (.force 52 36 (.fork 37 7 26))),
    (0x18003c000a8000, .force 10 14 (.force 42 62 (.fork 58 26 53))),
    (0x4000000, .force 15 51 (.force 52 36 (.fork 37 7 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_100800a702054_808000000181122b : Winning 22 0x100800a702054 0x808000000181122b :=
  nodePacked 43 7 false
    [(0x4000440000000980, .force 29 17 (.force 49 37 (.fork 51 15 50))),
    (0x400, .force 15 51 (.force 59 11 (.force 8 42 (.fork 37 26 49)))),
    (0x377eb37fd40e4000, .force 59 11 (.fork 42 8 62)),
    (0x8000, .force 10 14 (.force 36 52 (.fork 38 37 54))),
    (0x800000000000000, .force 51 15 (.force 10 14 (.fork 49 37 50)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_107c008804302_880048110000144d,
     True.intro⟩

public theorem win_100800a704212_8008000181144d : Winning 22 0x100800a704212 0x8008000181144d :=
  nodePacked 63 5 false
    [(0x420002000002020, .force 15 51 (.fork 41 57 61)),
    (0x7b5ef75ff40e8980, .force 5 13 (.fork 53 37 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_100800a704212_808000000181144d : Winning 22 0x100800a704212 0x808000000181144d :=
  nodePacked 43 5 false
    [(0x20, .force 15 51 (.force 59 11 (.fork 41 57 61))),
    (0x400000000880, .force 29 17 (.fork 41 57 61)),
    (0x557eb57fd40e2100, .force 59 11 (.fork 41 57 61)),
    (0x2200020000008000, .force 5 13 (.force 36 52 (.fork 37 38 53))),
    (0x800000000000000, .force 51 15 (.force 5 13 (.fork 41 57 61)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_107c008802144_880048110000122b,
     True.intro⟩

public theorem win_1008016508019_1080007041281020 : Winning 22 0x1008016508019 0x1080007041281020 :=
  nodePacked 53 1 false
    [(0x6b5e770720076fc6, .force 63 58 (.force 47 31 (.fork 43 23 35))),
    (0x880888800000, .force 58 63 (.force 42 10 (.fork 2 1 62))),
    (0x8400000000000000, .force 18 33 (.force 2 1 (.force 34 50 (.fork 51 17 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008066280083_a080208078808 : Winning 22 0x1008066280083 0xa080208078808 :=
  nodePacked 59 2 false
    [(0xf774f77d01107774, .force 23 55 (.fork 28 22 31)),
    (0x80000090c00000, .force 63 42 (.force 58 53 (.force 57 56 (.fork 41 9 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008066280083_80a000208078808 : Winning 22 0x1008066280083 0x80a000208078808 :=
  nodePacked 43 2 false
    [(0x77f4f37d01907774, .force 63 42 (.fork 28 22 31)),
    (0x90400000, .force 41 61 (.fork 42 40 63)),
    (0x8000040000000000, .force 55 23 (.fork 28 22 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_1008094121809_800400aec8010 : Winning 22 0x1008094121809 0x800400aec8010 :=
  nodePacked 55 1 false
    [(0xff36ff2f600067a6, .fork 24 16 36),
    (0x40001001010000, .force 6 9 (.fork 60 40 44))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1062c83840002_880a0800042b0009,
     True.intro⟩

public theorem win_1008094121809_800400aec8040 : Winning 22 0x1008094121809 0x800400aec8040 :=
  nodePacked 54 1 false
    [(0xef36ee3f610167a6, .fork 60 40 44),
    (0x1080110000000000, .force 4 8 (.fork 36 24 52))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004124601684_100200205a03b,
     True.intro⟩

public theorem win_100840060d821_804440048024d0 : Winning 22 0x100840060d821 0x804440048024d0 :=
  nodePacked 58 1 false
    [(0xfb76bb3bf31d030e, .fork 51 17 27),
    (0x8000008020000, .fork 53 37 63)]
    [] (by decide +kernel)
    True.intro

public theorem win_1008a86011009_8020108ee8000 : Winning 22 0x1008a86011009 0x8020108ee8000 :=
  nodePacked 20 1 false
    [(0xdff6fd6460006ff4, .fork 24 28 36),
    (0x2000001011000000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 59)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1008a86111009_8020108ee8002,
     True.intro⟩

public theorem win_100a006304412_8000100180b261 : Winning 22 0x100a006304412 0x8000100180b261 :=
  nodePacked 3 2 false
    [(0xdf7edd4df84b0984, .force 33 18 (.fork 41 45 61)),
    (0x2000220200040000, .force 42 58 (.force 47 32 (.force 35 43 (.force 50 38 (.fork 51 19 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a006304610_8000100180b027 : Winning 22 0x100a006304610 0x8000100180b027 :=
  nodePacked 3 6 false
    [(0xfd7edd4df84b09c0, .force 41 57 (.fork 33 18 45)),
    (0x200220200040000, .force 8 11 (.fork 42 58 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_100c094120809_800000aecd000 : Winning 22 0x100c094120809 0x800000aecd000 :=
  nodePacked 13 1 false
    [(0xfff6ff3e600007f6, .fork 16 24 32),
    (0x101010000, .force 60 40 (.fork 56 41 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_100e00240220b_a0210080190a4 : Winning 22 0x100e00240220b 0xa0210080190a4 :=
  nodePacked 21 4 false
    [(0x80800d0000900010, .force 6 54 (.force 18 33 (.force 29 17 (.force 30 26 (.fork 28 19 31))))),
    (0x7f74f00ff50e4d40, .force 4 55 (.force 63 42 (.fork 23 20 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1010842005889_100124005448140 : Winning 22 0x1010842005889 0x100124005448140 :=
  nodePacked 54 1 false
    [(0xfeb6cc9028802636, .force 32 16 (.force 34 33 (.fork 51 17 19))),
    (0x82027903b0000, .force 46 62 (.force 63 29 (.force 23 43 (.force 53 58 (.fork 55 39 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101281a620002_104800002119000d : Winning 22 0x101281a620002 0x104800002119000d :=
  nodePacked 57 4 false
    [(0xcdb6fcd7c484fdf0, .fork 41 9 61),
    (0x2000020000000200, .fork 49 13 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_101281a620002_120800002119000d : Winning 22 0x101281a620002 0x120800002119000d :=
  nodePacked 54 4 false
    [(0xedb4fed5c484dff0, .fork 49 13 33),
    (0x2000200002000, .force 52 7 (.fork 53 5 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_101281a620004_104800002119000b : Winning 22 0x101281a620004 0x104800002119000b :=
  nodePacked 57 4 false
    [(0xcd94ded7c484ddd0, .force 49 13 (.fork 53 5 61)),
    (0x2220, .force 42 62 (.force 43 41 (.fork 47 32 39))),
    (0x2022200000000000, .force 41 9 (.fork 42 43 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_101281a620004_120800002119000b : Winning 22 0x101281a620004 0x120800002119000b :=
  nodePacked 54 4 false
    [(0xed06fed7c4847750, .force 52 7 (.fork 53 5 55)),
    (0xb00000000088a0, .force 38 6 (.force 41 44 (.fork 42 43 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101401a621002_10800002109011d : Winning 22 0x101401a621002 0x10800002109011d :=
  nodePacked 35 5 false
    [(0xeef6ecb7c494eee0, .fork 44 41 60),
    (0x20000000000, .force 33 49 (.force 32 34 (.fork 44 36 60))),
    (0x100000000000, .force 33 49 (.force 34 32 (.force 42 46 (.fork 41 43 61)))),
    (0x1000000000000000, .force 33 49 (.force 32 34 (.fork 44 36 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101401a621004_10800002109011b : Winning 22 0x101401a621004 0x10800002109011b :=
  nodePacked 35 5 false
    [(0xbef6e0b7c494eee0, .force 41 44 (.fork 42 43 62)),
    (0x40001e0000000000, .force 6 54 (.force 14 10 (.force 15 13 (.fork 26 37 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014110280c09_700060c84110000 : Winning 22 0x1014110280c09 0x700060c84110000 :=
  nodePacked 59 1 false
    [(0xb0fef8b229827352, .force 25 22 (.fork 15 5 7)),
    (0x40000000424480a4, .force 9 8 (.force 12 6 (.fork 36 24 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014110280c09_d00060c84110000 : Winning 22 0x1014110280c09 0xd00060c84110000 :=
  nodePacked 57 1 false
    [(0xf07ef8b26bc6e0e6, .force 8 9 (.fork 4 12 55)),
    (0x80000000001310, .force 25 22 (.fork 15 5 7))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014406242810_18000000142d121 : Winning 22 0x1014406242810 0x18000000142d121 :=
  nodePacked 10 1 false
    [(0xfa7ebabbf89902ce, .fork 42 46 58),
    (0x400440000000000, .force 49 37 (.fork 50 2 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014406242810_18000000142d501 : Winning 22 0x1014406242810 0x18000000142d501 :=
  nodePacked 5 1 false
    [(0xfe58fe9bf89902ca, .force 2 50 (.fork 37 49 53)),
    (0x4000000000004, .force 6 7 (.fork 37 49 53)),
    (0x22002000000000, .force 1 9 (.force 41 61 (.fork 42 43 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014426c00003_a0004e0000241048 : Winning 22 0x1014426c00003 0xa0004e0000241048 :=
  nodePacked 9 2 false
    [(0xffeb0bb4013edb4, .force 27 24 (.fork 19 28 31)),
    (0x4000000099080000, .force 60 20 (.force 5 13 (.fork 15 10 37)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014426c00203_b0004e0000241048,
     True.intro⟩

public theorem win_1014426c00003_b0004e0000241008 : Winning 22 0x1014426c00003 0xb0004e0000241008 :=
  nodePacked 62 2 false
    [(0xffea0bb4013edb4, .force 27 24 (.fork 19 28 31)),
    (0x89080200, .force 6 54 (.force 50 14 (.fork 51 17 49))),
    (0x100000000000, .force 28 19 (.force 50 14 (.fork 51 17 49)))]
    [6, 28] (by decide +kernel)
    ⟨transportedSparse sym1 (by decide +kernel) (by decide +kernel) win_326c001444001_104800244e00b000,
     transportedSparse sym1 (by decide +kernel) (by decide +kernel) win_326c001444001_100810244e00b000,
     True.intro⟩

public theorem win_1014426c00201_80004e000024104a : Winning 22 0x1014426c00201 0x80004e000024104a :=
  nodePacked 61 2 false
    [(0x5ffeb0bb4013edb4, .force 27 24 (.fork 19 28 31)),
    (0x99080000, .force 13 45 (.fork 37 15 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_1014426c00201_a0004e0000241048 : Winning 22 0x1014426c00201 0xa0004e0000241048 :=
  nodePacked 1 2 false
    [(0xffeb0bb4013edb4, .force 27 24 (.fork 19 28 31)),
    (0x4000000099080000, .force 60 20 (.force 5 13 (.fork 15 10 37)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1014426c00203_b0004e0000241048,
     True.intro⟩

public theorem win_101481a620002_10800002109011d : Winning 22 0x101481a620002 0x10800002109011d :=
  nodePacked 12 5 false
    [(0xeef6ecb7c494eee0, .fork 44 41 60),
    (0x20000000000, .force 33 49 (.force 32 34 (.fork 44 36 60))),
    (0x100000000000, .force 33 49 (.force 34 32 (.force 42 46 (.fork 41 43 61)))),
    (0x1000000000000000, .force 33 49 (.force 32 34 (.fork 44 36 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101481a620004_10800002109011b : Winning 22 0x101481a620004 0x10800002109011b :=
  nodePacked 12 5 false
    [(0xbef6e0b7c494eee0, .force 41 44 (.fork 42 43 62)),
    (0x40001e0000000000, .force 6 54 (.force 14 10 (.force 15 13 (.fork 26 37 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101481a621000_10800002109011b : Winning 22 0x101481a621000 0x10800002109011b :=
  nodePacked 2 5 false
    [(0xbef6e0b7c494eee0, .force 41 44 (.fork 42 43 62)),
    (0x40001e0000000000, .force 6 54 (.force 14 10 (.force 15 13 (.fork 26 37 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101481a621000_10800002109011d : Winning 22 0x101481a621000 0x10800002109011d :=
  nodePacked 1 5 false
    [(0xeef6ecb7c494eee0, .fork 44 41 60),
    (0x20000000000, .force 33 49 (.force 32 34 (.fork 44 36 60))),
    (0x100000000000, .force 33 49 (.force 34 32 (.force 42 46 (.fork 41 43 61)))),
    (0x1000000000000000, .force 33 49 (.force 32 34 (.fork 44 36 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101481a621000_108100021090119 : Winning 22 0x101481a621000 0x108100021090119 :=
  nodePacked 37 1 false
    [(0xfef4ee97c0940ee0, .force 13 49 (.fork 15 14 26)),
    (0x2000000006000, .force 15 26 (.force 39 36 (.force 47 43 (.force 53 5 (.fork 63 31 58))))),
    (0x4008000, .force 5 53 (.force 6 54 (.force 13 49 (.force 1 9 (.force 20 23 (.force 39 36 (.force 43 47 (.fork 41 42 61))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_10810002109011b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_10810002109011d,
     True.intro⟩

public theorem win_101481a621000_18800002109010b : Winning 22 0x101481a621000 0x18800002109010b :=
  nodePacked 2 4 false
    [(0x3676e0b7c494eef0, .force 41 44 (.fork 42 43 62)),
    (0x40001e0000000000, .force 6 54 (.force 14 10 (.force 15 13 (.fork 26 37 50))))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a621004_98800002109010b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a621004_818800002109010b,
     True.intro⟩

public theorem win_101481a621000_18800002109010d : Winning 22 0x101481a621000 0x18800002109010d :=
  nodePacked 1 4 false
    [(0x6676ecb7c494eef0, .fork 44 41 60),
    (0x20000000000, .force 33 49 (.force 32 34 (.fork 44 36 60))),
    (0x100000000000, .force 33 49 (.force 34 32 (.force 42 46 (.fork 41 43 61)))),
    (0x1000000000000000, .force 33 49 (.force 32 34 (.fork 44 36 41)))]
    [59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a621002_98800002109010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101481a621002_818800002109010d,
     True.intro⟩

public theorem win_101481a621000_188100021090109 : Winning 22 0x101481a621000 0x188100021090109 :=
  nodePacked 37 1 false
    [(0x7674ee97c0940ef0, .force 13 49 (.fork 15 14 26)),
    (0x2000000006000, .force 15 26 (.force 39 36 (.force 47 43 (.force 53 5 (.fork 63 31 58))))),
    (0x4008000, .force 5 53 (.force 7 52 (.force 54 6 (.force 13 49 (.force 1 9 (.force 39 36 (.force 43 47 (.fork 41 42 61))))))))]
    [1, 2, 59, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_18810002109010b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_18810002109010d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_988100021090109,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_101681a621000_8188100021090109,
     True.intro⟩

public theorem win_101481a621000_988000021090109 : Winning 22 0x101481a621000 0x988000021090109 :=
  nodePacked 63 1 false
    [(0x6076ecb7c494eef0, .fork 44 41 60),
    (0x1200120000000000, .force 58 53 (.force 54 6 (.force 50 62 (.force 20 23 (.force 26 14 (.force 37 15 (.force 39 36 (.force 47 43 (.fork 42 10 32)))))))))]
    [1, 2, 58] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184021008_808a801a0000e002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184021008_880a801a0000e002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184021008_800a801a0000e202,
     True.intro⟩

public theorem win_101481a621000_8188000021090109 : Winning 22 0x101481a621000 0x8188000021090109 :=
  nodePacked 59 1 false
    [(0x6676ecb7c404eef0, .force 23 20 (.fork 44 41 60)),
    (0x100000, .fork 44 41 60),
    (0x100000800000, .force 43 11 (.force 39 47 (.force 37 36 (.force 13 49 (.fork 15 14 26))))),
    (0x20000000000, .force 44 60 (.force 36 32 (.force 39 37 (.fork 43 11 47)))),
    (0x1000000000000000, .force 44 41 (.force 36 32 (.force 39 37 (.fork 43 11 47))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184022008_808a801a0000d002,
     transportedSparse sym67 (by decide +kernel) (by decide +kernel) win_124e184022008_880a801a0000d002,
     True.intro⟩

public theorem win_1015004608142_4004210001501d : Winning 22 0x1015004608142 0x4004210001501d :=
  nodePacked 47 5 false
    [(0xdebe788efa9e26a0, .force 41 61 (.fork 56 11 24)),
    (0x2000020000000800, .force 56 24 (.force 60 52 (.fork 30 18 45))),
    (0x100000001000000, .force 61 41 (.force 30 18 (.force 63 31 (.fork 60 45 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1015004608142_4080210001501d : Winning 22 0x1015004608142 0x4080210001501d :=
  nodePacked 42 5 false
    [(0xdfbe708efb9e2ea0, .fork 41 43 61),
    (0x20000a0000000000, .force 24 56 (.fork 25 27 59))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010c00182_101010800010105d : Winning 22 0x1017010c00182 0x101010800010105d :=
  nodePacked 9 5 false
    [(0x2000000002820, .force 25 19 (.force 42 59 (.fork 41 43 57))),
    (0xefecee0fed27c000, .force 10 11 (.force 13 5 (.fork 25 19 49))),
    (0x2080000, .force 26 15 (.force 56 24 (.fork 11 10 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1017010c00382_101010800010145d,
     True.intro⟩

public theorem win_1017010c00380_101010800010105b : Winning 22 0x1017010c00380 0x101010800010105b :=
  nodePacked 2 5 false
    [(0xa7e6ea07ed27ec20, .force 25 19 (.fork 42 59 62)),
    (0x4808040802080000, .force 11 10 (.force 56 24 (.fork 26 15 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1017010c00380_101010800010105d : Winning 22 0x1017010c00380 0x101010800010105d :=
  nodePacked 1 5 false
    [(0x2000000002820, .force 25 19 (.force 42 59 (.fork 41 43 57))),
    (0xefecee0fed27c000, .force 10 11 (.force 13 5 (.fork 25 19 49))),
    (0x2080000, .force 26 15 (.force 56 24 (.fork 11 10 41)))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1017010c00382_101010800010145d,
     True.intro⟩

public theorem win_101800030904d_b010007000010212 : Winning 22 0x101800030904d 0xb010007000010212 :=
  nodePacked 62 5 false
    [(0x20, .force 13 14 (.fork 22 23 42)),
    (0xfeefa0fff0e4d80, .fork 22 23 42),
    (0x2000, .force 5 10 (.fork 22 23 42)),
    (0x40000c00000, .force 7 11 (.fork 10 5 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_101800030904d_d010007000010212 : Winning 22 0x101800030904d 0xd010007000010212 :=
  nodePacked 61 5 false
    [(0x420, .force 13 14 (.force 23 22 (.fork 7 11 55))),
    (0x880, .force 22 23 (.fork 14 10 13)),
    (0xfeefe0fffce0100, .force 7 11 (.fork 10 5 14)),
    (0x6000, .force 5 10 (.force 23 22 (.fork 7 11 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1018042281409_10800000d448b00 : Winning 22 0x1018042281409 0x10800000d448b00 :=
  nodePacked 41 1 false
    [(0x6000040000000006, .force 29 17 (.force 28 31 (.fork 60 20 44))),
    (0x9ef6f07fb09360f0, .force 43 42 (.fork 1 2 61))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1038042281409_10808000d448b00,
     True.intro⟩

public theorem win_1018042281409_10802000d448300 : Winning 22 0x1018042281409 0x10802000d448300 :=
  nodePacked 11 1 false
    [(0x7ef6b87f909160f6, .force 29 17 (.fork 63 42 46)),
    (0x8000440020020000, .force 32 16 (.force 44 36 (.fork 60 20 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_101e000c04212_101000101010144d : Winning 22 0x101e000c04212 0x101000101010144d :=
  nodePacked 44 5 false
    [(0xa0000000202020, .force 15 26 (.force 35 41 (.force 47 43 (.force 42 32 (.fork 46 34 45))))),
    (0xef4eee0fee0e8980, .force 5 13 (.fork 21 53 55))]
    [16, 24] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10a001e102144_110011010100122b,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10a001e102144_110011100100122b,
     True.intro⟩

public theorem win_101e000c04212_101010100010144d : Winning 22 0x101e000c04212 0x101010100010144d :=
  nodePacked 28 5 false
    [(0x800000002020a0, .force 15 26 (.force 19 25 (.fork 27 31 51))),
    (0xef6eee0fef0f8900, .force 5 13 (.fork 55 7 21))]
    [] (by decide +kernel)
    True.intro

public theorem win_101e010c00212_101010100010144d : Winning 22 0x101e010c00212 0x101010100010144d :=
  nodePacked 14 5 false
    [(0x800000002020a0, .force 15 26 (.force 19 25 (.fork 27 31 51))),
    (0xef6eee0fef0f8900, .force 5 13 (.fork 55 7 21))]
    [] (by decide +kernel)
    True.intro

public theorem win_101e010c00212_101010100010504d : Winning 22 0x101e010c00212 0x101010100010504d :=
  nodePacked 10 5 false
    [(0xef6eee0feb0f2920, .force 15 26 (.fork 55 7 21)),
    (0x80000004208080, .force 13 5 (.fork 25 19 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_102085c011081_1048200102488808 : Winning 22 0x102085c011081 0x1048200102488808 :=
  nodePacked 57 1 false
    [(0xedb6ddb601966736, .fork 31 21 29),
    (0xa0200040, .force 38 44 (.fork 24 20 36))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym188 (by decide +kernel) (by decide +kernel) win_30ec041080088_1801200e44b000,
     True.intro⟩

public theorem win_102085c011081_1208200102488808 : Winning 22 0x102085c011081 0x1208200102488808 :=
  nodePacked 54 1 false
    [(0xedb6dde6a0a66776, .fork 24 20 36),
    (0x1001100000, .fork 31 21 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_1020a06628004_804212009080b : Winning 22 0x1020a06628004 0x804212009080b :=
  nodePacked 47 4 false
    [(0xffb26884d99433b0, .force 38 44 (.force 14 50 (.fork 6 10 54))),
    (0x40011000000440, .force 18 30 (.force 50 34 (.fork 38 14 44))),
    (0x4104000004000, .force 27 24 (.force 63 31 (.force 57 9 (.force 53 58 (.force 61 49 (.force 30 18 (.fork 60 45 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1020c26410012_80002400e1309 : Winning 22 0x1020c26410012 0x80002400e1309 :=
  nodePacked 6 2 false
    [(0xffb6edb199b0e0a4, .fork 38 44 54),
    (0x40104000000400, .force 11 56 (.fork 21 31 61))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26410052_80002400e1b09,
     True.intro⟩

public theorem win_1020c26440012_80001400b1309 : Winning 22 0x1020c26440012 0x80001400b1309 :=
  nodePacked 6 2 false
    [(0xfeb6ecb298b0e4a4, .force 11 56 (.fork 38 44 54)),
    (0x140114001000000, .force 7 5 (.fork 37 15 52))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1020c26440052_80001400b1b09,
     True.intro⟩

public theorem win_1020c58221001_10480000074d0008 : Winning 22 0x1020c58221001 0x10480000074d0008 :=
  nodePacked 57 1 false
    [(0x6db6a9b3a090eff6, .force 38 44 (.fork 42 46 63)),
    (0x8000540000000000, .force 33 32 (.fork 1 49 61))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1040ca4411012_80880040022e000d,
     True.intro⟩

public theorem win_1020c58221001_12080000074d0008 : Winning 22 0x1020c58221001 0x12080000074d0008 :=
  nodePacked 54 1 false
    [(0x2002000300000002, .force 29 31 (.fork 63 42 46)),
    (0xcdb4fdf0a090eff4, .force 33 32 (.fork 1 49 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_102280266c000_e00402408008b : Winning 22 0x102280266c000 0xe00402408008b :=
  nodePacked 2 4 false
    [(0xbbb07016d9913f70, .force 42 62 (.force 47 32 (.fork 43 39 40))),
    (0x4000840100000000, .force 5 53 (.force 12 13 (.force 20 23 (.force 24 36 (.force 28 16 (.force 45 33 (.fork 60 30 44))))))),
    (0x440098000000000, .force 33 45 (.force 32 34 (.fork 42 47 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1022a02606001_e20400408120a : Winning 22 0x1022a02606001 0xe20400408120a :=
  nodePacked 6 2 false
    [(0xfff0dd90f9968db4, .fork 32 16 34),
    (0x500010000, .force 53 5 (.fork 63 42 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_1023808411009_1000110117180100 : Winning 22 0x1023808411009 0x1000110117180100 :=
  nodePacked 56 1 false
    [(0xe6fec8c4e0a2eef6, .fork 33 18 45),
    (0x200200040000, .force 38 39 (.fork 6 9 54))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_102424208300d_e000404674002,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_102424208300d_e000484474002,
     True.intro⟩

public theorem win_1024004748808_1100042340810081 : Winning 22 0x1024004748808 0x1100042340810081 :=
  nodePacked 47 1 false
    [(0xee766004a3026776, .force 35 44 (.force 39 43 (.fork 51 19 27))),
    (0x8000000001000, .force 63 31 (.force 58 53 (.force 50 14 (.fork 54 6 62)))),
    (0x199018080000, .force 55 4 (.force 6 54 (.force 12 9 (.fork 14 13 50))))]
    [35, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104748240b000_a408115214001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_104748240b000_400a408105214001,
     True.intro⟩

end TicTacToe.Qubic
