module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600160_2000000000121b : Winning 26 0x2004600160 0x2000000000121b :=
  nodePacked 2 7 false
    [(0xff9bff9ffb9fa880, .force 14 10 (.fork 38 50 54)),
    (0x44004000004400, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600160_2000000000121d : Winning 26 0x2004600160 0x2000000000121d :=
  nodePacked 1 7 false
    [(0x7fdef7cf2000ec80, .force 20 23 (.force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x8000080099990000, .force 41 61 (.force 38 54 (.force 33 45 (.force 48 15 (.force 49 17 (.fork 50 14 51)))))),
    (0x1001042060000, .force 16 31 (.force 20 23 (.force 41 61 (.force 56 11 (.fork 24 28 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600448_20804080008021 : Winning 26 0x2004600448 0x20804080008021 :=
  nodePacked 63 1 false
    [(0x7fdf779f7b0f7b96, .fork 23 20 43),
    (0x80000900000, .force 42 58 (.fork 2 14 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600448_8020004080008021 : Winning 26 0x2004600448 0x8020004080008021 :=
  nodePacked 47 1 false
    [(0x7bde7b9e7b9f7b96, .fork 42 32 58),
    (0x40100000000, .force 41 60 (.force 11 56 (.fork 9 8 12))),
    (0x1000000000000, .force 58 42 (.force 9 12 (.force 41 60 (.fork 11 8 56))))]
    [58] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6003304001_100900840b000,
     True.intro⟩

public theorem win_2004601018_d004002004080 : Winning 26 0x2004601018 0xd004002004080 :=
  nodePacked 49 0 false
    [(0x80000c0000900101, .force 53 5 (.force 61 57 (.fork 41 1 60))),
    (0x7ff0f39ff90fae66, .force 23 20 (.force 63 43 (.fork 0 8 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601060_20004010008019 : Winning 26 0x2004601060 0x20004010008019 :=
  nodePacked 2 1 false
    [(0xbbdffb9feb9f2302, .force 10 14 (.fork 42 58 62)),
    (0xc00, .force 7 52 (.force 30 18 (.force 62 42 (.force 46 14 (.force 29 63 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))))),
    (0x40000000000, .force 7 52 (.force 14 10 (.force 30 18 (.force 46 62 (.force 29 63 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))))))),
    (0x400000000000000, .force 14 10 (.force 62 42 (.fork 30 18 46)))]
    [7, 14, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601064_20004010008099,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601064_2000401000c019,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601064_4020004010008019,
     True.intro⟩

public theorem win_2004601060_20004010008211 : Winning 26 0x2004601060 0x20004010008211 :=
  nodePacked 48 1 false
    [(0xfdcefd8f60066d8e, .force 24 36 (.force 27 25 (.force 31 16 (.fork 23 19 20)))),
    (0x20000100b990000, .force 18 30 (.force 52 7 (.force 3 33 (.fork 60 41 56)))),
    (0x80000000, .force 52 7 (.force 60 56 (.force 3 41 (.fork 18 30 33)))),
    (0x10020000000000, .force 20 23 (.force 24 36 (.force 25 27 (.force 17 29 (.force 49 13 (.force 33 1 (.fork 18 3 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601060_20004080008019 : Winning 26 0x2004601060 0x20004080008019 :=
  nodePacked 42 1 false
    [(0x3bdf7b9f7b9f2302, .force 2 62 (.fork 10 14 58)),
    (0x800, .force 7 52 (.force 2 62 (.fork 10 14 58))),
    (0x8000000000000000, .force 47 32 (.force 2 62 (.fork 10 14 58)))]
    [2, 7, 10, 14, 47, 58, 62] (by decide +kernel)
    ⟨transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1011000008215000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001000018215000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001001008215000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001000008215010,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001000008217000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001008008215000,
     transportedSparse sym106 (by decide +kernel) (by decide +kernel) win_6007500001_1001000008215080,
     True.intro⟩

public theorem win_2004601060_20004080008211 : Winning 26 0x2004601060 0x20004080008211 :=
  nodePacked 63 1 false
    [(0x6fced48c0b0a6d86, .force 23 20 (.force 18 30 (.force 3 43 (.force 33 48 (.fork 41 45 60))))),
    (0x110b0000900008, .force 30 18 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.force 60 62 (.fork 28 19 44))))))),
    (0x201130010000, .force 52 7 (.force 23 20 (.force 3 43 (.force 60 41 (.force 48 56 (.fork 18 30 33)))))),
    (0x1000000240040000, .force 29 46 (.force 25 17 (.force 24 27 (.force 48 36 (.force 49 13 (.force 51 50 (.force 19 28 (.force 3 35 (.fork 23 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601060_20804080008011 : Winning 26 0x2004601060 0x20804080008011 :=
  nodePacked 63 1 false
    [(0x7fdf779f7b0f6d86, .force 3 9 (.fork 23 20 43)),
    (0x80000900008, .force 29 46 (.force 25 17 (.force 13 49 (.force 1 9 (.fork 61 41 45))))),
    (0x200, .force 23 20 (.force 18 30 (.force 3 43 (.force 33 48 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004601060_8020004080008011 : Winning 26 0x2004601060 0x8020004080008011 :=
  nodePacked 47 1 false
    [(0xbde7b9e7b9e2b8a, .force 42 32 (.force 2 62 (.fork 10 14 58))),
    (0x6000040100014404, .force 52 7 (.force 3 9 (.force 18 30 (.force 48 33 (.fork 60 41 56))))),
    (0x1000000000000000, .force 30 18 (.force 42 32 (.force 9 3 (.force 1 13 (.force 61 41 (.force 2 62 (.fork 10 14 58)))))))]
    [48, 58] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_200ea04008_900000148b000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_200ea04008_800100148b000,
     True.intro⟩

public theorem win_2004602018_400400200d080 : Winning 26 0x2004602018 0x400400200d080 :=
  nodePacked 51 0 false
    [(0xcfd3fd9ff99f0d45, .force 5 53 (.force 1 9 (.fork 41 60 61))),
    (0x3020020000000222, .force 23 20 (.force 31 16 (.fork 19 27 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004602018_400400280d000 : Winning 26 0x2004602018 0x400400280d000 :=
  nodePacked 51 0 false
    [(0xffc3ff9ff91f0f07, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 41 60 (.force 45 33 (.fork 61 1 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004602048_400400280d000 : Winning 26 0x2004602048 0x400400280d000 :=
  nodePacked 51 0 false
    [(0xffc3ff9ff91f0f07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 41 60 (.force 45 33 (.fork 61 1 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620012_b000002000000d : Winning 26 0x2004620012 0xb000002000000d :=
  nodePacked 54 5 false
    [(0xff0fffdf0b90ffe0, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 33 49 (.fork 41 45 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620014_b000002000000b : Winning 26 0x2004620014 0xb000002000000b :=
  nodePacked 54 5 false
    [(0xff0fffdf0b90ffe0, .force 18 30 (.fork 16 19 31)),
    (0xd00d0000, .force 6 38 (.force 10 14 (.fork 42 58 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620018_400020841101 : Winning 26 0x2004620018 0x400020841101 :=
  nodePacked 63 1 false
    [(0x7fcfbfdfdb19ee06, .force 7 52 (.fork 5 6 53)),
    (0x300000000000e0, .force 31 16 (.fork 15 47 48))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620018_8000000020841101 : Winning 26 0x2004620018 0x8000000020841101 :=
  nodePacked 46 1 false
    [(0x7fcfbfdfdb19ee06, .force 7 52 (.fork 5 6 53)),
    (0x300000000000e0, .force 41 60 (.force 33 45 (.fork 1 49 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620102_20041059 : Winning 26 0x2004620102 0x20041059 :=
  nodePacked 9 2 false
    [(0x7fdebfdddb99cc84, .fork 5 13 53),
    (0x20, .force 7 52 (.force 33 49 (.fork 41 45 61))),
    (0x21000000002000, .force 33 49 (.fork 41 45 61)),
    (0x200000000, .force 48 15 (.fork 5 13 53))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620302_400020041059,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620302_8000000020041059,
     True.intro⟩

public theorem win_2004620102_20041219 : Winning 26 0x2004620102 0x20041219 :=
  nodePacked 6 2 false
    [(0x5ffd9ddddb99eca4, .force 33 49 (.fork 41 45 61)),
    (0x200000000, .force 48 15 (.force 16 31 (.force 20 23 (.force 41 61 (.force 7 52 (.force 56 11 (.fork 24 28 40))))))),
    (0x2002220000000000, .force 52 7 (.force 53 5 (.fork 54 38 55)))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620142_400020041219,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620142_8000000020041219,
     True.intro⟩

public theorem win_2004620102_400020041019 : Winning 26 0x2004620102 0x400020041019 :=
  nodePacked 63 2 false
    [(0x5ffd9ddddb99eca4, .force 33 49 (.fork 41 45 61)),
    (0x2002220200000000, .force 48 15 (.fork 53 5 58))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1026080402020_8420c00000009040,
     transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1026080402020_8420800020009040,
     True.intro⟩

public theorem win_2004620102_8000000020041019 : Winning 26 0x2004620102 0x8000000020041019 :=
  nodePacked 46 2 false
    [(0x5ffd95dddb19eca4, .force 33 49 (.fork 41 45 61)),
    (0x2000200000000, .force 48 15 (.force 41 61 (.force 11 56 (.force 9 10 (.fork 5 13 53))))),
    (0x2000220000000000, .force 5 53 (.force 49 33 (.force 48 15 (.fork 13 9 25)))),
    (0x80000000000, .force 23 20 (.force 33 49 (.fork 41 45 61)))]
    [6, 9, 23] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00082_100000000810840d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00082_100000000810802d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00082_100000004810800d,
     True.intro⟩

public theorem win_2004620108_400020841011 : Winning 26 0x2004620108 0x400020841011 :=
  nodePacked 63 1 false
    [(0x7ffe3fde5b186ee6, .force 31 16 (.fork 15 47 48)),
    (0x1800180018000, .force 41 60 (.force 1 61 (.fork 33 45 49)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620108_8000000020841011 : Winning 26 0x2004620108 0x8000000020841011 :=
  nodePacked 46 1 false
    [(0x7bcebfceda186666, .force 15 48 (.fork 7 11 52)),
    (0x431001101010880, .force 41 60 (.force 33 45 (.fork 1 49 61))),
    (0x8000, .force 5 53 (.force 41 60 (.force 11 56 (.force 9 10 (.fork 1 13 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620120_2000000200b011 : Winning 26 0x2004620120 0x2000000200b011 :=
  nodePacked 14 1 false
    [(0x7fd77f9f39900ece, .force 16 31 (.fork 18 19 30)),
    (0x80088000c0090000, .force 38 50 (.force 6 54 (.force 10 2 (.force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))),
    (0x40000, .force 16 31 (.force 20 23 (.force 24 28 (.force 52 7 (.force 56 40 (.force 60 48 (.fork 41 3 11)))))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004624120_2000400200b011,
     True.intro⟩

public theorem win_2004620120_20000020041091 : Winning 26 0x2004620120 0x20000020041091 :=
  nodePacked 63 1 false
    [(0x7fde7fde5b986e4e, .force 31 16 (.fork 15 47 48)),
    (0x1800180018000, .force 23 20 (.force 3 43 (.force 60 41 (.force 62 61 (.force 42 2 (.force 59 25 (.force 51 55 (.force 58 10 (.fork 54 50 57)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620120_20004002003011 : Winning 26 0x2004620120 0x20004002003011 :=
  nodePacked 51 1 false
    [(0xffd7ff9f39900ece, .force 18 30 (.fork 16 19 31)),
    (0xc00c4000, .force 15 48 (.force 23 20 (.force 39 27 (.fork 7 52 55))))]
    [15, 16] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2804641040_d004042080008,
     moveForcesPacked 48 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2804649040_d004042080088),
     True.intro⟩

public theorem win_2004620120_28000002003011 : Winning 26 0x2004620120 0x28000002003011 :=
  nodePacked 38 1 false
    [(0xffd7ff9f39900ece, .force 18 30 (.fork 16 19 31)),
    (0x4000, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0x8000, .force 14 50 (.force 18 30 (.fork 16 19 31))),
    (0x80090000, .force 6 54 (.force 14 50 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x40000, .force 16 31 (.force 48 15 (.force 14 50 (.force 20 23 (.force 52 7 (.force 24 28 (.fork 56 40 60))))))),
    (0x40000000, .force 16 31 (.force 18 19 (.force 50 14 (.force 15 48 (.force 2 34 (.force 54 6 (.fork 62 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004620220_20000002019048 : Winning 26 0x2004620220 0x20000002019048 :=
  nodePacked 38 0 false
    [(0x90009000900111, .force 1 13 (.force 14 50 (.force 41 61 (.fork 33 45 49)))),
    (0xff4fff0ff90c0c06, .force 7 52 (.force 55 4 (.fork 23 20 39))),
    (0x2000, .force 14 50 (.force 7 52 (.force 55 4 (.fork 23 20 39)))),
    (0x4000, .force 13 1 (.force 7 52 (.force 55 4 (.fork 23 20 39))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2406640040_9004040030081,
     True.intro⟩

public theorem win_2004621020_20040002002111 : Winning 26 0x2004621020 0x20040002002111 :=
  nodePacked 59 1 false
    [(0xf7dffbdf3990cece, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 48 15 (.force 36 24 (.force 39 38 (.force 7 52 (.fork 23 20 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621020_820000002002111 : Winning 26 0x2004621020 0x820000002002111 :=
  nodePacked 42 1 false
    [(0xf7dffbdf3990cece, .force 18 30 (.fork 16 19 31)),
    (0xc00d0000, .force 7 52 (.force 48 15 (.force 36 24 (.force 39 38 (.fork 23 20 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621040_8044402000081 : Winning 26 0x2004621040 0x8044402000081 :=
  nodePacked 46 1 false
    [(0xf7f7bb9b3990ee3e, .force 16 31 (.fork 18 19 30)),
    (0xc00d0000, .force 53 5 (.force 63 29 (.fork 48 15 58)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00401_80000e000020400a,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00401_a0000e0000204008,
     True.intro⟩

public theorem win_2004621040_8404402000081 : Winning 26 0x2004621040 0x8404402000081 :=
  nodePacked 42 1 false
    [(0xbbf7bb9bf99dab3a, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 16 31 (.fork 18 19 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621200_40002000d11 : Winning 26 0x2004621200 0x40002000d11 :=
  nodePacked 59 1 false
    [(0xf7fefbdf399060ee, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0x10000c00d8000, .force 5 53 (.force 1 13 (.force 3 6 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004621200_800000002000d11 : Winning 26 0x2004621200 0x800000002000d11 :=
  nodePacked 42 1 false
    [(0xf7fef3df319060ee, .force 15 48 (.force 16 31 (.fork 18 19 30))),
    (0x10000c00d8000, .force 5 53 (.force 3 6 (.force 1 13 (.fork 41 60 61))))]
    [27, 43] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24002648400_100000005000b88,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24002648400_100010004000b88,
     True.intro⟩

public theorem win_2004621800_20002000711 : Winning 26 0x2004621800 0x20002000711 :=
  nodePacked 57 1 false
    [(0xf5eef9def99c6066, .force 15 48 (.fork 7 3 52)),
    (0x11000000008088, .force 5 53 (.force 16 31 (.fork 18 19 30))),
    (0x100010000, .force 7 52 (.fork 15 3 48))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000808409003_8008000080b80008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000808409003_8080080b80008,
     True.intro⟩

public theorem win_2004621800_40002000711 : Winning 26 0x2004621800 0x40002000711 :=
  nodePacked 59 1 false
    [(0xf5eef9def99c6066, .force 15 48 (.fork 7 3 52)),
    (0x211000100010088, .force 41 56 (.force 1 61 (.fork 33 45 49))),
    (0x8000, .force 5 53 (.force 16 31 (.fork 18 19 30)))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym88 (by decide +kernel) (by decide +kernel) win_1028000809005_80088d0800000008,
     True.intro⟩

public theorem win_2004621800_800000002000711 : Winning 26 0x2004621800 0x800000002000711 :=
  nodePacked 42 1 false
    [(0xf5dff9df3990e0ce, .force 5 53 (.force 18 30 (.fork 16 19 31))),
    (0x200000c00d0020, .force 15 48 (.force 32 47 (.fork 7 3 52)))]
    [41, 57] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24002648100_100040004000e88,
     moveForcesPacked 41 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_26006c02001_202200000020022e),
     True.intro⟩

public theorem win_2004622100_20049031 : Winning 26 0x2004622100 0x20049031 :=
  nodePacked 10 1 false
    [(0x73edbbcfd9894a4e, .force 7 52 (.force 25 49 (.fork 42 58 59))),
    (0xc10041002100000, .force 11 9 (.force 41 56 (.force 1 61 (.fork 33 45 49)))),
    (0x2000000000000, .force 11 9 (.force 41 56 (.force 42 58 (.force 43 40 (.fork 59 25 27)))))]
    [7, 46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622500_200490b1,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622500_400020049031,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004622500_8000000020049031,
     True.intro⟩

public theorem win_2004622100_400020049011 : Winning 26 0x2004622100 0x400020049011 :=
  nodePacked 63 1 false
    [(0x2000020000024a, .force 25 49 (.force 20 23 (.force 16 31 (.fork 28 19 24)))),
    (0x7fddbfddd9994c84, .force 5 53 (.force 1 9 (.fork 49 25 33))),
    (0x2000002000000, .force 5 53 (.force 23 20 (.force 1 9 (.force 3 43 (.fork 41 60 61)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1040000849003_4000000004712004,
     True.intro⟩

public theorem win_2004622100_8000000020049011 : Winning 26 0x2004622100 0x8000000020049011 :=
  nodePacked 46 1 false
    [(0x7ff53f5f40004ace, .force 25 49 (.force 28 19 (.force 24 27 (.fork 20 16 23)))),
    (0x800801b990400, .force 5 53 (.force 1 9 (.force 33 49 (.fork 41 45 61)))),
    (0x800000000000, .force 31 16 (.force 5 53 (.force 9 1 (.force 52 7 (.force 11 10 (.force 41 56 (.force 23 20 (.force 27 19 (.fork 25 24 49))))))))),
    (0x2000000000000, .force 31 16 (.force 5 53 (.force 9 1 (.force 52 7 (.force 11 10 (.force 41 56 (.force 23 20 (.force 27 19 (.fork 25 24 57)))))))))]
    [5, 31] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00012_100000000810104d,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006c00012_100000001810100d,
     True.intro⟩

public theorem win_2004629000_12000a0002011 : Winning 26 0x2004629000 0x12000a0002011 :=
  nodePacked 61 1 false
    [(0x222000200000022, .force 7 52 (.force 3 11 (.force 60 41 (.force 63 62 (.fork 23 20 43))))),
    (0xdddcdddc0b984fc4, .force 1 41 (.force 49 33 (.fork 53 5 57))),
    (0x40008, .force 1 41 (.force 53 5 (.fork 49 33 57))),
    (0x10000000, .force 30 18 (.force 1 41 (.force 53 5 (.fork 49 33 57)))),
    (0x20000000000, .force 20 23 (.force 7 52 (.force 3 11 (.force 6 9 (.force 38 54 (.force 39 36 (.fork 51 25 27)))))))]
    [16, 30, 32] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000404409003_4002000340424,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000404409003_4002000344404,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000404409003_24002000340404,
     True.intro⟩

public theorem win_2004629000_12000a0010011 : Winning 26 0x2004629000 0x12000a0010011 :=
  nodePacked 32 1 false
    [(0xfff4df1e009c0fee, .force 13 14 (.force 25 49 (.force 51 38 (.fork 27 24 39)))),
    (0x4000, .force 5 53 (.force 7 52 (.force 3 11 (.force 9 6 (.force 13 1 (.force 25 49 (.fork 41 57 60))))))),
    (0xa00c01b000000, .force 30 18 (.force 42 47 (.force 62 2 (.fork 14 13 46))))]
    [13, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104629000_12000a0012011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2104629000_12000e0010011,
     True.intro⟩

public theorem win_2004629000_12000e0000011 : Winning 26 0x2004629000 0x12000e0000011 :=
  nodePacked 28 1 false
    [(0xbffc9fde09940fee, .force 13 14 (.fork 25 19 49)),
    (0x4002400002084000, .force 7 52 (.force 3 11 (.fork 60 41 44)))]
    [13, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006388008_1008088800083,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006388008_1008088810003,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006388008_1008188800003,
     True.intro⟩

public theorem win_2004629000_12001a0000011 : Winning 26 0x2004629000 0x12001a0000011 :=
  nodePacked 16 1 false
    [(0xdffedfde0b904fee, .fork 18 19 30),
    (0x20000000000c0000, .force 13 14 (.force 25 49 (.force 51 38 (.fork 27 24 39)))),
    (0x10000000, .force 30 18 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 51 38 39)))))]
    [13, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004639000_12001a0002011,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004639000_12001e0000011,
     True.intro⟩

public theorem win_2004681001_b004002012000 : Winning 26 0x2004681001 0xb004002012000 :=
  nodePacked 50 1 false
    [(0x3ff0fb9bb992cffa, .force 18 30 (.force 2 34 (.fork 42 62 63))),
    (0xc000040440040004, .force 20 23 (.force 52 7 (.fork 4 8 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700042_1000004000812220 : Winning 26 0x2004700042 0x1000004000812220 :=
  nodePacked 2 0 false
    [(0xbfffb9ffb0e9999, .force 42 62 (.fork 10 14 58)),
    (0xe400040000004400, .force 7 52 (.force 3 0 (.fork 15 11 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004700042_1000004080802220 : Winning 26 0x2004700042 0x1000004080802220 :=
  nodePacked 42 0 false
    [(0xabfffb9f73079999, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 32 47 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 41 43 61)))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6026300100_8102010001420002,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_6026300100_8102010201420000,
     True.intro⟩

public theorem win_2004700120_1020000000841011 : Winning 26 0x2004700120 0x1020000000841011 :=
  nodePacked 28 1 false
    [(0xefdfffdf6a0aeece, .fork 16 24 31),
    (0x1010000, .force 25 19 (.force 17 29 (.force 13 49 (.force 9 1 (.force 11 10 (.fork 41 56 57)))))),
    (0x80000000, .force 24 16 (.fork 25 19 27))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004721000_810000002840101 : Winning 26 0x2004721000 0x810000002840101 :=
  nodePacked 42 1 false
    [(0xf7eefbcf68086ade, .force 48 15 (.force 24 36 (.fork 16 28 31))),
    (0x1091010020, .force 2 62 (.force 10 58 (.force 14 6 (.fork 15 13 48)))),
    (0x1000000008400, .force 2 62 (.force 16 31 (.force 28 24 (.force 60 44 (.force 41 3 (.force 33 45 (.fork 1 49 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004721000_810040002840001 : Winning 26 0x2004721000 0x810040002840001 :=
  nodePacked 8 1 false
    [(0xf7eefbcf68086ade, .force 48 15 (.force 24 36 (.fork 16 28 31))),
    (0x1001000008420, .force 16 31 (.force 24 28 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))),
    (0x90010000, .force 48 15 (.force 24 36 (.force 56 40 (.force 41 11 (.force 1 61 (.fork 33 45 49)))))),
    (0x1000000, .force 15 48 (.force 13 14 (.force 5 53 (.force 1 9 (.force 33 49 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004809088_4001008000600804 : Winning 26 0x2004809088 0x4001008000600804 :=
  nodePacked 42 0 false
    [(0x37fe735e731f6773, .force 63 43 (.fork 47 31 32)),
    (0x8800880188000000, .force 6 9 (.force 5 4 (.fork 10 0 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004809088_4001048000600800 : Winning 26 0x2004809088 0x4001048000600800 :=
  nodePacked 2 0 false
    [(0x641, .force 63 43 (.force 13 14 (.force 25 49 (.force 27 24 (.fork 31 19 47))))),
    (0x3ffefb5ffb1f0132, .force 14 13 (.fork 6 9 10)),
    (0x8000000000006000, .force 0 1 (.force 5 10 (.fork 4 6 8)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004a09040_80010040b0400000 : Winning 26 0x2004a09040 0x80010040b0400000 :=
  nodePacked 30 0 false
    [(0x6000040000006425, .force 3 9 (.force 11 7 (.force 41 56 (.fork 45 33 60)))),
    (0x1bdedb9f09170b9a, .force 14 13 (.force 10 2 (.fork 5 0 53))),
    (0x400200000000000, .force 53 5 (.force 13 14 (.force 25 49 (.force 27 24 (.force 3 9 (.force 7 11 (.fork 39 51 55)))))))]
    [19, 25, 53] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2024c09020_810000022000d8,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2024c09020_10040022000d8,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2024c09020_10000022400d8,
     True.intro⟩

public theorem win_2004a09040_80010040e0400000 : Winning 26 0x2004a09040 0x80010040e0400000 :=
  nodePacked 28 0 false
    [(0x7bdeff9f0b1f6007, .force 3 9 (.force 7 11 (.fork 5 4 53))),
    (0xb98, .force 14 13 (.force 10 2 (.fork 5 0 53))),
    (0x20, .force 14 13 (.force 2 10 (.force 3 9 (.force 1 0 (.force 11 7 (.fork 41 56 61)))))),
    (0x400000000000400, .force 53 5 (.force 3 9 (.force 11 7 (.force 13 14 (.force 41 56 (.force 49 25 (.fork 61 1 57)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2014a09040_80210040e0400000,
     True.intro⟩

public theorem win_2004a09040_80210040a0400000 : Winning 26 0x2004a09040 0x80210040a0400000 :=
  nodePacked 58 0 false
    [(0x5bdedb9f0b1f0bbb, .force 14 13 (.fork 10 2 42)),
    (0x2000200000006004, .force 3 9 (.force 7 11 (.force 5 4 (.fork 10 0 42)))),
    (0x40000000400, .force 13 14 (.force 25 49 (.force 9 3 (.force 1 5 (.fork 41 57 61)))))]
    [28, 30] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2224c09000_10000022400d8,
     transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2224c09000_10000022400e8,
     True.intro⟩

public theorem win_2004c0200a_2000220022200800 : Winning 26 0x2004c0200a 0x2000220022200800 :=
  nodePacked 17 0 false
    [(0xdffedddfd91d0595, .force 9 5 (.force 15 48 (.fork 12 6 14))),
    (0x100000000d060, .force 0 2 (.force 51 34 (.force 19 35 (.fork 18 16 30))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004c2200a_2000220022200a00,
     True.intro⟩

public theorem win_2004c21080_10000022208048 : Winning 26 0x2004c21080 0x10000022208048 :=
  nodePacked 42 0 false
    [(0xbf0bbb0b99092f23, .force 39 55 (.force 38 36 (.force 2 62 (.force 34 46 (.fork 18 30 50))))),
    (0x4004000040044004, .force 39 55 (.force 47 32 (.force 35 43 (.force 38 36 (.force 46 34 (.fork 44 41 45)))))),
    (0xe000d000100010, .force 2 62 (.force 18 30 (.force 16 19 (.force 34 50 (.force 58 10 (.force 32 47 (.fork 0 48 51))))))),
    (0x400400000000, .force 10 58 (.force 18 30 (.force 16 19 (.force 39 55 (.force 32 47 (.force 48 0 (.fork 36 24 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004e00a00_801010e8 : Winning 26 0x2004e00a00 0x801010e8 :=
  nodePacked 4 0 false
    [(0xc000900c505, .force 41 56 (.force 1 61 (.force 25 57 (.force 17 29 (.fork 33 45 49))))),
    (0xf4fff1df700f2002, .force 8 10 (.force 41 56 (.force 25 57 (.force 59 42 (.fork 27 24 43))))),
    (0xb00020002000000, .force 18 30 (.force 38 55 (.force 36 39 (.force 50 14 (.force 2 34 (.force 10 8 (.fork 42 58 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601001_800500a018000 : Winning 26 0x2005601001 0x800500a018000 :=
  nodePacked 39 1 false
    [(0xff67ff0ff00e6f6e, .force 7 52 (.fork 23 20 55)),
    (0x90000000900090, .force 18 30 (.force 53 5 (.force 63 42 (.force 48 58 (.force 3 33 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601001_800d002018000 : Winning 26 0x2005601001 0x800d002018000 :=
  nodePacked 27 1 false
    [(0xeee7fe0ff00e6eee, .force 8 4 (.force 40 56 (.fork 20 23 60))),
    (0x10000000000110, .force 42 63 (.force 2 62 (.force 3 1 (.force 6 9 (.fork 10 14 58))))),
    (0x1100010000900000, .force 4 8 (.force 5 53 (.fork 7 6 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601001_b005002010000 : Winning 26 0x2005601001 0xb005002010000 :=
  nodePacked 50 1 false
    [(0xeef0fe8ff80eeeee, .force 20 23 (.force 8 4 (.fork 40 56 60))),
    (0x1100010000900110, .force 18 30 (.force 2 34 (.fork 42 62 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005601001_d005002010000 : Winning 26 0x2005601001 0xd005002010000 :=
  nodePacked 49 1 false
    [(0xeef0fe8ff80eeeee, .force 8 4 (.force 20 23 (.fork 40 56 60))),
    (0x1100010000900110, .force 5 53 (.force 10 15 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2005708000_1001200040810001 : Winning 26 0x2005708000 0x1001200040810001 :=
  nodePacked 32 1 false
    [(0xef0edf0eba0e7f4e, .force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54)))),
    (0xe000d0000000b0, .force 25 27 (.force 13 49 (.force 12 14 (.force 19 28 (.force 29 17 (.force 47 42 (.fork 63 31 46)))))))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2105708000_1011200040810001,
     True.intro⟩

end TicTacToe.Qubic
