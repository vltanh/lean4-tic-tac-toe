module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank11

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1044082841021_8001044710410 : Winning 23 0x1044082841021 0x8001044710410 :=
  nodePacked 52 1 false
    [(0x20000624e, .force 46 34 (.force 60 56 (.force 63 29 (.force 47 15 (.fork 44 28 45))))),
    (0xffe6fbad280a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [24, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a1400029_100000020e270402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a1400029_100000020e2b0402,
     True.intro⟩

public theorem win_1044083801021_8001014710410 : Winning 23 0x1044083801021 0x8001014710410 :=
  nodePacked 52 1 false
    [(0x6666faaf280aeace, .force 8 59 (.fork 56 40 60)),
    (0x1900010000000100, .force 46 34 (.force 63 29 (.force 3 43 (.force 9 6 (.fork 1 2 13))))),
    (0x8080000000000000, .force 56 60 (.fork 8 40 59))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0440029_10000002072b0402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0440029_100000020e2b0402,
     True.intro⟩

public theorem win_1044092801021_8000045710410 : Winning 23 0x1044092801021 0x8000045710410 :=
  nodePacked 18 1 false
    [(0x20000624e, .force 46 34 (.force 63 29 (.force 47 15 (.fork 44 45 60)))),
    (0xffe6fbad280a8980, .force 3 33 (.force 1 2 (.fork 9 6 13)))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092841021_8001045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1044092841021_18000045710410,
     True.intro⟩

public theorem win_1044092801021_8001005710410 : Winning 23 0x1044092801021 0x8001005710410 :=
  nodePacked 52 1 false
    [(0xeee6ebaf280aebce, .fork 60 44 56),
    (0x40000, .force 30 29 (.fork 60 44 56)),
    (0x1100100000000000, .force 46 34 (.fork 29 30 63))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a0480029_100000020e270402,
     True.intro⟩

public theorem win_1044092801021_18000005710410 : Winning 23 0x1044092801021 0x18000005710410 :=
  nodePacked 36 1 false
    [(0x7fe6bb8b080aeb4e, .force 46 34 (.fork 29 30 63)),
    (0x8000400420000080, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0x40000, .force 30 29 (.force 37 39 (.force 32 47 (.fork 44 40 60))))]
    [30, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_18000045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_18002005710410,
     True.intro⟩

public theorem win_10440c2021021_80000046d0418 : Winning 23 0x10440c2021021 0x80000046d0418 :=
  nodePacked 35 1 false
    [(0xeff6e9b70900ebc6, .force 28 29 (.fork 44 41 60)),
    (0x1000000030000000, .force 41 44 (.force 8 59 (.force 24 36 (.fork 40 43 56)))),
    (0x100000000000, .force 29 28 (.fork 46 34 63))]
    [20, 23, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2021021_80000047d0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2021021_8000004ed0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10448c2021021_80200046d0418,
     True.intro⟩

public theorem win_10440c2021021_80000047d0410 : Winning 23 0x10440c2021021 0x80000047d0410 :=
  nodePacked 23 1 false
    [(0xedb6e0a60800ebc6, .force 36 24 (.force 28 29 (.force 44 60 (.force 40 32 (.fork 41 35 43))))),
    (0x1000000, .force 28 29 (.force 46 34 (.force 14 62 (.force 60 44 (.fork 15 13 45))))),
    (0x12401b0120000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 1 9 (.fork 49 33 37)))))]
    [3, 28, 35, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80000047d0418,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3821021_80010147d0410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80008047d0410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80010047d0410,
     True.intro⟩

public theorem win_10440c2021021_8000004ed0410 : Winning 23 0x10440c2021021 0x8000004ed0410 :=
  nodePacked 20 1 false
    [(0x7ff6bbb30900ebc6, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 24 36 (.force 40 60 (.fork 8 56 59)))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2121021_8000004ed0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2121021_8000804ed0410,
     True.intro⟩

public theorem win_10440c2021021_80008046d0410 : Winning 23 0x10440c2021021 0x80008046d0410 :=
  nodePacked 3 1 false
    [(0x7ff6bbb30800ebc6, .force 29 28 (.fork 46 34 63)),
    (0x8000400431000000, .force 9 6 (.fork 1 2 13))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2021029_80008047d0410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2021029_8000804ed0410,
     True.intro⟩

public theorem win_10440c2081021_8000004e70410 : Winning 23 0x10440c2081021 0x8000004e70410 :=
  nodePacked 20 1 false
    [(0x7ff6bbbb0900ebce, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 24 36 (.force 40 60 (.fork 8 56 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440c2101021_8000004e70410 : Winning 23 0x10440c2101021 0x8000004e70410 :=
  nodePacked 19 1 false
    [(0x7ff6bbbb0900ebce, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 24 36 (.force 40 60 (.fork 8 56 59)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10440c2101021_8000004ed0410 : Winning 23 0x10440c2101021 0x8000004ed0410 :=
  nodePacked 17 1 false
    [(0x7ff6bbb30900ebc6, .force 29 28 (.fork 46 34 63)),
    (0x8000400430000000, .force 24 36 (.force 40 60 (.fork 8 56 59)))]
    [3, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2121021_8000004ed0418,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2121021_8000804ed0410,
     True.intro⟩

public theorem win_10440c2801021_80000047d0410 : Winning 23 0x10440c2801021 0x80000047d0410 :=
  nodePacked 17 1 false
    [(0xedb6e0a60800ebc6, .force 36 24 (.force 28 29 (.force 44 60 (.force 40 32 (.fork 41 35 43))))),
    (0x1000000, .force 28 29 (.force 46 34 (.force 14 62 (.force 60 44 (.fork 15 13 45))))),
    (0x12401b0120000000, .force 46 34 (.force 14 62 (.force 13 15 (.force 1 9 (.fork 49 33 37)))))]
    [3, 28, 35, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80000047d0418,
     moveForcesPacked 24 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c3821021_80010147d0410),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80008047d0410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10440c2821021_80010047d0410,
     True.intro⟩

public theorem win_10440c2801021_8001004750410 : Winning 23 0x10440c2801021 0x8001004750410 :=
  nodePacked 52 1 false
    [(0xeee6ebaf0900ebce, .force 28 29 (.fork 60 44 56)),
    (0x1100100000020000, .force 19 27 (.force 46 34 (.fork 29 28 63))),
    (0x20000000, .force 46 34 (.force 14 62 (.force 15 13 (.fork 60 45 56))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8400029_1000000217230402,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_30600a8400029_10000002072b0402,
     True.intro⟩

public theorem win_1044886021080_80002080dc808 : Winning 23 0x1044886021080 0x80002080dc808 :=
  nodePacked 39 0 false
    [(0xfff6603571f02777, .force 43 47 (.fork 41 40 44)),
    (0x9b0000000000, .force 59 8 (.fork 36 24 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_1045082801021_8000025710410 : Winning 23 0x1045082801021 0x8000025710410 :=
  nodePacked 28 1 false
    [(0xedb6e0a6080aebc6, .force 44 60 (.force 40 32 (.fork 41 35 43))),
    (0x12401b0800000008, .force 37 39 (.force 13 49 (.force 47 32 (.fork 15 14 63)))),
    (0x100000000, .force 37 39 (.force 13 49 (.force 9 1 (.force 41 57 (.fork 44 35 60)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8000025750410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8000065710410,
     True.intro⟩

public theorem win_1045082801021_8000405710410 : Winning 23 0x1045082801021 0x8000405710410 :=
  nodePacked 28 1 false
    [(0xedb6e0a0280aebc6, .force 44 60 (.force 40 32 (.fork 41 35 43))),
    (0x12401b0a00000008, .force 37 39 (.force 13 49 (.force 15 14 (.fork 47 32 63)))),
    (0x100040000, .force 30 29 (.force 60 44 (.force 37 39 (.force 13 49 (.fork 15 14 45)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8000445710410,
     True.intro⟩

public theorem win_1045082801021_8400005710410 : Winning 23 0x1045082801021 0x8400005710410 :=
  nodePacked 28 1 false
    [(0xedb6a0a6280aebc6, .force 44 60 (.force 40 32 (.fork 41 35 43))),
    (0x12401b0800000008, .force 37 39 (.force 13 49 (.force 47 32 (.fork 15 14 63)))),
    (0x100040000, .force 30 29 (.force 60 44 (.force 37 39 (.force 13 49 (.fork 15 14 45)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8400045710410,
     True.intro⟩

public theorem win_1045082801021_18000005710410 : Winning 23 0x1045082801021 0x18000005710410 :=
  nodePacked 28 1 false
    [(0x7fe6bb8b080aeb4e, .force 46 34 (.fork 29 30 63)),
    (0x8000400420000080, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0x40000, .force 30 29 (.force 37 39 (.force 32 47 (.fork 44 40 60))))]
    [30, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_18000045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_18002005710410,
     True.intro⟩

public theorem win_1045082801021_8008000005710410 : Winning 23 0x1045082801021 0x8008000005710410 :=
  nodePacked 28 1 false
    [(0x67766206200a6bce, .force 37 39 (.force 32 47 (.fork 44 40 60))),
    (0x8080a008008000, .force 59 8 (.force 44 60 (.force 40 32 (.fork 41 35 43)))),
    (0x1000190900040000, .force 30 29 (.force 37 39 (.force 13 49 (.force 46 34 (.fork 14 15 62)))))]
    [30, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8008000045710410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1045092801021_8808000005710410,
     True.intro⟩

public theorem win_1046024402810_100222d0c8 : Winning 23 0x1046024402810 0x100222d0c8 :=
  nodePacked 9 0 false
    [(0xfbfefb8fd99d0027, .fork 10 8 58),
    (0x400000000000500, .force 2 62 (.force 41 56 (.fork 45 33 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_104608000068a_8200820002488021 : Winning 23 0x104608000068a 0x8200820002488021 :=
  nodePacked 28 2 false
    [(0x7dfe790f6cb76914, .force 12 6 (.fork 36 24 39)),
    (0x9001001040, .force 26 58 (.force 46 34 (.force 30 29 (.fork 14 50 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104608000068a_8200820012408021 : Winning 23 0x104608000068a 0x8200820012408021 :=
  nodePacked 19 2 false
    [(0x7dfe790f6cb76914, .force 12 6 (.fork 36 24 39)),
    (0x9001001040, .force 18 33 (.force 26 58 (.fork 16 17 21)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046080421404_4008000544214001 : Winning 23 0x1046080421404 0x4008000544214001 :=
  nodePacked 46 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 6 54 (.force 3 9 (.force 33 18 (.fork 41 45 60))))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10e2082100508_180001110c210801,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_10e2082100508_180011010c210801,
     True.intro⟩

public theorem win_1046080421404_4008000704214001 : Winning 23 0x1046080421404 0x4008000704214001 :=
  nodePacked 35 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 52 7 (.force 60 56 (.fork 41 3 44)))]
    [30, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046880421404_4008000744214001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046880421404_4008400704214001,
     True.intro⟩

public theorem win_1046080421404_4008000d04214001 : Winning 23 0x1046080421404 0x4008000d04214001 :=
  nodePacked 33 1 false
    [(0xbff6bb003a94abf2, .fork 36 24 39),
    (0x9001080000, .force 3 18 (.fork 41 45 60))]
    [3, 30, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046280421404_4008000d04214009,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046280421404_4008000d44214001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1046280421404_4008400d04214001,
     True.intro⟩

public theorem win_1046080421404_4008400504214001 : Winning 23 0x1046080421404 0x4008400504214001 :=
  nodePacked 30 1 false
    [(0xbff6bb003a9cabfa, .fork 36 24 39),
    (0x9001000000, .force 28 29 (.force 52 7 (.fork 60 44 56)))]
    [33, 35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10460c0421404_4008400704214001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10460c0421404_4008400d04214001,
     True.intro⟩

public theorem win_1046082000d08_b00000104210281 : Winning 23 0x1046082000d08 0xb00000104210281 :=
  nodePacked 58 1 false
    [(0xf0f0fb9e79dec076, .force 51 12 (.fork 49 13 50)),
    (0xe000000003000, .force 33 18 (.force 41 45 (.force 43 40 (.fork 63 23 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1046082000d08_d00000104210281 : Winning 23 0x1046082000d08 0xd00000104210281 :=
  nodePacked 57 1 false
    [(0xf076fb0e785ee076, .force 36 39 (.fork 12 24 51)),
    (0x88009001801000, .force 18 33 (.force 34 46 (.force 2 50 (.force 6 14 (.fork 22 54 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104609000028a_8200820002488021 : Winning 23 0x104609000028a 0x8200820002488021 :=
  nodePacked 10 2 false
    [(0x7dfe790f6cb76914, .force 12 6 (.fork 36 24 39)),
    (0x9001001040, .force 26 58 (.force 46 34 (.force 30 29 (.fork 14 50 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104609000048a_8000820002488221 : Winning 23 0x104609000048a 0x8000820002488221 :=
  nodePacked 57 2 false
    [(0x797e790f69167944, .force 39 36 (.force 26 58 (.force 55 23 (.fork 21 4 16)))),
    (0x80009000a10010, .force 18 33 (.force 26 58 (.force 50 14 (.fork 34 2 46)))),
    (0x400000004000000, .force 18 33 (.force 34 46 (.force 50 2 (.force 51 49 (.force 60 54 (.force 36 39 (.fork 12 24 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104609000048a_8200820002488021 : Winning 23 0x104609000048a 0x8200820002488021 :=
  nodePacked 9 2 false
    [(0x7dfe790f6cb76914, .force 12 6 (.fork 36 24 39)),
    (0x9001001040, .force 26 58 (.force 46 34 (.force 30 29 (.fork 14 50 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10461a2000802_2100e20004211000 : Winning 23 0x10461a2000802 0x2100e20004211000 :=
  nodePacked 44 0 false
    [(0xdefe080e59dee7fd, .fork 36 39 40),
    (0x19000000000, .force 8 59 (.force 9 10 (.fork 13 5 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048002644012_400740402000d : Winning 23 0x1048002644012 0x400740402000d :=
  nodePacked 51 5 false
    [(0x7772fb0bf909be60, .force 59 8 (.force 55 63 (.fork 23 7 20))),
    (0x8880000000900180, .force 41 61 (.force 9 57 (.force 15 27 (.fork 13 5 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1048084034408_40c000608288001 : Winning 23 0x1048084034408 0x40c000608288001 :=
  nodePacked 22 1 false
    [(0xbbb2fb7073943bb2, .fork 2 6 62),
    (0x44, .force 18 30 (.force 60 41 (.force 52 56 (.force 37 7 (.force 32 47 (.force 36 38 (.force 12 24 (.fork 44 28 40)))))))),
    (0x40000000000000, .force 62 2 (.force 18 30 (.force 60 41 (.force 52 56 (.force 37 7 (.force 32 47 (.force 36 38 (.force 12 24 (.fork 44 28 40)))))))))]
    [32, 35, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1048084434408_40c000708288001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1048084434408_40c000e08288001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1048084434408_440c000608288001,
     True.intro⟩

public theorem win_10480844a1001_800002a248488 : Winning 23 0x10480844a1001 0x800002a248488 :=
  nodePacked 11 1 false
    [(0xfff67b0e50906376, .force 32 16 (.force 37 47 (.fork 36 24 38))),
    (0x806100010000, .force 24 36 (.force 56 41 (.fork 8 4 40))),
    (0x1001000000, .force 32 16 (.force 41 56 (.force 47 37 (.fork 43 35 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10480844a1001_800002a248c08 : Winning 23 0x10480844a1001 0x800002a248c08 :=
  nodePacked 7 1 false
    [(0xf7e6f30f50916076, .force 36 24 (.fork 37 38 52)),
    (0x10002000000200, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x5001000000, .force 32 16 (.fork 37 47 52))]
    [8, 43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10480844a1081_800002a248d08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10480844a1081_808002a248c08,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10480844a1081_80800002a248c08,
     True.intro⟩

public theorem win_104e024480001_c001402228088 : Winning 23 0x104e024480001 0xc001402228088 :=
  nodePacked 11 1 false
    [(0xbbb27b0ad9947772, .force 2 62 (.fork 32 16 47)),
    (0x4440000000000004, .force 18 30 (.fork 32 16 47)),
    (0x800100010000, .force 54 6 (.force 56 41 (.force 52 60 (.force 53 55 (.fork 58 10 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104e024480800_c001402228088 : Winning 23 0x104e024480800 0xc001402228088 :=
  nodePacked 0 1 false
    [(0xbbb27b0ad9947772, .force 2 62 (.fork 32 16 47)),
    (0x4440000000000004, .force 18 30 (.fork 32 16 47)),
    (0x800100010000, .force 54 6 (.force 56 41 (.force 52 60 (.force 53 55 (.fork 58 10 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1054018600a00_1350020007000100 : Winning 23 0x1054018600a00 0x1350020007000100 :=
  nodePacked 51 0 false
    [(0x8400001000101011, .force 59 43 (.force 50 49 (.force 34 46 (.fork 2 18 62)))),
    (0x6026f8afe08fe4ee, .force 55 4 (.fork 63 0 59))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20260a8441001_11011072b0000,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_20260a8441001_10011172b0000,
     True.intro⟩

public theorem win_1054018600a00_1b10020007000100 : Winning 23 0x1054018600a00 0x1b10020007000100 :=
  nodePacked 58 0 false
    [(0x8028000000000001, .force 54 6 (.fork 62 2 50)),
    (0x6086f8bfe09ff4fe, .fork 63 0 53)]
    [54] (by decide +kernel)
    ⟨transportedSparse sym35 (by decide +kernel) (by decide +kernel) win_10640a8540100_5172b0001,
     True.intro⟩

public theorem win_1056018400408_1048101107001000 : Winning 23 0x1056018400408 0x1048101107001000 :=
  nodePacked 57 0 false
    [(0xedb6c08ce0bbebf7, .force 33 18 (.fork 41 43 45)),
    (0x2a0200040000, .force 2 62 (.force 0 1 (.force 15 5 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1060816808800_1308002188080008 : Winning 23 0x1060816808800 0x1308002188080008 :=
  nodePacked 54 0 false
    [(0x8b2e996617733f7, .force 58 10 (.force 50 62 (.fork 38 14 44))),
    (0x8400000000000400, .force 59 8 (.force 38 44 (.force 50 14 (.force 34 46 (.force 2 18 (.fork 22 6 62)))))),
    (0x6004004000004000, .force 58 10 (.force 43 40 (.force 39 47 (.force 55 7 (.fork 53 52 63))))),
    (0x100000000000, .force 58 10 (.force 63 53 (.force 21 0 (.force 62 50 (.fork 22 2 20)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1062980c00010_8088c004214008 : Winning 23 0x1062980c00010 0x8088c004214008 :=
  nodePacked 50 0 false
    [(0xff7a51107b1ebfe7, .fork 33 34 45),
    (0x200600000000, .force 49 51 (.force 25 13 (.fork 19 27 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1062980c00010_8488c004210008 : Winning 23 0x1062980c00010 0x8488c004210008 :=
  nodePacked 14 0 false
    [(0xff7a51107b1ebfe7, .fork 33 34 45),
    (0x200600000000, .force 2 62 (.force 6 10 (.fork 7 5 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10640a8440100_1172b0001 : Winning 23 0x10640a8440100 0x1172b0001 :=
  nodePacked 20 1 false
    [(0xeff6f9b84080fef6, .fork 3 33 60),
    (0x1008000200000008, .force 34 46 (.fork 2 50 62))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10640a8540100_5172b0001,
     True.intro⟩

public theorem win_10640a8440100_5072b0001 : Winning 23 0x10640a8440100 0x5072b0001 :=
  nodePacked 51 1 false
    [(0xeff6f9b00090fef6, .force 28 30 (.fork 3 33 60)),
    (0x1000000240000008, .force 35 44 (.force 39 15 (.fork 43 40 47))),
    (0x800000000, .force 33 3 (.force 37 45 (.fork 39 15 36)))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_20260a8501001_10011172b0000,
     True.intro⟩

public theorem win_1064808602100_a102407000009 : Winning 23 0x1064808602100 0xa102407000009 :=
  nodePacked 17 1 false
    [(0x80000000000092, .force 2 62 (.force 6 54 (.force 10 14 (.force 11 9 (.fork 43 40 59))))),
    (0x5514e993f09ddc04, .force 1 61 (.force 4 55 (.force 5 9 (.fork 6 7 54)))),
    (0xaa60000000000260, .force 55 4 (.force 43 40 (.force 39 47 (.fork 23 7 20))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1066018404008_9000501007001040 : Winning 23 0x1066018404008 0x9000501007001040 :=
  nodePacked 29 0 false
    [(0xffe008dc0bbafb7, .force 40 43 (.fork 33 18 45)),
    (0x800000040000, .force 45 33 (.force 2 62 (.force 61 13 (.fork 1 0 21)))),
    (0x200200000000, .force 47 32 (.force 40 43 (.force 7 52 (.force 15 11 (.force 31 30 (.force 19 23 (.fork 51 35 39))))))),
    (0x10000000000, .force 32 47 (.force 45 33 (.force 0 16 (.fork 2 1 62)))),
    (0x2000080000000000, .force 62 2 (.fork 33 18 45))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1066038404008_d000501007001040,
     True.intro⟩

public theorem win_1066018404008_d000101007001040 : Winning 23 0x1066018404008 0xd000101007001040 :=
  nodePacked 61 0 false
    [(0xffe808dc0bbafb7, .force 40 43 (.fork 33 18 45)),
    (0x200220040000, .force 46 34 (.force 32 47 (.force 0 16 (.fork 1 2 21)))),
    (0x90000000000, .force 32 47 (.fork 33 18 45))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_18066024018100_1101010502220401,
     True.intro⟩

public theorem win_1072880404010_8488c004210080 : Winning 23 0x1072880404010 0x8488c004210080 :=
  nodePacked 23 0 false
    [(0xef7a50157b1abf67, .force 3 60 (.fork 33 18 45)),
    (0x1000200200040008, .force 2 62 (.force 10 6 (.force 19 27 (.force 25 28 (.force 9 57 (.fork 8 11 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1072880c00010_8088c004214080 : Winning 23 0x1072880c00010 0x8088c004214080 :=
  nodePacked 50 0 false
    [(0xff7070177316bf67, .force 51 49 (.fork 19 3 27)),
    (0xa000008080008, .force 33 45 (.force 34 32 (.fork 2 18 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1072880c00010_8488c004210080 : Winning 23 0x1072880c00010 0x8488c004210080 :=
  nodePacked 14 0 false
    [(0xef7a50157b1abf67, .force 3 60 (.fork 33 18 45)),
    (0x1000200200040008, .force 2 62 (.force 10 6 (.force 19 27 (.force 25 28 (.force 9 57 (.fork 8 11 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108001468b000_8008102082844008 : Winning 23 0x108001468b000 0x8008102082844008 :=
  nodePacked 0 1 false
    [(0x7776e60e68020ff6, .force 24 36 (.fork 16 20 32)),
    (0x11101110000, .force 4 8 (.force 5 10 (.force 6 7 (.fork 38 54 55)))),
    (0xc000000000, .force 16 32 (.fork 24 20 36))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108001468b001_8088102082844008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_108001468b001_8808102082844008,
     True.intro⟩

public theorem win_1080486608100_8818002008030801 : Winning 23 0x1080486608100 0x8818002008030801 :=
  nodePacked 55 1 false
    [(0x4004000004006, .force 18 30 (.force 23 20 (.force 39 7 (.force 35 47 (.fork 33 3 32))))),
    (0x40040008, .force 19 28 (.force 38 4 (.force 50 14 (.force 54 6 (.force 62 58 (.fork 42 2 46)))))),
    (0x10, .force 18 30 (.force 3 33 (.force 41 60 (.force 2 50 (.fork 42 40 62))))),
    (0x7762f79b319836e0, .force 18 30 (.force 50 2 (.fork 38 4 14)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1084024404a04_8004400080849048 : Winning 23 0x1084024404a04 0x8004400080849048 :=
  nodePacked 47 0 false
    [(0x7efa2537533325b3, .force 41 56 (.fork 35 39 44)),
    (0x100128800080000, .force 27 59 (.force 10 8 (.fork 42 58 62)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10860a0402290_8010e01000809048,
     True.intro⟩

public theorem win_1084024404a04_8004c00000849048 : Winning 23 0x1084024404a04 0x8004c00000849048 :=
  nodePacked 31 0 false
    [(0x3efa00bf5b3b25b3, .force 41 56 (.fork 42 40 62)),
    (0x4100070000000000, .force 21 16 (.force 28 30 (.fork 25 17 19)))]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10840a4404a04_8004d00000849048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10840a4404a04_8004e00000849048,
     True.intro⟩

public theorem win_1086080402290_8010801020809048 : Winning 23 0x1086080402290 0x8010801020809048 :=
  nodePacked 46 0 false
    [(0xa0000000200027, .force 42 34 (.force 25 49 (.fork 41 40 57))),
    (0x7f4e378f5f1f4d00, .force 5 1 (.fork 21 53 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_1086080402290_8010c01000809048 : Winning 23 0x1086080402290 0x8010c01000809048 :=
  nodePacked 29 0 false
    [(0x7fec078f0d374d27, .force 25 49 (.fork 28 19 30)),
    (0x2100052080000, .force 45 61 (.force 5 1 (.fork 21 53 55)))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10860a0402290_8010e01000809048,
     True.intro⟩

public theorem win_10a20202010e0_8020004080c0a018 : Winning 23 0x10a20202010e0 0x8020004080c0a018 :=
  nodePacked 47 0 false
    [(0x7fde709e57174f07, .fork 42 32 40),
    (0x50100000000, .force 33 45 (.force 17 25 (.fork 1 49 61)))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10c00a6004448_8400d04000409804,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_10c00a6004448_8400e04000409804,
     True.intro⟩

public theorem win_10a20202010e0_8020804000c0a018 : Winning 23 0x10a20202010e0 0x8020804000c0a018 :=
  nodePacked 31 0 false
    [(0x7fce758f500c4f07, .force 24 36 (.force 25 17 (.fork 26 16 27))),
    (0x1000100d110000, .force 1 61 (.force 17 25 (.fork 33 45 49))),
    (0x2020000, .force 16 26 (.force 24 36 (.fork 28 20 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_12080822a1400_1008000078018021 : Winning 23 0x12080822a1400 0x1008000078018021 :=
  nodePacked 20 1 false
    [(0xed26df2f04046b4e, .force 36 24 (.force 4 52 (.force 55 38 (.fork 23 7 22)))),
    (0x90000000c00090, .force 36 24 (.force 37 38 (.force 49 13 (.fork 33 1 41))))]
    [24, 36, 38, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008000079018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008001078018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1008004078018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048000078018021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208000078018021,
     True.intro⟩

public theorem win_12080822a1400_1008000078108021 : Winning 23 0x12080822a1400 0x1008000078108021 :=
  nodePacked 40 1 false
    [(0xedb6de7f01c06bde, .fork 16 18 26),
    (0x4050000, .force 24 36 (.force 8 56 (.force 11 9 (.force 42 59 (.force 41 43 (.force 33 37 (.fork 1 49 61)))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1208490700408_12080000488a8021,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1208490700408_10480000488a8021,
     True.intro⟩

public theorem win_12080822a1400_1008010078008021 : Winning 23 0x12080822a1400 0x1008010078008021 :=
  nodePacked 20 1 false
    [(0xedb6de7f01c06bde, .fork 16 18 26),
    (0x4050000, .force 36 24 (.force 4 52 (.fork 38 37 55)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1048010078008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_12080823a1400_1208010078008021,
     True.intro⟩

end TicTacToe.Qubic
