module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_609018_8000007000000081 : Winning 27 0x609018 0x8000007000000081 :=
  nodePacked 39 1 false
    [(0x2004000004006666, .force 23 20 (.force 60 41 (.force 27 51 (.force 19 31 (.fork 28 25 44))))),
    (0x4ffbfd0ffb9f0900, .force 9 6 (.force 13 14 (.force 1 5 (.fork 41 60 61)))),
    (0x20000000000, .force 6 9 (.force 14 13 (.force 2 10 (.force 23 20 (.force 27 51 (.force 31 19 (.force 26 16 (.force 62 42 (.fork 30 18 46))))))))),
    (0x1000000000000000, .force 9 6 (.force 13 14 (.force 1 5 (.force 51 27 (.force 19 35 (.force 25 28 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609018_800000e000000081 : Winning 27 0x609018 0x800000e000000081 :=
  nodePacked 36 1 false
    [(0x7f6fff0fff0f6f66, .fork 20 23 52),
    (0x10000000100000, .force 9 6 (.force 13 14 (.force 1 5 (.fork 41 60 61)))),
    (0x80000000000000, .force 23 20 (.force 9 6 (.force 13 14 (.force 1 5 (.fork 41 60 61)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20220900a_8000222020002001,
     True.intro⟩

public theorem win_609018_8000042100000081 : Winning 27 0x609018 0x8000042100000081 :=
  nodePacked 47 1 false
    [(0x7f3e7b9eff9e6d26, .force 6 9 (.fork 38 54 55)),
    (0xc0004000000240, .force 60 41 (.force 45 30 (.fork 44 28 46)))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405009_1842080008004,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405009_8001842000008004,
     True.intro⟩

public theorem win_609018_8000042100000201 : Winning 27 0x609018 0x8000042100000201 :=
  nodePacked 47 1 false
    [(0x77367b9eff9e6006, .force 7 11 (.force 38 55 (.fork 6 5 54))),
    (0x8c8004000000de0, .force 60 41 (.force 45 30 (.fork 44 28 46)))]
    [16, 48] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405009_1842080008200,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104405009_8001842000008200,
     True.intro⟩

public theorem win_609018_8000044400000041 : Winning 27 0x609018 0x8000044400000041 :=
  nodePacked 46 1 false
    [(0x2ff799bbbf9d0fa6, .force 14 13 (.force 30 62 (.fork 60 41 45))),
    (0x5000220040006000, .force 7 11 (.force 20 23 (.fork 52 36 37)))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001809_1222040008200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001809_1001222000008200,
     True.intro⟩

public theorem win_609018_8000444000000041 : Winning 27 0x609018 0x8000444000000041 :=
  nodePacked 34 1 false
    [(0x7fefbb8bff0f6726, .force 7 11 (.force 20 23 (.fork 52 36 37))),
    (0x10001000900880, .force 60 41 (.force 30 45 (.force 26 18 (.force 31 16 (.fork 28 29 44))))),
    (0x2000000000, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609018_8000842000000081 : Winning 27 0x609018 0x8000842000000081 :=
  nodePacked 32 1 false
    [(0x7f3f7b9eff9f6d26, .force 6 9 (.fork 38 54 55)),
    (0x40004000000240, .force 20 23 (.force 36 52 (.force 44 40 (.fork 60 28 41)))),
    (0x80000000000000, .force 9 6 (.force 13 14 (.force 1 5 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609018_8000842000000201 : Winning 27 0x609018 0x8000842000000201 :=
  nodePacked 32 1 false
    [(0x77377b9eff9f6006, .force 7 11 (.force 38 55 (.fork 6 5 54))),
    (0x8c8004000000de0, .force 20 23 (.force 36 52 (.force 44 40 (.fork 60 28 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609028_8000044400000041 : Winning 27 0x609028 0x8000044400000041 :=
  nodePacked 46 1 false
    [(0x7fc7bb9bff9d6716, .force 7 11 (.fork 37 52 53)),
    (0x30002000000880, .force 14 13 (.force 30 62 (.fork 60 41 45)))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001409_1222040008200,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206001409_1001222000008200,
     True.intro⟩

public theorem win_609028_8000444000000041 : Winning 27 0x609028 0x8000444000000041 :=
  nodePacked 34 1 false
    [(0x7fcfbb9bff9f6716, .force 7 11 (.fork 37 52 53)),
    (0x30002000000880, .force 13 14 (.force 1 9 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609101_44000000078 : Winning 27 0x609101 0x44000000078 :=
  nodePacked 7 1 false
    [(0x6eeeb28bfa0f6e06, .force 20 23 (.force 37 52 (.force 40 60 (.force 24 56 (.fork 48 26 36))))),
    (0x9100090001800000, .force 13 14 (.force 37 52 (.force 25 49 (.force 17 29 (.force 19 28 (.force 16 18 (.fork 26 31 48))))))),
    (0x2004000000, .force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0x11001000000000, .force 13 14 (.force 20 23 (.force 60 40 (.force 44 28 (.force 45 30 (.force 29 61 (.fork 46 47 63)))))))]
    [20, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609181_44000100078,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609181_44400000078,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609181_444000000078,
     True.intro⟩

public theorem win_609101_44400000058 : Winning 27 0x609101 0x44400000058 :=
  nodePacked 46 1 false
    [(0x8fff9abb9f0f0e06, .force 14 13 (.force 30 62 (.force 60 45 (.fork 20 23 40)))),
    (0x1000210040900080, .force 5 10 (.force 37 53 (.force 63 29 (.force 31 47 (.fork 26 16 48))))),
    (0x6000000020006000, .force 20 23 (.force 60 40 (.force 44 28 (.fork 45 30 47))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_206008089_222000001e00,
     True.intro⟩

public theorem win_609101_444000000058 : Winning 27 0x609101 0x444000000058 :=
  nodePacked 34 1 false
    [(0x6eeeb2aaee0e6e06, .force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0x9111091111910080, .force 5 10 (.force 17 51 (.force 25 29 (.force 37 53 (.fork 13 14 49)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200609808_2220000000e1,
     True.intro⟩

public theorem win_609101_1000024800000018 : Winning 27 0x609101 0x1000024800000018 :=
  nodePacked 44 1 false
    [(0x6ff700b75f976ee6, .force 63 42 (.force 46 29 (.fork 47 31 45))),
    (0x8000e800a0000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 36 24 40))))),
    (0x50000000000, .force 13 14 (.force 5 10 (.force 37 53 (.force 25 49 (.force 29 17 (.force 46 63 (.fork 45 47 61)))))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10440100b_1842080008004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_10440100b_8001842000008004,
     True.intro⟩

public theorem win_609101_1000124000000018 : Winning 27 0x609101 0x1000124000000018 :=
  nodePacked 35 1 false
    [(0x60000000008066e6, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46))))),
    (0xfffe1b7ff1f0800, .force 10 5 (.force 14 13 (.force 42 63 (.fork 2 6 62)))),
    (0x40000000000, .force 5 10 (.force 14 13 (.force 23 20 (.force 37 53 (.force 26 48 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))))),
    (0x80000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000000000000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 25 59 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609101_8000044000000058 : Winning 27 0x609101 0x8000044000000058 :=
  nodePacked 37 1 false
    [(0x7fdfb39bff1f6a86, .fork 5 10 53),
    (0x20000000000020, .force 7 52 (.force 48 26 (.force 16 32 (.force 24 36 (.fork 20 23 28))))),
    (0x80000000400, .force 23 20 (.force 26 48 (.force 31 16 (.force 19 27 (.force 28 25 (.fork 30 18 29))))))]
    [23, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000609101_8000044000800058,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000609101_8000044400000058,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000609101_8000444000000058,
     True.intro⟩

public theorem win_609108_22000870 : Winning 27 0x609108 0x22000870 :=
  nodePacked 7 0 false
    [(0xcceedddd999b4407, .force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 52)))),
    (0x3301222244042200, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 43 (.fork 31 19 47))))),
    (0x10000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609108_220008d0 : Winning 27 0x609108 0x220008d0 :=
  nodePacked 5 0 false
    [(0xc000040000000407, .force 37 53 (.force 41 60 (.force 33 45 (.fork 48 18 26)))),
    (0x3ffffbffdd9f6200, .force 0 10 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609108_220200d0 : Winning 27 0x609108 0x220200d0 :=
  nodePacked 5 0 false
    [(0xc000040000004407, .force 37 53 (.force 41 60 (.force 48 26 (.fork 33 18 45)))),
    (0x3ffffbffdd9d2a00, .force 0 10 (.force 42 63 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609108_10000220000d0 : Winning 27 0x609108 0x10000220000d0 :=
  nodePacked 5 0 false
    [(0xc000040000000407, .force 14 13 (.force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 26 31 (.fork 30 18 45))))))),
    (0x3ffefbffdd9f6a00, .force 0 10 (.force 2 1 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_609108_800040020000d0 : Winning 27 0x609108 0x800040020000d0 :=
  nodePacked 5 0 false
    [(0x80100c1000100401, .force 60 41 (.force 30 45 (.force 26 18 (.fork 37 48 53)))),
    (0x7f6ff3affd0f6a06, .force 23 20 (.force 63 43 (.fork 0 10 42)))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_609128_800040028000d0,
     True.intro⟩

public theorem win_609201_1000020200040028 : Winning 27 0x609201 0x1000020200040028 :=
  nodePacked 48 1 false
    [(0x6ffed5ccee0a6dd6, .force 20 23 (.force 24 36 (.fork 16 28 32))),
    (0x8000281111910000, .force 37 26 (.force 13 14 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004681001_b004002012000,
     True.intro⟩

public theorem win_609201_1000022200000018 : Winning 27 0x609201 0x1000022200000018 :=
  nodePacked 45 1 false
    [(0x6422, .force 63 42 (.force 47 31 (.fork 46 29 44))),
    (0xeffeddddff9b09c4, .force 13 14 (.fork 5 1 10))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001029_1222040008100,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001029_1001222000008100,
     True.intro⟩

public theorem win_609201_1000022200000028 : Winning 27 0x609201 0x1000022200000028 :=
  nodePacked 45 1 false
    [(0x6ffe00dd5f9b6dd6, .force 63 42 (.force 47 31 (.fork 46 29 44))),
    (0x9900a0000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x8000440000000000, .force 13 14 (.force 4 8 (.force 23 20 (.force 55 38 (.force 39 7 (.force 27 51 (.force 19 31 (.force 25 28 (.fork 29 17 61)))))))))]
    [18, 48] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001029_1222040008200,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_206001029_1001222000008200,
     True.intro⟩

public theorem win_609201_1000220200000028 : Winning 27 0x609201 0x1000220200000028 :=
  nodePacked 37 1 false
    [(0x6efe59dcfb9e65d6, .force 48 26 (.force 32 16 (.fork 42 47 63))),
    (0x8100840104010800, .force 4 8 (.force 52 7 (.fork 20 23 36)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000609201_1001220200000028,
     True.intro⟩

public theorem win_609201_1000222000000018 : Winning 27 0x609201 0x1000222000000018 :=
  nodePacked 33 1 false
    [(0x6422, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0xefffddddff9f09c4, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_609201_1000222000000028 : Winning 27 0x609201 0x1000222000000028 :=
  nodePacked 33 1 false
    [(0xefdd1ddd91f0002, .force 8 4 (.force 10 11 (.force 14 13 (.force 42 63 (.fork 2 6 62))))),
    (0x6102000004806dd4, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0x80022000000, .force 4 8 (.force 13 14 (.force 23 20 (.force 55 38 (.force 39 7 (.force 51 27 (.fork 63 42 59))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 20 23 (.force 36 52 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 24 28 48)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 50 26 (.force 51 25 (.force 49 48 (.fork 17 1 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_609201_1001020200000028 : Winning 27 0x609201 0x1001020200000028 :=
  nodePacked 18 1 false
    [(0x6eee59dd3b9a6dd6, .force 26 30 (.force 31 16 (.fork 63 42 47))),
    (0x80008400c4010000, .force 4 8 (.force 14 13 (.force 38 55 (.force 6 54 (.force 2 10 (.force 34 50 (.fork 51 17 25)))))))]
    [37, 45, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_629408_8008044400000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_629408_8008440400000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_629408_8088040400000041,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_629408_8808040400000041,
     True.intro⟩

public theorem win_609201_1008020000080408 : Winning 27 0x609201 0x1008020000080408 :=
  nodePacked 35 1 false
    [(0x800000000061f6, .force 63 42 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 26 16 18))))),
    (0xed37fdb7ff970800, .force 4 8 (.force 13 14 (.force 5 1 (.force 6 7 (.fork 38 54 55))))),
    (0x4000000000, .force 4 8 (.force 13 14 (.force 5 1 (.force 37 53 (.fork 7 6 52)))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100609408_8021040000010201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100609408_8401040000010201,
     True.intro⟩

public theorem win_609201_1008020800000408 : Winning 27 0x609201 0x1008020800000408 :=
  nodePacked 19 1 false
    [(0x6db769b7770769f6, .force 23 20 (.force 31 27 (.fork 63 42 47))),
    (0x8000840088900000, .force 13 14 (.force 5 1 (.force 25 28 (.fork 37 49 53))))]
    [38, 44, 54, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619408_8001042100000201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619408_8001840100000201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619408_8021040100000201,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_619408_8401040100000201,
     True.intro⟩

public theorem win_609201_1048020000000408 : Winning 27 0x609201 0x1048020000000408 :=
  nodePacked 57 1 false
    [(0xb00020000061f6, .force 23 20 (.force 63 42 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 31 27 47)))))),
    (0xed07fdd7ff970800, .force 13 14 (.force 5 1 (.force 4 8 (.force 37 53 (.fork 7 6 52)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102618008_1842014000400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_102618008_401842014000000,
     True.intro⟩

public theorem win_609201_1208020000000408 : Winning 27 0x609201 0x1208020000000408 :=
  nodePacked 54 1 false
    [(0xed37fdb7ff9768a6, .force 4 8 (.fork 38 6 55)),
    (0x80004000000150, .force 63 42 (.force 31 47 (.force 26 16 (.force 30 18 (.fork 29 28 46)))))]
    [19, 35] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_186400009_8000842010200020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_186400009_8020842010200000,
     True.intro⟩

public theorem win_609201_b00002000000000a : Winning 27 0x609201 0xb00002000000000a :=
  nodePacked 62 2 false
    [(0xffffdffff0f60c4, .force 23 20 (.force 10 5 (.fork 8 4 11))),
    (0x100d30, .force 14 13 (.force 30 46 (.force 26 18 (.force 16 31 (.fork 48 32 37)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_216208008_1000222040400080,
     True.intro⟩

public theorem win_60b008_20012004202 : Winning 27 0x60b008 0x20012004202 :=
  nodePacked 57 0 false
    [(0x1f0002004000475, .force 23 20 (.force 11 7 (.force 43 63 (.force 27 59 (.force 51 39 (.fork 19 31 35)))))),
    (0x980, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.force 29 46 (.fork 61 45 60)))))),
    (0xfc0ffddfe99f0000, .force 7 11 (.force 37 52 (.force 5 53 (.force 4 6 (.fork 0 8 10)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60b008_2000022200004080 : Winning 27 0x60b008 0x2000022200004080 :=
  nodePacked 45 0 false
    [(0x5fff00dd5f0f0f77, .force 23 20 (.force 63 43 (.force 46 29 (.fork 47 31 44)))),
    (0x8000cd00a0900000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 30 44))))),
    (0x100000000000, .force 20 23 (.force 60 30 (.force 0 40 (.force 42 63 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60b008_2000222000004080 : Winning 27 0x60b008 0x2000222000004080 :=
  nodePacked 33 0 false
    [(0x80000d0000900667, .force 18 48 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.fork 25 28 38)))))),
    (0x5fffd0ddff0f0910, .force 9 6 (.force 5 1 (.force 23 20 (.force 63 43 (.fork 0 10 42)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_60b008_8000070000004001 : Winning 27 0x60b008 0x8000070000004001 :=
  nodePacked 43 1 false
    [(0x431002000000666, .force 11 7 (.force 27 59 (.force 51 39 (.force 19 35 (.fork 25 28 38))))),
    (0x6bcef0dfff8f0110, .force 9 6 (.force 5 1 (.force 37 53 (.fork 7 11 52)))),
    (0x1000000000000880, .force 20 23 (.force 9 6 (.force 5 1 (.force 37 53 (.force 25 49 (.force 19 28 (.fork 51 35 38)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204401109_1222040008010,
     True.intro⟩

public theorem win_60b008_80000e0000004001 : Winning 27 0x60b008 0x80000e0000004001 :=
  nodePacked 40 1 false
    [(0x421000000000666, .force 7 11 (.force 37 52 (.force 25 49 (.force 19 28 (.fork 51 35 38))))),
    (0x7bcef0dfff9f0110, .force 9 6 (.force 5 1 (.force 37 53 (.fork 7 11 52)))),
    (0x10002000000880, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 45 30 (.fork 29 17 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610409_421040004000004 : Winning 27 0x610409 0x421040004000004 :=
  nodePacked 63 1 false
    [(0x7bdef3dffb0e7bf2, .fork 23 20 43),
    (0x82000900000, .force 15 5 (.force 11 7 (.force 9 8 (.force 41 60 (.force 25 57 (.force 19 28 (.fork 17 18 29)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2004418408_1840100240001,
     True.intro⟩

public theorem win_612401_d04c : Winning 27 0x612401 0xd04c :=
  nodePacked 9 1 false
    [(0x7bff7bff7b9e00b2, .force 11 8 (.force 26 31 (.fork 42 58 63))),
    (0x8400840084000100, .force 5 1 (.force 37 53 (.force 25 49 (.force 19 28 (.fork 17 18 29)))))]
    [11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_612601_d84c,
     True.intro⟩

public theorem win_612401_d244 : Winning 27 0x612401 0xd244 :=
  nodePacked 3 1 false
    [(0xeffffcffff0e09b2, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 26 31 (.fork 42 58 63))]
    [] (by decide +kernel)
    True.intro

public theorem win_61800a_8021000102000001 : Winning 27 0x61800a 0x8021000102000001 :=
  nodePacked 58 2 false
    [(0x4bdefdfefd9e7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 26 31 (.force 30 18 (.force 11 7 (.force 42 10 (.force 62 2 (.force 14 46 (.fork 50 38 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_61800a_8401000102000001 : Winning 27 0x61800a 0x8401000102000001 :=
  nodePacked 53 2 false
    [(0x4bdefdfefd9e7ff4, .fork 41 60 61),
    (0x3000020000000000, .force 7 11 (.fork 37 5 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_620405_4404040004000002 : Winning 27 0x620405 0x4404040004000002 :=
  nodePacked 54 3 false
    [(0xbbbbfbbffb9dbbb8, .fork 6 14 38),
    (0x40, .force 20 23 (.force 51 34 (.fork 60 40 57))),
    (0x4000, .force 38 6 (.force 25 29 (.fork 51 12 34))),
    (0x4000000000, .force 14 6 (.force 20 23 (.force 60 40 (.fork 51 34 57))))]
    [] (by decide +kernel)
    True.intro

public theorem win_620405_4440040004000002 : Winning 27 0x620405 0x4440040004000002 :=
  nodePacked 50 3 false
    [(0xbbb3fbfbfb99fbf8, .fork 34 18 51),
    (0x8000400040000, .force 6 14 (.force 5 15 (.force 7 4 (.fork 37 52 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_620809_10022200000082 : Winning 27 0x620809 0x10022200000082 :=
  nodePacked 45 2 false
    [(0x7fefd1cdff0df764, .force 23 20 (.fork 63 42 43)),
    (0x80000c1000900010, .force 25 29 (.force 51 34 (.fork 19 28 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_620809_10222000000082 : Winning 27 0x620809 0x10222000000082 :=
  nodePacked 33 2 false
    [(0x7fefd1cdff0df764, .force 23 20 (.fork 63 42 43)),
    (0x80000c1000900010, .force 34 51 (.force 48 18 (.fork 32 16 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_621048_8000020800211 : Winning 27 0x621048 0x8000020800211 :=
  nodePacked 18 1 false
    [(0xfff7ffff1310eda6, .force 16 19 (.fork 26 30 31)),
    (0xcc090000, .force 41 60 (.force 1 61 (.fork 33 48 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_622048_2022202000002 : Winning 27 0x622048 0x2022202000002 :=
  nodePacked 45 0 false
    [(0xf0000d0020900005, .force 38 54 (.force 4 55 (.force 7 5 (.force 15 11 (.fork 12 9 14))))),
    (0xdfdd0dddd0dddb0, .force 23 20 (.force 61 29 (.force 63 43 (.force 42 0 (.fork 62 2 60))))),
    (0x200000000000000, .force 9 12 (.force 23 20 (.force 61 29 (.force 63 43 (.force 62 60 (.fork 42 0 2))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_226008402_2000222000202020,
     True.intro⟩

public theorem win_662008_2022202000002 : Winning 27 0x662008 0x2022202000002 :=
  nodePacked 45 0 false
    [(0xfdfddddd3990ddf5, .force 26 30 (.fork 16 19 31)),
    (0xc4090000, .force 23 20 (.force 61 29 (.force 63 43 (.force 42 0 (.fork 62 2 60)))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_266008002_2000222000202020,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_266008002_2020222000202000,
     True.intro⟩

public theorem win_701009_91100800002 : Winning 27 0x701009 0x91100800002 :=
  nodePacked 44 2 false
    [(0xefffe0eeef0feff4, .fork 60 28 41),
    (0x40010000000, .force 41 60 (.force 4 8 (.fork 38 35 55))),
    (0x1000020000000000, .force 42 63 (.force 4 8 (.force 6 9 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701009_91100800004 : Winning 27 0x701009 0x91100800004 :=
  nodePacked 44 1 false
    [(0xefffe0eeef0feff2, .fork 60 28 41),
    (0x40010000000, .force 41 60 (.force 6 9 (.fork 38 35 54))),
    (0x1000020000000000, .force 42 63 (.force 4 8 (.force 6 9 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701009_190100800002 : Winning 27 0x701009 0x190100800002 :=
  nodePacked 36 2 false
    [(0x7fefe2eeff0feee4, .force 42 63 (.fork 4 8 52)),
    (0x8010040000000110, .force 41 60 (.force 9 6 (.force 25 57 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_701009_190100800004 : Winning 27 0x701009 0x190100800004 :=
  nodePacked 36 1 false
    [(0xefefe4eeff0feee2, .force 41 60 (.fork 4 8 52)),
    (0x1010020000000110, .force 42 63 (.force 6 9 (.force 38 54 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_909005_80000d0000002008 : Winning 27 0x909005 0x80000d0000002008 :=
  nodePacked 41 1 false
    [(0x76067007f80f4ee2, .force 4 8 (.force 21 22 (.force 38 55 (.force 36 52 (.force 37 39 (.fork 48 24 26)))))),
    (0x8c8004002000110, .force 21 22 (.force 5 10 (.force 37 53 (.force 45 33 (.force 60 30 (.force 28 44 (.force 24 16 (.fork 48 26 36)))))))),
    (0x800600000, .force 5 10 (.force 4 8 (.force 7 6 (.force 36 52 (.force 39 55 (.force 51 27 (.fork 38 25 37))))))),
    (0x13180b005000000, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 14 (.force 25 57 (.force 38 51 (.fork 22 21 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_90b008_10000b0000004001 : Winning 27 0x90b008 0x10000b0000004001 :=
  nodePacked 42 1 false
    [(0x600002, .force 6 9 (.force 7 11 (.force 4 5 (.force 39 55 (.force 36 52 (.force 48 24 (.fork 37 26 38))))))),
    (0xc604f01ff10f0764, .force 7 11 (.force 39 55 (.force 22 21 (.force 37 52 (.force 25 49 (.fork 51 27 38)))))),
    (0x131002004000890, .force 22 21 (.force 6 9 (.force 38 54 (.force 46 34 (.force 63 29 (.force 31 47 (.force 27 19 (.fork 51 25 39)))))))),
    (0x28ca00c00a000000, .force 11 7 (.force 9 6 (.force 10 8 (.force 26 58 (.force 37 48 (.force 5 1 (.fork 21 22 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1089009_800400e004000 : Winning 27 0x1089009 0x800400e004000 :=
  nodePacked 50 1 false
    [(0xfff3ffbff0f72006, .force 10 5 (.force 11 7 (.fork 8 4 9))),
    (0xff0, .force 2 1 (.force 48 36 (.fork 18 33 34)))]
    [] (by decide +kernel)
    True.intro

public theorem win_140050c_80004000e000800 : Winning 27 0x140050c 0x80004000e000800 :=
  nodePacked 43 0 false
    [(0x10000000003, .force 6 14 (.force 12 9 (.force 38 54 (.force 41 60 (.force 35 44 (.force 39 47 (.fork 36 37 48))))))),
    (0x100000000005250, .force 41 60 (.force 1 0 (.force 21 61 (.fork 23 20 63)))),
    (0xf6fff2fff0bfa0a0, .force 56 40 (.force 0 1 (.force 12 4 (.fork 6 9 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400609_4000e000104 : Winning 27 0x1400609 0x4000e000104 :=
  nodePacked 59 1 false
    [(0xe6ffe0b7e0aee0b2, .force 12 6 (.force 60 41 (.force 28 44 (.fork 20 16 40)))),
    (0x1040, .force 15 5 (.force 7 11 (.force 52 37 (.force 60 41 (.force 56 48 (.force 57 58 (.force 51 54 (.force 19 35 (.force 17 34 (.force 63 55 (.force 20 40 (.force 43 23 (.fork 16 18 28))))))))))))),
    (0x1100130010100800, .force 12 6 (.force 5 15 (.force 1 13 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x84800010000, .force 60 41 (.force 40 20 (.force 12 6 (.force 44 28 (.fork 36 32 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400609_80000000e000104 : Winning 27 0x1400609 0x80000000e000104 :=
  nodePacked 42 1 false
    [(0x67fff0fff01ff0f2, .force 41 60 (.force 43 40 (.fork 63 21 23))),
    (0x8000000000a00000, .force 12 6 (.force 60 41 (.force 20 40 (.fork 28 16 44)))),
    (0x1000030000000000, .force 12 6 (.force 21 63 (.force 20 23 (.force 16 28 (.fork 48 32 36)))))]
    [11, 43] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002809060_10000000702090,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2002809060_10001000702080,
     True.intro⟩

public theorem win_1403009_e004044 : Winning 27 0x1403009 0xe004044 :=
  nodePacked 10 1 false
    [(0xfdfbfdbff0bf0002, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0x8b30, .force 48 36 (.force 16 32 (.force 20 28 (.fork 60 40 41)))),
    (0x200020000000080, .force 5 15 (.force 8 4 (.fork 9 1 11)))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1403409_400e004044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1403409_400000e004044,
     True.intro⟩

public theorem win_1403009_400e004040 : Winning 27 0x1403009 0x400e004040 :=
  nodePacked 50 1 false
    [(0x1441600040002, .force 8 4 (.force 40 56 (.fork 60 20 41))),
    (0xfffabba9f0bb8fb0, .force 2 1 (.force 18 34 (.fork 48 33 36)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_246200801_1000000078088,
     True.intro⟩

public theorem win_1403009_800e008040 : Winning 27 0x1403009 0x800e008040 :=
  nodePacked 51 1 false
    [(0xecf6fc5ff0af44a6, .force 60 41 (.force 40 20 (.fork 8 4 56))),
    (0x1300030000100b10, .force 48 36 (.force 18 33 (.force 17 34 (.fork 19 16 35))))]
    [37, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 36 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_6003602008_700000408d000),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_200c604001_200400201b000,
     True.intro⟩

public theorem win_1403009_100000e008040 : Winning 27 0x1403009 0x100000e008040 :=
  nodePacked 37 1 false
    [(0xecf6fc5ff0af44a6, .force 60 41 (.force 40 20 (.fork 8 4 56))),
    (0x200010000100b10, .force 41 60 (.force 45 33 (.force 61 29 (.fork 1 2 21)))),
    (0x1100020000000000, .force 2 1 (.force 4 8 (.force 42 62 (.force 52 7 (.force 20 36 (.fork 21 23 63))))))]
    [39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001403009_100800e008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2001403009_900000e008040,
     True.intro⟩

end TicTacToe.Qubic
