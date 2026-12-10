module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2008619000_700002d : Winning 26 0x2008619000 0x700002d :=
  nodePacked 1 4 false
    [(0x98009000800090, .force 14 13 (.force 41 61 (.force 45 33 (.force 30 60 (.force 46 62 (.force 63 29 (.fork 47 31 44))))))),
    (0xef67fe4ff00e6f40, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x1000010000100000, .force 7 52 (.force 39 51 (.force 55 23 (.fork 38 4 36))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008619000_100000600002b : Winning 26 0x2008619000 0x100000600002b :=
  nodePacked 2 4 false
    [(0x198019000000090, .force 42 62 (.force 47 32 (.force 31 63 (.fork 23 19 20)))),
    (0xee66fe4df10a4d40, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x1000000000900200, .force 13 14 (.force 39 51 (.force 38 36 (.force 42 62 (.force 47 32 (.force 63 31 (.fork 46 29 34)))))))]
    [13, 18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619004_100000600202b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619004_100000604002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619004_100020600002b,
     True.intro⟩

public theorem win_2008619000_100000600002d : Winning 26 0x2008619000 0x100000600002d :=
  nodePacked 1 4 false
    [(0x1e00dc000a0090, .force 20 23 (.force 28 24 (.force 41 61 (.force 60 44 (.fork 45 30 33))))),
    (0x104040, .force 7 52 (.force 39 51 (.force 55 23 (.fork 38 4 36)))),
    (0xffe0ff01f1002f00, .force 39 51 (.force 36 38 (.force 52 7 (.fork 20 4 23)))),
    (0x800000, .force 7 52 (.force 39 51 (.force 38 36 (.force 41 61 (.force 33 45 (.force 35 44 (.force 47 43 (.force 63 31 (.fork 32 34 42)))))))))]
    [18, 33] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619002_100000604002d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008619002_100020600002d,
     True.intro⟩

public theorem win_2008619000_1000006040029 : Winning 26 0x2008619000 0x1000006040029 :=
  nodePacked 33 1 false
    [(0x98009000900090, .force 45 41 (.force 60 30 (.force 13 14 (.force 29 61 (.force 44 28 (.fork 46 47 63)))))),
    (0xee66fe4df10a6f40, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x1100010000000000, .force 39 51 (.force 38 36 (.force 55 4 (.fork 7 23 52))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2208619000_100000604002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2208619000_100000604002d,
     True.intro⟩

public theorem win_2008619000_1000206000029 : Winning 26 0x2008619000 0x1000206000029 :=
  nodePacked 18 1 false
    [(0xeffefedd71006fd0, .force 23 20 (.fork 19 17 31)),
    (0x800a0000, .force 7 52 (.force 23 20 (.fork 39 51 55))),
    (0x900000, .force 14 13 (.force 39 51 (.force 38 36 (.force 6 54 (.force 2 10 (.force 42 62 (.fork 34 46 50))))))),
    (0x1000010000000000, .force 19 17 (.fork 23 20 31))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008659000_100020600002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008659000_100020600002d,
     True.intro⟩

public theorem win_2008619000_8000007000029 : Winning 26 0x2008619000 0x8000007000029 :=
  nodePacked 19 1 false
    [(0xfff7ffdb70046fd0, .fork 23 20 31),
    (0x400100000, .force 17 18 (.force 13 14 (.force 31 23 (.force 63 47 (.force 29 46 (.force 30 28 (.fork 45 60 61)))))))]
    [1, 2, 17, 23, 31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699000_800000700002b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699000_800000700002d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699000_8000007020029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699000_8000007800029,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008699000_8000087000029,
     True.intro⟩

public theorem win_2008619000_20004007004001 : Winning 26 0x2008619000 0x20004007004001 :=
  nodePacked 50 1 false
    [(0xff03ff1bf00c2f7e, .force 7 52 (.force 39 51 (.fork 23 20 55))),
    (0xd0000000000080, .force 23 20 (.force 31 19 (.force 63 47 (.force 29 46 (.force 30 28 (.force 3 43 (.fork 60 41 45))))))),
    (0x8008400020000, .force 23 20 (.force 31 19 (.force 63 47 (.force 7 52 (.fork 3 11 43))))),
    (0x900000, .force 51 39 (.force 48 49 (.force 7 52 (.force 3 11 (.force 33 18 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008619000_80004007004001 : Winning 26 0x2008619000 0x80004007004001 :=
  nodePacked 50 1 false
    [(0xfc0bfd9ff09e2006, .force 7 52 (.force 3 11 (.force 6 9 (.fork 5 4 53)))),
    (0x10000000000888, .force 23 20 (.force 31 19 (.force 53 5 (.force 51 39 (.force 48 49 (.fork 63 47 58)))))),
    (0x360020000000770, .force 23 20 (.force 31 19 (.force 63 47 (.force 3 43 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2008c0c008_404c004000480 : Winning 26 0x2008c0c008 0x404c004000480 :=
  nodePacked 58 0 false
    [(0x7bfb331b73373b77, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080000, .force 21 20 (.force 5 53 (.force 41 60 (.force 13 12 (.fork 1 9 61)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2081408448_e2300a0,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2081408448_2e2100a0,
     True.intro⟩

public theorem win_2008c0c008_404c404000080 : Winning 26 0x2008c0c008 0x404c404000080 :=
  nodePacked 46 0 false
    [(0x7bfb331b73333b73, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080000, .force 30 62 (.fork 60 41 45))]
    [2, 10, 18, 58] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809600_14712020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809600_44712020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809600_5712020,
     transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082809600_4752020,
     True.intro⟩

public theorem win_2008c0c008_444c004000080 : Winning 26 0x2008c0c008 0x444c004000080 :=
  nodePacked 34 0 false
    [(0x7bfb331b73373b77, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080000, .force 21 20 (.force 5 53 (.force 12 13 (.force 6 9 (.fork 10 0 2)))))]
    [10, 58] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2080428448_2e2100a0,
     transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2080428448_272100a0,
     True.intro⟩

public theorem win_2008c0c008_40404c004000080 : Winning 26 0x2008c0c008 0x40404c004000080 :=
  nodePacked 10 0 false
    [(0x3bbb331b73373b77, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080000, .force 12 13 (.fork 6 2 9))]
    [34, 46, 54, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008c0c408_40404c404000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008c0c408_40444c004000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008c0c408_44404c004000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2008c0c408_440404c004000080,
     True.intro⟩

public theorem win_2008c0c008_44400c004000080 : Winning 26 0x2008c0c008 0x44400c004000080 :=
  nodePacked 62 0 false
    [(0x3bbb731f73373b77, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080400, .force 42 2 (.force 30 46 (.fork 60 41 45)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym142 (by decide +kernel) (by decide +kernel) win_2082089600_4672020,
     True.intro⟩

public theorem win_2008c0c008_404400c004000080 : Winning 26 0x2008c0c008 0x404400c004000080 :=
  nodePacked 58 0 false
    [(0x3bbb771f73373f77, .force 31 19 (.fork 63 43 47)),
    (0x8000880080080000, .force 21 20 (.force 5 53 (.force 10 0 (.force 6 2 (.fork 12 9 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a001029_b008004008040 : Winning 26 0x200a001029 0xb008004008040 :=
  nodePacked 50 1 false
    [(0x7750fb5ff1df6e86, .force 8 4 (.force 42 59 (.fork 21 53 63))),
    (0x8880040000000110, .force 1 2 (.force 9 13 (.force 41 57 (.fork 21 53 61)))),
    (0x20000000200000, .force 1 2 (.force 8 4 (.force 9 13 (.force 59 42 (.fork 11 10 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a001809_30e0000008040 : Winning 26 0x200a001809 0x30e0000008040 :=
  nodePacked 40 1 false
    [(0xfef0f0dff0ff6606, .force 8 4 (.fork 24 26 56)),
    (0x1040000050001b0, .force 51 38 (.force 1 2 (.force 35 19 (.force 34 17 (.force 32 33 (.force 44 36 (.fork 60 20 28)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym71 (by decide +kernel) (by decide +kernel) win_2220409003_1011000002220408,
     True.intro⟩

public theorem win_200a001809_b060000008040 : Winning 26 0x200a001809 0xb060000008040 :=
  nodePacked 50 1 false
    [(0x400600220002, .force 43 59 (.force 8 4 (.force 24 26 (.force 40 56 (.force 60 20 (.force 28 44 (.force 19 22 (.fork 23 31 63)))))))),
    (0x7770b119d05d2624, .force 43 59 (.force 4 8 (.force 63 23 (.force 29 46 (.force 21 17 (.force 38 55 (.fork 26 14 24))))))),
    (0x8880008020004190, .force 26 24 (.force 2 1 (.force 18 34 (.force 22 30 (.force 19 28 (.force 31 23 (.fork 16 17 21))))))),
    (0x800000, .force 43 59 (.force 26 24 (.force 2 1 (.force 18 34 (.force 38 14 (.force 36 39 (.force 4 8 (.force 52 20 (.fork 22 7 30))))))))),
    (0x5000000, .force 1 2 (.force 43 59 (.force 63 23 (.force 29 46 (.force 21 17 (.force 5 53 (.force 9 13 (.fork 8 4 10)))))))),
    (0x4000000000, .force 43 59 (.force 8 4 (.force 24 26 (.force 40 56 (.force 2 1 (.force 34 18 (.force 63 23 (.force 46 29 (.force 60 20 (.force 44 28 (.force 47 45 (.force 35 39 (.fork 32 33 36)))))))))))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym59 (by decide +kernel) (by decide +kernel) win_1004008603020_8000200700000b,
     True.intro⟩

public theorem win_200a00c009_e084004001000 : Winning 26 0x200a00c009 0xe084004001000 :=
  nodePacked 48 1 false
    [(0x466, .force 7 11 (.force 22 52 (.force 41 60 (.fork 33 18 45)))),
    (0xfff0f79ff1ff2b90, .force 10 5 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a011009_b008014008000 : Winning 26 0x200a011009 0xb008014008000 :=
  nodePacked 50 1 false
    [(0xf3f0f35fe1fe6006, .force 8 4 (.force 9 6 (.force 59 42 (.fork 11 10 43)))),
    (0xc000c0000000990, .force 1 2 (.force 9 6 (.force 41 57 (.force 5 13 (.fork 21 53 61))))),
    (0x660, .force 2 1 (.force 18 34 (.force 17 19 (.force 8 4 (.force 42 59 (.fork 21 29 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a404018_8400c004200080 : Winning 26 0x200a404018 0x8400c004200080 :=
  nodePacked 23 0 false
    [(0xff7bff1f6116bf67, .fork 19 28 31),
    (0x10010000, .force 31 19 (.force 13 49 (.force 15 12 (.fork 63 43 47)))),
    (0x80000, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 15 49))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac04018_8400c084200080,
     True.intro⟩

public theorem win_200a404018_8400c004210000 : Winning 26 0x200a404018 0x8400c004210000 :=
  nodePacked 31 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b2e0, .force 23 19 (.force 41 60 (.force 43 63 (.force 59 11 (.fork 42 8 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a404018_8400c084200000 : Winning 26 0x200a404018 0x8400c084200000 :=
  nodePacked 16 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b260, .force 19 28 (.force 17 18 (.force 51 35 (.force 0 34 (.force 2 1 (.force 32 48 (.fork 42 47 62)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414018_8400c084200080,
     True.intro⟩

public theorem win_200a410018_8000c084200080 : Winning 26 0x200a410018 0x8000c084200080 :=
  nodePacked 23 0 false
    [(0xf8008f0000008901, .force 19 28 (.force 18 17 (.force 48 33 (.force 49 13 (.fork 51 35 50))))),
    (0x77b701f711e3666, .force 43 63 (.force 59 11 (.force 41 60 (.fork 42 8 40))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac10018_8000c084204080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac10018_8400c084200080,
     True.intro⟩

public theorem win_200a410018_8000c084204000 : Winning 26 0x200a410018 0x8000c084204000 :=
  nodePacked 50 0 false
    [(0xff6bff0f6006bf67, .force 28 19 (.force 20 24 (.fork 52 7 36))),
    (0x10880000, .force 7 52 (.force 6 5 (.force 41 60 (.fork 9 12 57)))),
    (0x10001001100000, .force 49 13 (.force 51 48 (.fork 19 28 35)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004282081_12002013410000,
     True.intro⟩

public theorem win_200a410018_8400c084200000 : Winning 26 0x200a410018 0x8400c084200000 :=
  nodePacked 14 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b260, .force 19 28 (.force 17 18 (.force 51 35 (.force 0 34 (.force 2 1 (.force 32 48 (.fork 42 47 62)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414018_8400c084200080,
     True.intro⟩

public theorem win_200a414008_400c084200010 : Winning 26 0x200a414008 0x400c084200010 :=
  nodePacked 55 0 false
    [(0xfe69fd0f718e0767, .force 7 52 (.force 15 11 (.fork 13 12 49))),
    (0x11000100010b880, .force 19 28 (.force 18 17 (.force 33 48 (.fork 41 45 60)))),
    (0x2020000000000, .force 7 52 (.force 19 28 (.force 11 15 (.force 59 43 (.fork 51 35 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a414008_8400c084200000 : Winning 26 0x200a414008 0x8400c084200000 :=
  nodePacked 4 0 false
    [(0xff09ff1f719e0d07, .force 7 52 (.force 6 5 (.force 12 9 (.fork 13 15 49)))),
    (0x7200000000b260, .force 19 28 (.force 17 18 (.force 51 35 (.force 0 34 (.force 2 1 (.force 32 48 (.fork 42 47 62)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a414018_8400c084200080,
     True.intro⟩

public theorem win_200a600018_800c00000b080 : Winning 26 0x200a600018 0x800c00000b080 :=
  nodePacked 14 0 false
    [(0xfff7ff1f65070f67, .force 23 20 (.fork 19 28 31)),
    (0x90180000, .force 5 53 (.force 26 24 (.force 30 18 (.force 60 41 (.force 62 46 (.force 42 2 (.fork 63 0 61)))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a604018_800c00080b080,
     True.intro⟩

public theorem win_200a600018_800c000809080 : Winning 26 0x200a600018 0x800c000809080 :=
  nodePacked 55 0 false
    [(0xcd50fd1ff51f4d45, .force 13 49 (.force 5 53 (.force 1 9 (.fork 41 60 61)))),
    (0x3227020000000222, .force 29 17 (.force 28 19 (.force 30 31 (.fork 26 18 24))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5014680001_d000003111000,
     True.intro⟩

public theorem win_200a600408_a420040004000001 : Winning 26 0x200a600408 0xa420040004000001 :=
  nodePacked 48 1 false
    [(0x48ccf0dff19ff376, .force 60 41 (.fork 52 7 56)),
    (0x3100b0000000880, .force 49 13 (.force 33 18 (.fork 17 1 29)))]
    [49, 60] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5204608001_5000222040004008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5204608001_d000222040000008,
     True.intro⟩

public theorem win_200a600408_b400040004000001 : Winning 26 0x200a600408 0xb400040004000001 :=
  nodePacked 62 1 false
    [(0xbdeeadf6107ebf6, .force 19 28 (.fork 23 20 31)),
    (0x110090081000, .force 20 23 (.force 53 5 (.force 52 7 (.force 4 36 (.fork 55 38 54))))),
    (0x1000000800000, .force 53 5 (.force 19 28 (.force 51 35 (.force 15 39 (.fork 7 11 52)))))]
    [20, 53] (by decide +kernel)
    ⟨transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14804601400_10480e0000080008,
     transportedSparse sym165 (by decide +kernel) (by decide +kernel) win_14804601400_10080e0000880008,
     True.intro⟩

public theorem win_200a600410_8008000828021 : Winning 26 0x200a600410 0x8008000828021 :=
  nodePacked 34 1 false
    [(0xfb77bb1bf01d7b4e, .force 26 24 (.force 42 58 (.fork 38 46 55))),
    (0x80, .force 55 38 (.force 26 24 (.force 42 58 (.force 2 62 (.fork 18 30 50))))),
    (0x5000000, .force 7 52 (.force 38 55 (.force 42 46 (.force 2 62 (.fork 6 14 54))))),
    (0x80004000000000, .force 7 52 (.force 26 24 (.force 18 30 (.force 2 50 (.fork 42 58 62))))),
    (0x400440000000000, .force 26 24 (.force 18 30 (.force 50 2 (.fork 38 14 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610008_b008004088000 : Winning 26 0x200a610008 0xb008004088000 :=
  nodePacked 50 0 false
    [(0x1, .force 23 20 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))),
    (0xed00ff0ff1067b06, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38))))),
    (0x2f00050000000f0, .force 23 20 (.force 63 43 (.force 0 42 (.force 1 2 (.fork 41 60 61))))),
    (0x1000000000000400, .force 5 53 (.force 23 20 (.force 29 17 (.force 63 43 (.force 12 46 (.force 6 9 (.fork 7 4 52))))))),
    (0x900000, .force 41 60 (.force 1 61 (.force 0 2 (.force 29 17 (.force 63 42 (.force 12 46 (.fork 9 6 57)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610400_81888021 : Winning 26 0x200a610400 0x81888021 :=
  nodePacked 42 1 false
    [(0xabab5b9a00123b1a, .force 47 32 (.force 2 62 (.force 7 52 (.force 14 6 (.force 26 58 (.force 18 30 (.fork 50 34 38))))))),
    (0x5000000040004044, .force 7 52 (.force 8 59 (.force 9 11 (.force 13 49 (.force 29 17 (.force 41 57 (.fork 45 33 61))))))),
    (0x454204534040080, .force 2 62 (.force 6 14 (.force 8 59 (.force 9 11 (.force 3 12 (.force 13 49 (.fork 41 57 60)))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24005680200_100018111048,
     True.intro⟩

public theorem win_200a610400_84888021 : Winning 26 0x200a610400 0x84888021 :=
  nodePacked 42 1 false
    [(0xa0fb399e31160012, .force 47 32 (.force 2 62 (.force 8 59 (.force 9 11 (.force 41 57 (.force 6 14 (.fork 3 12 60))))))),
    (0xd04020040004bc4, .force 13 49 (.force 29 17 (.force 47 32 (.force 45 61 (.force 46 44 (.force 12 63 (.fork 38 34 51))))))),
    (0x5000404100001008, .force 7 52 (.force 8 59 (.force 9 11 (.force 13 49 (.force 29 17 (.force 41 57 (.fork 45 33 61))))))),
    (0x200000000002000, .force 2 62 (.force 7 52 (.force 8 59 (.force 9 11 (.force 6 14 (.force 12 3 (.fork 38 51 54)))))))]
    [47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24005680200_100012111048,
     True.intro⟩

public theorem win_200a610400_800080888021 : Winning 26 0x200a610400 0x800080888021 :=
  nodePacked 63 1 false
    [(0xa000000002002, .force 17 29 (.force 26 24 (.force 42 58 (.force 2 62 (.force 14 6 (.force 50 38 (.fork 18 30 34))))))),
    (0xff50dd955145bd4, .force 29 17 (.force 13 49 (.force 61 45 (.force 60 62 (.fork 41 1 3))))),
    (0x7000720620020008, .force 49 13 (.force 26 24 (.force 58 42 (.force 48 53 (.force 51 50 (.force 55 59 (.fork 38 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200a610400_8000000080888021 : Winning 26 0x200a610400 0x8000000080888021 :=
  nodePacked 47 1 false
    [(0x7bff73de70167bd6, .force 26 24 (.fork 42 32 58)),
    (0x5000000, .force 13 49 (.force 29 17 (.force 42 32 (.force 8 59 (.force 9 11 (.force 41 57 (.fork 45 33 61))))))),
    (0x400040100000000, .force 13 49 (.force 29 17 (.force 24 26 (.force 28 20 (.force 45 61 (.force 44 46 (.force 60 12 (.fork 41 3 33))))))))]
    [3, 43] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20816240040_80000000b1209,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_20816240040_80004000b1208,
     True.intro⟩

public theorem win_200ac00018_8000c004204080 : Winning 26 0x200ac00018 0x8000c004204080 :=
  nodePacked 50 0 false
    [(0xff7bff1f6116bf67, .fork 19 28 31),
    (0x10000, .force 31 19 (.force 43 63 (.force 59 11 (.force 42 8 (.fork 41 40 60))))),
    (0x10080000, .force 41 60 (.force 33 45 (.force 48 18 (.fork 49 13 51))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_5004382001_12002013410000,
     True.intro⟩

public theorem win_200ac00018_8000c084200080 : Winning 26 0x200ac00018 0x8000c084200080 :=
  nodePacked 16 0 false
    [(0xf8008f0000008901, .force 19 28 (.force 18 17 (.force 48 33 (.force 49 13 (.fork 51 35 50))))),
    (0x77b701f711e3666, .force 43 63 (.force 59 11 (.force 41 60 (.fork 42 8 40))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac10018_8000c084204080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac10018_8400c084200080,
     True.intro⟩

public theorem win_200ac00018_8400c004200080 : Winning 26 0x200ac00018 0x8400c004200080 :=
  nodePacked 14 0 false
    [(0xff7bff1f6116bf67, .fork 19 28 31),
    (0x10010000, .force 31 19 (.force 13 49 (.force 15 12 (.fork 63 43 47)))),
    (0x80000, .force 41 60 (.force 9 57 (.force 12 6 (.fork 13 15 49))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200ac04018_8400c084200080,
     True.intro⟩

public theorem win_200c409008_b000002002810 : Winning 26 0x200c409008 0xb000002002810 :=
  nodePacked 50 0 false
    [(0xffb0ff9ff1bf05a7, .force 38 14 (.fork 6 9 54)),
    (0x40004000004240, .force 30 18 (.fork 60 41 45))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600088_9000d000800010 : Winning 26 0x200c600088 0x9000d000800010 :=
  nodePacked 20 0 false
    [(0xff0eff0ff30f7767, .fork 15 11 48),
    (0x41000000008800, .force 53 5 (.force 16 31 (.fork 24 25 28)))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c700088_b000d000800010,
     True.intro⟩

public theorem win_200c600402_8028000028021 : Winning 26 0x200c600402 0x8028000028021 :=
  nodePacked 34 2 false
    [(0xeff7fc5b73047bdc, .force 23 20 (.fork 31 16 19)),
    (0x1000010080990000, .force 42 58 (.force 2 62 (.fork 18 30 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200c600402_8028400008021 : Winning 26 0x200c600402 0x8028400008021 :=
  nodePacked 17 2 false
    [(0xfff7fd5bd09d7bdc, .fork 25 24 29),
    (0x23000000, .force 31 16 (.fork 23 19 20))]
    [] (by decide +kernel)
    True.intro

public theorem win_200e208100_801000081001820 : Winning 26 0x200e208100 0x801000081001820 :=
  nodePacked 36 0 false
    [(0xf7f6ff0f70df66df, .fork 39 38 51),
    (0xc000000000, .force 13 49 (.force 29 17 (.force 45 61 (.force 30 60 (.force 22 18 (.force 20 23 (.fork 52 4 7))))))),
    (0x8000000000000, .force 29 17 (.force 38 39 (.force 13 49 (.force 50 14 (.force 45 61 (.force 30 60 (.force 22 18 (.force 20 23 (.fork 4 52 55)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010849008_8000000007480080 : Winning 26 0x2010849008 0x8000000007480080 :=
  nodePacked 27 0 false
    [(0x6ffecddda0336f77, .force 60 44 (.force 45 30 (.fork 33 41 48))),
    (0x1001300240000000, .force 6 9 (.force 14 13 (.force 2 10 (.force 34 50 (.force 51 39 (.fork 0 1 17)))))),
    (0x20000000000, .force 9 6 (.force 13 14 (.force 48 33 (.force 51 39 (.force 50 49 (.force 2 34 (.fork 1 0 5)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010849008_800000000e480080 : Winning 26 0x2010849008 0x800000000e480080 :=
  nodePacked 24 0 false
    [(0x7ffeffcde0336f77, .fork 48 33 36),
    (0x1001200000000, .force 6 9 (.force 14 13 (.force 2 10 (.force 20 16 (.force 60 44 (.fork 0 1 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2010849008_8000000206480080 : Winning 26 0x2010849008 0x8000000206480080 :=
  nodePacked 24 0 false
    [(0x110001, .force 6 9 (.force 14 13 (.force 2 10 (.force 34 50 (.force 36 48 (.force 38 39 (.force 42 46 (.force 32 47 (.fork 44 40 60))))))))),
    (0x6eeeeacd68026e76, .force 48 36 (.force 20 16 (.force 60 44 (.force 40 0 (.fork 56 8 52))))),
    (0x1100150080200100, .force 9 6 (.force 13 14 (.force 5 1 (.force 16 20 (.force 48 36 (.fork 0 10 32)))))),
    (0x11001000000000, .force 6 9 (.force 14 13 (.force 2 10 (.force 20 16 (.force 34 50 (.force 60 44 (.fork 0 1 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2012e00008_8008000880188000 : Winning 26 0x2012e00008 0x8008000880188000 :=
  nodePacked 47 0 false
    [(0x73067f1765077f07, .force 5 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))),
    (0x4710040000000f0, .force 17 29 (.force 49 13 (.force 1 33 (.fork 41 60 61))))]
    [27, 39, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2080e218000_8008800081880008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2080e218000_8008880081080008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2080e218000_8808800081080008,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2080e218000_8088800081080008,
     True.intro⟩

public theorem win_2012e00008_8008800880180000 : Winning 26 0x2012e00008 0x8008800880180000 :=
  nodePacked 15 0 false
    [(0x776777576d077777, .fork 7 11 52),
    (0x10000000000880, .force 48 26 (.force 33 18 (.fork 41 45 60)))]
    [39, 43, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2012e08008_8008808880180000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2012e08008_8008880880180000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2012e08008_8088800880180000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2012e08008_8808800880180000,
     True.intro⟩

public theorem win_2012e00008_8088000880180000 : Winning 26 0x2012e00008 0x8088000880180000 :=
  nodePacked 59 0 false
    [(0x6000000000000001, .force 60 41 (.force 13 49 (.force 7 52 (.force 15 11 (.fork 12 14 44))))),
    (0x2640720023106, .force 41 60 (.force 57 9 (.force 7 52 (.force 56 58 (.fork 11 15 26))))),
    (0x17751bd04d054ef0, .force 17 29 (.force 49 13 (.force 1 33 (.force 42 8 (.fork 2 0 62)))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1000204811009_142760000,
     transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_1000204811009_160760000,
     True.intro⟩

public theorem win_2012e00008_8808000880180000 : Winning 26 0x2012e00008 0x8808000880180000 :=
  nodePacked 55 0 false
    [(0x77677f576d077f77, .fork 7 39 52),
    (0x10008000000080, .force 53 5 (.force 49 13 (.force 61 57 (.fork 41 1 60))))]
    [15, 47] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100020040140d_400044444040002,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_100020040140d_400440444040002,
     True.intro⟩

public theorem win_2016a00008_80e0080180000 : Winning 26 0x2016a00008 0x80e0080180000 :=
  nodePacked 40 0 false
    [(0x7ff4705d41415ff5, .force 17 29 (.force 48 15 (.force 33 18 (.fork 49 1 13)))),
    (0x2000000002002, .force 5 53 (.force 48 15 (.force 18 33 (.force 22 30 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x8000, .force 5 53 (.force 13 49 (.force 9 1 (.force 12 6 (.force 44 60 (.force 36 32 (.fork 24 27 48))))))),
    (0x8000808228060000, .force 5 53 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 15 10 48))))),
    (0x1000000000000, .force 5 53 (.force 17 29 (.force 49 13 (.force 1 33 (.force 0 2 (.force 15 10 (.force 7 11 (.force 55 39 (.fork 4 6 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a600001_10000000848b0000 : Winning 26 0x201a600001 0x10000000848b0000 :=
  nodePacked 18 1 false
    [(0xee06ff9f6110ee0e, .force 5 53 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 38 51 55))))),
    (0x1d80040000011d0, .force 5 53 (.force 13 49 (.force 1 9 (.force 42 63 (.fork 2 3 62))))),
    (0x21000000000020, .force 13 49 (.force 42 63 (.force 8 59 (.force 12 4 (.force 15 14 (.fork 51 38 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201a600001_10000000848e0000 : Winning 26 0x201a600001 0x10000000848e0000 :=
  nodePacked 16 1 false
    [(0xffe73de61107ff6, .force 42 63 (.fork 32 47 48)),
    (0xe0018c0100008008, .force 20 24 (.force 52 7 (.force 4 36 (.force 12 8 (.fork 38 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201c600008_1048000880880000 : Winning 26 0x201c600008 0x1048000880880000 :=
  nodePacked 57 0 false
    [(0xedb6dfd523137ff7, .force 18 30 (.fork 48 15 33)),
    (0x1200240048000, .force 25 24 (.force 53 5 (.fork 49 13 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_201c600008_1208000880880000 : Winning 26 0x201c600008 0x1208000880880000 :=
  nodePacked 54 0 false
    [(0xed07ffd76317ff57, .force 53 5 (.fork 52 7 55)),
    (0xb00000000000a0, .force 18 30 (.fork 48 15 33))]
    [] (by decide +kernel)
    True.intro

public theorem win_201e400008_8020201090080 : Winning 26 0x201e400008 0x8020201090080 :=
  nodePacked 21 0 false
    [(0x7bd6f0ddc0047f57, .force 17 29 (.force 23 20 (.force 63 43 (.force 48 15 (.fork 53 5 58))))),
    (0x21000000008020, .force 18 30 (.force 23 20 (.force 29 17 (.force 63 43 (.force 12 46 (.force 60 44 (.force 62 61 (.fork 42 0 2)))))))),
    (0x84000d0020920000, .force 18 30 (.force 5 53 (.force 13 49 (.force 1 9 (.force 0 2 (.fork 15 10 48))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201e400008_8020201098000 : Winning 26 0x201e400008 0x8020201098000 :=
  nodePacked 21 0 false
    [(0xef07dd1da0027f07, .force 18 30 (.force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))),
    (0x100000000000d0, .force 17 29 (.force 13 49 (.force 5 53 (.force 1 9 (.force 0 2 (.force 63 42 (.fork 23 20 43))))))),
    (0x20000000000020, .force 7 52 (.force 23 20 (.force 43 63 (.force 59 11 (.force 42 8 (.force 47 32 (.fork 39 35 55))))))),
    (0x10c020c040940000, .force 17 29 (.force 13 49 (.force 5 53 (.force 9 1 (.force 6 12 (.fork 7 4 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201e400008_80202010d0000 : Winning 26 0x201e400008 0x80202010d0000 :=
  nodePacked 17 0 false
    [(0xffe6fddde0b07777, .force 7 52 (.fork 15 11 48)),
    (0x10000000000880, .force 21 29 (.force 23 20 (.force 53 5 (.force 48 15 (.fork 63 43 58))))),
    (0x1000000008000, .force 21 29 (.force 5 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2028408408_7230020 : Winning 26 0x2028408408 0x7230020 :=
  nodePacked 31 0 false
    [(0xffefffdf00907357, .force 28 30 (.fork 7 11 52)),
    (0x10000040040880, .force 19 23 (.fork 51 35 39))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8408408_72b0020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a8408408_17230020,
     True.intro⟩

public theorem win_2028408408_87220020 : Winning 26 0x2028408408 0x87220020 :=
  nodePacked 16 0 false
    [(0xffefffdf509c7357, .fork 7 11 52),
    (0x10000000000880, .force 39 51 (.force 38 36 (.force 6 54 (.force 14 2 (.fork 12 9 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_203a008001_1000140004201400 : Winning 26 0x203a008001 0x1000140004201400 :=
  nodePacked 58 1 false
    [(0xebffebdf01136bfe, .force 31 30 (.fork 19 22 23)),
    (0xcc0000, .force 49 13 (.force 51 39 (.force 48 50 (.force 63 53 (.fork 31 30 47))))),
    (0x40000000, .force 22 19 (.force 7 52 (.force 3 11 (.force 1 2 (.force 49 13 (.force 17 33 (.fork 51 34 39)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym115 (by decide +kernel) (by decide +kernel) win_1004004882808_800000870d000,
     True.intro⟩

public theorem win_2048001029_1048208000008040 : Winning 26 0x2048001029 0x1048208000008040 :=
  nodePacked 57 1 false
    [(0x2002000002006606, .force 21 53 (.force 63 42 (.force 23 43 (.force 31 19 (.fork 29 28 46))))),
    (0xcd95df1fb59f0990, .force 1 2 (.force 13 9 (.force 53 21 (.fork 49 25 61)))),
    (0x20000000200000, .force 8 4 (.force 1 2 (.force 9 13 (.force 25 41 (.force 59 42 (.fork 11 10 43))))))]
    [22, 38] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000802614800_104124014001000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000802614800_1104124014000000,
     True.intro⟩

end TicTacToe.Qubic
