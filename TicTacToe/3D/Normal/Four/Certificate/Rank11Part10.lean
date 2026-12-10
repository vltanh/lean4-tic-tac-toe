module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank12

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20202502081c8_200000200e4c2a00 : Winning 22 0x20202502081c8 0x200000200e4c2a00 :=
  nodePacked 24 0 false
    [(0x20001, .force 16 20 (.force 40 56 (.force 43 42 (.force 63 23 (.fork 31 29 47))))),
    (0x101006, .force 5 4 (.force 40 56 (.force 0 10 (.fork 42 43 63)))),
    (0x800010, .force 31 29 (.force 45 60 (.force 40 56 (.force 63 47 (.fork 42 0 43))))),
    (0x20, .force 1 17 (.force 16 20 (.force 40 56 (.force 0 2 (.fork 42 43 63))))),
    (0xd7fdd5dd00004400, .force 1 17 (.force 16 20 (.force 4 5 (.fork 0 2 12)))),
    (0x10000, .force 17 1 (.force 5 4 (.force 0 10 (.force 40 56 (.fork 42 43 63))))),
    (0x20000000, .force 45 60 (.force 5 4 (.force 0 10 (.fork 1 2 17))))]
    [31, 43, 45, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202512081c8_200000208e4c2a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202512081c8_200008200e4c2a00,
     moveForcesPacked 29 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202712081c8_200020208e4c2a00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20202512081c8_280000200e4c2a00,
     True.intro⟩

public theorem win_2020a42218081_10190020044e0008 : Winning 22 0x2020a42218081 0x10190020044e0008 :=
  nodePacked 56 1 false
    [(0x2020000000000202, .force 38 44 (.force 34 32 (.fork 42 46 63))),
    (0xcc84fdd5b9907d74, .force 61 1 (.fork 57 9 53)),
    (0x40000000000000, .force 57 9 (.fork 61 1 53))]
    [57] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_204844300c049_d007004441084,
     True.intro⟩

public theorem win_20222210088c1_11201000003718 : Winning 22 0x20222210088c1 0x11201000003718 :=
  nodePacked 20 1 false
    [(0xaccd0cdde4d4024, .force 1 17 (.force 21 61 (.force 42 63 (.fork 40 43 60)))),
    (0xe4200c0000220000, .force 28 16 (.force 30 31 (.force 26 56 (.force 60 40 (.force 25 27 (.fork 22 18 19)))))),
    (0x1000010000800000, .force 56 26 (.force 1 17 (.force 21 61 (.force 5 53 (.force 28 16 (.force 31 30 (.fork 63 42 47))))))),
    (0x100000000000000, .force 60 40 (.force 1 17 (.force 16 28 (.force 21 61 (.force 5 53 (.force 31 26 (.fork 63 42 47)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20222211088c1_1120100000371a,
     True.intro⟩

public theorem win_20222210088c1_11201000203708 : Winning 22 0x20222210088c1 0x11201000203708 :=
  nodePacked 60 1 false
    [(0x808048400020002, .force 5 4 (.force 20 40 (.force 28 16 (.force 30 31 (.force 26 56 (.force 25 27 (.fork 22 18 19))))))),
    (0xe6e4c848d0cd4014, .force 20 40 (.force 26 56 (.force 27 25 (.force 51 39 (.fork 17 1 34))))),
    (0x20, .force 1 17 (.force 20 40 (.force 28 16 (.force 30 31 (.force 26 56 (.force 25 27 (.fork 22 18 19))))))),
    (0x110100100000, .force 4 5 (.force 1 17 (.force 26 56 (.force 27 25 (.force 51 39 (.force 59 43 (.force 63 55 (.force 61 62 (.fork 57 53 54))))))))),
    (0x10000000e000000, .force 5 4 (.force 20 40 (.force 17 1 (.force 28 16 (.force 31 30 (.force 51 34 (.force 57 54 (.force 63 47 (.fork 61 53 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20222210088c1_111201000003708 : Winning 22 0x20222210088c1 0x111201000003708 :=
  nodePacked 60 1 false
    [(0x2000000000020002, .force 5 4 (.force 20 40 (.force 21 53 (.force 16 28 (.force 23 22 (.force 31 26 (.fork 63 42 47))))))),
    (0xceccddcddecd4004, .force 1 17 (.force 21 61 (.fork 5 4 53))),
    (0x200010, .force 20 40 (.force 28 16 (.force 31 30 (.force 47 63 (.force 32 42 (.force 34 35 (.fork 17 1 51))))))),
    (0x20, .force 1 17 (.force 21 61 (.force 42 63 (.fork 40 20 43)))),
    (0x20000000100000, .force 4 5 (.force 1 17 (.force 21 61 (.force 55 38 (.force 39 23 (.force 51 27 (.fork 63 42 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20222210088c1_2011201000003708 : Winning 22 0x20222210088c1 0x2011201000003708 :=
  nodePacked 20 1 false
    [(0x40002020002, .force 5 4 (.force 16 28 (.force 21 53 (.fork 26 31 56)))),
    (0xdaccd9cdd8cd4004, .force 56 26 (.force 5 4 (.force 17 1 (.fork 21 25 53)))),
    (0x20000000200030, .force 1 17 (.force 26 56 (.force 60 40 (.force 25 27 (.force 28 16 (.force 30 31 (.fork 22 18 19))))))),
    (0x500000004000000, .force 60 40 (.force 5 4 (.force 17 1 (.fork 21 25 53))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024004244928_10400040002b017 : Winning 22 0x2024004244928 0x10400040002b017 :=
  nodePacked 51 6 false
    [(0xfef1edb3fbd106c0, .fork 35 19 44),
    (0x100800080000, .fork 22 30 60)]
    [] (by decide +kernel)
    True.intro

public theorem win_2024004244928_10c00040000b017 : Winning 22 0x2024004244928 0x10c00040000b017 :=
  nodePacked 17 6 false
    [(0xfef1fd3b73d006c0, .fork 16 19 31),
    (0x80090000, .fork 22 30 60)]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024004264928_10c00040800b017,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2024004264928_10c00840000b017,
     True.intro⟩

public theorem win_202401880818c_48000c2102482800 : Winning 22 0x202401880818c 0x48000c2102482800 :=
  nodePacked 47 0 false
    [(0xb775711ee5375673, .fork 39 51 55),
    (0x88008000000000, .force 0 1 (.force 4 12 (.fork 5 6 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202401880818c_48008c2002482800 : Winning 22 0x202401880818c 0x48008c2002482800 :=
  nodePacked 32 0 false
    [(0xb775711ee5375673, .fork 39 51 55),
    (0x88008000000000, .force 35 44 (.force 33 34 (.fork 1 0 17)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024024204813_218400000000b628 : Winning 22 0x2024024204813 0x218400000000b628 :=
  nodePacked 6 2 false
    [(0xde79fdbdd9dd0184, .fork 17 25 33),
    (0x202020000, .force 31 16 (.force 30 28 (.fork 22 18 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202402420481a_218400000000b261 : Winning 22 0x202402420481a 0x218400000000b261 :=
  nodePacked 10 2 false
    [(0xde79fdbdd9dd0184, .fork 17 25 33),
    (0x202020000, .force 31 16 (.force 30 28 (.fork 22 18 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024024204852_218400000000b628 : Winning 22 0x2024024204852 0x218400000000b628 :=
  nodePacked 0 2 false
    [(0xde79fdbdd9dd0184, .fork 17 25 33),
    (0x202020000, .force 31 16 (.force 30 28 (.fork 22 18 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024024204c12_218400000000b261 : Winning 22 0x2024024204c12 0x218400000000b261 :=
  nodePacked 3 2 false
    [(0xde79fdbdd9dd0184, .fork 17 25 33),
    (0x202020000, .force 31 16 (.force 30 28 (.fork 22 18 60)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024058018288_20264e2840 : Winning 22 0x2024058018288 0x20264e2840 :=
  nodePacked 21 0 false
    [(0xcffdcd9781904537, .force 44 35 (.fork 60 12 45)),
    (0x1000300800001000, .force 61 1 (.force 55 4 (.fork 39 23 51))),
    (0x2000000000000000, .force 45 60 (.force 55 4 (.fork 39 23 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2024087200218_280002118011103 : Winning 22 0x2024087200218 0x280002118011103 :=
  nodePacked 48 2 false
    [(0xec6c799e609ee464, .force 60 22 (.fork 56 11 52)),
    (0x1110000000400880, .force 44 35 (.fork 50 14 51))]
    [42, 47] (by decide +kernel)
    ⟨transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2272012408801_3000184204087100,
     transportedSparse sym111 (by decide +kernel) (by decide +kernel) win_2272012408801_3004180204087100,
     True.intro⟩

public theorem win_2024087200218_281002018011103 : Winning 22 0x2024087200218 0x281002018011103 :=
  nodePacked 32 2 false
    [(0x6154a086400eece4, .force 44 35 (.force 40 36 (.force 43 42 (.force 23 63 (.fork 22 20 60))))),
    (0x80204d1820900000, .force 11 56 (.force 7 15 (.force 14 50 (.force 6 5 (.force 10 2 (.fork 22 54 60)))))),
    (0x1c08000000400000, .force 44 35 (.force 14 50 (.force 40 36 (.force 43 42 (.force 63 23 (.force 15 47 (.fork 11 7 56)))))))]
    [44] (by decide +kernel)
    ⟨moveForcesPacked 60 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_18024184641042_204100284209001d),
     True.intro⟩

public theorem win_20260a8441001_10011172b0000 : Winning 22 0x20260a8441001 0x10011172b0000 :=
  nodePacked 20 1 false
    [(0xeffcec8e4080eff6, .fork 60 3 40),
    (0x100000000008, .force 40 60 (.force 42 43 (.fork 46 34 63))),
    (0x1000010000000000, .force 44 35 (.force 46 63 (.fork 45 33 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20260a8441001_11011072b0000 : Winning 22 0x20260a8441001 0x11011072b0000 :=
  nodePacked 40 1 false
    [(0xeffcec8e4080eff6, .fork 60 3 20),
    (0x1000000000100008, .force 28 30 (.force 42 43 (.fork 46 34 63))),
    (0x10000000, .force 20 60 (.force 42 43 (.fork 46 34 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20260a8501001_10011172b0000 : Winning 22 0x20260a8501001 0x10011172b0000 :=
  nodePacked 18 1 false
    [(0xeffcec8e4080eff6, .fork 60 3 40),
    (0x100000000008, .force 40 60 (.force 42 43 (.fork 46 34 63))),
    (0x1000010000000000, .force 44 35 (.force 46 63 (.fork 45 33 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202810360c010_d007004031001 : Winning 22 0x202810360c010 0xd007004031001 :=
  nodePacked 34 1 false
    [(0x2220000000000206, .force 23 20 (.force 7 55 (.fork 3 11 60))),
    (0x40008, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.fork 35 33 43))))),
    (0xddd0fd0af8902de0, .force 61 1 (.fork 57 9 53))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c010_d0070040b1001,
     True.intro⟩

public theorem win_202850260c010_d007004031001 : Winning 22 0x202850260c010 0xd007004031001 :=
  nodePacked 24 1 false
    [(0x2220000000000206, .force 23 20 (.force 7 55 (.fork 3 11 60))),
    (0x40008, .force 19 28 (.force 23 20 (.force 31 27 (.force 47 63 (.fork 35 33 43))))),
    (0xddd0fd0af8902de0, .force 61 1 (.fork 57 9 53))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850360c010_d0070040b1001,
     True.intro⟩

public theorem win_202850260c010_d0070040b0001 : Winning 22 0x202850260c010 0xd0070040b0001 :=
  nodePacked 18 1 false
    [(0x2220000200000202, .force 23 20 (.force 7 55 (.fork 3 11 60))),
    (0xddd0fd00f8902dec, .force 35 33 (.force 57 9 (.fork 61 1 53))),
    (0x1000000, .force 12 13 (.force 9 57 (.fork 3 6 60))),
    (0x800000000, .force 3 60 (.force 12 13 (.fork 9 6 57)))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202850264c010_d0070040b1001,
     True.intro⟩

public theorem win_202c021224003_200800220e00b020 : Winning 22 0x202c021224003 0x200800220e00b020 :=
  nodePacked 48 2 false
    [(0x4ff4001540dd0fdc, .force 35 44 (.force 43 47 (.fork 42 40 63))),
    (0x1000200010000000, .force 32 16 (.force 44 35 (.force 40 36 (.fork 42 43 63)))),
    (0xcd0880000000, .force 3 2 (.force 22 60 (.force 23 20 (.fork 55 4 7)))),
    (0x8000100000000000, .force 3 2 (.force 16 32 (.force 20 28 (.fork 60 22 40))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20360a8401001_11011072b0000 : Winning 22 0x20360a8401001 0x11011072b0000 :=
  nodePacked 18 1 false
    [(0xeffcec8e4080eff6, .fork 60 3 20),
    (0x1000000000100008, .force 28 30 (.force 42 43 (.fork 46 34 63))),
    (0x10000000, .force 20 60 (.force 42 43 (.fork 46 34 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2043098405001_d004007310010 : Winning 22 0x2043098405001 0xd004007310010 :=
  nodePacked 55 1 false
    [(0x7f707b8e408c0fee, .force 15 13 (.fork 47 32 63)),
    (0x800080010002a000, .force 29 30 (.force 7 52 (.fork 23 19 39)))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1402c09120a008_b00204ec80080,
     True.intro⟩

public theorem win_2043098405001_d004027310000 : Winning 22 0x2043098405001 0xd004027310000 :=
  nodePacked 17 1 false
    [(0x7f707b8e408c0fee, .force 47 32 (.fork 15 13 63)),
    (0x808080010000a000, .force 4 8 (.force 1 33 (.fork 2 3 62)))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2043098425001_d004027310010,
     True.intro⟩

public theorem win_204c884101088_d020008e88002 : Winning 22 0x204c884101088 0xd020008e88002 :=
  nodePacked 61 0 false
    [(0xdff0710661076f75, .force 37 36 (.fork 47 32 43)),
    (0x883100000000, .force 6 9 (.force 5 4 (.force 46 34 (.force 63 29 (.force 62 60 (.force 10 58 (.fork 14 2 30)))))))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_9248020500851_9080004042a28088,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_9248020500851_1080084042a28088,
     True.intro⟩

public theorem win_204c884101088_d02000ae88000 : Winning 22 0x204c884101088 0xd02000ae88000 :=
  nodePacked 28 0 false
    [(0x4df0993301076d75, .force 29 30 (.fork 46 34 63)),
    (0x9200600440000000, .force 9 6 (.force 37 36 (.fork 47 32 43)))]
    [1, 9, 29, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894101088_d02000ae88002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894101088_d02000ae88200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894101088_d02002ae88000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c894101088_200d02000ae88000,
     True.intro⟩

public theorem win_204c884101088_d020018e88000 : Winning 22 0x204c884101088 0xd020018e88000 :=
  nodePacked 25 0 false
    [(0xdff0f90761074f75, .fork 37 13 36),
    (0x3000002000, .force 9 6 (.force 8 59 (.fork 10 11 58)))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c886101088_d020018e88002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c886101088_200d020018e88000,
     True.intro⟩

public theorem win_204c884101088_200d020008e88000 : Winning 22 0x204c884101088 0x200d020008e88000 :=
  nodePacked 1 0 false
    [(0xdff0710661076f75, .force 37 36 (.fork 47 32 43)),
    (0x883100000000, .force 0 2 (.force 4 8 (.fork 6 5 9)))]
    [25, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c88410108a_200d02000ae88000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204c88410108a_200d020018e88000,
     True.intro⟩

public theorem win_2060000529428_1000212022202281 : Winning 22 0x2060000529428 0x1000212022202281 :=
  nodePacked 61 1 false
    [(0x240040002, .force 58 26 (.force 62 2 (.force 53 57 (.force 48 63 (.fork 50 51 54))))),
    (0xcbfcd8dd99894954, .force 26 58 (.force 33 1 (.fork 18 30 48))),
    (0x400000004000000, .force 57 53 (.force 33 1 (.force 48 18 (.force 51 50 (.force 35 19 (.force 34 32 (.fork 38 44 46))))))),
    (0x1000000000000, .force 2 62 (.force 14 6 (.force 26 58 (.force 18 30 (.fork 50 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060000529428_3000012022202281 : Winning 22 0x2060000529428 0x3000012022202281 :=
  nodePacked 45 1 false
    [(0x8001000200000002, .force 62 2 (.force 26 58 (.force 30 18 (.force 46 14 (.force 44 47 (.fork 38 34 35)))))),
    (0xbfcd8dd99894954, .force 33 1 (.force 26 58 (.fork 18 30 48))),
    (0x40000, .force 62 2 (.force 33 1 (.force 58 26 (.force 50 54 (.force 51 48 (.force 35 19 (.force 38 44 (.fork 34 32 46)))))))),
    (0x400000044000000, .force 33 1 (.force 48 18 (.force 51 50 (.force 35 19 (.force 34 32 (.fork 38 44 46))))))]
    [62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20c0220609241_e000222002802128,
     True.intro⟩

public theorem win_20600102084e8_2002482b13 : Winning 22 0x20600102084e8 0x2002482b13 :=
  nodePacked 12 2 false
    [(0x1004114800104004, .force 26 58 (.force 31 16 (.force 29 30 (.fork 63 46 47)))),
    (0xebf9e897e9870000, .force 14 2 (.force 26 58 (.force 44 60 (.fork 38 35 50)))),
    (0x400000004000000, .force 43 40 (.force 63 23 (.force 31 47 (.fork 29 30 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20600102084e8_2002483a13 : Winning 22 0x20600102084e8 0x2002483a13 :=
  nodePacked 8 2 false
    [(0xf2f5f09f60064004, .force 26 58 (.force 16 31 (.force 40 43 (.fork 24 20 56)))),
    (0x400000004010000, .force 14 2 (.force 43 40 (.force 63 23 (.force 31 47 (.force 30 29 (.force 62 46 (.fork 60 45 61))))))),
    (0x900090009900000, .force 14 2 (.force 26 58 (.force 31 16 (.force 30 29 (.force 38 50 (.fork 46 34 62)))))),
    (0x80000000, .force 14 2 (.force 43 40 (.force 23 63 (.force 39 55 (.force 51 27 (.force 26 58 (.fork 50 38 48)))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600102085e8_6002483a13,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20600102085e8_8002002483a13,
     True.intro⟩

public theorem win_20600102094c8_2002482b13 : Winning 22 0x20600102094c8 0x2002482b13 :=
  nodePacked 5 2 false
    [(0x1004114800104004, .force 26 58 (.force 31 16 (.force 29 30 (.fork 63 46 47)))),
    (0xebf9e897e9870000, .force 14 2 (.force 26 58 (.force 44 60 (.fork 38 35 50)))),
    (0x400000004000000, .force 43 40 (.force 63 23 (.force 31 47 (.fork 29 30 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060020509428_1000012402222281 : Winning 22 0x2060020509428 0x1000012402222281 :=
  nodePacked 51 1 false
    [(0xebf0f8d999894956, .force 26 58 (.force 18 30 (.fork 48 33 50))),
    (0x405000244040000, .force 63 46 (.force 23 43 (.force 27 39 (.fork 31 19 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2060020509428_1008012002222281 : Winning 22 0x2060020509428 0x1008012002222281 :=
  nodePacked 34 1 false
    [(0x6db5b89bdd8d4956, .fork 46 38 63),
    (0x8000404000000000, .force 26 58 (.force 18 30 (.fork 2 50 62)))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2060420509428_1048012002222281,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2060420509428_1208012002222281,
     True.intro⟩

public theorem win_20602102084c8_2800002022482b00 : Winning 22 0x20602102084c8 0x2800002022482b00 :=
  nodePacked 45 0 false
    [(0x1, .force 43 40 (.force 26 58 (.force 31 16 (.fork 63 23 47)))),
    (0xd7fdd1ddc5975006, .fork 5 0 4),
    (0x10, .force 1 17 (.fork 0 2 5)),
    (0x20, .force 1 17 (.fork 0 2 63)),
    (0x8000000, .force 43 40 (.force 26 58 (.force 31 16 (.fork 63 0 23))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_20c8054248088_80000200a4b2d00,
     True.intro⟩

public theorem win_20602102084c8_2800082002482b00 : Winning 22 0x20602102084c8 0x2800082002482b00 :=
  nodePacked 27 0 false
    [(0x31, .force 1 17 (.force 51 39 (.fork 48 18 50))),
    (0xd7fdd1ddc5975006, .fork 5 0 4)]
    [29, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602182084c8_2800082022482b00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602182084c8_2800282002482b00,
     True.intro⟩

public theorem win_20602102084c8_2800202002482b00 : Winning 22 0x20602102084c8 0x2800202002482b00 :=
  nodePacked 29 0 false
    [(0x31, .force 1 17 (.force 31 30 (.fork 26 16 58))),
    (0xd7fdd1ddc5975006, .fork 5 0 4),
    (0x8000000, .force 43 40 (.fork 5 0 4))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20602302084c8_2800282002482b00,
     True.intro⟩

public theorem win_2064000509428_1000012002226281 : Winning 22 0x2064000509428 0x1000012002226281 :=
  nodePacked 29 1 false
    [(0x6ff5b89bdd8d0956, .fork 46 34 63),
    (0x8000400000000000, .force 54 6 (.force 62 2 (.fork 58 26 50))),
    (0x8000000000000, .force 34 46 (.force 54 6 (.force 62 2 (.fork 58 26 50))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2064020509428_1000012402226281,
     True.intro⟩

public theorem win_2064000509428_1000012022206281 : Winning 22 0x2064000509428 0x1000012022206281 :=
  nodePacked 17 1 false
    [(0x8bb9d89fd98d0912, .force 54 6 (.force 62 2 (.fork 58 26 50))),
    (0x4444000004000044, .force 33 1 (.force 35 44 (.fork 34 32 46)))]
    [45, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2064000529428_1000212022206281,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2064000529428_3000012022206281,
     True.intro⟩

public theorem win_20640100098e0_2802486618 : Winning 22 0x20640100098e0 0x2802486618 :=
  nodePacked 51 0 false
    [(0xf7f5f017e5b70107, .force 27 39 (.fork 43 40 59)),
    (0x800098008000000, .force 60 44 (.force 48 50 (.fork 56 26 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208801420818c_480084200a482800 : Winning 22 0x208801420818c 0x480084200a482800 :=
  nodePacked 32 0 false
    [(0x377d735ee1175673, .fork 23 55 63),
    (0x8080000000800000, .force 31 16 (.force 0 1 (.force 5 10 (.fork 4 6 12))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2088054208188_80004200a492804 : Winning 22 0x2088054208188 0x80004200a492804 :=
  nodePacked 62 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 46 14 (.fork 45 44 60)))]
    [17, 18, 47] (by decide +kernel)
    ⟨transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280401030060d_8004a1024820a2,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280401030060d_80042102c820a2,
     transportedSparse sym141 (by decide +kernel) (by decide +kernel) win_1280401030060d_800421024821a2,
     True.intro⟩

public theorem win_2088054208188_80004200a4b2800 : Winning 22 0x2088054208188 0x80004200a4b2800 :=
  nodePacked 18 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 60 45 (.force 12 44 (.force 6 9 (.fork 4 0 5)))))]
    [2, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_80004200a4b2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_80084200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_480004200a4b2800,
     True.intro⟩

public theorem win_2088054208188_80004200a4d2800 : Winning 22 0x2088054208188 0x80004200a4d2800 :=
  nodePacked 17 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 60 45 (.force 12 44 (.force 0 4 (.fork 1 2 33)))))]
    [2, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054228188_80004200a4d2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054228188_80084200a4d2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054228188_480004200a4d2800,
     True.intro⟩

public theorem win_2088054208188_80084200a492800 : Winning 22 0x2088054208188 0x80084200a492800 :=
  nodePacked 32 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8080000000000000, .force 60 45 (.force 44 12 (.force 40 36 (.force 56 24 (.force 48 52 (.force 33 18 (.force 17 1 (.force 34 35 (.fork 0 20 51)))))))))]
    [2, 17, 18, 23, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a492804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154208188_80084200a4d2800,
     moveForcesPacked 31 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20881d4208188_80084202ac92800),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088154208188_480084200a492800,
     True.intro⟩

public theorem win_2088054208188_480004200a492800 : Winning 22 0x2088054208188 0x480004200a492800 :=
  nodePacked 2 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x8000000000800000, .force 31 29 (.force 0 1 (.force 5 10 (.fork 4 6 12)))),
    (0x80000100000000, .force 47 35 (.fork 63 23 31))]
    [17, 18, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805420818c_480004200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805420818c_480004200a4d2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208805420818c_480084200a492800,
     True.intro⟩

public theorem win_2088054248088_80000200a4b2900 : Winning 22 0x2088054248088 0x80000200a4b2900 :=
  nodePacked 42 0 false
    [(0x777df35fa1105077, .fork 23 55 63),
    (0x8000000000000200, .force 10 58 (.force 41 40 (.force 1 61 (.fork 0 2 5)))),
    (0x800000, .force 31 29 (.fork 63 0 47)),
    (0x80000000000000, .force 31 29 (.fork 63 0 23))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c8054248088_80000200a4b2d00,
     True.intro⟩

public theorem win_2088054248088_80004200a4b2800 : Winning 22 0x2088054248088 0x80004200a4b2800 :=
  nodePacked 8 0 false
    [(0x377d735ea1105673, .fork 23 55 63),
    (0x80000000800000, .force 31 29 (.fork 47 35 63)),
    (0x8000000100000000, .force 47 35 (.force 60 45 (.force 12 44 (.force 6 9 (.fork 4 0 5)))))]
    [2, 47, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_80004200a4b2804,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_80084200a4b2800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2088054248188_480004200a4b2800,
     True.intro⟩

public theorem win_2264010009089_b000002802482840 : Winning 22 0x2264010009089 0xb000002802482840 :=
  nodePacked 62 1 false
    [(0x8400600024406, .force 40 43 (.force 8 4 (.force 24 56 (.force 48 36 (.fork 16 20 32))))),
    (0xff59991edb50330, .force 34 46 (.force 1 2 (.fork 17 33 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2264010009089_d000002802482840 : Winning 22 0x2264010009089 0xd000002802482840 :=
  nodePacked 61 1 false
    [(0x200006, .force 8 4 (.force 40 43 (.force 24 56 (.force 48 36 (.fork 16 20 32))))),
    (0xffdd997ed974730, .fork 1 2 21)]
    [] (by decide +kernel)
    True.intro

public theorem win_280401020068d_42102482132 : Winning 22 0x280401020068d 0x42102482132 :=
  nodePacked 59 6 false
    [(0x5040, .force 15 11 (.force 63 31 (.force 55 51 (.fork 23 39 43)))),
    (0xf7fd7b9eed978800, .fork 6 12 14)]
    [] (by decide +kernel)
    True.intro

public theorem win_280401020068d_42102482162 : Winning 22 0x280401020068d 0x42102482162 :=
  nodePacked 59 4 false
    [(0x80088000800010, .force 15 11 (.force 31 63 (.force 26 16 (.force 50 14 (.force 48 51 (.fork 18 33 34)))))),
    (0x7775731eed17d800, .force 55 4 (.force 23 39 (.fork 63 43 51))),
    (0x8008000000000000, .force 55 4 (.force 39 23 (.force 43 35 (.fork 11 15 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_280401020068d_10042102482122 : Winning 22 0x280401020068d 0x10042102482122 :=
  nodePacked 59 4 false
    [(0xf7ed7b9eed978810, .fork 6 12 14),
    (0x5040, .force 15 11 (.force 63 31 (.fork 55 4 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_280401020068d_80042102482122 : Winning 22 0x280401020068d 0x80042102482122 :=
  nodePacked 59 4 false
    [(0xf77d7b9eed978810, .fork 6 12 14),
    (0x1040, .force 15 11 (.force 31 63 (.force 26 16 (.force 50 14 (.force 48 51 (.fork 18 33 34)))))),
    (0x4000, .force 15 11 (.force 31 63 (.force 30 29 (.force 12 6 (.fork 60 44 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3044014689000_9008003082842008 : Winning 22 0x3044014689000 0x9008003082842008 :=
  nodePacked 43 0 false
    [(0x330f38f69130bb3, .force 54 6 (.force 50 14 (.fork 58 10 62))),
    (0x4000000004044, .force 10 58 (.force 0 5 (.fork 4 8 55))),
    (0xc00000000000400, .force 55 4 (.force 41 40 (.force 61 1 (.force 53 57 (.fork 54 6 52))))),
    (0x2000000000000000, .force 62 2 (.force 50 14 (.fork 54 6 58)))]
    [54, 55, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_9048003082842008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_9088003082842008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30c4014689000_d008003082842008,
     True.intro⟩

public theorem win_3044014689000_9048003082042008 : Winning 22 0x3044014689000 0x9048003082042008 :=
  nodePacked 57 0 false
    [(0x4004000000000321, .force 61 53 (.force 55 4 (.force 58 10 (.force 56 59 (.fork 41 1 11))))),
    (0x2, .force 58 10 (.force 59 56 (.force 50 14 (.force 4 55 (.force 0 8 (.force 16 32 (.fork 20 23 24))))))),
    (0x130f38f691348c4, .force 10 58 (.force 0 5 (.fork 4 8 55))),
    (0x2000000000000010, .force 62 2 (.force 10 58 (.force 0 5 (.force 16 32 (.fork 20 23 24))))),
    (0x400000000000400, .force 61 53 (.force 41 1 (.force 56 11 (.force 23 20 (.force 40 43 (.force 8 24 (.fork 4 0 55))))))),
    (0x80000000000, .force 23 20 (.force 10 58 (.force 0 5 (.fork 4 8 55)))),
    (0x800000000000000, .force 55 4 (.force 10 58 (.force 0 5 (.force 16 32 (.fork 20 23 24)))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_9022082615400_8004005024888029,
     transportedSparse sym11 (by decide +kernel) (by decide +kernel) win_9022082615400_80040050240880a9,
     True.intro⟩

public theorem win_3044014689000_9088003082042008 : Winning 22 0x3044014689000 0x9088003082042008 :=
  nodePacked 59 0 false
    [(0x330f38f69130bb3, .force 54 6 (.force 50 14 (.fork 62 2 58))),
    (0x4080000004044, .force 23 20 (.force 10 58 (.force 0 5 (.force 34 46 (.force 32 16 (.force 35 33 (.force 41 44 (.force 11 56 (.fork 8 4 9))))))))),
    (0x2000000000000000, .force 62 2 (.force 50 14 (.fork 54 6 58)))]
    [10, 23, 54, 58, 62] (by decide +kernel)
    ⟨moveForcesPacked 54 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022048411429_1010240907208204),
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022048401429_1010240007208304,
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022048401429_1010240007218204,
     moveForcesPacked 54 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022048411429_1010240107288204),
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022048401429_1010240007228204,
     True.intro⟩

public theorem win_3044014689000_d008003082042008 : Winning 22 0x3044014689000 0xd008003082042008 :=
  nodePacked 61 0 false
    [(0xd04f38f69034f07, .force 55 4 (.force 54 6 (.fork 53 52 57))),
    (0x500000001000d0, .force 57 53 (.force 58 10 (.force 41 1 (.fork 56 11 59)))),
    (0x80000000020, .force 23 20 (.force 54 6 (.force 53 57 (.fork 55 4 52)))),
    (0x220000000000000, .force 54 6 (.force 10 58 (.force 0 5 (.fork 4 8 55))))]
    [23, 55] (by decide +kernel)
    ⟨transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022060401429_1010240006228304,
     transportedSparse sym87 (by decide +kernel) (by decide +kernel) win_9022060401429_1010240007228204,
     True.intro⟩

public theorem win_30600a0440029_10000002072b0402 : Winning 22 0x30600a0440029 0x10000002072b0402 :=
  nodePacked 27 2 false
    [(0x424c004400101004, .force 28 30 (.force 43 40 (.force 11 59 (.force 15 7 (.fork 63 23 47))))),
    (0xadb0f9b94080ebd0, .force 50 51 (.fork 2 34 62))]
    [28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600a8440029_10000002172b0402,
     True.intro⟩

public theorem win_30600a0440029_100000020e2b0402 : Winning 22 0x30600a0440029 0x100000020e2b0402 :=
  nodePacked 24 2 false
    [(0xe00c000400000004, .force 12 36 (.force 4 8 (.fork 6 7 9))),
    (0xff0f9f95090fbd0, .force 2 62 (.fork 50 34 51))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
