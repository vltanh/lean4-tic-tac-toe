module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank10

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_704a600001_1019208004108000 : Winning 24 0x704a600001 0x1019208004108000 :=
  nodePacked 56 1 false
    [(0xeea0df0f01857fbe, .force 54 6 (.force 29 17 (.fork 28 19 31))),
    (0xa00a0040, .force 4 55 (.force 8 12 (.fork 42 59 63))),
    (0x4000010000000, .force 49 13 (.force 42 63 (.force 62 2 (.fork 46 14 34))))]
    [49, 54] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00002_800048000024110d,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00002_800048000024104d,
     True.intro⟩

public theorem win_704a600001_1049208004108000 : Winning 24 0x704a600001 0x1049208004108000 :=
  nodePacked 57 1 false
    [(0xcc80df0fb18f5fde, .force 53 5 (.fork 49 13 61)),
    (0x2120000000002020, .force 52 7 (.force 29 17 (.fork 28 19 31))),
    (0x4000000000000, .force 49 13 (.fork 53 5 61))]
    [49, 52] (by decide +kernel)
    ⟨transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00200_8000480000241149,
     transportedSparse sym73 (by decide +kernel) (by decide +kernel) win_1044426c00200_800048000024104d,
     True.intro⟩

public theorem win_7105281000_1018012510001 : Winning 24 0x7105281000 0x1018012510001 :=
  nodePacked 60 1 false
    [(0xff2120208848ffe, .force 42 47 (.force 46 34 (.force 63 29 (.force 62 61 (.fork 14 30 50))))),
    (0xa008280ca0022000, .force 50 14 (.force 53 5 (.force 55 4 (.force 54 52 (.force 58 62 (.fork 42 10 47)))))),
    (0x4004c40040004000, .force 53 5 (.force 55 4 (.force 54 52 (.force 51 57 (.force 35 3 (.force 41 44 (.fork 33 34 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_7404608040_410480000410a8 : Winning 24 0x7404608040 0x410480000410a8 :=
  nodePacked 33 0 false
    [(0xffbec900fb0b6f17, .force 23 20 (.force 41 45 (.fork 35 32 44))),
    (0x900000, .force 55 4 (.force 41 45 (.fork 35 32 44))),
    (0x100900000000, .force 14 50 (.force 10 2 (.force 16 31 (.force 41 45 (.force 1 61 (.force 11 56 (.force 9 8 (.force 25 57 (.fork 17 29 49))))))))),
    (0x20000000000, .force 14 50 (.force 23 20 (.force 31 16 (.force 19 27 (.force 28 25 (.force 30 29 (.force 45 60 (.force 47 63 (.fork 46 44 62))))))))),
    (0x200000000000, .force 14 50 (.force 10 2 (.force 35 32 (.force 41 44 (.force 1 61 (.force 11 56 (.force 9 8 (.force 25 57 (.fork 17 29 49)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404201189_464801000c10 : Winning 24 0x10404201189 0x464801000c10 :=
  nodePacked 44 1 false
    [(0xefffa8b3eacfe266, .fork 60 20 28),
    (0x1000000010100000, .force 16 31 (.fork 32 36 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404201189_564001000c10 : Winning 24 0x10404201189 0x564001000c10 :=
  nodePacked 35 1 false
    [(0xfff708b3fad5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_764001000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_d64001000c10,
     True.intro⟩

public theorem win_10404201189_80464800000c10 : Winning 24 0x10404201189 0x80464800000c10 :=
  nodePacked 44 1 false
    [(0xef7fa8b3ebcfe266, .fork 60 20 28),
    (0x1000000010100000, .force 16 31 (.fork 32 36 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404201189_80564000000c10 : Winning 24 0x10404201189 0x80564000000c10 :=
  nodePacked 35 1 false
    [(0xff7708b3fbd5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_80764000000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_80d64000000c10,
     True.intro⟩

public theorem win_10404201189_100464800000c10 : Winning 24 0x10404201189 0x100464800000c10 :=
  nodePacked 44 1 false
    [(0xeeffa8b3ebcfe266, .fork 60 20 28),
    (0x1000000010100000, .force 16 31 (.fork 32 36 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_10404201189_100564000000c10 : Winning 24 0x10404201189 0x100564000000c10 :=
  nodePacked 35 1 false
    [(0xfef708b3fbd5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_100764000000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_100d64000000c10,
     True.intro⟩

public theorem win_10416a40008_10480008011a0001 : Winning 24 0x10416a40008 0x10480008011a0001 :=
  nodePacked 57 1 false
    [(0x6db7f0f3e841fdf6, .force 41 9 (.fork 43 42 63)),
    (0x80000e0000000200, .force 30 22 (.fork 31 16 29))]
    [] (by decide +kernel)
    True.intro

public theorem win_10416a40008_12080008011a0001 : Winning 24 0x10416a40008 0x12080008011a0001 :=
  nodePacked 54 1 false
    [(0xedb7fef30800fff6, .force 30 22 (.fork 31 16 29)),
    (0xe0410000, .force 50 2 (.force 48 33 (.force 63 43 (.fork 58 53 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10804201189_164401000c10 : Winning 24 0x10804201189 0x164401000c10 :=
  nodePacked 46 1 false
    [(0x6fffa0b3da0fe266, .force 20 60 (.force 63 29 (.fork 23 22 43))),
    (0x9000080020d00000, .force 19 51 (.force 16 31 (.force 18 17 (.fork 48 32 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10804201189_564001000c10 : Winning 24 0x10804201189 0x564001000c10 :=
  nodePacked 34 1 false
    [(0xfff708b3fad5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_764001000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_d64001000c10,
     True.intro⟩

public theorem win_10804201189_80164400000c10 : Winning 24 0x10804201189 0x80164400000c10 :=
  nodePacked 46 1 false
    [(0x6f7fa0b3db0fe266, .force 20 60 (.force 63 29 (.fork 23 22 43))),
    (0x9000080020d00000, .force 16 31 (.force 24 56 (.fork 48 32 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_10804201189_80564000000c10 : Winning 24 0x10804201189 0x80564000000c10 :=
  nodePacked 34 1 false
    [(0xff7708b3fbd5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_80764000000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_80d64000000c10,
     True.intro⟩

public theorem win_10804201189_100164400000c10 : Winning 24 0x10804201189 0x100164400000c10 :=
  nodePacked 46 1 false
    [(0x66ffa0b3d30fe266, .force 63 29 (.force 23 43 (.fork 20 22 60))),
    (0x9800080028d00000, .force 19 51 (.force 16 31 (.force 18 17 (.fork 48 32 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10804201189_100564000000c10 : Winning 24 0x10804201189 0x100564000000c10 :=
  nodePacked 34 1 false
    [(0xfef708b3fbd5e266, .fork 51 17 19),
    (0x80000000a0000, .force 16 31 (.fork 32 33 48))]
    [45, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_100764000000c10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_10c04201189_100d64000000c10,
     True.intro⟩

public theorem win_10808408309_9000e0002080840 : Winning 24 0x10808408309 0x9000e0002080840 :=
  nodePacked 26 1 false
    [(0xf0fef0d5b1b374b6, .force 18 30 (.fork 48 33 37)),
    (0x1002240040000, .force 1 2 (.fork 5 10 13))]
    [57, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080c408309_b000e0002080840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080c408309_d000e0002080840,
     True.intro⟩

public theorem win_1080c408109_8000e0012080a00 : Winning 24 0x1080c408109 0x8000e0012080a00 :=
  nodePacked 57 1 false
    [(0xe5b7f077e1a774f6, .force 51 39 (.fork 60 20 54)),
    (0x1048008000100000, .force 18 30 (.fork 48 33 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_1080c408109_a000e0012080800 : Winning 24 0x1080c408109 0xa000e0012080800 :=
  nodePacked 9 1 false
    [(0xf0fff0f7e1b764a6, .fork 12 4 6),
    (0x400000000001050, .force 56 24 (.force 1 2 (.fork 5 10 13)))]
    [56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1080c408309_b000e0012080800,
     True.intro⟩

public theorem win_1081c008109_8000e0002480804 : Winning 24 0x1081c008109 0x8000e0002480804 :=
  nodePacked 62 1 false
    [(0xa5ffe0f7e1a764e2, .force 12 4 (.fork 60 20 44)),
    (0x1000100000101010, .force 48 37 (.force 32 16 (.fork 33 18 34)))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_21a0a210041_b0000010e1208,
     transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_21a0a210041_d0000010e1208,
     True.intro⟩

public theorem win_1081c008109_8000e0002480a00 : Winning 24 0x1081c008109 0x8000e0002480a00 :=
  nodePacked 57 1 false
    [(0xb4fef0c7e0b764e2, .force 24 56 (.force 12 4 (.fork 48 36 37))),
    (0x4101003001001010, .force 2 1 (.force 51 39 (.fork 60 20 54)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym122 (by decide +kernel) (by decide +kernel) win_14004c01c12_10000000401080ed,
     True.intro⟩

public theorem win_1081c008109_a000e0002480800 : Winning 24 0x1081c008109 0xa000e0002480800 :=
  nodePacked 9 1 false
    [(0x2400000000201052, .force 56 24 (.force 48 37 (.fork 60 20 52))),
    (0xd0fff0f7e19764a0, .force 2 1 (.fork 12 4 6))]
    [2, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081c008309_a000e0002480804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1081c008309_b000e0002480800,
     True.intro⟩

public theorem win_12646200400_1008200008128021 : Winning 24 0x12646200400 0x1008200008128021 :=
  nodePacked 39 1 false
    [(0xe9b79a09b1cd7bde, .force 42 58 (.fork 38 36 46)),
    (0x400445000000000, .force 31 16 (.force 28 29 (.fork 22 18 19)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a646200400_1048200008128021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1a646200400_1208200008128021,
     True.intro⟩

public theorem win_12646200400_1048200000128021 : Winning 24 0x12646200400 0x1048200000128021 :=
  nodePacked 57 1 false
    [(0xe9b75ad0a0c47bd6, .force 27 24 (.force 32 35 (.fork 42 47 58))),
    (0x400840911090008, .force 49 13 (.force 61 53 (.fork 41 1 9)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_1c443600400_1048200008128021,
     True.intro⟩

public theorem win_12646200400_1208200000128021 : Winning 24 0x12646200400 0x1208200000128021 :=
  nodePacked 54 1 false
    [(0xe0b75a50b1cd7bde, .force 42 58 (.fork 32 35 47)),
    (0x900800900000000, .force 58 42 (.force 50 62 (.fork 18 2 22))),
    (0x400048000000000, .force 27 24 (.force 31 16 (.force 28 29 (.fork 22 18 19))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym137 (by decide +kernel) (by decide +kernel) win_56021a40200_8021481200001048,
     True.intro⟩

public theorem win_1400240c00b_40000e8800002204 : Winning 24 0x1400240c00b 0x40000e8800002204 :=
  nodePacked 47 4 false
    [(0xaff76037eda70df0, .force 12 51 (.force 28 19 (.fork 60 20 44))),
    (0x1008100010181000, .force 26 50 (.force 18 30 (.fork 48 33 37)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400240c00b_40008e0800002204 : Winning 24 0x1400240c00b 0x40008e0800002204 :=
  nodePacked 39 4 false
    [(0xbff77016f5bf0df0, .fork 51 12 27),
    (0x8000108001000, .force 37 36 (.fork 7 11 52))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c00240c00b_40008e2800002204,
     True.intro⟩

public theorem win_14004620301_1b00060002000014 : Winning 24 0x14004620301 0x1b00060002000014 :=
  nodePacked 58 1 false
    [(0xa0aaf8bff99db80a, .force 54 6 (.fork 50 14 62)),
    (0x40440000000044e0, .force 51 34 (.force 18 30 (.fork 16 19 31)))]
    [48, 52] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_260083c0208_1000817410081,
     transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_260083c0208_1000917410080,
     True.intro⟩

public theorem win_14004c01403_b0000e0000200048 : Winning 24 0x14004c01403 0xb0000e0000200048 :=
  nodePacked 62 2 false
    [(0xffbf0bffb1f0b94, .force 14 50 (.fork 15 5 13)),
    (0x400000000e020, .force 25 51 (.force 19 28 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004c01403_b0040e0000200008 : Winning 24 0x14004c01403 0xb0040e0000200008 :=
  nodePacked 62 2 false
    [(0xee2f0bff01feae4, .force 8 4 (.force 24 56 (.fork 25 27 51))),
    (0x11900000b000110, .force 15 5 (.force 14 13 (.fork 30 18 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004e000a2_108000004010840d : Winning 24 0x14004e000a2 0x108000004010840d :=
  nodePacked 45 4 false
    [(0x40000000000050, .force 14 50 (.fork 37 52 53)),
    (0xef3fdebfbb0f7b00, .fork 6 4 54)]
    [] (by decide +kernel)
    True.intro

public theorem win_14004e00482_108000004010802d : Winning 24 0x14004e00482 0x108000004010802d :=
  nodePacked 45 4 false
    [(0xcb7fd0bfbb0f7b50, .force 42 58 (.fork 41 43 61)),
    (0x2000020000000000, .force 58 42 (.force 54 6 (.fork 50 14 62))),
    (0x4000c0000000000, .force 41 61 (.fork 37 33 52))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004e00601_80000e0020101048 : Winning 24 0x14004e00601 0x80000e0020101048 :=
  nodePacked 46 1 false
    [(0x3ffbb0bf9b0ba9b6, .force 14 50 (.fork 30 18 62)),
    (0x4004000040044000, .force 15 5 (.force 48 37 (.fork 16 31 32)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14004e00601_80004e0000101048 : Winning 24 0x14004e00601 0x80004e0000101048 :=
  nodePacked 29 1 false
    [(0x7ffeb0bd0b0ae9b6, .force 30 18 (.fork 31 16 28)),
    (0x10002d0050000, .force 25 17 (.force 24 27 (.fork 8 11 56)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14005600308_700060002101001 : Winning 24 0x14005600308 0x700060002101001 :=
  nodePacked 59 1 false
    [(0xb0bbf8bff88fa0b2, .force 10 11 (.force 14 50 (.fork 6 2 54))),
    (0x4044000000004c44, .force 16 31 (.force 18 30 (.force 19 17 (.force 51 35 (.fork 55 4 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14005600308_b00060002101001 : Winning 24 0x14005600308 0xb00060002101001 :=
  nodePacked 58 1 false
    [(0xb0bbf8bff88facb6, .force 54 6 (.fork 50 14 62)),
    (0x4044000000004040, .force 11 10 (.force 18 30 (.force 15 7 (.fork 48 33 37))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c000a2_100000004810840d : Winning 24 0x14006c000a2 0x100000004810840d :=
  nodePacked 45 4 false
    [(0x48000000000010, .force 39 55 (.fork 37 36 52)),
    (0x40, .force 14 50 (.force 39 55 (.fork 37 36 52))),
    (0xefb7de3fb12f7b00, .fork 6 4 54),
    (0x8000000000, .force 51 12 (.fork 6 4 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00212_100000000810504d : Winning 24 0x14006c00212 0x100000000810504d :=
  nodePacked 10 5 false
    [(0xc00140000000920, .force 28 19 (.force 21 55 (.fork 41 57 61))),
    (0xe3ffeabfe12f8080, .force 13 5 (.force 42 58 (.fork 8 11 59)))]
    [13, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00612_100000000810704d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14006c00612_100000001810504d,
     True.intro⟩

public theorem win_14006c00212_100000001810104d : Winning 24 0x14006c00212 0x100000001810104d :=
  nodePacked 44 5 false
    [(0xedffecb7e02ea9a0, .fork 41 35 57),
    (0x200020800000400, .force 14 50 (.force 36 32 (.force 37 39 (.fork 13 5 49))))]
    [14, 16, 24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400052_80000400a1b09,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400052_80000400b1309,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_20c26400052_80000400e1309,
     True.intro⟩

public theorem win_14006c00403_b0000e0000204008 : Winning 24 0x14006c00403 0xb0000e0000204008 :=
  nodePacked 62 2 false
    [(0xffff0bf6017bbf4, .force 27 24 (.fork 19 28 31)),
    (0x99080000, .force 18 30 (.force 54 6 (.force 50 58 (.force 34 2 (.fork 51 12 17)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00403_b0000e0000210008 : Winning 24 0x14006c00403 0xb0000e0000210008 :=
  nodePacked 62 2 false
    [(0x44000000004044, .force 27 24 (.fork 19 28 31)),
    (0xfbbf0bff91ebbb0, .force 14 50 (.fork 6 2 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00403_b0000e0001200008 : Winning 24 0x14006c00403 0xb0000e0001200008 :=
  nodePacked 62 2 false
    [(0xffbb0bfb81bbbf4, .force 14 50 (.fork 30 18 46)),
    (0x4400040044000, .force 12 51 (.force 8 4 (.force 9 11 (.fork 5 13 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14006c00482_100000004810802d : Winning 24 0x14006c00482 0x100000004810802d :=
  nodePacked 45 4 false
    [(0xef6fde0fb12f7b50, .force 39 55 (.fork 37 36 52)),
    (0x9000b000000000, .force 51 12 (.force 42 58 (.force 8 59 (.force 41 43 (.fork 11 9 56)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1400c600308_8a800e0002800000 : Winning 24 0x1400c600308 0x8a800e0002800000 :=
  nodePacked 51 0 false
    [(0x7437f03ff01fec37, .force 56 24 (.fork 6 12 54)),
    (0x400000010010c0, .force 39 15 (.force 18 30 (.force 19 35 (.fork 16 17 31))))]
    [39, 56] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1c304608008_8000ae2088800000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1c304608008_8000be2080800000,
     True.intro⟩

public theorem win_1400c600308_8b000e0002800000 : Winning 24 0x1400c600308 0x8b000e0002800000 :=
  nodePacked 58 0 false
    [(0x7037f0bff11fecb7, .fork 6 12 54),
    (0x48000000001040, .force 55 4 (.force 18 30 (.force 48 33 (.force 11 10 (.fork 15 7 37)))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym105 (by decide +kernel) (by decide +kernel) win_260283c8000_1000300057410000,
     True.intro⟩

public theorem win_14015208041_1101101100005020 : Winning 24 0x14015208041 0x1101101100005020 :=
  nodePacked 52 1 false
    [(0xeeeeeeae6ace2f9e, .fork 16 20 31),
    (0x80110000, .force 25 27 (.fork 22 19 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14015208041_1101101100005400 : Winning 24 0x14015208041 0x1101101100005400 :=
  nodePacked 52 1 false
    [(0xeeeeeeae6ace2bbe, .fork 16 20 31),
    (0x80110000, .force 25 27 (.fork 22 19 54))]
    [] (by decide +kernel)
    True.intro

public theorem win_14206c10002_100500000814000d : Winning 24 0x14206c10002 0x100500000814000d :=
  nodePacked 34 4 false
    [(0xeee0feb95108fff0, .force 21 31 (.fork 17 29 49)),
    (0x2000080220000, .force 51 12 (.force 35 32 (.force 42 46 (.fork 41 43 44)))),
    (0x8000020000000, .force 49 17 (.force 21 31 (.force 37 13 (.fork 41 45 61))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14606c10002_101500000814000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14606c10002_110500000814000d,
     True.intro⟩

public theorem win_14206c10002_101100000814000d : Winning 24 0x14206c10002 0x101100000814000d :=
  nodePacked 56 4 false
    [(0xeee8fea95108ffe0, .force 21 31 (.fork 17 29 49)),
    (0x20004a0220000, .force 50 14 (.force 8 24 (.force 41 11 (.fork 42 43 59))))]
    [4, 36, 50] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000052_82000000b1309,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000052_82000000e1309,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c26000052_82000000a1b09,
     True.intro⟩

public theorem win_14206c10002_110100000814000d : Winning 24 0x14206c10002 0x110100000814000d :=
  nodePacked 52 4 false
    [(0xeee8feb95108fff0, .force 21 31 (.fork 17 29 49)),
    (0x20004a0220000, .force 50 14 (.force 7 37 (.force 55 39 (.fork 54 6 53))))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_16014c00212_100010800010504d,
     True.intro⟩

public theorem win_14406e00002_100400020814000d : Winning 24 0x14406e00002 0x100400020814000d :=
  nodePacked 48 4 false
    [(0xcffab0b9f10bfff0, .force 42 46 (.fork 41 43 61)),
    (0x20004e0000000000, .force 55 4 (.force 7 39 (.fork 37 15 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14406e00002_100500000814000d : Winning 24 0x14406e00002 0x100500000814000d :=
  nodePacked 33 4 false
    [(0xeee0feb95108fff0, .force 16 31 (.fork 17 29 49)),
    (0x80010000, .force 32 35 (.fork 17 29 49)),
    (0x2000020020000, .force 51 12 (.force 41 61 (.fork 35 32 44))),
    (0x8000000000000, .force 49 17 (.force 37 13 (.fork 41 45 61)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14606e00002_101500000814000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14606e00002_110500000814000d,
     True.intro⟩

public theorem win_14443600020_1008200008128401 : Winning 24 0x14443600020 0x1008200008128401 :=
  nodePacked 39 1 false
    [(0xed97de0bb48d7bde, .fork 37 36 53),
    (0x220003000000000, .force 54 6 (.force 42 46 (.fork 8 56 59)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1c443600020_1048200008128401,
     True.intro⟩

public theorem win_14443600020_1048200000128401 : Winning 24 0x14443600020 0x1048200000128401 :=
  nodePacked 57 1 false
    [(0xedb7de3bb0897bde, .fork 26 18 27),
    (0x4040000, .force 42 46 (.fork 8 56 59)),
    (0x8000000000, .force 27 26 (.force 42 46 (.fork 8 56 59)))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_3a040620440_1048200408108021,
     True.intro⟩

public theorem win_14906200021_88ea200000100 : Winning 24 0x14906200021 0x88ea200000100 :=
  nodePacked 45 1 false
    [(0xfff6501470defede, .force 27 24 (.fork 16 31 48)),
    (0x1000089010000, .force 15 10 (.fork 60 20 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_14c06c00002_10080000001e000d : Winning 24 0x14c06c00002 0x10080000001e000d :=
  nodePacked 16 4 false
    [(0xcdb7ecb07900fff0, .force 33 32 (.force 21 31 (.fork 41 44 61))),
    (0x2200120180200000, .force 54 6 (.force 24 27 (.force 42 46 (.fork 8 56 59))))]
    [33, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14c06c10002_10080002001e000d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14c06c10002_10480000001e000d,
     True.intro⟩

public theorem win_14c06c00002_10480000001a000d : Winning 24 0x14c06c00002 0x10480000001a000d :=
  nodePacked 57 4 false
    [(0xedb7ecb3f920fdf0, .fork 41 9 44),
    (0x120000010200, .force 18 30 (.force 24 27 (.force 42 46 (.fork 8 56 59))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_2a001644a00_100120000b0e8,
     True.intro⟩

public theorem win_15000e88002_100800800012008d : Winning 24 0x15000e88002 0x100800800012008d :=
  nodePacked 34 4 false
    [(0x20004e0000005670, .force 28 25 (.force 31 27 (.force 30 29 (.fork 26 16 18)))),
    (0xcfb7b02bff052900, .force 54 6 (.force 42 46 (.fork 41 43 61)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88002_104800800012008d,
     True.intro⟩

public theorem win_15000e88002_100800840010008d : Winning 24 0x15000e88002 0x100800840010008d :=
  nodePacked 17 4 false
    [(0xedb3fe2bcd017f70, .fork 25 28 29),
    (0x200000032000000, .force 54 6 (.force 31 27 (.fork 16 18 26))),
    (0x4000000000000, .force 18 16 (.fork 25 28 29))]
    [18, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8002_100800840014008d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8002_104800840010008d,
     True.intro⟩

public theorem win_15000e88002_104800800010008d : Winning 24 0x15000e88002 0x104800800010008d :=
  nodePacked 57 4 false
    [(0xdb7ec22ff057f70, .force 41 61 (.fork 44 32 35)),
    (0xe000120900000000, .force 28 25 (.force 31 27 (.force 30 29 (.fork 26 16 18))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800102_800048110000120d,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_107c020800102_800048110000104d,
     True.intro⟩

public theorem win_15000e88004_100800800012008b : Winning 24 0x15000e88004 0x100800800012008b :=
  nodePacked 34 4 false
    [(0xadb5ba29ff057f70, .fork 42 46 62),
    (0x4200440000000000, .force 54 6 (.force 18 50 (.force 26 30 (.fork 31 16 27))))]
    [33, 49, 54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_100800820012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_100a00800012008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15400e88004_104800800012008b,
     True.intro⟩

public theorem win_15000e88004_100800840010008b : Winning 24 0x15000e88004 0x100800840010008b :=
  nodePacked 17 4 false
    [(0xedb7fe2bcd057f70, .fork 25 28 29),
    (0x200000032000000, .force 54 6 (.force 31 27 (.fork 16 18 26)))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15000ea8004_104800840010008b,
     True.intro⟩

end TicTacToe.Qubic
