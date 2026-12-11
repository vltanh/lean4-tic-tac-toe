module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_10640900a_10200000d2801 : Winning 25 0x10640900a 0x10200000d2801 :=
  nodePacked 17 2 false
    [(0xfff6ed36f0b047f4, .force 51 38 (.fork 27 24 39)),
    (0x108809000000, .force 6 9 (.fork 38 51 54)),
    (0x8004000000000, .force 6 9 (.force 29 21 (.force 63 46 (.force 47 31 (.force 42 37 (.force 2 62 (.fork 10 14 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10640900a_9020000052801 : Winning 25 0x10640900a 0x9020000052801 :=
  nodePacked 17 2 false
    [(0x7ff03dfe099047f4, .force 28 19 (.force 29 21 (.force 63 46 (.fork 31 30 47)))),
    (0xc000d0080000, .force 6 9 (.force 21 29 (.force 20 23 (.force 38 54 (.force 4 55 (.force 7 5 (.fork 52 36 37))))))),
    (0x20200000, .force 6 9 (.force 19 28 (.force 38 54 (.force 33 49 (.force 50 14 (.force 34 35 (.force 42 46 (.force 47 37 (.force 31 63 (.fork 27 23 24)))))))))),
    (0x4000000000000, .force 49 33 (.force 28 19 (.force 29 21 (.force 63 46 (.fork 31 30 47))))),
    (0x8000000000000000, .force 28 19 (.force 60 44 (.force 30 45 (.fork 29 21 31))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10642900a_b020000052801,
     True.intro⟩

public theorem win_106819008_8000842088080001 : Winning 25 0x106819008 0x8000842088080001 :=
  nodePacked 21 1 false
    [(0x7ff37b9e71560ff6, .force 14 13 (.fork 38 50 51)),
    (0xc004000006000, .force 9 6 (.force 41 57 (.fork 22 20 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_106a08084_d000842080400000 : Winning 25 0x106a08084 0xd000842080400000 :=
  nodePacked 61 0 false
    [(0x809, .force 41 1 (.force 27 24 (.fork 39 51 55))),
    (0x20000000002, .force 3 11 (.force 27 24 (.fork 39 51 55))),
    (0xfff79de791f7770, .force 3 11 (.fork 1 0 41))]
    [] (by decide +kernel)
    True.intro

public theorem win_106a08084_e000842080400000 : Winning 25 0x106a08084 0xe000842080400000 :=
  nodePacked 60 0 false
    [(0xf737316791f0f6b, .force 55 39 (.force 38 4 (.force 12 51 (.fork 14 13 50)))),
    (0x8c08c800007010, .force 11 3 (.force 24 27 (.force 56 41 (.force 40 8 (.force 0 20 (.fork 48 16 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_106ca0004_8000e10040009 : Winning 25 0x106ca0004 0x8000e10040009 :=
  nodePacked 48 1 false
    [(0xfff6fff06031fff2, .fork 27 24 31),
    (0x89000000, .fork 21 20 29)]
    [] (by decide +kernel)
    True.intro

public theorem win_10a621008_eb0880000 : Winning 25 0x10a621008 0xeb0880000 :=
  nodePacked 30 0 false
    [(0xfffffff00011eff7, .fork 26 18 24),
    (0x5040000, .force 9 6 (.fork 41 57 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_10a621008_ee0880000 : Winning 25 0x10a621008 0xee0880000 :=
  nodePacked 28 0 false
    [(0xefffedf00515eff7, .fork 60 41 44),
    (0x1000120000000000, .force 6 9 (.fork 38 51 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_10c408109_8000e0002010804 : Winning 25 0x10c408109 0x8000e0002010804 :=
  nodePacked 40 1 false
    [(0xf5fef0dcb1ba74f2, .force 18 30 (.fork 48 33 37)),
    (0x1002240040000, .force 12 4 (.force 44 36 (.fork 60 20 28)))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_546009005_4000444000414140,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_546009005_4040444000414100,
     True.intro⟩

public theorem win_180209089_842000400834 : Winning 25 0x180209089 0x842000400834 :=
  nodePacked 62 1 false
    [(0xbffe7bde7b9e6742, .fork 16 26 48),
    (0x1000004010000, .force 14 13 (.force 30 46 (.force 28 29 (.fork 60 44 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180209089_842000410830 : Winning 25 0x180209089 0x842000410830 :=
  nodePacked 62 1 false
    [(0x8000020004000006, .force 14 13 (.force 9 6 (.force 30 46 (.force 28 29 (.fork 60 44 45))))),
    (0xffd39de199a0740, .force 1 2 (.force 14 13 (.force 46 30 (.force 63 29 (.fork 61 41 60))))),
    (0x2400062046000, .force 1 2 (.force 61 41 (.force 60 63 (.force 40 20 (.fork 44 28 36))))),
    (0x3000000000000000, .force 14 13 (.force 46 30 (.force 29 63 (.force 25 17 (.force 51 38 (.force 19 35 (.fork 27 23 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_180209089_1842000400830 : Winning 25 0x180209089 0x1842000400830 :=
  nodePacked 62 1 false
    [(0x3000300010000002, .force 9 6 (.force 14 13 (.force 46 30 (.force 29 63 (.force 26 16 (.force 38 50 (.fork 25 17 51))))))),
    (0x8ffc0b9a0d9f0544, .force 14 13 (.force 30 46 (.force 28 29 (.fork 60 44 45)))),
    (0x2404462006200, .force 1 2 (.force 61 41 (.force 60 63 (.force 40 20 (.fork 44 28 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18040802b_8020022004c4 : Winning 25 0x18040802b 0x8020022004c4 :=
  nodePacked 14 4 false
    [(0xffff7fde5d9d0910, .fork 13 9 12),
    (0x1200, .force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))]
    [13, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c02b_8020022024c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c02b_8020022204c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c02b_8020222004c4,
     True.intro⟩

public theorem win_18040802b_802002202484 : Winning 25 0x18040802b 0x802002202484 :=
  nodePacked 49 4 false
    [(0xfffc7fdc5d981b10, .force 48 16 (.fork 33 17 18)),
    (0x1000020010000, .force 17 33 (.force 51 34 (.force 19 35 (.fork 27 23 39)))),
    (0x200040000, .force 48 16 (.force 50 51 (.force 60 41 (.force 45 30 (.force 56 52 (.force 40 20 (.force 36 44 (.fork 24 8 12))))))))]
    [6, 14, 17] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248e00081_18208000108038,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248e00081_18209000108028,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2248e00081_18208000188028,
     True.intro⟩

public theorem win_18040802b_802002204484 : Winning 25 0x18040802b 0x802002204484 :=
  nodePacked 6 4 false
    [(0xfffd7fde5d9d0910, .fork 9 12 13),
    (0x1200, .force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x2000000000000, .force 13 9 (.force 48 16 (.force 18 33 (.force 30 26 (.fork 60 41 45)))))]
    [13, 17, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040806b_802002206484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040806b_802002224484,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040806b_802022204484,
     True.intro⟩

public theorem win_18040802b_802002220484 : Winning 25 0x18040802b 0x802002220484 :=
  nodePacked 29 4 false
    [(0xcdff5dde1d9d1010, .force 13 9 (.force 45 61 (.fork 60 30 41))),
    (0x3200220000000b00, .force 48 16 (.force 30 28 (.fork 18 26 33))),
    (0x40000000, .force 60 41 (.force 40 20 (.force 44 36 (.force 12 28 (.fork 9 6 13)))))]
    [6, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182809031_802000702700,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182809031_802000702580,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_182809031_802000702d00,
     True.intro⟩

public theorem win_18040802b_802022200484 : Winning 25 0x18040802b 0x802022200484 :=
  nodePacked 17 4 false
    [(0xfffc7fdc5d981b10, .force 48 16 (.fork 33 18 49)),
    (0x42000, .force 49 33 (.force 48 16 (.fork 51 34 50))),
    (0x3000200010000, .force 13 9 (.force 51 34 (.force 19 35 (.fork 27 23 39))))]
    [6, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18042802b_8020222004c4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18042802b_802022204484,
     True.intro⟩

public theorem win_180408099_8000004000210c44 : Winning 25 0x180408099 0x8000004000210c44 :=
  nodePacked 14 1 false
    [(0x7fffffbe7f9e0022, .fork 12 8 13),
    (0x200, .force 8 12 (.force 60 41 (.force 20 40 (.fork 52 36 37)))),
    (0x3000, .force 60 41 (.force 20 40 (.fork 52 36 37)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18040c099_8000004000210d44,
     True.intro⟩

public theorem win_184229008_80210400000d0001 : Winning 25 0x184229008 0x80210400000d0001 :=
  nodePacked 58 1 false
    [(0x7bd6fb3e40c06ff6, .force 25 29 (.force 27 24 (.fork 51 38 39))),
    (0x800c03b100000, .force 9 6 (.force 11 7 (.force 41 56 (.force 13 14 (.fork 1 5 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184229008_84010400000d0001 : Winning 25 0x184229008 0x84010400000d0001 :=
  nodePacked 53 1 false
    [(0x2000006262, .force 25 29 (.force 27 24 (.fork 51 38 39))),
    (0x7bdefbde7bd00d94, .force 9 6 (.force 5 37 (.fork 13 1 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184289008_802100000a410001 : Winning 25 0x184289008 0x802100000a410001 :=
  nodePacked 58 1 false
    [(0x339efbbe71966032, .force 10 42 (.force 9 6 (.fork 11 7 8))),
    (0x40000000644, .force 11 7 (.force 14 13 (.force 38 50 (.force 41 56 (.fork 35 44 51))))),
    (0x4840004000000980, .force 6 9 (.force 14 13 (.fork 10 2 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184289008_840100000a410001 : Winning 25 0x184289008 0x840100000a410001 :=
  nodePacked 53 1 false
    [(0x40004000006006, .force 6 9 (.force 7 11 (.fork 5 4 37))),
    (0x7b9eff9e71960990, .force 13 14 (.force 9 6 (.fork 5 1 37))),
    (0x660, .force 14 13 (.force 38 50 (.force 11 7 (.force 41 56 (.fork 35 44 51))))),
    (0x2000000000, .force 9 6 (.force 13 14 (.force 1 5 (.force 41 61 (.fork 11 7 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18440100b_8021842000008004 : Winning 25 0x18440100b 0x8021842000008004 :=
  nodePacked 58 4 false
    [(0x4bde79de7b9e6ff0, .force 21 16 (.fork 41 60 61)),
    (0x3000020000010000, .force 30 18 (.force 28 29 (.force 6 9 (.force 38 54 (.fork 25 19 51)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym117 (by decide +kernel) (by decide +kernel) win_1014044c00003_b0000e0000240008,
     True.intro⟩

public theorem win_18440100b_8401842000008004 : Winning 25 0x18440100b 0x8401842000008004 :=
  nodePacked 53 4 false
    [(0x6bde48cc6baf6ff0, .force 60 41 (.force 40 20 (.fork 44 28 36))),
    (0x1000331210100000, .force 21 16 (.force 6 9 (.force 38 54 (.fork 4 8 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184401029_8021842000008200 : Winning 25 0x184401029 0x8021842000008200 :=
  nodePacked 58 1 false
    [(0x6bde69de0bbb6dd6, .force 30 18 (.force 28 29 (.fork 60 41 44))),
    (0x1000120070040000, .force 21 16 (.force 4 8 (.force 6 7 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184401029_8401842000008200 : Winning 25 0x184401029 0x8401842000008200 :=
  nodePacked 53 1 false
    [(0x6bde69de0bbb6dd6, .force 30 18 (.force 28 29 (.fork 60 41 44))),
    (0x1000120070040000, .force 21 16 (.force 4 8 (.force 6 7 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_184405009_8021842000008004 : Winning 25 0x184405009 0x8021842000008004 :=
  nodePacked 58 1 false
    [(0x7b9a7b9e7b9f2d92, .force 6 9 (.fork 38 50 54)),
    (0x44004000000260, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_14004c01403_b0000e0000200048,
     True.intro⟩

public theorem win_184405009_8021842000008200 : Winning 25 0x184405009 0x8021842000008200 :=
  nodePacked 58 1 false
    [(0x6bde78de7b0e2df6, .force 21 16 (.force 20 23 (.fork 60 40 41))),
    (0x1000030000910000, .force 50 38 (.force 30 18 (.fork 62 46 54)))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym181 (by decide +kernel) (by decide +kernel) win_14004c01403_b0040e0000200008,
     True.intro⟩

public theorem win_184405009_8401842000008004 : Winning 25 0x184405009 0x8401842000008004 :=
  nodePacked 53 1 false
    [(0x7b9a7b9e7bbf2db2, .force 6 9 (.fork 38 50 54)),
    (0x44004000000240, .force 21 16 (.force 20 23 (.fork 60 40 41)))]
    [] (by decide +kernel)
    True.intro

public theorem win_184405009_8401842000008200 : Winning 25 0x184405009 0x8401842000008200 :=
  nodePacked 53 1 false
    [(0x6bde69de0bbb2df6, .force 30 18 (.force 28 29 (.fork 60 41 44))),
    (0x1000120070040000, .force 2 1 (.force 6 10 (.fork 38 50 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400409_8000842000a08020 : Winning 25 0x186400409 0x8000842000a08020 :=
  nodePacked 53 1 false
    [(0x7fde7bdc391a7bd6, .force 48 16 (.fork 18 30 33)),
    (0x1000240050000, .force 2 1 (.force 6 14 (.force 38 54 (.fork 12 9 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_186400409_8020842000a08000 : Winning 25 0x186400409 0x8020842000a08000 :=
  nodePacked 5 1 false
    [(0x7fde7bdc391a7bd6, .force 48 16 (.fork 18 30 33)),
    (0x240050000, .force 1 2 (.force 9 13 (.fork 41 57 60)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_186400429_8021842000a08000,
     True.intro⟩

public theorem win_200209388_223000000870 : Winning 25 0x200209388 0x223000000870 :=
  nodePacked 51 0 false
    [(0x76675545f3476407, .force 39 27 (.force 35 19 (.force 23 55 (.fork 43 47 63)))),
    (0x8880880808880000, .force 48 18 (.force 49 50 (.force 17 1 (.fork 25 29 38)))),
    (0x8000000000, .force 38 25 (.force 35 19 (.force 34 32 (.force 42 46 (.fork 0 17 63)))))]
    [20, 26, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5002e08012_8080880010008d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5002e08012_108000880010008d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5002e08012_8008880010008d,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5002e08012_8001880010008d,
     True.intro⟩

public theorem win_200309188_10222004000830 : Winning 25 0x200309188 0x10222004000830 :=
  nodePacked 56 0 false
    [(0xfeeed0cdfacb6647, .force 24 40 (.fork 48 18 36)),
    (0x80000040000, .force 40 24 (.force 0 60 (.force 22 23 (.force 2 1 (.fork 42 62 63))))),
    (0x1051001000000, .force 23 22 (.force 39 55 (.force 27 51 (.force 31 19 (.fork 63 43 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200309188_110222000000830 : Winning 25 0x200309188 0x110222000000830 :=
  nodePacked 26 0 false
    [(0xfeeeddcd6aca6647, .force 48 18 (.force 16 31 (.fork 24 28 36))),
    (0x1091050000, .force 6 9 (.force 22 23 (.force 38 54 (.fork 14 13 50))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204309188_111222000000830,
     True.intro⟩

public theorem win_2020090a3_2000222000202600 : Winning 25 0x2020090a3 0x2000222000202600 :=
  nodePacked 29 2 false
    [(0xdfffdddddddf400c, .fork 4 6 8),
    (0x150, .force 11 3 (.force 17 49 (.fork 51 34 38))),
    (0x800, .force 8 4 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200c829_260004002680 : Winning 25 0x20200c829 0x260004002680 :=
  nodePacked 58 1 false
    [(0x4000400220006, .force 48 18 (.force 63 53 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0xdbf2d0f0d9d11150, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 53 63 (.fork 21 29 37))))))),
    (0x8000900080000, .force 1 2 (.force 48 18 (.force 53 63 (.force 17 49 (.fork 21 29 37))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))))]
    [29, 40, 43, 61] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_100081a620010_108000021090109,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_100081a620010_800002109010d,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_100081a620010_800002109010b,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_100081a620010_8010021090109,
     True.intro⟩

public theorem win_20200c829_260020002680 : Winning 25 0x20200c829 0x260020002680 :=
  nodePacked 61 1 false
    [(0x20006, .force 48 18 (.force 26 37 (.force 24 27 (.force 12 36 (.fork 38 50 51))))),
    (0xdbf2d0f0d9f11150, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x40000, .force 1 2 (.force 49 17 (.force 53 57 (.force 37 21 (.force 26 48 (.force 27 24 (.force 39 51 (.fork 38 36 50)))))))),
    (0xc000d00080000, .force 1 2 (.force 49 17 (.force 53 57 (.force 37 21 (.fork 48 18 26))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 51 34 (.force 35 19 (.force 27 39 (.force 26 24 (.fork 38 12 50)))))))]
    [26, 40, 43, 58] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1000442780002_1004000010851005,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1000442780002_4000010851105,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1000442780002_4000010851015,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_1000442780002_4100010851005,
     True.intro⟩

public theorem win_20200c829_270000002680 : Winning 25 0x20200c829 0x270000002680 :=
  nodePacked 43 1 false
    [(0xd3fed0ddd0fb1156, .force 27 59 (.force 48 18 (.fork 26 24 37))),
    (0x1002001040000, .force 23 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))),
    (0x800000008000000, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [26, 29, 58, 61] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200012184b_20022a002a4,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200012184b_8022a002a4,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200012184b_200000022a002a4,
     transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_200012184b_80000022a002a4,
     True.intro⟩

public theorem win_20200c829_2e0000002680 : Winning 25 0x20200c829 0x2e0000002680 :=
  nodePacked 40 1 false
    [(0xc000d002a0006, .force 60 20 (.force 48 18 (.force 56 52 (.force 24 8 (.fork 26 27 37))))),
    (0xdbf2d0f0d9d11150, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32))))),
    (0x40000, .force 1 2 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 26 37 (.force 24 27 (.fork 36 12 44)))))))),
    (0x1000000000000, .force 1 2 (.force 17 49 (.force 29 21 (.force 51 34 (.force 38 12 (.force 27 39 (.fork 26 24 50)))))))]
    [26, 29, 58, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140040d821_44c0040024c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140040d821_44c0008024c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140040d821_40044c0000024c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_140040d821_8044c0000024c0,
     True.intro⟩

public theorem win_20200c829_400260000002680 : Winning 25 0x20200c829 0x400260000002680 :=
  nodePacked 26 1 false
    [(0xdbfed0ddd9fb1156, .fork 48 18 37),
    (0x1002000040000, .force 27 24 (.force 51 39 (.fork 38 12 50)))]
    [29, 40, 43, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600c829_400260020002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600c829_400270000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600c829_4002e0000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600c829_2400260000002680,
     True.intro⟩

public theorem win_20200c829_2000260000002680 : Winning 25 0x20200c829 0x2000260000002680 :=
  nodePacked 29 1 false
    [(0x2000000000006, .force 21 17 (.force 48 18 (.fork 37 26 53))),
    (0xdbfdd0fdd9dd1150, .force 17 21 (.fork 1 2 49)),
    (0x220000, .force 1 2 (.force 48 18 (.force 26 37 (.force 24 27 (.force 12 36 (.fork 38 50 51))))))]
    [26, 40, 43, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200c829_2000260004002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200c829_2000270000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200c829_20002e0000002680,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22200c829_2400260000002680,
     True.intro⟩

public theorem win_20208902a_2008222000202200 : Winning 25 0x20208902a 0x2008222000202200 :=
  nodePacked 29 0 false
    [(0x405, .force 18 48 (.fork 17 16 49)),
    (0xdff7ddddddd749d0, .fork 0 2 10)]
    [] (by decide +kernel)
    True.intro

public theorem win_202208419_222000000b22 : Winning 25 0x202208419 0x222000000b22 :=
  nodePacked 13 2 false
    [(0xfe77dd9df9df00c4, .force 12 14 (.fork 38 51 55)),
    (0x88004000005000, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220a419_222004000b22,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220a419_100222000000b22,
     True.intro⟩

public theorem win_202208419_222004000b20 : Winning 25 0x202208419 0x222004000b20 :=
  nodePacked 56 1 false
    [(0x2000020020004, .force 48 18 (.force 38 55 (.force 52 60 (.force 36 20 (.fork 12 24 51))))),
    (0xfefdddddd9dd70c0, .force 1 2 (.fork 17 29 49))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_1020882040029_200022042b0002,
     True.intro⟩

public theorem win_202208419_100222000000b20 : Winning 25 0x202208419 0x100222000000b20 :=
  nodePacked 26 1 false
    [(0x2010020020004, .force 24 27 (.fork 42 58 63)),
    (0xfefddcddd8dd70c0, .force 1 2 (.fork 17 29 49))]
    [1, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208419_100222000000b22,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208419_100222001000b20,
     True.intro⟩

public theorem win_20220910a_2220000022b0 : Winning 25 0x20220910a 0x2220000022b0 :=
  nodePacked 6 0 false
    [(0x8800040000020005, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77efd9dddd9d4c00, .force 29 17 (.force 0 2 (.fork 42 59 63)))]
    [22, 29, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_2220004022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_2220200022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_102220000022b0,
     True.intro⟩

public theorem win_20220910a_222020002230 : Winning 25 0x20220910a 0x222020002230 :=
  nodePacked 61 0 false
    [(0x8800040000000045, .force 7 11 (.force 49 17 (.force 48 18 (.fork 51 38 50)))),
    (0x57ffd9dddddf4c00, .force 0 2 (.fork 42 59 63))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5000609422_80008040dd,
     True.intro⟩

public theorem win_202209148_2220000022b0 : Winning 25 0x202209148 0x2220000022b0 :=
  nodePacked 1 0 false
    [(0x8800040000020005, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77efd9dddd9d4c00, .force 29 17 (.force 0 2 (.fork 42 59 63)))]
    [22, 29, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_2220004022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_2220200022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220914a_102220000022b0,
     True.intro⟩

public theorem win_202209148_2220004002b0 : Winning 25 0x202209148 0x2220004002b0 :=
  nodePacked 52 0 false
    [(0xeeeedccdb89b4c05, .force 48 18 (.force 56 60 (.fork 24 36 40))),
    (0x1101011045040002, .force 13 14 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200100060920c_e0020020e2,
     True.intro⟩

public theorem win_202209148_102220000002b0 : Winning 25 0x202209148 0x102220000002b0 :=
  nodePacked 22 0 false
    [(0xff27dd1dfd0f4c05, .force 20 23 (.fork 38 51 54)),
    (0xc800c000800002, .force 13 14 (.force 17 29 (.force 19 28 (.fork 18 16 48))))]
    [13, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202609148_102220000022b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202609148_102220001002b0,
     True.intro⟩

public theorem win_20220a00d_62000021222 : Winning 25 0x20220a00d 0x62000021222 :=
  nodePacked 32 4 false
    [(0xfffef0dcfdd84dd0, .fork 48 16 18),
    (0x10000, .force 18 48 (.fork 34 35 50)),
    (0x1000000040000, .force 7 11 (.force 35 34 (.force 19 51 (.force 22 28 (.force 23 20 (.force 31 27 (.fork 63 43 47)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30220a00d_72000021222,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30220a00d_e2000021222,
     True.intro⟩

public theorem win_20220a00d_70000021222 : Winning 25 0x20220a00d 0x70000021222 :=
  nodePacked 43 4 false
    [(0xfffcf0ddf9d94dd0, .force 37 49 (.fork 48 18 26)),
    (0x3002004040000, .force 11 7 (.force 27 59 (.force 39 51 (.force 63 23 (.fork 47 31 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220a00d_e0000021222 : Winning 25 0x20220a00d 0xe0000021222 :=
  nodePacked 40 4 false
    [(0xfffcf0ddf9d94dd0, .force 37 49 (.fork 48 18 26)),
    (0x1000004040000, .force 20 60 (.force 22 23 (.force 37 49 (.fork 7 11 52)))),
    (0x2002000000000, .force 20 60 (.force 22 23 (.force 28 19 (.force 16 24 (.fork 48 18 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20220a019_222000000b22 : Winning 25 0x20220a019 0x222000000b22 :=
  nodePacked 10 2 false
    [(0xfe77dd9df9df00c4, .force 12 14 (.fork 38 51 55)),
    (0x88004000005000, .force 42 63 (.force 26 58 (.force 48 18 (.fork 16 31 32))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220a419_222004000b22,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20220a419_100222000000b22,
     True.intro⟩

public theorem win_2022a040a_3022020008021 : Winning 25 0x2022a040a 0x3022020008021 :=
  nodePacked 26 2 false
    [(0xfff0fddd59d07bd4, .fork 16 18 31),
    (0x4000080040000, .force 51 35 (.force 42 58 (.force 8 59 (.force 9 11 (.fork 12 6 38)))))]
    [16, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2062a040a_3022020018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2062a040a_b022020008021,
     True.intro⟩

public theorem win_20240c00b_62100022204 : Winning 25 0x20240c00b 0x62100022204 :=
  nodePacked 47 4 false
    [(0x7ff7705465351df0, .force 19 28 (.force 31 63 (.force 27 23 (.fork 51 35 39)))),
    (0x8008008898880000, .force 18 48 (.force 30 26 (.force 46 62 (.fork 45 44 60))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10804201189_564001000c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10804201189_164401000c10,
     True.intro⟩

public theorem win_20240c00b_72000022204 : Winning 25 0x20240c00b 0x72000022204 :=
  nodePacked 43 4 false
    [(0x7ff770546d351df0, .force 63 23 (.force 19 28 (.force 35 51 (.fork 47 31 39)))),
    (0x8008008890880000, .force 11 7 (.force 27 59 (.force 18 48 (.fork 26 24 30))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10404201189_564001000c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10404201189_464801000c10,
     True.intro⟩

public theorem win_20240c00b_e2000022204 : Winning 25 0x20240c00b 0xe2000022204 :=
  nodePacked 40 4 false
    [(0xeffe50dcb9a91df0, .force 18 48 (.force 60 20 (.fork 30 26 45))),
    (0x1000000040000, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.fork 60 20 57))))),
    (0x1000200044100000, .force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402409811_4461001001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402409811_c460001001c0,
     True.intro⟩

public theorem win_20240c00b_862000022204 : Winning 25 0x20240c00b 0x862000022204 :=
  nodePacked 32 4 false
    [(0xfffe70dcfdb81df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_872000022204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_8e2000022204,
     True.intro⟩

public theorem win_20240c00b_2062100002204 : Winning 25 0x20240c00b 0x2062100002204 :=
  nodePacked 47 4 false
    [(0x7ff5705465371df0, .force 19 28 (.force 31 63 (.force 27 23 (.fork 51 35 39)))),
    (0x8000008898880000, .force 18 48 (.force 30 26 (.force 46 62 (.fork 45 44 60)))),
    (0x8000000000000, .force 31 63 (.force 28 19 (.force 30 29 (.fork 18 26 48))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10804201189_100564000000c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10804201189_100164400000c10,
     True.intro⟩

public theorem win_20240c00b_2072000002204 : Winning 25 0x20240c00b 0x2072000002204 :=
  nodePacked 43 4 false
    [(0x77fd70dc65371570, .force 11 7 (.force 19 28 (.force 23 63 (.fork 27 31 59)))),
    (0x8800000088800880, .force 48 18 (.force 19 28 (.force 35 51 (.fork 32 16 34)))),
    (0x10080000, .force 18 48 (.force 11 7 (.force 27 59 (.fork 26 24 30))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10404201189_100564000000c10,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10404201189_100464800000c10,
     True.intro⟩

public theorem win_20240c00b_20e2000002204 : Winning 25 0x20240c00b 0x20e2000002204 :=
  nodePacked 40 4 false
    [(0xcffc50dc99ab1df0, .force 60 20 (.force 30 45 (.fork 18 26 48))),
    (0x1000000040000, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.fork 60 20 57))))),
    (0x3000200064100000, .force 19 28 (.force 35 51 (.force 48 18 (.fork 32 16 34))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402409811_104461000001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402409811_10c460000001c0,
     True.intro⟩

public theorem win_20240c00b_2862000002204 : Winning 25 0x20240c00b 0x2862000002204 :=
  nodePacked 32 4 false
    [(0xfffc70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 19 28 (.fork 35 34 51))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_2872000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_28e2000002204,
     True.intro⟩

end TicTacToe.Qubic
