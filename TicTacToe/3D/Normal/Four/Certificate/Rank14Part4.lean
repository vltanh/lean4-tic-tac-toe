module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank15

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_9074051a20900_b0008018e4d0001 : Winning 19 0x9074051a20900 0xb0008018e4d0001 :=
  nodePacked 58 1 false
    [(0xe0f6e0a62010e6fe, .force 12 36 (.fork 44 35 60)),
    (0x1000101800001000, .force 1 61 (.fork 49 33 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074051a20900_d0008018e4d0001 : Winning 19 0x9074051a20900 0xd0008018e4d0001 :=
  nodePacked 57 1 false
    [(0xe0b6e0ae2010e6fe, .force 12 36 (.fork 60 44 54)),
    (0x1040101000001000, .force 1 61 (.fork 49 33 50))]
    [] (by decide +kernel)
    True.intro

public theorem win_9074059220108_8100080186cd8001 : Winning 19 0x9074059220108 0x8100080186cd8001 :=
  nodePacked 47 1 false
    [(0x6ef660a620106ad6, .force 12 36 (.fork 44 35 60)),
    (0x1000101800001000, .force 49 50 (.fork 1 33 61))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_91e20a9440801_18000108163b1048,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_91e20a9440801_18000108163b1208,
     True.intro⟩

public theorem win_910c0a4c04a04_8004e808000d9048 : Winning 19 0x910c0a4c04a04 0x8004e808000d9048 :=
  nodePacked 17 0 false
    [(0x7ff20737080025b3, .force 30 28 (.fork 21 20 25)),
    (0x13300000, .force 7 55 (.fork 37 36 52))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_910c0a4c24a04_8004e808400d9048,
     True.intro⟩

public theorem win_910c0a4c04a04_8004e808400c9048 : Winning 19 0x910c0a4c04a04 0x8004e808400c9048 :=
  nodePacked 60 0 false
    [(0x6ee205371b3025b3, .fork 56 41 52),
    (0x110020000020000, .force 16 21 (.force 42 62 (.fork 10 8 58)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym189 (by decide +kernel) (by decide +kernel) win_1204c094129221_8001200be82590,
     True.intro⟩

public theorem win_91280a6804940_8100e80841089208 : Winning 19 0x91280a6804940 0x8100e80841089208 :=
  nodePacked 60 0 false
    [(0x6ef60577185424b7, .fork 21 16 17),
    (0x230000, .fork 50 38 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_9160088504039_1084004017231402 : Winning 19 0x9160088504039 0x1084004017231402 :=
  nodePacked 29 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 7 6 (.fork 52 36 37)),
    (0x2000000000000, .force 33 18 (.fork 19 23 35))]
    [19, 33] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8544039_10840042172b1402),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8504039_1084004217231402,
     True.intro⟩

public theorem win_91600a8500039_1084004017231402 : Winning 19 0x91600a8500039 0x1084004017231402 :=
  nodePacked 14 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 7 6 (.fork 52 36 37)),
    (0x2000000000000, .force 33 18 (.fork 19 23 35))]
    [19, 33] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8544039_10840042172b1402),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8504039_1084004217231402,
     True.intro⟩

public theorem win_91600a8504029_1004004017231412 : Winning 19 0x91600a8504029 0x1004004017231412 :=
  nodePacked 55 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 63 59 (.fork 15 39 47)),
    (0x2000000000000, .force 33 18 (.fork 19 23 35))]
    [19, 33] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_19860051a22049_800200248e4d8284),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_19860051a02049_800200248e4c8284,
     True.intro⟩

public theorem win_91600a8504029_1004004217231402 : Winning 19 0x91600a8504029 0x1004004217231402 :=
  nodePacked 49 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 43 40 (.force 11 59 (.fork 15 7 39)))]
    [4, 19, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_1004004217231412,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_10040042172b1402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_1084004217231402,
     True.intro⟩

public theorem win_91600a8504029_1084004017231402 : Winning 19 0x91600a8504029 0x1084004017231402 :=
  nodePacked 4 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 7 6 (.fork 52 36 37)),
    (0x2000000000000, .force 33 18 (.fork 19 23 35))]
    [19, 33] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8544039_10840042172b1402),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91600a8504039_1084004217231402,
     True.intro⟩

public theorem win_91c40c0201219_9080e20a02008142 : Winning 19 0x91c40c0201219 0x9080e20a02008142 :=
  nodePacked 37 2 false
    [(0xf7401043cdc6ca4, .force 32 16 (.fork 36 24 39)),
    (0x100010000, .force 34 17 (.force 49 50 (.fork 36 24 39))),
    (0x1000020000, .force 49 50 (.fork 16 26 32)),
    (0x1000000, .force 32 16 (.fork 36 39 40)),
    (0x8000000000, .force 32 16 (.fork 36 24 40)),
    (0x2000000000000, .force 17 34 (.force 32 16 (.fork 36 24 39)))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91c60c0201219_b080e20a02008142,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_91c60c0201219_d080e20a02008142,
     True.intro⟩

public theorem win_91c40c0201219_b080e20802008142 : Winning 19 0x91c40c0201219 0xb080e20802008142 :=
  nodePacked 62 2 false
    [(0xf7601b419da4ca4, .force 33 18 (.fork 16 26 32)),
    (0x104052000, .force 29 28 (.force 22 2 (.force 20 23 (.fork 36 24 52))))]
    [29, 33] (by decide +kernel)
    ⟨transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1824e014429202_324302106a202080,
     transportedSparse sym157 (by decide +kernel) (by decide +kernel) win_1824e014429202_724102106a202080,
     True.intro⟩

public theorem win_91c40c0201219_d080e20802008142 : Winning 19 0x91c40c0201219 0xd080e20802008142 :=
  nodePacked 61 2 false
    [(0xf7601b439da6ca4, .force 33 18 (.fork 16 26 32)),
    (0x104050000, .force 49 50 (.force 53 57 (.force 37 5 (.fork 36 24 39))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_1a0660a1441048_104100130e2b0280,
     True.intro⟩

public theorem win_9211096402540_11100000481898b1 : Winning 19 0x9211096402540 0x11100000481898b1 :=
  nodePacked 3 1 false
    [(0xe6e0d6cf21a74206, .fork 49 37 50),
    (0x6082000000000, .force 59 42 (.force 21 16 (.fork 29 17 61)))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_9211096402548_19100000481898b1,
     True.intro⟩

public theorem win_92208a6804940_8100d88019009208 : Winning 19 0x92208a6804940 0x8100d88019009208 :=
  nodePacked 60 0 false
    [(0x6ef00537406e24b7, .fork 50 38 49),
    (0x6004000100000, .force 16 21 (.force 42 59 (.fork 10 2 58)))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym125 (by decide +kernel) (by decide +kernel) win_1204c094129221_8001200be82590,
     True.intro⟩

public theorem win_b1600a8500029_1004004217231402 : Winning 19 0xb1600a8500029 0x1004004217231402 :=
  nodePacked 14 2 false
    [(0xef70e9b54004abc4, .fork 19 23 35),
    (0x800800000, .force 43 40 (.force 11 59 (.fork 15 7 39)))]
    [4, 19, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_1004004217231412,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_10040042172b1402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_b1600a8504029_1084004217231402,
     True.intro⟩

public theorem win_1200c19030060d_8084200ac821a2 : Winning 19 0x1200c19030060d 0x8084200ac821a2 :=
  nodePacked 59 4 false
    [(0xf76d7b1e60078810, .fork 6 12 14),
    (0x5040, .force 4 36 (.fork 16 24 26)),
    (0x1000000, .force 26 16 (.fork 6 12 14)),
    (0x4000000, .force 24 16 (.fork 6 12 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_1280c01830060d_80042182c821a2 : Winning 19 0x1280c01830060d 0x80042182c821a2 :=
  nodePacked 59 4 false
    [(0xf76d7b1e65078810, .fork 6 12 14),
    (0x5040, .force 4 36 (.fork 43 11 35))]
    [] (by decide +kernel)
    True.intro

public theorem win_1280c09030060d_8004210ac821a2 : Winning 19 0x1280c09030060d 0x8004210ac821a2 :=
  nodePacked 59 4 false
    [(0xf76d7b1e60078810, .fork 6 12 14),
    (0x5040, .force 4 36 (.fork 16 24 26)),
    (0x1000000, .force 26 16 (.fork 14 6 50)),
    (0x4000000, .force 24 16 (.fork 6 12 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_14046092861009_b00100d718014 : Winning 19 0x14046092861009 0xb00100d718014 :=
  nodePacked 39 1 false
    [(0x7fe0b30b40086fe2, .force 46 34 (.fork 63 29 43)),
    (0x8000480420000000, .force 9 6 (.force 41 57 (.fork 44 35 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_14046092861009_b00900d710014 : Winning 19 0x14046092861009 0xb00900d710014 :=
  nodePacked 15 1 false
    [(0x7fe07b0e60086fe2, .fork 47 32 63),
    (0x8000800100000000, .force 30 29 (.fork 60 44 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_18041026a08249_8e8000e0004210a4 : Winning 19 0x18041026a08249 0x8e8000e0004210a4 :=
  nodePacked 56 1 false
    [(0x66eb0e491c6d12, .force 48 60 (.fork 16 31 32)),
    (0x7000100190010000, .force 24 27 (.force 8 40 (.fork 11 10 41)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_1886410490b108_110111248b484001,
     True.intro⟩

public theorem win_18047022848211_88a14082001010e8 : Winning 19 0x18047022848211 0x88a14082001010e8 :=
  nodePacked 58 1 false
    [(0x7346bb09dd496d06, .fork 17 21 34),
    (0x400220000, .force 32 47 (.force 44 40 (.fork 41 35 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18047022848211_8c814082001010e8 : Winning 19 0x18047022848211 0x8c814082001010e8 :=
  nodePacked 53 1 false
    [(0x7046bb09dd496d06, .fork 17 21 34),
    (0x100000400220000, .force 57 41 (.fork 49 13 61))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28042237818041_8401e000881e1208,
     True.intro⟩

public theorem win_1806401020b624_10000128024840db : Winning 19 0x1806401020b624 0x10000128024840db :=
  nodePacked 20 8 false
    [(0x500000004000900, .force 24 16 (.force 34 46 (.force 48 36 (.fork 50 18 49)))),
    (0xeae7f897e9870000, .force 26 58 (.fork 11 8 56))]
    [] (by decide +kernel)
    True.intro

public theorem win_1810400860ec41_1141028015001226 : Winning 19 0x1810400860ec41 0x1141028015001226 :=
  nodePacked 36 3 false
    [(0xeca6ec2fe00f0088, .fork 20 4 23),
    (0x800110, .force 40 32 (.fork 7 3 37))]
    [20, 25, 40, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141028015101226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141028017001226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1141038015001226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810500860ec41_1341028015001226,
     True.intro⟩

public theorem win_1810400860ec41_1141028016001226 : Winning 19 0x1810400860ec41 0x1141028016001226 :=
  nodePacked 57 3 false
    [(0x2000000088, .force 55 4 (.fork 63 42 59)),
    (0xeca6ed0fe09f0110, .fork 7 3 37)]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1e1622480a8001_1101208417441006,
     transportedSparse sym40 (by decide +kernel) (by decide +kernel) win_1e1622480a8001_1101209416441006,
     True.intro⟩

public theorem win_1810400860ec41_1141029014001226 : Winning 19 0x1810400860ec41 0x1141029014001226 :=
  nodePacked 24 3 false
    [(0x2000000088, .force 55 4 (.fork 59 43 63)),
    (0xeca6ed0fe09f0110, .fork 7 3 37)]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810400960ec41_1141029016001226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810400960ec41_1341029014001226,
     True.intro⟩

public theorem win_1810400860ec41_1341028014001226 : Winning 19 0x1810400860ec41 0x1341028014001226 :=
  nodePacked 25 3 false
    [(0xe0a4ed0fe09f0118, .fork 37 7 49),
    (0x402002000000080, .force 59 43 (.fork 42 8 63))]
    [24, 36, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810400a60ec41_1341028015001226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810400a60ec41_1341029014001226,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1810400a60ec41_1b41028014001226,
     True.intro⟩

public theorem win_18106201058324_1011d001010db : Winning 19 0x18106201058324 0x1011d001010db :=
  nodePacked 60 10 false
    [(0xefe6cc80beea6c00, .fork 45 30 41),
    (0x220040000000, .force 54 57 (.fork 53 21 55))]
    [] (by decide +kernel)
    True.intro

public theorem win_18122441218058_41015b04405021 : Winning 19 0x18122441218058 0x41015b04405021 :=
  nodePacked 50 1 false
    [(0xafa2e88008802f82, .force 18 2 (.force 17 19 (.force 29 25 (.fork 28 20 31)))),
    (0x400020e0004, .force 28 20 (.force 60 45 (.force 31 29 (.force 63 47 (.fork 61 1 62))))),
    (0xb0100000, .force 60 45 (.force 7 11 (.force 39 27 (.force 23 55 (.force 61 1 (.fork 63 43 62)))))),
    (0x5000000000000000, .force 20 28 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.fork 18 2 17)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_18122441218058_45015b04401021 : Winning 19 0x18122441218058 0x45015b04401021 :=
  nodePacked 14 1 false
    [(0xa000000020000002, .force 20 28 (.force 45 60 (.fork 46 47 62))),
    (0xfa28c809a8e2f84, .force 62 46 (.force 60 45 (.fork 61 1 63))),
    (0x400000100000, .force 60 45 (.force 2 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 61 1 (.fork 63 43 62))))))),
    (0x1000200000000000, .force 20 28 (.force 61 1 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.force 19 31 (.force 17 18 (.force 10 2 (.force 9 8 (.fork 25 29 57)))))))))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1812244121c058_4045015b04401021,
     True.intro⟩

public theorem win_1816020101c382_101190010147d : Winning 19 0x1816020101c382 0x101190010147d :=
  nodePacked 60 11 false
    [(0xeda6e8e4fcee2800, .fork 57 25 54),
    (0x240000002000000, .fork 37 22 45)]
    [] (by decide +kernel)
    True.intro

public theorem win_18385124404101_11050700d1109000 : Winning 19 0x18385124404101 0x11050700d1109000 :=
  nodePacked 16 1 false
    [(0xeee2000e0aae2e7e, .force 47 46 (.fork 37 7 39)),
    (0x40a000000080, .force 17 34 (.force 21 25 (.force 55 4 (.fork 54 6 53))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18385124414101_11058700d1109000,
     True.intro⟩

public theorem win_18385124404101_11058700d1009000 : Winning 19 0x18385124404101 0x11058700d1009000 :=
  nodePacked 63 1 false
    [(0x6ee2400e0aae2e7e, .fork 37 7 39),
    (0xa000010080, .force 20 4 (.fork 23 3 21))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym75 (by decide +kernel) (by decide +kernel) win_1c412b01609002_100114441017008d,
     True.intro⟩

public theorem win_18441006a08249_888000e0284018a4 : Winning 19 0x18441006a08249 0x888000e0284018a4 :=
  nodePacked 43 1 false
    [(0x7567b00fd11f6512, .fork 41 40 57),
    (0x200030000000000, .force 16 31 (.force 17 34 (.fork 19 18 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_18461006208249_8a0000e820c010a4 : Winning 19 0x18461006208249 0x8a0000e820c010a4 :=
  nodePacked 55 1 false
    [(0x61673007d90f6902, .force 58 10 (.force 20 4 (.fork 40 43 60))),
    (0x400010000100410, .force 56 11 (.force 16 31 (.fork 48 32 60))),
    (0x1000800000000000, .force 43 40 (.force 20 4 (.force 24 27 (.fork 16 28 31))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym110 (by decide +kernel) (by decide +kernel) win_280e6034818009_840101030a6e0082,
     True.intro⟩

public theorem win_18461006208249_8a0008e8204010a4 : Winning 19 0x18461006208249 0x8a0008e8204010a4 :=
  nodePacked 47 1 false
    [(0x60670007900f6d02, .force 27 24 (.force 20 4 (.force 45 44 (.fork 60 30 40)))),
    (0x400310000100010, .force 56 11 (.force 27 24 (.force 16 31 (.fork 48 32 60)))),
    (0x49000000, .force 11 56 (.force 58 10 (.force 20 4 (.force 44 45 (.fork 40 32 60))))),
    (0x1100000000000000, .force 58 10 (.force 16 31 (.force 20 4 (.fork 24 27 28))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c61006208249_8a0008e820c010a4,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18c61006208249_8a8008e8204010a4,
     True.intro⟩

public theorem win_18461006208249_8a8000e8204010a4 : Winning 19 0x18461006208249 0x8a8000e8204010a4 :=
  nodePacked 23 1 false
    [(0x61673007d90f6902, .force 58 10 (.force 20 4 (.fork 40 43 60))),
    (0x1400010000100410, .force 56 11 (.force 27 24 (.fork 31 16 19))),
    (0x800000000000, .force 43 40 (.force 31 16 (.fork 27 19 24)))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_18461006a08249_8a8008e8204010a4,
     True.intro⟩

public theorem win_1880002624451a_800000608042b2e1 : Winning 19 0x1880002624451a 0x800000608042b2e1 :=
  nodePacked 54 2 false
    [(0x73a77b0f59990804, .fork 42 58 59),
    (0xc00048000000000, .force 36 20 (.force 60 57 (.fork 48 33 56)))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2008484943b005_88080020b6a84028,
     True.intro⟩

public theorem win_18a54014421028_d0400000e2308481 : Winning 19 0x18a54014421028 0xd0400000e2308481 :=
  nodePacked 61 1 false
    [(0xba30abb098d6b56, .fork 46 34 44),
    (0x100400000000, .force 41 43 (.fork 37 32 33)),
    (0x400000000000000, .force 50 14 (.fork 46 34 44))]
    [46, 50] (by decide +kernel)
    ⟨moveForcesPacked 14 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_19860051a22049_800200248e4d8284),
     transportedSparse sym118 (by decide +kernel) (by decide +kernel) win_19860051a02049_800200248e4c8284,
     True.intro⟩

public theorem win_1905401468a100_100200b04211101d : Winning 19 0x1905401468a100 0x100200b04211101d :=
  nodePacked 1 5 false
    [(0xcfa4f00fa9864ea0, .force 6 54 (.fork 41 43 61)),
    (0x20400a0000000000, .force 10 58 (.fork 9 5 11))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 9 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a302_100200b04211107d),
     True.intro⟩

public theorem win_1905401468a100_100200b042111059 : Winning 19 0x1905401468a100 0x100200b042111059 :=
  nodePacked 9 1 false
    [(0x2, .force 2 62 (.fork 10 11 58)),
    (0x80, .force 5 1 (.force 2 62 (.fork 10 11 58))),
    (0x400000000000c00, .force 41 43 (.fork 1 5 61)),
    (0xebe4fa0fa9864000, .fork 10 11 58)]
    [2, 5] (by decide +kernel)
    ⟨moveForcesPacked 1 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a302_100200b04211107d),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1905401468a300_100200b042111079,
     True.intro⟩

public theorem win_1905401468a100_100208b842111011 : Winning 19 0x1905401468a100 0x100208b842111011 :=
  nodePacked 47 1 false
    [(0x6bc4720729864aee, .force 58 10 (.fork 63 31 53)),
    (0x8420000080000400, .force 46 34 (.force 45 44 (.force 56 24 (.force 41 11 (.fork 61 1 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_19860051a00049_800200208e4c8284 : Winning 19 0x19860051a00049 0x800200208e4c8284 :=
  nodePacked 13 1 false
    [(0x7fe079da20025d32, .fork 16 20 32),
    (0x100100000, .force 60 56 (.fork 12 36 44)),
    (0x4000000000000, .force 34 17 (.fork 16 20 32))]
    [16, 34] (by decide +kernel)
    ⟨moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19860051a22049_800200248e4d8284),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_19860051a02049_800200248e4c8284,
     True.intro⟩

public theorem win_22062221c08043_e401281000023228 : Winning 19 0x22062221c08043 0xe401281000023228 :=
  nodePacked 60 2 false
    [(0xb98d0cdde0d4d94, .fork 20 21 40),
    (0x4010000300000, .force 54 38 (.fork 52 7 55))]
    [54] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_28042237818041_8401e000881e1208,
     True.intro⟩

public theorem win_244a1004648205_e401000441805448 : Winning 19 0x244a1004648205 0xe401000441805448 :=
  nodePacked 60 1 false
    [(0xbdab0ebba0b29b2, .fork 40 20 42),
    (0x50000100000, .force 16 31 (.force 19 17 (.fork 25 28 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_29a14804222300_27020e2702000002 : Winning 19 0x29a14804222300 0x27020e2702000002 :=
  nodePacked 59 0 false
    [(0x50545090f9dddced, .fork 55 4 63),
    (0x8080000000000010, .force 16 31 (.fork 19 3 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a480297000045_84450004288c1208 : Winning 19 0x2a480297000045 0x84450004288c1208 :=
  nodePacked 62 1 false
    [(0x3b90b7f94042edb2, .fork 16 20 21),
    (0x310000, .force 17 1 (.fork 14 10 30))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a480297000045_c4050004288c1208 : Winning 19 0x2a480297000045 0xc4050004288c1208 :=
  nodePacked 54 1 false
    [(0xb90b7f94042edb2, .fork 16 20 21),
    (0x310000, .force 17 1 (.fork 57 60 61)),
    (0x1000000000000000, .force 61 57 (.fork 16 20 21)),
    (0x2000000000000000, .force 60 57 (.fork 20 16 40))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
