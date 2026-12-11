module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_246a08000_8021000088040008 : Winning 26 0x246a08000 0x8021000088040008 :=
  nodePacked 58 0 false
    [(0x50000500421, .force 17 29 (.force 45 60 (.force 41 37 (.fork 1 49 61)))),
    (0x6bdedafd310b7bd6, .force 10 42 (.force 60 45 (.force 0 5 (.fork 20 22 40)))),
    (0x1000200000000000, .force 22 20 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a08000_80210000a0040008 : Winning 26 0x246a08000 0x80210000a0040008 :=
  nodePacked 58 0 false
    [(0x50000500425, .force 45 60 (.force 41 37 (.force 56 11 (.fork 57 9 59)))),
    (0x2bde9afd190b6bd2, .force 10 42 (.force 0 5 (.force 20 22 (.fork 60 40 45)))),
    (0x5000200000000000, .force 27 24 (.force 42 10 (.force 59 8 (.force 11 43 (.fork 56 41 57)))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601020_1008008000128011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5408601020_8018000128011,
     True.intro⟩

public theorem win_246a08000_8021080080040008 : Winning 26 0x246a08000 0x8021080080040008 :=
  nodePacked 58 0 false
    [(0x1000270000500421, .force 27 24 (.force 51 39 (.force 17 29 (.force 12 38 (.force 13 14 (.fork 49 1 37)))))),
    (0x6bded0fd390b7bd6, .force 10 42 (.force 60 45 (.force 0 5 (.fork 20 22 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a08000_8401000088040008 : Winning 26 0x246a08000 0x8401000088040008 :=
  nodePacked 53 0 false
    [(0x6bdedddd315b7fd7, .force 37 5 (.fork 45 41 60)),
    (0x2000000020, .force 29 17 (.force 45 60 (.force 61 13 (.force 57 49 (.fork 41 1 9))))),
    (0x1000220000000000, .force 37 5 (.force 49 13 (.fork 17 1 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a08000_84010000a0040008 : Winning 26 0x246a08000 0x84010000a0040008 :=
  nodePacked 53 0 false
    [(0x6bde9ddd195b6fd7, .force 37 5 (.fork 45 41 60)),
    (0x20, .force 45 60 (.force 41 37 (.force 57 9 (.fork 61 1 49)))),
    (0x1000222000000000, .force 22 20 (.force 27 24 (.force 39 51 (.force 55 7 (.force 38 4 (.fork 54 6 52))))))]
    [12, 46] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621020_1008008400108011,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_5008621020_8018400108011,
     True.intro⟩

public theorem win_246a08000_8401080080040008 : Winning 26 0x246a08000 0x8401080080040008 :=
  nodePacked 53 0 false
    [(0x6bded5dd395b7fd7, .force 37 5 (.fork 45 41 60)),
    (0x2000000020, .force 29 17 (.force 45 60 (.force 61 13 (.force 57 49 (.fork 41 1 9))))),
    (0x1000220000000000, .force 37 5 (.force 49 13 (.fork 17 1 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_247208000_1001008041048 : Winning 26 0x247208000 0x1001008041048 :=
  nodePacked 9 0 false
    [(0xedfeddcdb0db6db7, .force 41 57 (.fork 45 37 60)),
    (0x1200222000000000, .force 29 17 (.fork 31 16 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_247208000_1001008041208 : Winning 26 0x247208000 0x1001008041208 :=
  nodePacked 6 0 false
    [(0xfffeffed00d06db7, .force 29 17 (.fork 31 16 28)),
    (0x90090000, .force 17 29 (.force 1 49 (.force 41 61 (.fork 45 37 60)))),
    (0x20020000, .force 16 31 (.force 20 28 (.force 60 45 (.force 0 40 (.force 10 5 (.fork 42 58 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260018009_122e0020 : Winning 26 0x260018009 0x122e0020 :=
  nodePacked 22 1 false
    [(0xefdfdddd8d907fd6, .fork 60 41 45),
    (0x1000220000000000, .force 7 11 (.force 37 52 (.fork 48 26 32)))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260418009_20122e0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_260418009_200000122e0020,
     True.intro⟩

public theorem win_260018009_122e0800 : Winning 26 0x260018009 0x122e0800 :=
  nodePacked 22 1 false
    [(0xefffddfd8d9077f6, .fork 60 41 45),
    (0x20000000000, .force 5 10 (.force 45 60 (.force 13 61 (.fork 1 2 9)))),
    (0x1000200000000000, .force 2 1 (.force 10 5 (.force 14 6 (.fork 62 42 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260018009_20022e0020 : Winning 26 0x260018009 0x20022e0020 :=
  nodePacked 53 1 false
    [(0xefdddedd04405fd6, .force 28 31 (.force 60 45 (.fork 20 24 40))),
    (0x1000210009900000, .force 48 32 (.force 63 58 (.fork 31 28 47))),
    (0x80000000, .force 48 32 (.force 63 58 (.force 12 46 (.force 13 14 (.fork 45 60 61)))))]
    [13, 28, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980640800_80080000b8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980640800_80004000b8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980640800_80000080b8088,
     True.intro⟩

public theorem win_260018009_200000022e0020 : Winning 26 0x260018009 0x200000022e0020 :=
  nodePacked 37 1 false
    [(0xefdfdddd8d907fd6, .fork 45 41 60),
    (0x1000220000400000, .force 28 31 (.fork 48 26 32))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2260018009_200000122e0020,
     True.intro⟩

public theorem win_260088009_82270020 : Winning 26 0x260088009 0x82270020 :=
  nodePacked 26 1 false
    [(0xeedfdddd19d07706, .force 11 7 (.force 41 56 (.fork 45 37 60))),
    (0x11202200000008d0, .force 37 48 (.force 51 35 (.force 39 27 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 46 62 63)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_264088009_2082270020,
     True.intro⟩

public theorem win_260088009_82270800 : Winning 26 0x260088009 0x82270800 :=
  nodePacked 26 1 false
    [(0xeffedddd19d077f6, .force 37 48 (.fork 45 41 60)),
    (0x1022000000000, .force 5 10 (.force 45 60 (.force 13 61 (.fork 1 2 9)))),
    (0x1000200000000000, .force 35 51 (.force 32 34 (.force 10 5 (.force 42 58 (.fork 37 47 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_260088009_2002270020 : Winning 26 0x260088009 0x2002270020 :=
  nodePacked 53 1 false
    [(0xffd5ff5504405fd6, .force 31 28 (.force 51 35 (.fork 27 23 39))),
    (0x11100000, .force 51 35 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))),
    (0x8008808800000, .force 31 28 (.force 63 47 (.force 12 46 (.force 13 14 (.fork 45 60 61)))))]
    [13, 31, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980620800_80080000d8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980620800_80002000d8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980620800_80000080d8088,
     True.intro⟩

public theorem win_260088009_20000002270020 : Winning 26 0x260088009 0x20000002270020 :=
  nodePacked 37 1 false
    [(0x6bdedddd99d07fd6, .force 26 48 (.fork 45 41 60)),
    (0x9401220004000000, .force 31 28 (.force 27 23 (.fork 51 35 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_266008002_2000222000202020 : Winning 26 0x266008002 0x2000222000202020 :=
  nodePacked 53 0 false
    [(0xdfdfdddd09935fdd, .force 22 18 (.fork 28 19 31)),
    (0x904c0000, .force 27 24 (.force 51 39 (.force 49 17 (.force 50 48 (.fork 38 12 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_266008002_2020222000202000 : Winning 26 0x266008002 0x2020222000202000 :=
  nodePacked 5 0 false
    [(0xdfdddddd09915fdd, .force 49 17 (.force 28 31 (.fork 22 18 19))),
    (0x904e0000, .force 0 10 (.force 3 2 (.force 7 11 (.force 6 4 (.force 27 24 (.force 51 39 (.fork 12 9 38)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_266008022_2022222000202000,
     True.intro⟩

public theorem win_280208209_8000222002002020 : Winning 26 0x280208209 0x8000222002002020 :=
  nodePacked 49 1 false
    [(0x20006, .force 48 18 (.fork 16 26 32)),
    (0x5ffddddd5ddd5dd0, .fork 1 2 17)]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a208052_4003b09,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_200a208052_4003709,
     True.intro⟩

public theorem win_280208209_8002222002000020 : Winning 26 0x280208209 0x8002222002000020 :=
  nodePacked 13 1 false
    [(0x7ffddddd7ddf0d96, .fork 12 6 14),
    (0x5040, .force 48 18 (.fork 16 26 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a0088009_e270000 : Winning 26 0x2a0088009 0xe270000 :=
  nodePacked 24 1 false
    [(0xff71fbd00d02ff6, .force 30 28 (.force 60 45 (.force 63 47 (.force 46 12 (.fork 62 14 61))))),
    (0x4000001000, .force 30 28 (.force 1 2 (.force 5 10 (.force 13 9 (.fork 45 60 61))))),
    (0xf008e00010004000, .force 7 11 (.force 1 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a1088009_4e270000,
     True.intro⟩

public theorem win_2a0088009_46270000 : Winning 26 0x2a0088009 0x46270000 :=
  nodePacked 22 1 false
    [(0xfff7ff7511107ff6, .force 27 23 (.fork 51 35 39)),
    (0x8008800800000, .force 7 11 (.force 41 60 (.fork 37 45 52)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0488009_4e270000,
     True.intro⟩

public theorem win_30040100b_872000000014 : Winning 26 0x30040100b 0x872000000014 :=
  nodePacked 43 5 false
    [(0xfffe70dcffbaefe0, .fork 48 16 18),
    (0x1000000050000, .force 34 35 (.fork 17 49 51))]
    [] (by decide +kernel)
    True.intro

public theorem win_30040100b_8e2000000014 : Winning 26 0x30040100b 0x8e2000000014 :=
  nodePacked 40 5 false
    [(0xefef6044efafefe0, .force 60 20 (.fork 44 28 36)),
    (0x1010109010100000, .force 35 34 (.fork 48 16 18))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1502001019_d46000000102,
     True.intro⟩

public theorem win_300408109_72000001084 : Winning 26 0x300408109 0x72000001084 :=
  nodePacked 43 1 false
    [(0xfffef0dcffba6e72, .fork 48 16 18),
    (0x1000000050000, .force 63 23 (.force 47 31 (.fork 35 34 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_300408109_e2000001084 : Winning 26 0x300408109 0xe2000001084 :=
  nodePacked 40 1 false
    [(0xfffef0dcffba6e72, .fork 48 16 18),
    (0x10000, .force 56 24 (.force 48 18 (.fork 60 20 52))),
    (0x40000, .force 56 24 (.force 48 16 (.fork 60 20 52))),
    (0x1000000000000, .force 20 60 (.force 21 23 (.force 34 35 (.force 17 51 (.force 25 29 (.force 28 19 (.fork 24 16 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_300408109_872000001080 : Winning 26 0x300408109 0x872000001080 :=
  nodePacked 43 1 false
    [(0xfffe70dcffba6e76, .fork 48 16 18),
    (0x1000000050000, .force 1 2 (.force 34 35 (.fork 17 49 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_300408109_8e2000001080 : Winning 26 0x300408109 0x8e2000001080 :=
  nodePacked 40 1 false
    [(0xfffe7054ffba6e76, .fork 48 16 18),
    (0x1000000050000, .force 1 2 (.force 17 49 (.fork 34 35 51))),
    (0x8000000000, .force 35 34 (.fork 48 16 18))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1502009005_d46000002008,
     True.intro⟩

public theorem win_302009208_872000002040 : Winning 26 0x302009208 0x872000002040 :=
  nodePacked 43 0 false
    [(0xfff73090fdf74db7, .force 35 34 (.fork 51 19 38)),
    (0x8404c00080000, .force 11 7 (.force 27 59 (.force 48 18 (.fork 24 26 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_302009208_8e2000002040 : Winning 26 0x302009208 0x8e2000002040 :=
  nodePacked 40 0 false
    [(0xfff73090fdf74db7, .force 35 34 (.fork 51 19 38)),
    (0x8404400080000, .force 48 18 (.fork 36 24 44))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1500409048_d46000000280,
     True.intro⟩

public theorem win_302409001_1011022000000208 : Winning 26 0x302409001 0x1011022000000208 :=
  nodePacked 56 1 false
    [(0xeee6ed90fdbd6df6, .force 34 35 (.fork 51 17 38)),
    (0x8104c00020000, .force 8 4 (.force 24 40 (.force 10 5 (.force 26 27 (.fork 42 58 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_302409001_1101022000000208 : Winning 26 0x302409001 0x1101022000000208 :=
  nodePacked 52 1 false
    [(0xeee6ed90f9bd65f6, .force 34 35 (.fork 51 17 38)),
    (0x8104c00020000, .force 8 4 (.force 14 13 (.force 42 59 (.force 2 62 (.fork 10 5 6)))))]
    [11, 26] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1004008204809_a00000602b000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1004008204809_800200602b000,
     True.intro⟩

public theorem win_302600022_421000000050009 : Winning 26 0x302600022 0x421000000050009 :=
  nodePacked 63 2 false
    [(0x7bdcfffcdd98ffd4, .fork 17 29 49),
    (0x2000020020000, .force 19 28 (.force 9 13 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_302600022_8021000000050009 : Winning 26 0x302600022 0x8021000000050009 :=
  nodePacked 58 2 false
    [(0x7bdcf7fcdd18ffd4, .fork 17 29 49),
    (0x2000020020000, .force 19 28 (.force 9 13 (.fork 41 57 61))),
    (0x80000000000, .force 23 20 (.fork 17 29 49))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_14004c000a2_100000004010840d,
     True.intro⟩

public theorem win_304001809_862080008400 : Winning 26 0x304001809 0x862080008400 :=
  nodePacked 63 1 false
    [(0x7ffe70dc7bfa63f6, .fork 48 16 18),
    (0x1010000050000, .force 43 23 (.force 34 35 (.force 1 2 (.fork 17 49 51))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_24000658020_120220000008b,
     True.intro⟩

public theorem win_304001809_872000008400 : Winning 26 0x304001809 0x872000008400 :=
  nodePacked 43 1 false
    [(0x7ffe70dc7bfa63f6, .fork 48 16 18),
    (0x1000080050000, .force 63 23 (.force 34 35 (.force 51 17 (.fork 59 27 55))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_20006a1044_804440000001b,
     True.intro⟩

public theorem win_304001809_8e2000008400 : Winning 26 0x304001809 0x8e2000008400 :=
  nodePacked 40 1 false
    [(0x7ffe70547bfa63f6, .fork 48 16 18),
    (0x1008000050000, .force 35 34 (.force 60 20 (.fork 44 28 36)))]
    [31, 35, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1504005009_c46080008400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1504005009_d46000008400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1504005009_8000c46000008400,
     True.intro⟩

public theorem win_304001809_8000862000008400 : Winning 26 0x304001809 0x8000862000008400 :=
  nodePacked 31 1 false
    [(0x7ffe70dc7bde63f6, .fork 16 21 48),
    (0x1000000210000, .force 34 35 (.force 17 51 (.fork 1 2 49)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_384001809_8000872000008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_384001809_80008e2000008400,
     True.intro⟩

public theorem win_304003009_272000004400 : Winning 26 0x304003009 0x272000004400 :=
  nodePacked 43 1 false
    [(0x2001000000250006, .force 6 9 (.force 8 4 (.force 35 34 (.force 39 47 (.force 51 19 (.force 27 15 (.fork 25 24 38))))))),
    (0xdffed0dcfbda8bf0, .force 2 1 (.fork 48 16 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_304003009_2e2000004400 : Winning 26 0x304003009 0x2e2000004400 :=
  nodePacked 40 1 false
    [(0xfdfed0dcf9fa80b6, .force 6 9 (.fork 48 16 18)),
    (0x201000002050b40, .force 2 1 (.force 44 36 (.fork 60 20 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_304600044_41000000070009 : Winning 26 0x304600044 0x41000000070009 :=
  nodePacked 19 1 false
    [(0xbbb6fbf8fb90bbb2, .force 10 14 (.fork 42 58 62)),
    (0x4408040000004400, .force 34 35 (.force 23 20 (.force 27 31 (.fork 25 24 28))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304680044_41000400070009,
     True.intro⟩

public theorem win_304600044_410000000d0009 : Winning 26 0x304600044 0x410000000d0009 :=
  nodePacked 17 1 false
    [(0xbbbefbf0fb90bbb2, .force 35 34 (.force 10 14 (.fork 42 58 62))),
    (0x4400040400004400, .force 1 49 (.force 41 61 (.force 37 45 (.force 7 52 (.fork 5 4 53)))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304620044_410008000d0009,
     True.intro⟩

public theorem win_304600044_4041000000050009 : Winning 26 0x304600044 0x4041000000050009 :=
  nodePacked 58 1 false
    [(0xbbbefbfcfb90bbb2, .fork 10 14 42),
    (0x4000, .force 42 10 (.force 37 47 (.force 5 53 (.fork 7 4 52)))),
    (0x40000000000, .force 20 23 (.force 14 10 (.force 38 50 (.force 4 55 (.force 52 36 (.fork 7 5 37))))))]
    [10, 17, 19] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_5004c02280_1000800010d048,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_5004c02280_1000000010d448,
     transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_5004c02280_1000000010d04c,
     True.intro⟩

public theorem win_304640008_10420d0000001 : Winning 26 0x304640008 0x10420d0000001 :=
  nodePacked 29 1 false
    [(0xfff0bb900990fff6, .force 35 34 (.force 19 51 (.fork 17 16 25))),
    (0xc404c00090000, .force 41 60 (.force 1 61 (.fork 17 25 49))),
    (0x2000002020000, .force 23 20 (.force 34 35 (.force 50 2 (.force 38 14 (.force 6 54 (.force 12 9 (.fork 63 43 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_304640008_10420e0000001 : Winning 26 0x304640008 0x10420e0000001 :=
  nodePacked 28 1 false
    [(0xfffefbdc0002fff6, .force 20 23 (.force 24 16 (.fork 25 19 27))),
    (0xb990000, .force 34 35 (.force 50 2 (.force 38 14 (.force 4 55 (.force 6 54 (.force 12 9 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_306009001_222000214002 : Winning 26 0x306009001 0x222000214002 :=
  nodePacked 61 2 false
    [(0xdfd7dd1ce0ce2fdc, .force 27 24 (.fork 51 38 39)),
    (0x20008019100000, .force 5 10 (.force 34 35 (.fork 51 17 38))),
    (0x8004000000000, .force 24 27 (.force 35 34 (.force 36 48 (.force 40 44 (.fork 8 4 56)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym115 (by decide +kernel) (by decide +kernel) win_5104428008_d008440010001,
     True.intro⟩

public theorem win_306009001_222000214020 : Winning 26 0x306009001 0x222000214020 :=
  nodePacked 53 1 false
    [(0xdfd7cd90f9dc2fdc, .force 34 35 (.fork 51 17 38)),
    (0x100c00020000, .force 27 24 (.fork 51 38 39)),
    (0x8004000000000, .force 35 34 (.force 24 27 (.force 36 48 (.force 40 44 (.fork 8 4 56)))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204801_2000000100b288,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204801_2000000100b0c8,
     True.intro⟩

public theorem win_306009001_2000222000214000 : Winning 26 0x306009001 0x2000222000214000 :=
  nodePacked 1 2 false
    [(0xdfd7cd90d9dc0fdc, .force 34 35 (.fork 51 17 38)),
    (0x28104c00020000, .force 5 10 (.force 3 2 (.force 6 9 (.fork 4 7 8))))]
    [5, 13, 29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306009003_2000222000214020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306009003_2000222000216000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306009003_2000222020214000,
     True.intro⟩

public theorem win_306300002_1000080070009 : Winning 26 0x306300002 0x1000080070009 :=
  nodePacked 19 2 false
    [(0xfff6fff86900fff4, .fork 22 23 28),
    (0x8000010c00000, .force 34 35 (.force 41 61 (.force 9 57 (.force 37 45 (.fork 13 5 49)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306380002_1000480070009,
     True.intro⟩

public theorem win_322009001_2001222000202000 : Winning 26 0x322009001 0x2001222000202000 :=
  nodePacked 1 2 false
    [(0xddd4dd98dddd4fdc, .force 17 49 (.fork 51 34 38)),
    (0x22a004400020000, .force 5 10 (.force 3 2 (.force 4 8 (.fork 6 7 9))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_322009003_2001222000202020,
     True.intro⟩

public theorem win_380408009_872000010080 : Winning 26 0x380408009 0x872000010080 :=
  nodePacked 43 1 false
    [(0xa104c00020006, .force 23 63 (.force 19 27 (.force 18 48 (.force 30 26 (.fork 28 25 29))))),
    (0xfff560907fbc7f70, .force 1 2 (.force 34 35 (.fork 17 49 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_380408009_8e2000010080 : Winning 26 0x380408009 0x8e2000010080 :=
  nodePacked 40 1 false
    [(0x2004000400200006, .force 18 48 (.force 60 20 (.fork 30 26 45))),
    (0xdffa70507f9a7f70, .force 2 1 (.force 18 48 (.fork 34 35 50))),
    (0x1008000040000, .force 35 34 (.force 19 51 (.force 23 27 (.fork 20 21 60))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1582009001_d46000012000,
     True.intro⟩

public theorem win_500201029_1464800000002 : Winning 26 0x500201029 0x1464800000002 :=
  nodePacked 44 2 false
    [(0xeffea802efcfefd4, .force 40 36 (.fork 60 20 28)),
    (0x100000b010100000, .force 4 8 (.fork 6 7 9))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2098009028_8000000047480080,
     True.intro⟩

public theorem win_500201029_1464800000010 : Winning 26 0x500201029 0x1464800000010 :=
  nodePacked 44 1 false
    [(0xefeea802efcfefc6, .force 40 36 (.fork 60 20 28)),
    (0x101000b010100000, .force 9 6 (.fork 1 2 13))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2098009028_8000000047482000,
     True.intro⟩

public theorem win_500201029_1474000000002 : Winning 26 0x500201029 0x1474000000002 :=
  nodePacked 43 2 false
    [(0xfff49090ffd5efd4, .force 35 33 (.fork 51 17 19)),
    (0xa2022000a0000, .force 6 9 (.fork 4 7 8))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2088049028_8000000047480080,
     True.intro⟩

public theorem win_500201029_1474000000010 : Winning 26 0x500201029 0x1474000000010 :=
  nodePacked 43 1 false
    [(0xfff69090ffd5efc6, .force 35 33 (.fork 51 17 19)),
    (0x82022000a0000, .force 9 6 (.fork 1 2 13))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2088049028_8000000047482000,
     True.intro⟩

public theorem win_500201029_14e4000000002 : Winning 26 0x500201029 0x14e4000000002 :=
  nodePacked 40 2 false
    [(0xeffea0a2efcfefd4, .force 60 20 (.fork 44 28 36)),
    (0x1000101010100000, .force 35 33 (.fork 51 17 19)),
    (0x800000000, .force 44 36 (.fork 60 20 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_500201029_14e4000000010 : Winning 26 0x500201029 0x14e4000000010 :=
  nodePacked 40 1 false
    [(0xfff6a0b0ffd5efc6, .force 51 17 (.fork 35 19 33)),
    (0x8000a000a0000, .force 44 36 (.fork 60 20 28)),
    (0x100000000000, .force 35 33 (.fork 51 17 19))]
    [] (by decide +kernel)
    True.intro

public theorem win_500201409_444004014020 : Winning 26 0x500201409 0x444004014020 :=
  nodePacked 50 1 false
    [(0x40006, .force 35 33 (.fork 51 17 19)),
    (0xbffbbbbabbdaabd0, .fork 2 1 18)]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000400204509_444044004020010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1000400204509_4404044004020010,
     True.intro⟩

public theorem win_500201409_4444004010020 : Winning 26 0x500201409 0x4444004010020 :=
  nodePacked 14 1 false
    [(0x46, .force 35 33 (.fork 51 17 19)),
    (0xfffbbbbafbdeab90, .fork 2 1 6)]
    [] (by decide +kernel)
    True.intro

public theorem win_502041108_d0000000b0001 : Winning 26 0x502041108 0xd0000000b0001 :=
  nodePacked 49 1 false
    [(0xf7f07bdafdf0cef6, .force 37 13 (.fork 42 47 59)),
    (0x800842000002000, .force 9 6 (.force 41 57 (.force 35 33 (.force 44 38 (.fork 60 22 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_502201401_444004014100 : Winning 26 0x502201401 0x444004014100 :=
  nodePacked 50 1 false
    [(0xbff3bbba99dcaafe, .fork 17 29 51),
    (0x8000020020000, .force 5 15 (.force 37 53 (.force 13 49 (.force 1 9 (.fork 2 3 18)))))]
    [30, 62] (by decide +kernel)
    ⟨transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_6021019100_8ea02010,
     transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_6021019100_8e282010,
     True.intro⟩

public theorem win_502201401_4444004010100 : Winning 26 0x502201401 0x4444004010100 :=
  nodePacked 14 1 false
    [(0xfffbbbbaf9de0ade, .fork 15 5 13),
    (0xa020, .fork 17 29 51)]
    [] (by decide +kernel)
    True.intro

public theorem win_502403002_2000447000000200 : Winning 26 0x502403002 0x2000447000000200 :=
  nodePacked 39 0 false
    [(0x10080001, .force 15 14 (.force 27 51 (.force 26 24 (.force 35 33 (.force 43 47 (.force 11 59 (.force 3 7 (.fork 41 56 60)))))))),
    (0xddd4a900edb0cdfc, .force 19 28 (.force 33 35 (.force 17 49 (.force 16 18 (.fork 0 48 51))))),
    (0x28000000070000, .force 15 14 (.force 28 19 (.force 35 33 (.force 47 43 (.force 31 63 (.force 30 29 (.fork 60 44 45))))))),
    (0x203120a00000000, .force 19 28 (.force 15 14 (.force 27 51 (.force 31 23 (.force 26 24 (.force 16 21 (.fork 18 17 30)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
