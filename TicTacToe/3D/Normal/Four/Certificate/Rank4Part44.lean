module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200409_4000042000000020 : Winning 29 0x200409 0x4000042000000020 :=
  nodePacked 22 1 false
    [(0xafff78deff0ffbd6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 2 1 (.force 6 14 (.force 38 54 (.force 4 55 (.fork 12 8 9)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_2000024800000040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600209_2000124000000040,
     True.intro⟩

public theorem win_200409_8000002000000014 : Winning 29 0x200409 0x8000002000000014 :=
  nodePacked 51 1 false
    [(0x7f77770373507b02, .force 15 5 (.force 19 35 (.force 27 39 (.force 31 23 (.force 16 26 (.fork 17 18 34)))))),
    (0x8088d00c0180e0, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x400060000, .force 15 5 (.force 27 39 (.force 19 35 (.force 23 31 (.force 22 20 (.force 25 28 (.force 38 12 (.force 60 41 (.fork 54 6 57))))))))),
    (0x880880000, .force 17 34 (.force 25 29 (.force 12 38 (.force 9 6 (.force 11 8 (.fork 15 5 7))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_8000002000100020 : Winning 29 0x200409 0x8000002000100020 :=
  nodePacked 12 1 false
    [(0x6006, .force 9 6 (.fork 8 4 11)),
    (0x7fffffdfffcf8990, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 35 44 (.fork 51 19 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_8000002000400020 : Winning 29 0x200409 0x8000002000400020 :=
  nodePacked 12 1 false
    [(0x7fefffdfff9fe006, .force 8 4 (.fork 9 6 11)),
    (0x910, .force 2 1 (.fork 6 9 14)),
    (0x240, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25))))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_80000020004000a0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201409_8002002002000020,
     True.intro⟩

public theorem win_200409_8002002000000002 : Winning 29 0x200409 0x8002002000000002 :=
  nodePacked 25 2 false
    [(0x7ff5bb0bdddde0a4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 9 6 11))))),
    (0x4d000000b50, .force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x8400420001000, .force 15 5 (.force 11 7 (.force 9 8 (.force 41 57 (.force 26 56 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 22 19 60)))))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_601401_8010002000100010,
     True.intro⟩

public theorem win_200409_8010002000000020 : Winning 29 0x200409 0x8010002000000020 :=
  nodePacked 22 1 false
    [(0x6feffcdfff0ffbd6, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 2 1 (.force 14 6 (.force 62 42 (.force 30 46 (.force 18 26 (.force 34 50 (.force 17 51 (.force 19 16 (.fork 25 28 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409_8020002000000020 : Winning 29 0x200409 0x8020002000000020 :=
  nodePacked 12 1 false
    [(0x8ce8ccf8ccfe006, .force 8 4 (.fork 9 6 11)),
    (0x7310731073100990, .force 2 1 (.fork 6 9 14)),
    (0x40, .force 1 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x200, .force 4 8 (.force 1 2 (.force 41 61 (.force 38 55 (.force 44 35 (.fork 60 28 22))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_8021002000000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201409_8420002000000020,
     True.intro⟩

public theorem win_20040a_2000000224 : Winning 29 0x20040a 0x2000000224 :=
  nodePacked 63 0 false
    [(0x4ffff5dfff0ff9d1, .force 23 43 (.force 41 61 (.fork 22 20 60))),
    (0x1000080000d00000, .force 42 0 (.force 26 58 (.force 31 16 (.force 15 47 (.force 41 61 (.fork 11 7 56)))))),
    (0x2000020000000000, .force 42 0 (.force 26 58 (.force 16 31 (.force 23 43 (.force 22 20 (.force 18 30 (.force 33 48 (.fork 17 19 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200421_20000000008a00 : Winning 29 0x200421 0x20000000008a00 :=
  nodePacked 3 1 false
    [(0xdddf0ffff8f71d0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x72020b0000500000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))))),
    (0x40000000000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.fork 22 20 54)))))))))),
    (0x8000000000000000, .force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 51 25 (.force 35 19 (.force 41 44 (.fork 22 54 60)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_20000000008a02,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200429_20000000008a04,
     True.intro⟩

public theorem win_200811_800080008000100 : Winning 29 0x200811 0x800080008000100 :=
  nodePacked 20 1 false
    [(0xf70ff30ff50ff60e, .force 52 36 (.force 55 38 (.force 53 54 (.force 37 5 (.fork 22 7 23))))),
    (0x7000f0020000e0, .force 42 63 (.force 60 40 (.force 22 23 (.force 3 41 (.fork 2 1 62))))),
    (0x80000000c00000, .force 52 36 (.force 60 40 (.force 56 48 (.force 41 26 (.force 61 1 (.fork 63 42 62))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_224003_4000440040000004,
     True.intro⟩

public theorem win_200811_800080008001000 : Winning 29 0x200811 0x800080008001000 :=
  nodePacked 15 1 false
    [(0xf7fff7fff7df6306, .force 5 10 (.fork 7 3 6)),
    (0x8, .force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.force 60 62 (.force 20 40 (.force 30 45 (.fork 22 18 23))))))))),
    (0x4e0, .force 63 42 (.force 31 47 (.force 26 16 (.force 41 56 (.force 61 1 (.force 60 62 (.force 20 40 (.force 30 45 (.fork 22 3 18)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200821_100020004000400 : Winning 29 0x200821 0x100020004000400 :=
  nodePacked 25 1 false
    [(0x76f3a9b3d9dda2ce, .force 42 63 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 8 4 59))))),
    (0x800104800004110, .force 42 63 (.force 17 29 (.force 51 34 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 49 13 50))))))),
    (0x8004400420021000, .force 37 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 7 15 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))))),
    (0x8000000000000, .force 29 17 (.force 37 53 (.force 13 49 (.force 1 9 (.force 3 2 (.force 7 15 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_602048_2022002000200,
     True.intro⟩

public theorem win_200821_100020004008000 : Winning 29 0x200821 0x100020004008000 :=
  nodePacked 12 1 false
    [(0x40000000000264e, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25))))),
    (0x110, .force 37 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 1 9 (.force 3 2 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))))))),
    (0xfafef9dffbdf4080, .force 8 4 (.force 9 10 (.force 1 13 (.fork 3 2 6)))),
    (0x1040000000000, .force 37 53 (.force 4 8 (.force 6 7 (.force 9 3 (.force 13 1 (.force 25 49 (.fork 38 51 55)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201821_100022004008000,
     True.intro⟩

public theorem win_201028_8000002008040 : Winning 29 0x201028 0x8000002008040 :=
  nodePacked 63 0 false
    [(0x1, .force 37 53 (.force 23 43 (.force 22 20 (.force 60 41 (.force 44 28 (.force 46 29 (.force 47 45 (.force 42 32 (.fork 62 2 61))))))))),
    (0x6000020000400002, .force 37 53 (.force 43 23 (.force 46 29 (.force 42 0 (.force 47 32 (.force 39 35 (.fork 38 34 36))))))),
    (0xff7f07bf50d6f94, .force 43 23 (.force 42 0 (.force 41 40 (.force 61 1 (.fork 60 22 62))))),
    (0x1000090000920000, .force 29 46 (.force 0 42 (.force 1 2 (.force 13 9 (.fork 61 41 45))))),
    (0x40400000000, .force 37 53 (.force 29 46 (.force 23 43 (.force 22 20 (.force 41 60 (.force 45 33 (.fork 61 1 13)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200240000a_2000084208000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_200240000a_2000004218000,
     True.intro⟩

public theorem win_201028_8000002008200 : Winning 29 0x201028 0x8000002008200 :=
  nodePacked 41 0 false
    [(0xe0000d0010080007, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xff7f07fe5876dd0, .force 1 61 (.force 0 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1000000000500000, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_84208080,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_4218080,
     True.intro⟩

public theorem win_201028_800000a008000 : Winning 29 0x201028 0x800000a008000 :=
  nodePacked 39 0 false
    [(0xfd57fd0ff0df6d07, .force 6 9 (.force 4 7 (.force 37 53 (.fork 38 36 55)))),
    (0x2a0005000000090, .force 9 6 (.force 1 13 (.force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))),
    (0x20000000240, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 46 29 (.fork 42 0 34))))))),
    (0x2000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 38 55 (.force 22 54 (.fork 42 62 63)))))))]
    [24, 26] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1000044040008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1000004440008,
     True.intro⟩

public theorem win_201028_8002000008040 : Winning 29 0x201028 0x8002000008040 :=
  nodePacked 22 0 false
    [(0x2000800100004407, .force 23 20 (.force 60 41 (.force 28 44 (.force 25 19 (.force 63 43 (.fork 29 17 46)))))),
    (0x4ff6705ef30f2b90, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x900000, .force 60 41 (.force 28 44 (.force 25 19 (.force 29 17 (.force 63 46 (.force 62 61 (.fork 42 0 2))))))),
    (0x80000d0000000000, .force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 19 25 (.force 18 17 (.fork 26 30 31))))))),
    (0x20000000000, .force 23 20 (.force 63 43 (.force 29 46 (.force 25 17 (.force 28 19 (.force 60 44 (.force 62 61 (.fork 42 0 2)))))))),
    (0x1000000000000000, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.force 13 9 (.force 29 46 (.fork 61 41 45)))))))]
    [26, 27, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_8002004008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_8002008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_800a000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_9002000008040,
     True.intro⟩

public theorem win_201028_8002000008200 : Winning 29 0x201028 0x8002000008200 :=
  nodePacked 41 0 false
    [(0x1, .force 60 22 (.force 44 28 (.force 38 35 (.force 61 1 (.force 63 62 (.force 43 23 (.force 46 29 (.fork 42 34 40)))))))),
    (0x2000000000000006, .force 60 22 (.force 44 28 (.force 38 35 (.force 4 55 (.force 0 8 (.force 40 20 (.fork 42 43 63))))))),
    (0xff6715ef30f6dd0, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x40008c0100900000, .force 1 61 (.force 0 2 (.force 4 8 (.force 38 55 (.force 44 35 (.fork 60 22 28)))))),
    (0x400000, .force 1 61 (.force 0 2 (.force 4 8 (.force 38 55 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63)))))))),
    (0x1000000000000000, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.force 4 8 (.force 7 6 (.fork 55 38 39))))))),
    (0x8000000000000000, .force 60 22 (.force 1 61 (.force 44 28 (.force 0 2 (.force 4 8 (.fork 38 35 55))))))]
    [26, 27, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_8000000004200081,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_84200081,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_4210081,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40004200081,
     True.intro⟩

public theorem win_201028_8002004008000 : Winning 29 0x201028 0x8002004008000 :=
  nodePacked 48 0 false
    [(0xddf4dd5d91994d95, .force 33 18 (.force 9 6 (.force 1 13 (.force 17 49 (.force 25 29 (.fork 41 57 61)))))),
    (0x2000020000400002, .force 36 24 (.force 6 9 (.force 4 7 (.force 52 20 (.force 55 38 (.force 53 54 (.force 0 8 (.fork 63 42 58)))))))),
    (0x202200262062000, .force 6 9 (.force 4 7 (.force 38 55 (.force 0 8 (.force 1 2 (.force 41 61 (.fork 22 54 60)))))))]
    [6, 9, 27, 39] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002400003_1000020004002008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400003_1000024000002008,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400003_1000124000000008,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002400003_1000020004000808,
     True.intro⟩

public theorem win_201028_8002008008000 : Winning 29 0x201028 0x8002008008000 :=
  nodePacked 39 0 false
    [(0x40000000000007, .force 6 9 (.force 7 4 (.force 23 55 (.force 22 20 (.force 63 43 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 29 17 46))))))))),
    (0x890004000400d90, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.fork 0 2 42))))))),
    (0x4726fd1ff39f6000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 38 55 (.force 41 61 (.fork 22 54 60))))))),
    (0x3000020000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43))))))),
    (0x8000000000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 4 8 (.force 55 38 (.force 23 7 (.force 22 20 (.fork 41 60 61))))))))]
    [6, 9, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1020000040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1020000040408,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1020000440008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1001020000040008,
     True.intro⟩

public theorem win_201028_8004000008040 : Winning 29 0x201028 0x8004000008040 :=
  nodePacked 22 0 false
    [(0xc0001d0800000007, .force 20 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))),
    (0x2ff7e037f70f6f90, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x900000, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0x1000020000000000, .force 20 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 0 8 (.force 2 1 (.fork 42 62 63)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_8004008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_800c000008040,
     True.intro⟩

public theorem win_201028_8004000008200 : Winning 29 0x201028 0x8004000008200 :=
  nodePacked 41 0 false
    [(0xe0000d0000000047, .force 37 53 (.force 22 60 (.force 52 7 (.force 20 23 (.force 36 4 (.force 48 24 (.fork 33 18 45))))))),
    (0xfb7f03ff78f6d90, .force 1 61 (.force 0 2 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x1040000000500000, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_1000084200080,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_1000004210080,
     True.intro⟩

public theorem win_201028_8004008008000 : Winning 29 0x201028 0x8004008008000 :=
  nodePacked 39 0 false
    [(0xff07ff0ff70f6d07, .force 6 9 (.force 7 4 (.force 37 53 (.force 22 52 (.fork 23 20 55))))),
    (0xb0003000000090, .force 9 6 (.force 1 13 (.force 0 2 (.force 41 61 (.force 63 42 (.force 22 60 (.fork 23 20 43))))))),
    (0x40000000d00000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 42 63 (.force 41 61 (.force 43 40 (.force 47 35 (.fork 37 32 53)))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1002000040028,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1002000040408,
     True.intro⟩

public theorem win_201028_8008002008000 : Winning 29 0x201028 0x8008002008000 :=
  nodePacked 27 0 false
    [(0x40000000405, .force 37 53 (.force 6 9 (.force 7 4 (.force 22 52 (.force 41 60 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.fork 23 20 43)))))))))),
    (0x4880000000c00990, .force 9 6 (.force 1 13 (.force 0 2 (.force 61 41 (.force 53 37 (.force 49 57 (.force 33 17 (.force 48 18 (.fork 63 42 58))))))))),
    (0x2082000006000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 42 63 (.force 22 62 (.fork 38 54 55))))))),
    (0x3775f35ff51f0000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59))))))),
    (0x8000000000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 41 61 (.force 60 22 (.force 40 20 (.force 56 24 (.fork 11 10 26)))))))))]
    [1, 6, 9] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1001004001004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1001004001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1001004001400,
     True.intro⟩

public theorem win_201028_800a000008000 : Winning 29 0x201028 0x800a000008000 :=
  nodePacked 27 0 false
    [(0x8880840000000511, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 26 24 (.force 31 16 (.force 23 19 (.fork 22 20 60)))))))),
    (0x7000000080000006, .force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55))))))),
    (0x50000000c00880, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 42 63 (.force 41 61 (.fork 25 57 59))))))),
    (0x7267b0f731f6000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))))]
    [6, 9, 26, 36, 38, 48] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1005000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1005000001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1005002001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_100d000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1007000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_9005000001000,
     True.intro⟩

public theorem win_201028_800c000008000 : Winning 29 0x201028 0x800c000008000 :=
  nodePacked 27 0 false
    [(0xc8804c0400800d95, .force 9 6 (.force 37 53 (.force 13 1 (.force 25 49 (.force 24 26 (.force 48 36 (.force 33 18 (.fork 41 45 57)))))))),
    (0x40001000406002, .force 37 53 (.force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 31 19 (.force 26 16 (.force 25 24 (.fork 29 17 46)))))))))),
    (0x3737b30bf71f0000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [6, 9, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1003000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1003000001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_1007000001000,
     True.intro⟩

public theorem win_201028_9000000008040 : Winning 29 0x201028 0x9000000008040 :=
  nodePacked 22 0 false
    [(0xd0004900005, .force 37 53 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))),
    (0xff0f05ff30f6f92, .force 60 41 (.force 23 20 (.force 63 43 (.force 62 61 (.fork 42 0 2))))),
    (0x3000020000000000, .force 37 53 (.force 20 23 (.force 52 7 (.force 4 36 (.force 0 8 (.force 2 1 (.fork 42 62 63))))))),
    (0xc000000000000000, .force 20 23 (.force 60 41 (.force 0 40 (.force 1 2 (.force 4 8 (.force 52 36 (.fork 37 7 53)))))))]
    [27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_9000008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_9002000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_9008000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_b000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_d000000008040,
     True.intro⟩

public theorem win_201028_9000000008200 : Winning 29 0x201028 0x9000000008200 :=
  nodePacked 41 0 false
    [(0xbd09d5dd79d4dd5, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.fork 60 22 62)))))),
    (0x6000000000000002, .force 60 22 (.force 44 28 (.force 38 35 (.force 4 55 (.force 0 8 (.force 40 20 (.fork 42 43 63))))))),
    (0x8420600220022000, .force 1 61 (.force 0 2 (.force 4 8 (.force 60 22 (.force 44 28 (.fork 38 35 55)))))),
    (0x1000000000400000, .force 37 53 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40084200080,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40004200081,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40004210080,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40004200480,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_400040004200080,
     True.intro⟩

public theorem win_201028_9000008008000 : Winning 29 0x201028 0x9000008008000 :=
  nodePacked 39 0 false
    [(0x7b50ff0ff7df6d07, .force 37 53 (.force 6 9 (.force 4 7 (.fork 38 36 55)))),
    (0x4a0005000000090, .force 9 6 (.force 1 13 (.force 0 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))))),
    (0x240, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 46 29 (.fork 42 0 34))))))),
    (0x8000000000000000, .force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 37 36 53)))))))]
    [37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1001020000040008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1101000000040008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1011000000040008,
     True.intro⟩

public theorem win_201028_9002000008000 : Winning 29 0x201028 0x9002000008000 :=
  nodePacked 26 0 false
    [(0x111, .force 9 6 (.force 16 31 (.force 1 13 (.force 41 61 (.force 60 22 (.force 28 44 (.force 24 20 (.fork 25 27 57)))))))),
    (0x2100220022006c06, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.fork 0 8 42))))))),
    (0xdef0dd5fd1df0080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))]
    [6, 9, 27, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_9004000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_9004000001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_9004001001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_9005000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_d004000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2408041_b004000001000,
     True.intro⟩

public theorem win_201028_9008000008000 : Winning 29 0x201028 0x9008000008000 :=
  nodePacked 27 0 false
    [(0xc000000000c00001, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 26 24 (.force 11 56 (.force 8 10 (.fork 59 42 43)))))))),
    (0x4002002, .force 37 53 (.force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55)))))))),
    (0x8800c0000004d94, .force 9 6 (.force 1 13 (.force 41 61 (.force 22 60 (.force 23 20 (.force 19 31 (.fork 25 28 57))))))),
    (0x3770f35ff31f0000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 63 42 (.force 43 23 (.fork 11 10 59)))))))]
    [6, 9, 37, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_9001000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_9001000001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_9005000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_d001000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_b001000001000,
     True.intro⟩

public theorem win_201028_a000000008040 : Winning 29 0x201028 0xa000000008040 :=
  nodePacked 22 0 false
    [(0x6ff0a037c5056f97, .force 60 41 (.force 28 44 (.force 25 19 (.force 23 20 (.force 63 43 (.fork 29 17 46)))))),
    (0x10005b48320a0000, .force 20 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 0 8 (.force 42 63 (.fork 2 1 62))))))),
    (0x8000040000900000, .force 37 53 (.force 52 7 (.force 60 41 (.force 28 44 (.force 19 25 (.force 48 56 (.force 18 33 (.force 26 30 (.fork 16 17 31)))))))))]
    [27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_a000008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_a008000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_b000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601028_e000000008040,
     True.intro⟩

public theorem win_201028_a000000008200 : Winning 29 0x201028 0xa000000008200 :=
  nodePacked 41 0 false
    [(0xc0000c0000000007, .force 37 53 (.force 22 60 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))),
    (0xdd0f17ff70f6dd0, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x1000000000100000, .force 1 61 (.force 0 2 (.force 63 42 (.force 23 43 (.force 4 8 (.force 7 6 (.fork 55 38 39))))))),
    (0x400000, .force 1 61 (.force 0 2 (.force 8 4 (.force 42 63 (.force 59 25 (.force 40 43 (.force 56 24 (.force 26 11 (.fork 58 10 57))))))))),
    (0x2220000000800000, .force 60 22 (.force 44 28 (.force 38 35 (.force 4 55 (.force 0 8 (.force 40 20 (.fork 42 43 63)))))))]
    [27, 39, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_84200480,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_4210480,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_40004200480,
     transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_2000401018_400000004200480,
     True.intro⟩

public theorem win_201028_a000008008000 : Winning 29 0x201028 0xa000008008000 :=
  nodePacked 39 0 false
    [(0xdd50ff0ff7df6d07, .force 6 9 (.force 4 7 (.force 37 53 (.fork 38 36 55)))),
    (0x2a0005000000090, .force 9 6 (.force 1 13 (.force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))),
    (0x240, .force 37 53 (.force 38 36 (.force 55 4 (.force 23 7 (.force 63 43 (.force 46 29 (.fork 42 0 34))))))),
    (0x2000002000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 38 55 (.force 22 54 (.fork 42 62 63)))))))]
    [48, 50] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_1101000000040008,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202008201_111000000040008,
     True.intro⟩

public theorem win_201028_a008000008000 : Winning 29 0x201028 0xa008000008000 :=
  nodePacked 27 0 false
    [(0x8880840000000511, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 53 37 (.force 26 24 (.force 31 16 (.force 23 19 (.fork 22 20 60))))))))),
    (0x77307037f50f6006, .force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55))))))),
    (0x40094800d00880, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 42 63 (.force 41 61 (.fork 25 57 59))))))),
    (0x20002000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 42 63 (.force 22 62 (.fork 38 54 55)))))))]
    [6, 9, 48, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_5001000001020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_5001000001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_d001000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1408041_7001000001000,
     True.intro⟩

public theorem win_201028_b000000008000 : Winning 29 0x201028 0xb000000008000 :=
  nodePacked 50 0 false
    [(0x2000040000000407, .force 6 9 (.force 4 7 (.force 38 55 (.force 22 54 (.force 26 14 (.force 30 18 (.force 60 41 (.force 28 44 (.fork 31 16 29))))))))),
    (0xff0f05ff10f0990, .force 9 6 (.force 1 13 (.force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))),
    (0x50000b0006506000, .force 37 53 (.force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 34 18 (.force 38 55 (.fork 42 46 63)))))))),
    (0x8000000000800000, .force 6 9 (.force 4 7 (.force 0 8 (.force 1 2 (.force 41 61 (.force 60 22 (.force 44 28 (.fork 38 35 55))))))))]
    [6, 9, 27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201000_222000410000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201000_222080400000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201000_222000400080,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201000_1000222000400000,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_214201000_10222000400000,
     True.intro⟩

public theorem win_201028_d000000008000 : Winning 29 0x201028 0xd000000008000 :=
  nodePacked 49 0 false
    [(0xddd0fd5ff3df4d95, .force 9 6 (.force 1 13 (.force 61 41 (.fork 53 37 57)))),
    (0x2020000000002002, .force 6 9 (.force 4 7 (.force 0 8 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 38 54 55))))))),
    (0x200020004000240, .force 37 53 (.force 25 13 (.force 17 29 (.force 1 33 (.force 0 2 (.force 8 4 (.fork 42 59 63)))))))]
    [27, 37, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202410001_222004000800,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202410001_1222004000000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_202410001_100222004000000,
     True.intro⟩

public theorem win_201028_e000000008000 : Winning 29 0x201028 0xe000000008000 :=
  nodePacked 48 0 false
    [(0xc420842106002407, .force 36 24 (.force 6 9 (.force 4 7 (.force 20 52 (.force 22 23 (.fork 38 54 55)))))),
    (0x3b907b5ef1df4990, .force 9 6 (.force 53 37 (.force 63 58 (.force 0 42 (.fork 1 2 13))))),
    (0x40000000000240, .force 36 24 (.force 33 18 (.force 37 53 (.force 41 45 (.force 60 22 (.force 44 28 (.fork 38 35 39)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400003_40124000000040,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002400003_20044040800,
     True.intro⟩

public theorem win_201028_8000000004000041 : Winning 29 0x201028 0x8000000004000041 :=
  nodePacked 41 1 false
    [(0x3000000000022002, .force 37 53 (.force 33 45 (.force 48 18 (.force 36 24 (.force 38 39 (.force 35 44 (.fork 51 19 25))))))),
    (0x9dcddddf9ddcd94, .force 37 53 (.force 33 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))),
    (0x200000002000200, .force 61 1 (.force 37 53 (.force 45 33 (.force 13 29 (.force 60 22 (.fork 15 14 30)))))),
    (0x4423202200000000, .force 60 22 (.force 44 28 (.force 38 35 (.force 1 61 (.force 25 51 (.fork 9 13 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002008002 : Winning 29 0x201088 0x4002008002 :=
  nodePacked 22 0 false
    [(0xff0fff9ffd9f6d05, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xf0002000000250, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x20, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002008010 : Winning 29 0x201088 0x4002008010 :=
  nodePacked 22 0 false
    [(0xcf0ffd8ffd8f4d05, .force 9 6 (.force 37 52 (.force 5 53 (.force 1 13 (.fork 41 60 61))))),
    (0x202, .force 23 20 (.force 63 43 (.force 42 0 (.force 62 2 (.fork 60 41 61))))),
    (0x20f0003000002060, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x100000, .force 9 6 (.force 41 60 (.force 1 61 (.force 5 13 (.fork 37 52 53))))),
    (0x1000020000000000, .force 9 6 (.force 37 52 (.force 5 53 (.force 1 13 (.force 0 2 (.force 63 42 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002008020 : Winning 29 0x201088 0x4002008020 :=
  nodePacked 0 1 false
    [(0x2000000000000002, .force 8 4 (.force 63 42 (.force 23 43 (.force 20 22 (.force 39 55 (.force 40 60 (.force 24 56 (.force 48 36 (.fork 16 28 32))))))))),
    (0x4000000000000004, .force 9 6 (.force 63 42 (.force 23 43 (.force 22 20 (.force 37 52 (.force 41 60 (.force 45 33 (.force 61 1 (.fork 29 13 46))))))))),
    (0xfff70bf7d8f6f50, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x100000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 22 28))))))))),
    (0x400000, .force 1 2 (.force 8 4 (.force 41 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x840080000000, .force 1 2 (.force 6 9 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 37 (.fork 4 8 36))))))),
    (0xb0000000000, .force 2 1 (.force 4 8 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 52 36 37)))))),
    (0x1000000000000000, .force 63 42 (.force 23 43 (.force 2 1 (.force 8 4 (.force 55 39 (.force 51 59 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 6 9 (.force 41 61 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002008040 : Winning 29 0x201088 0x4002008040 :=
  nodePacked 22 0 false
    [(0xa0002d0040000007, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 41 56))))),
    (0x4fffd0bfbd0f6f30, .force 23 20 (.force 41 60 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x900000, .force 37 52 (.force 53 5 (.force 41 60 (.force 1 61 (.force 0 2 (.force 63 42 (.force 48 58 (.fork 33 18 45)))))))),
    (0x20000000000, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.force 60 56 (.force 40 0 (.fork 44 28 32))))))),
    (0x1000000000000000, .force 23 20 (.force 37 52 (.force 53 5 (.force 63 43 (.force 0 42 (.force 1 2 (.force 41 61 (.force 48 58 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002008200 : Winning 29 0x201088 0x4002008200 :=
  nodePacked 41 0 false
    [(0x1, .force 22 60 (.force 37 52 (.force 5 53 (.force 6 4 (.force 45 33 (.force 61 1 (.force 29 13 (.force 63 46 (.fork 23 20 43))))))))),
    (0x2000000000000006, .force 22 60 (.force 37 52 (.force 5 53 (.force 4 6 (.force 23 20 (.force 63 43 (.fork 0 8 42))))))),
    (0xfff70bf7d8f6d70, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xc000890080100000, .force 1 61 (.force 0 2 (.force 4 8 (.force 5 6 (.force 37 53 (.fork 22 52 60)))))),
    (0x400000, .force 1 61 (.force 0 2 (.force 8 4 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))))),
    (0x40000000000, .force 1 61 (.force 0 2 (.force 22 60 (.force 37 52 (.force 5 53 (.fork 4 6 8)))))),
    (0x1000000000000000, .force 1 61 (.force 0 2 (.force 4 8 (.force 5 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 63 42 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_4002108000 : Winning 29 0x201088 0x4002108000 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 23 43 (.force 6 9 (.force 5 4 (.force 53 37 (.force 48 58 (.force 55 39 (.force 36 24 (.force 52 54 (.force 60 56 (.force 41 22 (.fork 61 1 62))))))))))),
    (0x75ffb9bbfdcf6c06, .force 6 9 (.force 0 42 (.fork 4 5 8))),
    (0xa00400400000310, .force 43 23 (.force 42 0 (.force 41 40 (.force 60 22 (.fork 61 1 62))))),
    (0x20000000020, .force 0 42 (.force 43 23 (.force 9 6 (.force 8 4 (.force 11 10 (.force 59 27 (.force 51 55 (.force 29 46 (.force 34 17 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))))),
    (0x40, .force 23 43 (.force 0 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 37 52 (.force 53 5 (.force 48 58 (.fork 33 18 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_24002008000 : Winning 29 0x201088 0x24002008000 :=
  nodePacked 0 1 false
    [(0xf5ffe9b7fddf6c06, .force 4 8 (.fork 6 5 9)),
    (0x70, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 37 (.force 60 40 (.force 48 56 (.force 16 32 (.fork 24 28 36))))))))),
    (0x800000000000100, .force 2 1 (.force 42 63 (.force 22 62 (.force 37 52 (.force 5 53 (.fork 6 4 9)))))),
    (0x200040000000000, .force 9 6 (.force 1 2 (.force 5 13 (.force 37 53 (.force 22 52 (.force 20 23 (.force 40 60 (.force 8 4 (.force 24 56 (.force 48 36 (.fork 16 28 32)))))))))))]
    [9, 35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24002008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_24802008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_124002008000,
     True.intro⟩

public theorem win_201088_44002008000 : Winning 29 0x201088 0x44002008000 :=
  nodePacked 22 0 false
    [(0xf70fbb9bfd9f6c07, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0x10, .force 9 6 (.force 37 52 (.force 5 53 (.force 1 13 (.fork 41 60 61))))),
    (0xe0000000000260, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 41 56))))),
    (0x10002000000000, .force 6 9 (.force 41 60 (.force 1 61 (.force 0 2 (.fork 4 5 8)))))]
    [8, 34, 46, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601088_44002008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601088_44402008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601088_444002008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_601088_800044002008000,
     True.intro⟩

public theorem win_201088_8004002000040 : Winning 29 0x201088 0x8004002000040 :=
  nodePacked 22 0 false
    [(0xa2400d0000900007, .force 15 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45))))),
    (0x4db7f0bffd0fef30, .force 23 20 (.force 41 60 (.force 1 61 (.force 63 43 (.fork 0 2 42))))),
    (0x1000020000000000, .force 20 23 (.force 37 52 (.force 5 53 (.force 15 11 (.force 0 10 (.force 2 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_8004002000200 : Winning 29 0x201088 0x8004002000200 :=
  nodePacked 41 0 false
    [(0xe8800d0000100007, .force 22 60 (.force 37 52 (.force 33 45 (.force 48 18 (.fork 15 11 26))))),
    (0x777f0bffd8fed70, .force 1 61 (.force 0 2 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x1000000000400000, .force 15 11 (.force 13 14 (.force 61 1 (.force 29 45 (.force 63 46 (.force 43 23 (.fork 42 0 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_200004002008000 : Winning 29 0x201088 0x200004002008000 :=
  nodePacked 41 0 false
    [(0x2002000000000107, .force 6 9 (.force 5 4 (.force 22 60 (.fork 37 52 53)))),
    (0x20000000000270, .force 22 60 (.force 23 20 (.force 63 43 (.force 0 42 (.fork 1 2 61))))),
    (0xddddfdbffddf6c00, .force 1 61 (.force 6 9 (.force 4 5 (.fork 0 2 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201088_1000000000408001 : Winning 29 0x201088 0x1000000000408001 :=
  nodePacked 5 1 false
    [(0xefffdeffbf8f6d06, .fork 6 4 9),
    (0x10, .force 9 6 (.force 1 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 38 59))))))))),
    (0x200, .force 4 6 (.force 37 53 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 13 (.force 33 1 (.force 48 18 (.fork 36 24 39)))))))))]
    [6, 20, 30, 40, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000000000408041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000000000508001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000000040408001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000010000408001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000200000408001,
     True.intro⟩

public theorem win_201088_1000000000408002 : Winning 29 0x201088 0x1000000000408002 :=
  nodePacked 63 0 false
    [(0x4000040000002375, .force 29 46 (.force 23 43 (.force 25 17 (.force 55 39 (.fork 51 38 59))))),
    (0x2fffdbffbf9f4c00, .force 6 9 (.force 0 42 (.fork 4 5 8)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_284208000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_204218000,
     True.intro⟩

public theorem win_201088_1000000000408010 : Winning 29 0x201088 0x1000000000408010 :=
  nodePacked 63 0 false
    [(0x677717379d1d6f67, .force 29 46 (.force 23 43 (.force 25 17 (.force 55 39 (.fork 51 38 59))))),
    (0x20000, .force 46 29 (.force 23 43 (.force 55 39 (.force 51 59 (.force 38 25 (.fork 42 0 34)))))),
    (0x888800800000, .force 29 46 (.force 25 17 (.force 51 38 (.force 59 55 (.fork 42 0 8))))),
    (0x2000000, .force 23 43 (.force 39 55 (.force 46 29 (.force 9 6 (.force 42 0 (.force 38 34 (.force 37 36 (.force 5 53 (.force 47 32 (.force 1 13 (.force 41 61 (.fork 45 33 44)))))))))))),
    (0x404020000000, .force 23 43 (.force 55 39 (.force 51 59 (.force 35 19 (.force 0 42 (.force 34 17 (.force 33 32 (.force 2 1 (.fork 18 48 50))))))))),
    (0x880000000000000, .force 43 23 (.force 9 6 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 42 0 40))))))]
    [30, 45, 51] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_84208200,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_4218200,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_4004208200,
     True.intro⟩

public theorem win_201088_1000000000408020 : Winning 29 0x201088 0x1000000000408020 :=
  nodePacked 0 1 false
    [(0x277fd03fbd1f6e42, .force 4 8 (.force 63 42 (.force 23 43 (.fork 55 38 39)))),
    (0x4800030002000004, .force 4 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))),
    (0x80088000800110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.fork 1 2 61)))))),
    (0x4000000000, .force 1 2 (.force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))),
    (0x8000000000000000, .force 1 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [30, 42, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000000040408020,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010c9_1000040000408220),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201089_1000200000408020,
     True.intro⟩

public theorem win_201088_1000000000408040 : Winning 29 0x201088 0x1000000000408040 :=
  nodePacked 38 0 false
    [(0x6777d73fad176f27, .force 55 4 (.force 23 39 (.force 51 25 (.fork 63 43 59)))),
    (0x10, .force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 39 55 (.force 37 36 (.force 13 49 (.force 5 53 (.force 1 9 (.fork 61 41 45)))))))))),
    (0x800000012080000, .force 55 4 (.force 23 39 (.force 63 43 (.force 46 29 (.fork 42 0 34))))),
    (0x8000088000800000, .force 4 55 (.force 0 8 (.force 1 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))]
    [30, 45, 51, 55] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401018_8004400000041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2000401018_8004000020041,
     moveForcesPacked 55 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 39 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_200040122a_2000420a0c0)),
     moveForcesPacked 51 25 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 19 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004448041_1024040000488)),
     True.intro⟩

public theorem win_201088_1000000000408100 : Winning 29 0x201088 0x1000000000408100 :=
  nodePacked 5 0 false
    [(0xefffdfffbf9f6c07, .fork 6 4 9),
    (0x10, .force 9 6 (.force 1 13 (.force 0 2 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x200, .force 4 6 (.force 37 53 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 13 (.force 33 1 (.force 48 18 (.fork 36 24 39)))))))))]
    [6, 30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000000000408140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000000040408100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2010a8_1000200000408100,
     True.intro⟩

public theorem win_201088_1000000000408200 : Winning 29 0x201088 0x1000000000408200 :=
  nodePacked 25 0 false
    [(0x677717379d1d6d77, .force 29 17 (.force 63 46 (.force 23 43 (.force 55 39 (.fork 51 38 59))))),
    (0x20020000, .force 38 51 (.force 4 55 (.force 0 8 (.force 1 2 (.force 5 6 (.force 37 53 (.force 41 61 (.force 44 35 (.force 45 33 (.force 46 47 (.fork 42 34 63))))))))))),
    (0x80488800800000, .force 17 29 (.force 51 38 (.force 0 34 (.force 42 63 (.fork 8 4 59))))),
    (0x4000000000, .force 29 17 (.force 63 46 (.force 23 43 (.force 42 0 (.force 59 8 (.fork 55 39 51)))))),
    (0x808800000000000, .force 29 17 (.force 63 46 (.force 23 43 (.force 0 42 (.force 4 8 (.fork 55 38 39)))))),
    (0x8000000000000000, .force 17 29 (.force 51 38 (.force 0 34 (.force 1 2 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_603008_800000a008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_603008_8008002008040,
     True.intro⟩

public theorem win_201088_100000000040a000 : Winning 29 0x201088 0x100000000040a000 :=
  nodePacked 63 0 false
    [(0x4000040000000377, .force 29 46 (.force 23 43 (.force 25 17 (.force 55 39 (.fork 51 38 59))))),
    (0x2fffdbffbf9f4c00, .force 6 9 (.force 0 42 (.fork 4 5 8)))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_84228000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_4238000,
     True.intro⟩

public theorem win_201088_1000000040408000 : Winning 29 0x201088 0x1000000040408000 :=
  nodePacked 45 0 false
    [(0x40000000d01, .force 6 9 (.force 5 4 (.force 37 53 (.force 41 33 (.force 61 1 (.force 29 13 (.force 63 46 (.force 23 43 (.force 39 55 (.force 38 36 (.fork 25 17 51))))))))))),
    (0x6f77d30fb31b4004, .force 6 9 (.force 4 5 (.force 0 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x8808f008800000, .force 6 9 (.force 4 5 (.force 0 8 (.force 1 2 (.force 61 41 (.force 29 13 (.fork 63 42 46))))))),
    (0x8000000000000000, .force 6 9 (.force 4 5 (.force 0 8 (.force 1 2 (.force 38 55 (.force 61 41 (.force 29 13 (.fork 25 17 51))))))))]
    [1, 4, 5, 6, 9, 13, 18, 26] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004042008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004040108,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004040208,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004040408,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004040028,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_100000404000a,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000044040008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202008801_1000004440008,
     True.intro⟩

public theorem win_201088_1000004002008000 : Winning 29 0x201088 0x1000004002008000 :=
  nodePacked 63 0 false
    [(0x1, .force 23 43 (.force 6 9 (.force 5 4 (.force 37 53 (.fork 22 20 52))))),
    (0x200060000002102, .force 23 43 (.force 22 20 (.force 37 52 (.force 5 53 (.fork 6 4 9))))),
    (0x6dffd9bfbddf4c04, .force 6 9 (.force 4 5 (.fork 0 8 42))),
    (0x10, .force 23 43 (.force 22 20 (.force 0 42 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 37 52 53))))))),
    (0x260, .force 0 42 (.force 23 43 (.force 2 1 (.force 8 4 (.force 55 39 (.force 51 59 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_8000084201000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_8000004211000,
     True.intro⟩

public theorem win_201088_1000200000408000 : Winning 29 0x201088 0x1000200000408000 :=
  nodePacked 30 0 false
    [(0x6f77d30fb71f4004, .force 6 9 (.force 4 5 (.force 0 8 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x40000000900, .force 6 9 (.force 4 5 (.force 38 55 (.force 25 51 (.force 29 17 (.force 31 28 (.force 26 16 (.force 14 50 (.fork 46 62 63))))))))),
    (0x8808f008800000, .force 6 9 (.force 4 5 (.force 0 8 (.force 63 42 (.force 46 29 (.force 14 62 (.fork 2 1 10))))))),
    (0x8000000000000000, .force 6 9 (.force 4 5 (.force 38 55 (.force 51 25 (.force 19 35 (.force 0 8 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))]
    [0, 1, 4, 5, 6, 9, 10, 13] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001008,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001004,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_140c001_1001004001010,
     True.intro⟩

public theorem win_201088_1080000000408000 : Winning 29 0x201088 0x1080000000408000 :=
  nodePacked 63 0 false
    [(0x103, .force 23 43 (.force 6 9 (.force 5 4 (.force 53 37 (.force 29 46 (.force 48 58 (.force 25 17 (.force 51 38 (.force 19 35 (.force 27 31 (.fork 24 26 36))))))))))),
    (0x6f7fdbffbf9f4c04, .force 6 9 (.force 4 5 (.fork 0 8 42))),
    (0x2270, .force 23 43 (.force 29 46 (.force 17 25 (.force 0 42 (.force 34 51 (.force 2 1 (.force 18 50 (.force 48 33 (.fork 16 19 32))))))))),
    (0x40000000000, .force 6 9 (.force 5 4 (.force 53 37 (.force 29 46 (.force 17 25 (.force 48 58 (.force 33 18 (.force 49 1 (.force 51 50 (.force 34 0 (.fork 35 19 32)))))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_84208040,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400028_4218040,
     True.intro⟩

public theorem win_201088_2000004002008000 : Winning 29 0x201088 0x2000004002008000 :=
  nodePacked 22 0 false
    [(0xdd0dff9ffd9f6d07, .force 37 52 (.force 5 53 (.fork 6 4 9))),
    (0xf2002000000070, .force 20 23 (.force 60 41 (.force 0 40 (.force 2 1 (.fork 42 62 63))))),
    (0x200000000000200, .force 20 23 (.force 52 37 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201408_8000002000000021 : Winning 29 0x201408 0x8000002000000021 :=
  nodePacked 22 1 false
    [(0x40000000002242, .force 20 23 (.force 60 41 (.force 28 44 (.force 16 24 (.force 26 31 (.force 18 30 (.fork 19 17 25))))))),
    (0x6db5ed97fd97c994, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x20a120802080000, .force 6 9 (.force 14 2 (.force 23 20 (.force 38 54 (.force 55 4 (.force 7 39 (.fork 15 11 13))))))),
    (0x4000000000, .force 6 9 (.force 2 14 (.force 20 23 (.force 42 62 (.force 26 58 (.force 16 31 (.force 28 24 (.fork 60 41 44)))))))),
    (0x1000000000000000, .force 6 9 (.force 14 2 (.force 13 15 (.force 38 54 (.force 26 50 (.force 31 16 (.force 51 25 (.force 19 35 (.fork 23 20 27)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
