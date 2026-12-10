module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_204600003_e2000020004 : Winning 27 0x204600003 0xe2000020004 :=
  nodePacked 40 3 false
    [(0xefff70dcfb0dfff8, .fork 20 23 60),
    (0x1000000000900000, .force 16 31 (.force 18 30 (.fork 48 3 32)))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406200011_446100100100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1406200011_c46000100100,
     True.intro⟩

public theorem win_204600003_862000020004 : Winning 27 0x204600003 0x862000020004 :=
  nodePacked 32 3 false
    [(0xfffe70dc7b9cfff8, .fork 16 31 48),
    (0x10000, .force 18 30 (.force 20 23 (.force 40 60 (.force 36 44 (.force 4 52 (.force 12 8 (.fork 48 3 24))))))),
    (0x80000000, .force 18 30 (.force 20 23 (.force 40 60 (.force 36 44 (.force 4 52 (.force 12 8 (.fork 48 3 16))))))),
    (0x1000000000000, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304600003_872000020004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304600003_8e2000020004,
     True.intro⟩

public theorem win_204600044_1000041041008 : Winning 27 0x204600044 0x1000041041008 :=
  nodePacked 36 0 false
    [(0xbbfebbedba9babb3, .force 42 62 (.fork 10 14 58)),
    (0x4400440000004400, .force 38 54 (.force 4 55 (.fork 20 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204600044_1001040041008 : Winning 27 0x204600044 0x1001040041008 :=
  nodePacked 24 0 false
    [(0xffbaffadba9babb3, .force 14 10 (.fork 38 50 54)),
    (0x44004000004400, .force 16 31 (.fork 20 23 28))]
    [] (by decide +kernel)
    True.intro

public theorem win_204601020_1000222000010008 : Winning 27 0x204601020 0x1000222000010008 :=
  nodePacked 0 1 false
    [(0xbffd1ddbb1e6bd6, .force 42 63 (.fork 10 15 58)),
    (0xe4000c0000808400, .force 30 18 (.force 4 8 (.force 38 55 (.fork 6 7 54)))),
    (0x40000000, .force 15 10 (.force 4 8 (.force 38 55 (.fork 14 13 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204601020_1000222000080008 : Winning 27 0x204601020 0x1000222000080008 :=
  nodePacked 38 0 false
    [(0xef37dd95bb976f07, .force 4 55 (.fork 6 7 54)),
    (0x800000000080d0, .force 30 18 (.force 14 50 (.force 46 62 (.force 63 29 (.fork 42 0 34))))),
    (0x40000800000000, .force 51 25 (.force 4 55 (.force 0 8 (.force 14 50 (.fork 15 10 13)))))]
    [30, 51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2402608040_8000444020010001,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2402608040_8001444000010001,
     True.intro⟩

public theorem win_204601020_1000222000100008 : Winning 27 0x204601020 0x1000222000100008 :=
  nodePacked 0 1 false
    [(0x6fff59dd6a8e6bd6, .force 15 10 (.force 31 16 (.fork 63 42 47))),
    (0x8000840091018400, .force 30 18 (.force 4 8 (.force 38 55 (.fork 6 7 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204601020_1000222010000008 : Winning 27 0x204601020 0x1000222010000008 :=
  nodePacked 15 0 false
    [(0x8000840081110401, .force 14 13 (.force 38 50 (.force 4 55 (.fork 6 7 54)))),
    (0x6fff59dd6a8e6bd6, .force 0 10 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204601020_1000222040000008 : Winning 27 0x204601020 0x1000222040000008 :=
  nodePacked 15 0 false
    [(0x8000840080010401, .force 14 13 (.force 38 50 (.force 4 55 (.fork 6 7 54)))),
    (0x6fff59dd3b9e6bd6, .force 0 10 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_204601020_1000222080000008 : Winning 27 0x204601020 0x1000222080000008 :=
  nodePacked 0 1 false
    [(0xbff51dd3b1f6bd6, .force 42 63 (.fork 10 15 58)),
    (0xe4008c0000808400, .force 30 18 (.force 4 8 (.force 38 55 (.fork 6 7 54)))),
    (0x40000000, .force 15 10 (.force 4 8 (.force 6 7 (.fork 38 54 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204640001_62140020000 : Winning 27 0x204640001 0x62140020000 :=
  nodePacked 47 1 false
    [(0x7ffe70dc2a087ff6, .force 3 48 (.force 23 20 (.force 31 16 (.fork 63 15 43)))),
    (0x8000000091918000, .force 3 48 (.force 2 1 (.force 50 34 (.force 38 14 (.force 6 54 (.force 4 55 (.fork 12 8 9))))))),
    (0x1000000000000, .force 23 20 (.force 31 16 (.force 15 63 (.force 10 5 (.force 27 19 (.force 24 25 (.force 39 51 (.force 55 7 (.force 38 4 (.force 6 54 (.fork 14 2 50)))))))))))]
    [3, 40, 43] (by decide +kernel)
    ⟨moveForcesPacked 31 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 15 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10802781008_8164011800001)),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10802701000_564001800000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_10802701000_164401800000,
     True.intro⟩

public theorem win_204640001_72040020000 : Winning 27 0x204640001 0x72040020000 :=
  nodePacked 43 1 false
    [(0xfffe70dc3b98fff6, .force 48 3 (.fork 16 31 32)),
    (0x8, .force 16 31 (.force 32 48 (.force 35 34 (.force 23 20 (.force 39 47 (.force 55 7 (.force 38 4 (.force 6 54 (.force 14 50 (.force 10 2 (.force 15 5 (.force 51 27 (.fork 12 13 25))))))))))))),
    (0x80010000, .force 3 48 (.fork 23 20 63)),
    (0x1000000000000, .force 23 20 (.force 3 63 (.force 2 1 (.force 34 50 (.force 31 16 (.force 19 27 (.fork 35 32 51)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2402201420_20444004004200,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2402201420_24444004000200,
     True.intro⟩

public theorem win_204640001_e2040020000 : Winning 27 0x204640001 0xe2040020000 :=
  nodePacked 40 1 false
    [(0xefff70dcbb09fffe, .fork 20 23 60),
    (0x1000000000900000, .force 16 31 (.fork 48 3 32))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1407200001_446108100000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1407200001_c46008100000,
     True.intro⟩

public theorem win_204640001_862040020000 : Winning 27 0x204640001 0x862040020000 :=
  nodePacked 32 1 false
    [(0xfffe70dc3b98fffe, .fork 16 31 48),
    (0x1000080010000, .force 20 23 (.force 34 35 (.force 40 60 (.force 50 2 (.force 36 44 (.force 38 14 (.fork 4 52 55)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304640001_872040020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_304640001_8e2040020000,
     True.intro⟩

public theorem win_204640001_1062040020000 : Winning 27 0x204640001 0x1062040020000 :=
  nodePacked 12 1 false
    [(0xeffe60dc2200effe, .force 20 23 (.force 16 31 (.force 28 24 (.fork 60 40 44)))),
    (0x1000100099990000, .force 4 8 (.force 38 55 (.force 6 54 (.force 3 9 (.force 2 1 (.fork 14 10 50))))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204641001_1062140020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204641001_1072040020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204641001_10e2040020000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204641001_1862040020000,
     True.intro⟩

public theorem win_204680040_1000001041208 : Winning 27 0x204680040 0x1000001041208 :=
  nodePacked 36 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 27)),
    (0x98910000, .force 38 54 (.force 4 55 (.force 7 5 (.fork 37 39 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680040_1001000041208 : Winning 27 0x204680040 0x1001000041208 :=
  nodePacked 24 0 false
    [(0xfffeffede093edb7, .fork 25 27 28),
    (0xa000000, .force 16 31 (.fork 20 23 28)),
    (0x10000000, .force 23 20 (.fork 27 25 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680200_1000001041048 : Winning 27 0x204680200 0x1000001041048 :=
  nodePacked 36 0 false
    [(0xfffeffed6202edb7, .force 23 20 (.fork 31 16 27)),
    (0x90010000, .force 20 23 (.force 52 4 (.force 37 7 (.force 5 53 (.force 1 13 (.fork 41 45 61)))))),
    (0x8900000, .force 16 31 (.force 25 28 (.force 41 57 (.force 1 61 (.fork 17 29 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204680200_1001000041048 : Winning 27 0x204680200 0x1001000041048 :=
  nodePacked 24 0 false
    [(0xfffeffede093edb7, .fork 25 27 28),
    (0xa000000, .force 16 31 (.fork 20 23 28)),
    (0x10000000, .force 31 16 (.fork 27 23 25))]
    [] (by decide +kernel)
    True.intro

public theorem win_204681000_1001011040008 : Winning 27 0x204681000 0x1001011040008 :=
  nodePacked 38 0 false
    [(0x7b0eff0dea02ef07, .force 55 4 (.force 54 6 (.force 52 53 (.force 7 37 (.fork 23 20 39))))),
    (0x84f00080008000f0, .force 25 51 (.force 17 29 (.force 49 1 (.force 13 37 (.fork 14 15 50))))),
    (0x2000010000, .force 20 23 (.force 4 55 (.force 0 8 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0x100000, .force 16 31 (.force 14 50 (.force 15 13 (.force 4 55 (.force 0 8 (.force 5 10 (.fork 6 7 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_204800029_2000740080 : Winning 27 0x204800029 0x2000740080 :=
  nodePacked 52 1 false
    [(0x4006000400007056, .force 10 15 (.force 43 63 (.force 42 58 (.force 41 40 (.force 11 56 (.force 8 9 (.fork 59 25 27))))))),
    (0x2000b00, .force 2 1 (.force 10 15 (.force 42 58 (.force 14 6 (.force 38 50 (.force 34 46 (.force 35 32 (.fork 51 17 19)))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 43 63 (.force 12 6 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.fork 41 40 57))))))))),
    (0xbfe9fbd9f90b0000, .force 1 2 (.force 10 15 (.force 9 13 (.force 8 11 (.fork 12 4 6)))))]
    [10, 42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2080140409_204e10020,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_208014040b_20004e10024),
     True.intro⟩

public theorem win_204800029_10002000740000 : Winning 27 0x204800029 0x10002000740000 :=
  nodePacked 7 1 false
    [(0xffefffcdfb0b7346, .fork 15 10 11),
    (0x8c00, .force 1 2 (.force 9 13 (.fork 6 4 12))),
    (0x1000000000, .force 4 6 (.fork 15 10 11))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2048000a9_10002000740010,
     True.intro⟩

public theorem win_204a08080_222008400008 : Winning 27 0x204a08080 0x222008400008 :=
  nodePacked 60 0 false
    [(0x67730114711e0767, .force 31 16 (.force 63 47 (.force 55 39 (.force 38 4 (.force 51 59 (.force 14 50 (.fork 12 13 25))))))),
    (0x4000002007010, .force 55 39 (.force 31 16 (.force 63 47 (.force 59 51 (.force 42 0 (.force 58 10 (.force 48 53 (.fork 56 52 57)))))))),
    (0x8800cc0100000800, .force 31 16 (.force 55 39 (.force 38 4 (.force 14 50 (.force 12 13 (.force 25 51 (.force 29 17 (.fork 28 30 44)))))))),
    (0x10000, .force 55 39 (.force 38 4 (.force 14 50 (.force 12 13 (.force 25 51 (.force 29 17 (.force 46 63 (.force 30 62 (.fork 28 31 44))))))))),
    (0x8000c800000000, .force 31 16 (.force 63 47 (.force 62 61 (.force 42 0 (.force 58 10 (.force 48 53 (.force 56 52 (.force 54 50 (.fork 57 51 59))))))))),
    (0x8100000000000, .force 55 39 (.force 38 4 (.force 14 50 (.force 12 13 (.force 31 16 (.force 63 47 (.force 46 29 (.force 61 62 (.fork 42 0 34)))))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_1004008203020_2007008050,
     True.intro⟩

public theorem win_204e80000_8001000080140008 : Winning 27 0x204e80000 0x8001000080140008 :=
  nodePacked 37 0 false
    [(0x7bdc7fdd08005ff5, .force 25 28 (.force 49 13 (.fork 17 1 29))),
    (0x2000073032002, .force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))),
    (0x400000000000000, .force 53 5 (.force 25 28 (.force 49 13 (.fork 17 1 29))))]
    [15, 47, 53] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004700410_1011000000808021,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004700410_1110000000808021,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004700410_1010000040808021,
     True.intro⟩

public theorem win_205009001_1000222040000008 : Winning 27 0x205009001 0x1000222040000008 :=
  nodePacked 22 1 false
    [(0xedb3dd95b0b70ff6, .force 25 27 (.force 38 51 (.fork 14 13 50))),
    (0x24c00480a086000, .force 10 5 (.force 42 58 (.force 21 63 (.force 16 31 (.fork 20 23 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_205009001_1000222040400000 : Winning 27 0x205009001 0x1000222040400000 :=
  nodePacked 3 1 false
    [(0xefeeddcdbabb6f76, .fork 48 18 36),
    (0x11001000040000, .force 7 11 (.force 4 8 (.fork 5 6 10)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_205009009_1000222040400080,
     True.intro⟩

public theorem win_205410002_100040004000d : Winning 27 0x205410002 0x100040004000d :=
  nodePacked 50 4 false
    [(0xfff2fff96a08fff0, .force 20 28 (.fork 21 23 31)),
    (0x8000010100000, .force 17 49 (.force 25 27 (.fork 21 29 31))),
    (0x80a00000, .force 25 27 (.fork 28 19 20))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_304480044_1000400070009,
     True.intro⟩

public theorem win_205410002_500000004000d : Winning 27 0x205410002 0x500000004000d :=
  nodePacked 34 4 false
    [(0xfff0fff96a0afff0, .force 20 28 (.fork 21 23 31)),
    (0x10100000, .force 25 27 (.force 21 31 (.fork 17 29 49))),
    (0x8000080a00000, .force 49 17 (.force 25 27 (.fork 28 19 20)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_304420044_10008000d0009,
     True.intro⟩

public theorem win_205680000_1001000041048 : Winning 27 0x205680000 0x1001000041048 :=
  nodePacked 9 0 false
    [(0xfffeffede093edb7, .fork 25 27 28),
    (0xa000000, .force 16 31 (.fork 20 23 28)),
    (0x10000000, .force 31 16 (.fork 27 23 25))]
    [] (by decide +kernel)
    True.intro

public theorem win_205680000_1001000041208 : Winning 27 0x205680000 0x1001000041208 :=
  nodePacked 6 0 false
    [(0xfffeffede093edb7, .fork 25 27 28),
    (0xa000000, .force 16 31 (.fork 20 23 28)),
    (0x10000000, .force 23 20 (.fork 27 25 31))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001108_222000400081 : Winning 27 0x206001108 0x222000400081 :=
  nodePacked 52 1 false
    [(0xffeeddcdf0bbee76, .force 48 18 (.fork 24 27 36)),
    (0x1001009040000, .force 42 59 (.force 10 58 (.fork 9 6 11)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001108_10222000400001 : Winning 27 0x206001108 0x10222000400001 :=
  nodePacked 7 1 false
    [(0xffeeddcdf0bbee76, .force 24 27 (.fork 48 18 36)),
    (0x1001009040000, .force 9 6 (.fork 11 10 15))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001108_1000222000400080 : Winning 27 0x206001108 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0xefeeddcdb0bb6e77, .force 48 18 (.fork 24 27 36)),
    (0x1001009040000, .force 42 59 (.force 10 58 (.fork 9 6 11)))]
    [15, 30] (by decide +kernel)
    ⟨transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1000804411200_1208124002000000,
     transportedSparse sym104 (by decide +kernel) (by decide +kernel) win_1000804411200_248124002000000,
     True.intro⟩

public theorem win_206001108_1000222000408000 : Winning 27 0x206001108 0x1000222000408000 :=
  nodePacked 30 0 false
    [(0xefeeddcdb0bb6e77, .force 48 18 (.fork 24 27 36)),
    (0x1001009040000, .force 42 59 (.force 10 58 (.fork 9 6 11)))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001108_1000222000408080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001108_1010222000408000,
     True.intro⟩

public theorem win_206001108_1000222040400000 : Winning 27 0x206001108 0x1000222040400000 :=
  nodePacked 15 0 false
    [(0xefe7dd1db0bf6e77, .force 27 24 (.fork 51 38 39)),
    (0x1800c009000000, .force 7 11 (.force 6 9 (.fork 4 0 5)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206009108_1000222040400080,
     True.intro⟩

public theorem win_206001108_1010222000400000 : Winning 27 0x206001108 0x1010222000400000 :=
  nodePacked 7 0 false
    [(0xefeeddcdb0bb6e77, .force 48 18 (.fork 24 27 36)),
    (0x1049040000, .force 15 11 (.force 6 9 (.fork 4 0 5)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001188_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001188_1011222000400000,
     True.intro⟩

public theorem win_206001120_20222000200002 : Winning 27 0x206001120 0x20222000200002 :=
  nodePacked 61 0 false
    [(0x4000000011, .force 42 59 (.force 10 58 (.force 9 11 (.force 3 6 (.force 48 18 (.fork 24 27 36)))))),
    (0xd35fd99df9df6acc, .force 0 4 (.force 42 59 (.fork 10 15 58))),
    (0xc80040000008400, .force 24 27 (.force 48 36 (.force 3 18 (.force 6 9 (.fork 4 0 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001120_2020222000200000 : Winning 27 0x206001120 0x2020222000200000 :=
  nodePacked 1 0 false
    [(0x20000000000c611, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xddddddddf9df08cc, .force 13 9 (.force 15 14 (.fork 0 4 10)))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001122_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001122_2022222000200000,
     True.intro⟩

public theorem win_206001180_10222000400008 : Winning 27 0x206001180 0x10222000400008 :=
  nodePacked 60 0 false
    [(0xeeeecccce0bfee77, .force 24 27 (.force 44 28 (.force 40 56 (.fork 36 32 48)))),
    (0x101111119000000, .force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.fork 0 4 21)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001180_1010222000400000 : Winning 27 0x206001180 0x1010222000400000 :=
  nodePacked 3 0 false
    [(0xefeeddcdb0bb6e77, .force 48 18 (.fork 24 27 36)),
    (0x1049040000, .force 15 11 (.force 6 9 (.fork 4 0 5)))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001188_1010222000408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001188_1011222000400000,
     True.intro⟩

public theorem win_206001201_1020040440008 : Winning 27 0x206001201 0x1020040440008 :=
  nodePacked 60 1 false
    [(0xe3fef9fdb9bbe0e6, .force 8 4 (.force 42 59 (.fork 10 11 58))),
    (0xc00040000000d10, .force 28 44 (.force 24 27 (.fork 20 16 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001402_2000222000200020 : Winning 27 0x206001402 0x2000222000200020 :=
  nodePacked 53 0 false
    [(0x84008d0100000001, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0x5bde50ccd0dfcbdc, .force 24 27 (.force 58 42 (.fork 48 36 63))),
    (0x1001009000000, .force 42 58 (.force 8 59 (.force 0 4 (.force 3 2 (.fork 9 6 11)))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2248280001_17450000,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_2248280001_17540000,
     True.intro⟩

public theorem win_206001402_2000222000202000 : Winning 27 0x206001402 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0x5bd79999d9dfcbdd, .force 38 51 (.force 42 58 (.fork 46 34 63))),
    (0x8400440400000000, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0x8004000000000, .force 42 58 (.force 8 59 (.force 9 11 (.force 3 6 (.fork 0 2 4)))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001402_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_226001402_2020222000202000,
     True.intro⟩

public theorem win_206001402_2000222020200000 : Winning 27 0x206001402 0x2000222020200000 :=
  nodePacked 13 0 false
    [(0xc201, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0xdfffddddd9df09dc, .force 5 9 (.fork 15 0 14))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206003402_2000222020200020,
     True.intro⟩

public theorem win_206001402_2020222000200000 : Winning 27 0x206001402 0x2020222000200000 :=
  nodePacked 5 0 false
    [(0x20000000000c201, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xddddddddf9df09dc, .force 13 9 (.fork 15 0 14))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001422_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001422_2022222000200000,
     True.intro⟩

public theorem win_206001420_20222000200002 : Winning 27 0x206001420 0x20222000200002 :=
  nodePacked 61 0 false
    [(0x8011, .force 24 27 (.force 42 58 (.force 48 36 (.force 3 18 (.force 9 6 (.fork 8 11 59)))))),
    (0x50ded9ddf9df6acc, .force 42 58 (.force 8 59 (.fork 0 4 15))),
    (0x8f01040000000100, .force 27 24 (.force 51 38 (.fork 15 0 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001420_2020222000200000 : Winning 27 0x206001420 0x2020222000200000 :=
  nodePacked 1 0 false
    [(0x20000000000c201, .force 49 17 (.force 24 27 (.force 48 36 (.fork 51 38 50)))),
    (0xddddddddf9df09dc, .force 13 9 (.fork 15 0 14))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001422_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001422_2022222000200000,
     True.intro⟩

public theorem win_206001808_1222040008000 : Winning 27 0x206001808 0x1222040008000 :=
  nodePacked 60 0 false
    [(0xefe60d95a9b76777, .force 28 44 (.force 19 22 (.fork 51 35 38))),
    (0x18d04810480080, .force 27 24 (.force 59 43 (.force 9 6 (.fork 8 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206001808_1001222000008000 : Winning 27 0x206001808 0x1001222000008000 :=
  nodePacked 30 0 false
    [(0xeee6dd95a9b367f7, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0x80048104c0000, .force 9 6 (.force 27 24 (.force 59 43 (.fork 8 10 42))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001808_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001808_1101222000008000,
     True.intro⟩

public theorem win_206008009_1020000220802 : Winning 27 0x206008009 0x1020000220802 :=
  nodePacked 61 2 false
    [(0x5050f19df1dd0004, .force 10 5 (.force 42 58 (.force 8 59 (.force 12 4 (.force 38 51 (.fork 14 13 50)))))),
    (0xfa60420000067f0, .force 27 24 (.force 51 39 (.force 19 35 (.force 23 31 (.force 22 28 (.force 30 18 (.force 60 45 (.fork 63 43 62)))))))),
    (0x4000000000, .force 27 24 (.force 10 5 (.force 42 58 (.force 8 59 (.force 51 39 (.force 35 19 (.force 32 34 (.force 37 47 (.force 13 49 (.fork 12 4 14)))))))))),
    (0x8000080000000000, .force 27 24 (.force 51 39 (.force 35 19 (.force 32 34 (.force 12 38 (.force 13 14 (.force 37 49 (.force 42 47 (.fork 8 4 59))))))))),
    (0x8000000000000, .force 10 5 (.force 42 58 (.force 8 59 (.force 12 4 (.force 13 14 (.force 45 29 (.force 60 30 (.force 40 20 (.fork 24 27 56)))))))))]
    [12, 27] (by decide +kernel)
    ⟨transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2402218008_80200040a0021,
     transportedSparse sym123 (by decide +kernel) (by decide +kernel) win_2402218008_80000040a00a1,
     True.intro⟩

public theorem win_206008009_9060000000802 : Winning 27 0x206008009 0x9060000000802 :=
  nodePacked 21 2 false
    [(0x7ff070cc604667f4, .force 27 24 (.force 31 16 (.force 63 47 (.fork 23 19 43)))),
    (0x8000803100801000, .force 16 31 (.force 17 29 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0x19100000, .force 5 10 (.force 29 17 (.force 31 16 (.force 37 53 (.force 63 47 (.force 12 46 (.fork 13 14 49)))))))]
    [16, 19, 31, 40, 43, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_9060000010802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_9060000080802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_9060080000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_9070000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_90e0000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_b060000000802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206208009_d060000000802,
     True.intro⟩

public theorem win_206008009_9060000000804 : Winning 27 0x206008009 0x9060000000804 :=
  nodePacked 49 1 false
    [(0x20002, .force 27 24 (.force 37 13 (.force 5 10 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 23 19 43))))))),
    (0xbff4f0ddf9bd1090, .force 1 17 (.force 5 10 (.fork 13 9 37))),
    (0x2000006760, .force 27 24 (.force 17 1 (.force 21 29 (.force 31 16 (.force 23 19 (.fork 63 43 47))))))]
    [22, 40, 43, 62] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_8000000006800029,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_680002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_680002b,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_80006800029,
     True.intro⟩

public theorem win_206008009_9060000002800 : Winning 27 0x206008009 0x9060000002800 :=
  nodePacked 17 1 false
    [(0x6, .force 21 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))),
    (0xfff0f0fdf9fd57f0, .fork 1 2 49),
    (0x4000000000000, .force 49 1 (.force 21 29 (.force 16 31 (.force 19 18 (.force 24 27 (.fork 28 20 22))))))]
    [40, 43, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206028009_9070000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206028009_90e0000002800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206028009_b060000002800,
     True.intro⟩

public theorem win_206008009_9060000020800 : Winning 27 0x206008009 0x9060000020800 :=
  nodePacked 60 1 false
    [(0xeff0d0ed200067f6, .force 27 24 (.force 30 45 (.force 22 18 (.force 19 28 (.force 23 31 (.fork 20 21 40)))))),
    (0x1099991000, .force 30 45 (.force 18 22 (.force 2 1 (.force 50 34 (.force 10 5 (.fork 14 6 38)))))),
    (0x200040640000, .force 24 27 (.force 40 20 (.force 8 56 (.force 10 5 (.force 12 4 (.force 14 13 (.fork 2 1 6))))))),
    (0x80000000000, .force 40 20 (.force 10 5 (.force 30 45 (.force 18 22 (.force 2 1 (.force 50 34 (.fork 14 6 38)))))))]
    [40, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802401001_44100008288,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802401001_44500008208,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22802401001_444100008208,
     True.intro⟩

public theorem win_206008009_9060000400800 : Winning 27 0x206008009 0x9060000400800 :=
  nodePacked 49 1 false
    [(0x2, .force 27 24 (.force 37 13 (.force 5 10 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 23 19 43))))))),
    (0xbff4f0fdf9bd77f0, .fork 1 2 17),
    (0x4000000000020000, .force 2 1 (.force 10 5 (.force 13 37 (.fork 14 6 12))))]
    [2, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_8000000006800029,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_800000000600002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_800000000600002b,
     True.intro⟩

public theorem win_206008009_9062000000800 : Winning 27 0x206008009 0x9062000000800 :=
  nodePacked 50 1 false
    [(0x6, .force 24 27 (.force 14 38 (.force 12 13 (.force 8 4 (.force 40 56 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44))))))))),
    (0xdfd2709cf9df1190, .force 10 5 (.force 2 1 (.fork 14 6 38))),
    (0x4000006620, .force 24 27 (.force 1 2 (.force 17 49 (.force 21 29 (.force 16 31 (.force 19 18 (.fork 28 20 22))))))),
    (0x2020000000200040, .force 14 38 (.force 13 12 (.force 5 10 (.fork 1 2 9))))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_1000006040029,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_100000600002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_100000600002b,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_1000206000029,
     True.intro⟩

public theorem win_206008009_9070000000800 : Winning 27 0x206008009 0x9070000000800 :=
  nodePacked 43 1 false
    [(0x2, .force 24 27 (.force 63 23 (.force 31 47 (.force 21 16 (.force 29 17 (.force 46 12 (.force 30 28 (.force 60 45 (.fork 62 14 61))))))))),
    (0x4000000000022624, .force 24 27 (.force 63 23 (.force 31 47 (.force 16 21 (.force 28 20 (.force 22 19 (.fork 30 18 29))))))),
    (0xbff070dcf9bd51d0, .force 1 2 (.force 49 17 (.force 13 37 (.fork 5 9 10)))),
    (0x802100400000, .force 10 5 (.force 27 24 (.force 23 63 (.force 31 19 (.force 21 16 (.force 17 29 (.fork 1 2 49)))))))]
    [49, 50] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000619002_700002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2000619002_e00002d,
     True.intro⟩

public theorem win_206008009_90e0000000800 : Winning 27 0x206008009 0x90e0000000800 :=
  nodePacked 40 1 false
    [(0x4000002000006666, .force 60 20 (.force 30 45 (.force 22 18 (.force 28 19 (.force 12 44 (.force 8 4 (.fork 24 27 56))))))),
    (0xbff0f0cdf0bd0090, .force 27 24 (.force 1 2 (.force 5 10 (.force 49 17 (.fork 13 9 37))))),
    (0x1001021100, .force 2 1 (.force 60 20 (.force 30 45 (.force 18 22 (.force 50 34 (.force 10 5 (.fork 14 6 38)))))))]
    [22, 27, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409001_1001444002004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409001_1001444040004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409001_1011444000004000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1404409001_1101444000004000,
     True.intro⟩

public theorem win_206008009_b060000000800 : Winning 27 0x206008009 0xb060000000800 :=
  nodePacked 50 1 false
    [(0x6, .force 24 27 (.force 14 38 (.force 12 13 (.force 8 4 (.force 40 56 (.force 60 20 (.force 30 45 (.force 22 18 (.fork 28 19 44))))))))),
    (0xfff0a0b1f9ff3390, .force 10 5 (.force 14 38 (.fork 2 1 6))),
    (0x4460, .force 27 24 (.force 2 1 (.force 18 34 (.force 22 30 (.force 19 28 (.force 16 17 (.fork 31 21 23))))))),
    (0x500c00000000, .force 10 5 (.force 2 1 (.fork 14 6 38)))]
    [38, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_8000007000029,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_700002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2008619000_700002b,
     True.intro⟩

public theorem win_206008009_d060000000800 : Winning 27 0x206008009 0xd060000000800 :=
  nodePacked 49 1 false
    [(0x20006, .force 27 24 (.force 37 13 (.force 5 10 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 23 19 43))))))),
    (0xfff0f0fdf9fd77f0, .fork 1 2 17)]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_e00002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_e00002b,
     True.intro⟩

public theorem win_206008009_4009060000000800 : Winning 27 0x206008009 0x4009060000000800 :=
  nodePacked 49 1 false
    [(0x2, .force 27 24 (.force 37 13 (.force 5 10 (.force 21 53 (.force 31 16 (.force 63 47 (.fork 23 19 43))))))),
    (0xbff4f0fdf9bd77f0, .fork 1 2 17),
    (0x420000, .force 2 1 (.force 10 5 (.force 13 37 (.fork 14 6 12))))]
    [2, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_80006800029,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_8000600002d,
     transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_2001619000_8000600002b,
     True.intro⟩

public theorem win_206008048_222000000b00 : Winning 27 0x206008048 0x222000000b00 :=
  nodePacked 10 0 false
    [(0x4027, .force 18 48 (.force 22 30 (.force 19 28 (.force 27 24 (.fork 51 35 39))))),
    (0xffffddddf9ff3090, .force 2 14 (.fork 0 1 5))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008048_222000000e00 : Winning 27 0x206008048 0x222000000e00 :=
  nodePacked 8 0 false
    [(0xedb0dd9db9bb00b7, .force 18 48 (.force 22 30 (.force 38 54 (.force 12 51 (.fork 14 13 50))))),
    (0x1247000040447000, .force 59 42 (.force 27 24 (.force 51 39 (.force 19 35 (.force 23 31 (.fork 63 43 55)))))),
    (0x8004000000000, .force 18 48 (.force 22 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_206008402_2000222000200020 : Winning 27 0x206008402 0x2000222000200020 :=
  nodePacked 53 0 false
    [(0xdfd0dd0dd0dd0bdd, .force 27 24 (.force 51 39 (.force 49 17 (.force 50 48 (.fork 38 12 14))))),
    (0xa00d009021000, .force 42 58 (.force 8 59 (.force 11 9 (.force 3 7 (.force 18 48 (.force 22 30 (.fork 2 0 62))))))),
    (0x5000000004000, .force 27 24 (.force 51 39 (.force 17 49 (.force 34 0 (.force 42 58 (.fork 38 12 46))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5008431000_b7200000,
     transportedSparse sym167 (by decide +kernel) (by decide +kernel) win_5008431000_e7200000,
     True.intro⟩

end TicTacToe.Qubic
