module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_232018000_8001080000060008 : Winning 27 0x232018000 0x8001080000060008 :=
  nodePacked 23 0 false
    [(0x7bdef7fd01307ff7, .force 31 30 (.fork 19 22 27)),
    (0x480000, .force 24 20 (.force 31 30 (.fork 26 21 27))),
    (0xcc000000, .force 20 24 (.fork 22 19 21))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_232818000_8021080000060008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_232818000_8401080000060008,
     True.intro⟩

public theorem win_232018000_8021000000060008 : Winning 27 0x232018000 0x8021000000060008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd00487ff7, .force 24 20 (.force 26 27 (.fork 31 21 30))),
    (0xd300000, .force 30 31 (.force 60 45 (.force 12 44 (.force 14 13 (.force 51 38 (.force 54 57 (.fork 62 46 50))))))),
    (0xc0000000, .force 24 20 (.force 27 26 (.force 22 19 (.force 51 39 (.force 12 38 (.force 60 44 (.force 57 54 (.force 41 9 (.force 56 59 (.force 37 45 (.fork 13 14 49)))))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1802114001_104124104000000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_1802114001_4124104000800,
     True.intro⟩

public theorem win_232018000_8401000000060008 : Winning 27 0x232018000 0x8401000000060008 :=
  nodePacked 53 0 false
    [(0x7bdef7fd00487ff7, .force 24 20 (.force 31 30 (.fork 26 21 27))),
    (0xd300000, .force 30 31 (.force 45 60 (.force 61 13 (.force 41 37 (.fork 57 9 49))))),
    (0xc0000000, .force 24 20 (.force 22 19 (.force 27 26 (.force 51 39 (.force 12 38 (.force 60 44 (.force 57 54 (.force 49 61 (.fork 13 14 37)))))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_60200401a_84004004210004,
     transportedSparse sym152 (by decide +kernel) (by decide +kernel) win_60200401a_84004084200004,
     True.intro⟩

public theorem win_240001029_1001222000008000 : Winning 27 0x240001029 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0xeeeeddddbbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 18 16 22)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001029_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001029_1101222000008000,
     True.intro⟩

public theorem win_240001049_1000220002008200 : Winning 27 0x240001049 0x1000220002008200 :=
  nodePacked 57 1 false
    [(0x4000000006, .force 48 18 (.force 16 32 (.force 24 36 (.force 28 20 (.force 29 31 (.force 63 46 (.force 58 53 (.force 56 59 (.fork 8 4 40))))))))),
    (0xedf4cdb0bdf06db0, .force 48 18 (.force 32 16 (.force 1 2 (.force 34 35 (.fork 17 49 51))))),
    (0xb000d000b0000, .force 8 4 (.force 2 1 (.force 14 10 (.force 62 46 (.force 22 42 (.force 38 54 (.fork 26 18 50))))))),
    (0x100000040000, .force 4 8 (.force 1 2 (.force 5 7 (.force 49 17 (.force 53 61 (.force 21 37 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_240001049_1200220000008200 : Winning 27 0x240001049 0x1200220000008200 :=
  nodePacked 25 1 false
    [(0xedf7ddb0bdf56db6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x4d000a0000, .force 2 1 (.force 8 4 (.force 14 10 (.force 62 46 (.fork 42 22 59)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001049_1208220000008200,
     True.intro⟩

public theorem win_240001409_1001202000008200 : Winning 27 0x240001409 0x1001202000008200 :=
  nodePacked 26 1 false
    [(0x440006, .force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 14 50 62))))),
    (0x2acedbddbbbb69f0, .force 22 18 (.force 42 58 (.fork 2 1 62))),
    (0xc420040000000000, .force 18 22 (.force 2 1 (.force 50 34 (.fork 14 6 38))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1011202000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1101202000008200,
     True.intro⟩

public theorem win_240001409_1001222000008000 : Winning 27 0x240001409 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0xeeeeddddbbff60a6, .force 8 4 (.fork 9 6 11)),
    (0xb50, .force 2 1 (.force 22 18 (.fork 42 58 62)))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244001409_1101222000008000,
     True.intro⟩

public theorem win_240101009_1001222000008000 : Winning 27 0x240101009 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0xee2edd1dbb0b6c26, .force 4 8 (.force 22 18 (.force 21 23 (.force 38 55 (.fork 6 9 54))))),
    (0xc000c000a00350, .force 1 2 (.force 17 49 (.force 51 34 (.force 18 22 (.fork 19 16 35))))),
    (0x440080, .force 6 9 (.force 2 1 (.force 14 10 (.force 46 62 (.force 63 29 (.force 38 50 (.fork 42 21 34)))))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244101009_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244101009_1101222000008000,
     True.intro⟩

public theorem win_240201028_1001222000008000 : Winning 27 0x240201028 0x1001222000008000 :=
  nodePacked 26 0 false
    [(0xec2edd9db99b6d07, .force 6 9 (.force 4 7 (.force 22 18 (.fork 38 54 55)))),
    (0x2c00040020002d0, .force 31 16 (.force 29 28 (.force 63 46 (.force 23 43 (.fork 22 18 20))))),
    (0x440000, .force 9 6 (.force 31 16 (.force 1 13 (.force 29 28 (.fork 17 25 49)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201028_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244201028_1101222000008000,
     True.intro⟩

public theorem win_241001009_1001222000008000 : Winning 27 0x241001009 0x1001222000008000 :=
  nodePacked 26 1 false
    [(0xeee6cd00b0f56ff6, .force 25 27 (.force 51 38 (.force 34 17 (.fork 35 19 32)))),
    (0x810dd0a0a0000, .force 2 1 (.force 22 18 (.force 42 62 (.force 10 58 (.fork 6 9 14)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_245001009_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_245001009_1101222000008000,
     True.intro⟩

public theorem win_242001808_1001222000008000 : Winning 27 0x242001808 0x1001222000008000 :=
  nodePacked 26 0 false
    [(0xeee6dd95a9b367f7, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0x80048104c0000, .force 9 6 (.force 27 24 (.force 59 43 (.fork 8 10 42))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001808_1011222000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001808_1101222000008000,
     True.intro⟩

public theorem win_242008801_1000004440208 : Winning 27 0x242008801 0x1000004440208 :=
  nodePacked 12 1 false
    [(0xeff0dd9db9bb05f6, .force 13 14 (.force 37 49 (.fork 45 41 60))),
    (0xe026000006000, .force 60 45 (.force 28 44 (.force 29 31 (.force 21 17 (.fork 63 42 46))))),
    (0x200000000000, .force 13 14 (.force 49 37 (.force 17 1 (.fork 51 34 38))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242009801_1001000004440208,
     True.intro⟩

public theorem win_242008801_1000004440408 : Winning 27 0x242008801 0x1000004440408 :=
  nodePacked 42 1 false
    [(0xe7fed0fdb1ab72f6, .force 59 8 (.force 43 27 (.force 40 41 (.fork 60 20 45)))),
    (0x8000a0008000100, .force 60 45 (.force 63 21 (.force 31 47 (.force 29 28 (.force 46 12 (.fork 62 14 61)))))),
    (0x210000100000, .force 59 8 (.force 27 43 (.force 51 39 (.fork 63 21 55))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2812008201_1000124000403000,
     True.intro⟩

public theorem win_242008801_1001000004440008 : Winning 27 0x242008801 0x1001000004440008 :=
  nodePacked 41 1 false
    [(0xeceefdfdb9bb70d6, .force 10 5 (.fork 9 8 57)),
    (0x420, .force 57 9 (.force 37 45 (.force 49 13 (.force 1 17 (.fork 61 21 53))))),
    (0x200000000000300, .force 5 10 (.force 37 45 (.force 49 13 (.force 17 1 (.fork 21 29 53)))))]
    [52, 56] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2812000209_1040124000401000,
     transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_2812000209_1000124000401040,
     True.intro⟩

public theorem win_242009008_207010000200 : Winning 27 0x242009008 0x207010000200 :=
  nodePacked 39 0 false
    [(0xfff6df0da0aa6df7, .force 27 51 (.force 26 24 (.fork 18 22 48))),
    (0x900000d550000, .force 7 11 (.force 14 13 (.force 23 55 (.force 46 62 (.fork 63 29 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242009008_20e010000200 : Winning 27 0x242009008 0x20e010000200 :=
  nodePacked 36 0 false
    [(0xfffedf0dacfb6df7, .fork 48 18 24),
    (0x1040000, .force 14 13 (.force 46 62 (.force 29 63 (.force 17 21 (.force 1 49 (.force 0 2 (.force 4 8 (.force 20 52 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))))),
    (0x1000000000000, .force 14 13 (.force 46 62 (.force 29 63 (.force 17 21 (.force 1 49 (.force 0 2 (.force 4 8 (.force 20 52 (.force 60 40 (.force 22 41 (.force 18 26 (.force 51 34 (.fork 19 16 35)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242009008_222030002000 : Winning 27 0x242009008 0x222030002000 :=
  nodePacked 61 0 false
    [(0xdef6dd0d80fb47f7, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x100009009000800, .force 6 9 (.force 18 48 (.force 38 51 (.fork 22 26 54)))),
    (0x1000004040000, .force 9 6 (.force 11 7 (.force 8 10 (.force 51 38 (.force 35 19 (.force 34 32 (.fork 0 4 17))))))),
    (0x8004000000000, .force 9 6 (.force 11 7 (.force 8 10 (.force 42 59 (.force 18 48 (.force 22 26 (.force 2 62 (.fork 0 1 4))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242009008_1206010000200 : Winning 27 0x242009008 0x1206010000200 :=
  nodePacked 39 0 false
    [(0xeef0dd1da0aa6577, .force 27 51 (.force 26 24 (.force 22 18 (.force 11 7 (.fork 41 56 60))))),
    (0x880, .force 14 13 (.force 46 62 (.force 51 27 (.force 35 19 (.force 43 47 (.fork 63 23 29)))))),
    (0x110e02000d550000, .force 7 11 (.force 14 13 (.force 23 55 (.force 46 62 (.fork 63 29 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242009008_4222020002000 : Winning 27 0x242009008 0x4222020002000 :=
  nodePacked 61 0 false
    [(0xdef2dd0990fb07f3, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x100009409004804, .force 6 9 (.force 38 51 (.force 22 54 (.fork 18 26 48)))),
    (0x1000000040000, .force 9 6 (.force 11 7 (.force 10 8 (.force 51 38 (.force 35 19 (.force 34 32 (.fork 0 5 17))))))),
    (0x8004004000000, .force 9 6 (.force 11 7 (.force 8 10 (.force 48 18 (.force 4 0 (.force 36 24 (.force 52 20 (.force 60 56 (.force 63 62 (.force 43 23 (.fork 59 27 42)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242009008_2000222010002000 : Winning 27 0x242009008 0x2000222010002000 :=
  nodePacked 29 0 false
    [(0x222000400020025, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x8004000000002, .force 21 17 (.force 18 48 (.force 22 26 (.force 23 20 (.fork 63 43 46))))),
    (0xddd5dd998ddd4fd0, .force 17 21 (.force 1 49 (.force 0 2 (.fork 51 34 38))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_262009008_2000222010202000,
     True.intro⟩

public theorem win_242009008_2004222000002000 : Winning 27 0x242009008 0x2004222000002000 :=
  nodePacked 29 0 false
    [(0x5ffb1ddd0ddd4ff7, .force 21 17 (.force 31 28 (.fork 63 46 47))),
    (0x8000c00090020000, .force 6 9 (.force 18 48 (.force 22 26 (.fork 38 51 54))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_262009008_2004222000202000,
     True.intro⟩

public theorem win_242400003_1000222004008000 : Winning 27 0x242400003 0x1000222004008000 :=
  nodePacked 48 2 false
    [(0x4000c, .force 28 19 (.force 17 49 (.fork 29 21 31))),
    (0xeefeddddb9bb77f0, .fork 3 2 18)]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2c22000009_8080444000201000,
     transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2c22000009_8000444000201010,
     True.intro⟩

public theorem win_242403000_2000222020000002 : Winning 27 0x242403000 0x2000222020000002 :=
  nodePacked 21 0 false
    [(0xdff3dd9d999b0ffd, .force 14 15 (.force 26 18 (.fork 38 50 51))),
    (0xc00400000c000, .force 19 28 (.force 23 20 (.force 26 18 (.fork 27 24 31)))),
    (0x4040000, .force 15 14 (.force 19 28 (.force 23 20 (.force 27 31 (.fork 51 38 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_242403000_2000222020200000 : Winning 27 0x242403000 0x2000222020200000 :=
  nodePacked 1 0 false
    [(0xdddddddd8990cfdd, .force 17 49 (.force 19 28 (.fork 18 16 26))),
    (0x2220000140f0000, .force 5 9 (.force 15 14 (.force 0 10 (.force 2 3 (.force 8 4 (.fork 42 59 62))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242403002_2000222020200020,
     True.intro⟩

public theorem win_242501000_1000222004008000 : Winning 27 0x242501000 0x1000222004008000 :=
  nodePacked 48 0 false
    [(0xeefeddcda8a667ff, .force 28 19 (.fork 24 16 36)),
    (0x1011090000, .force 3 18 (.force 6 9 (.fork 38 51 54)))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2422008201_8080444000201000,
     transportedSparse sym169 (by decide +kernel) (by decide +kernel) win_2422008201_8000444000201010,
     True.intro⟩

public theorem win_24440c000_1004000240018 : Winning 27 0x24440c000 0x1004000240018 :=
  nodePacked 55 0 false
    [(0x2e6e0fbd19990fe7, .force 12 13 (.force 46 62 (.force 63 29 (.force 45 60 (.fork 47 31 44))))),
    (0xa2023000, .force 62 46 (.force 42 2 (.force 58 10 (.force 45 60 (.force 37 41 (.force 52 7 (.fork 54 50 53))))))),
    (0x1110100000000000, .force 46 62 (.force 12 13 (.force 63 29 (.force 51 59 (.force 27 39 (.force 31 47 (.force 19 23 (.fork 25 24 28)))))))),
    (0xc000c00000000000, .force 45 60 (.force 37 41 (.force 13 12 (.force 25 49 (.force 28 19 (.fork 29 31 61))))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym174 (by decide +kernel) (by decide +kernel) win_2c4408010_81204000240008,
     True.intro⟩

public theorem win_24440c000_1204000240008 : Winning 27 0x24440c000 0x1204000240008 :=
  nodePacked 25 0 false
    [(0x3f769fb509900fe7, .force 46 62 (.force 28 19 (.force 12 13 (.fork 29 31 63)))),
    (0x80000000b0083000, .force 24 27 (.force 62 46 (.force 42 2 (.force 8 59 (.force 56 40 (.force 11 41 (.fork 10 9 58))))))),
    (0x8000800030000, .force 12 13 (.force 46 62 (.force 29 63 (.fork 28 19 31)))),
    (0x400000000000, .force 12 13 (.force 19 28 (.force 27 24 (.force 31 23 (.force 39 51 (.force 47 63 (.force 43 35 (.force 59 11 (.force 42 8 (.force 2 62 (.fork 10 6 58))))))))))),
    (0x4000000000000000, .force 12 13 (.force 27 24 (.force 28 19 (.force 29 31 (.force 51 39 (.force 60 44 (.force 57 54 (.force 41 9 (.force 11 56 (.force 59 43 (.fork 63 46 55)))))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24640c000_1204000240018,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24640c000_81204000240008,
     True.intro⟩

public theorem win_24440c000_81004000240008 : Winning 27 0x24440c000 0x81004000240008 :=
  nodePacked 4 0 false
    [(0x404040400000525, .force 60 45 (.force 12 13 (.force 28 44 (.force 46 62 (.fork 29 31 63))))),
    (0xbb7abbb9bb9b0ac2, .force 62 46 (.force 12 13 (.force 0 8 (.force 42 2 (.fork 10 5 58))))),
    (0x3000, .force 45 60 (.force 41 37 (.force 56 11 (.force 62 46 (.force 42 2 (.force 58 10 (.force 59 57 (.force 40 43 (.fork 8 24 25))))))))),
    (0x4000400000000000, .force 12 13 (.force 0 8 (.force 5 10 (.force 7 6 (.force 45 60 (.fork 37 41 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24440c000_1001004000240008 : Winning 27 0x24440c000 0x1001004000240008 :=
  nodePacked 56 0 false
    [(0xe5e0d0d0b9b07c7, .force 41 11 (.force 45 37 (.force 46 62 (.force 47 44 (.force 63 31 (.fork 12 13 29)))))),
    (0x8020a0b0b0003020, .force 11 41 (.force 62 46 (.force 42 2 (.force 58 10 (.force 59 57 (.force 25 8 (.fork 27 24 43))))))),
    (0x800, .force 12 13 (.force 62 46 (.force 42 2 (.force 58 10 (.force 59 57 (.force 8 25 (.force 40 24 (.force 41 43 (.force 37 45 (.force 52 7 (.force 47 32 (.force 63 31 (.force 0 4 (.force 55 51 (.fork 54 50 53))))))))))))))),
    (0x120000000000, .force 12 13 (.force 62 46 (.force 42 2 (.force 58 10 (.force 59 57 (.force 25 8 (.force 27 24 (.force 28 19 (.force 51 39 (.force 31 29 (.fork 63 47 55))))))))))),
    (0x400000000000, .force 13 12 (.force 41 11 (.force 37 45 (.force 25 49 (.force 9 57 (.force 5 1 (.force 10 0 (.force 2 6 (.fork 42 58 62))))))))),
    (0x6000000000000000, .force 13 12 (.force 41 11 (.force 37 45 (.force 25 49 (.force 24 27 (.force 8 40 (.force 59 42 (.fork 57 9 58))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1007108002000_8048000409004,
     transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_1007108002000_4008048000409000,
     True.intro⟩

public theorem win_244608000_1040000041048 : Winning 27 0x244608000 0x1040000041048 :=
  nodePacked 9 0 false
    [(0x88990001, .force 45 60 (.force 41 37 (.force 25 57 (.force 17 29 (.fork 1 49 61))))),
    (0xfffefbec00026db6, .force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))),
    (0x12000000, .force 20 23 (.force 31 16 (.force 60 45 (.force 0 40 (.force 5 10 (.force 1 13 (.force 63 47 (.fork 61 41 62)))))))),
    (0x120000000, .force 16 31 (.force 20 23 (.force 45 60 (.force 37 41 (.force 5 53 (.force 13 1 (.force 25 49 (.fork 24 27 28))))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244608200_1040001041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244608200_1041000041048,
     True.intro⟩

public theorem win_244608000_1040000041208 : Winning 27 0x244608000 0x1040000041208 :=
  nodePacked 6 0 false
    [(0x1a8990001, .force 45 60 (.force 37 41 (.force 5 53 (.fork 7 4 52)))),
    (0xfffefbec00026db6, .force 23 20 (.force 31 16 (.force 19 27 (.fork 28 25 29)))),
    (0x12000000, .force 38 54 (.force 4 55 (.force 7 5 (.force 52 37 (.fork 20 23 36)))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244608040_1040001041208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244608040_1041000041208,
     True.intro⟩

public theorem win_244608000_1040001041008 : Winning 27 0x244608000 0x1040001041008 :=
  nodePacked 36 0 false
    [(0x8000000000900001, .force 45 60 (.force 37 41 (.force 38 39 (.force 6 54 (.force 4 55 (.fork 7 5 52)))))),
    (0x7ffebbec00006db6, .force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27)))),
    (0x4001ba0b0000, .force 20 23 (.force 52 4 (.force 37 7 (.fork 45 41 60))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120e208000_1040001041208,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120e208000_1040001041048,
     True.intro⟩

public theorem win_244608000_1041000041008 : Winning 27 0x244608000 0x1041000041008 :=
  nodePacked 24 0 false
    [(0xfffefbed2a0a6db7, .force 16 31 (.fork 20 23 28)),
    (0x90910000, .force 25 27 (.force 17 29 (.force 49 1 (.force 37 13 (.fork 45 41 60)))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_245608000_1041000041048,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_245608000_1041000041208,
     True.intro⟩

public theorem win_244809000_8001080000042008 : Winning 27 0x244809000 0x8001080000042008 :=
  nodePacked 22 0 false
    [(0x4bdc07dd01334ff7, .force 60 45 (.force 28 44 (.force 19 25 (.fork 31 27 29)))),
    (0xba080000, .force 20 21 (.force 45 60 (.force 37 41 (.force 52 7 (.force 36 4 (.force 38 39 (.force 6 54 (.force 14 50 (.force 2 10 (.fork 62 42 46)))))))))),
    (0x3002f02000000000, .force 21 20 (.force 31 16 (.force 19 27 (.fork 28 25 29))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244c09000_8021080000042008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_244c09000_8401080000042008,
     True.intro⟩

public theorem win_244809000_8021080000040008 : Winning 27 0x244809000 0x8021080000040008 :=
  nodePacked 58 0 false
    [(0x3b9ab7bdbb7b0ff7, .force 14 13 (.force 62 46 (.fork 50 38 54))),
    (0x4044404000006000, .force 10 42 (.force 0 5 (.force 8 4 (.force 60 45 (.force 40 20 (.force 56 24 (.fork 11 9 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_244809000_8401080000040008 : Winning 27 0x244809000 0x8401080000040008 :=
  nodePacked 53 0 false
    [(0x43de07fd010247f7, .force 60 45 (.force 28 44 (.force 31 29 (.force 19 27 (.force 22 25 (.fork 21 16 20)))))),
    (0x80000000a200800, .force 14 13 (.force 38 50 (.force 60 45 (.force 44 28 (.force 35 41 (.force 34 32 (.fork 46 42 62))))))),
    (0x3000f000b0590000, .force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.force 55 7 (.force 21 4 (.fork 37 5 36)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1006180000802_2100028004210000,
     True.intro⟩

public theorem win_246001002_2000222000200020 : Winning 27 0x246001002 0x2000222000200020 :=
  nodePacked 53 0 false
    [(0xcfceddcd900bcf55, .force 24 27 (.force 18 22 (.fork 48 3 36))),
    (0x1010000000d40088, .force 24 27 (.force 48 36 (.force 49 17 (.fork 51 38 50)))),
    (0x1001009000000, .force 22 18 (.force 19 28 (.force 38 51 (.force 6 54 (.force 3 9 (.force 2 0 (.fork 14 10 50)))))))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2258200001_74d0000,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_2258200001_74e0000,
     True.intro⟩

public theorem win_246001002_2000222000202000 : Winning 27 0x246001002 0x2000222000202000 :=
  nodePacked 29 0 false
    [(0xdfdfdddd0993cfdd, .force 22 18 (.fork 28 19 31)),
    (0x904c0000, .force 38 51 (.force 14 50 (.fork 46 62 63)))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_266001002_2000222000202020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_266001002_2020222000202000,
     True.intro⟩

public theorem win_246001002_2000222020200000 : Winning 27 0x246001002 0x2000222020200000 :=
  nodePacked 13 0 false
    [(0xdfd3dd9d99df0fdd, .force 14 15 (.fork 38 50 51)),
    (0x2c00400000c000, .force 5 9 (.force 18 22 (.force 24 27 (.fork 48 3 36))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246003002_2000222020200020,
     True.intro⟩

public theorem win_246001002_2020222000200000 : Winning 27 0x246001002 0x2020222000200000 :=
  nodePacked 5 0 false
    [(0xddd1dd9db9df0ddd, .force 13 9 (.force 14 15 (.fork 38 50 51))),
    (0x20c00400000c200, .force 49 17 (.force 18 22 (.force 24 27 (.fork 48 3 36))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001022_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001022_2022222000200000,
     True.intro⟩

public theorem win_246001020_20222000200002 : Winning 27 0x246001020 0x20222000200002 :=
  nodePacked 61 0 false
    [(0xcfceddcdb00bef55, .force 24 27 (.force 18 22 (.fork 48 3 36))),
    (0x11001009900088, .force 22 18 (.force 28 19 (.force 60 44 (.force 63 62 (.fork 29 31 46))))),
    (0x1000000000440000, .force 38 51 (.force 14 50 (.force 46 62 (.force 15 13 (.force 10 0 (.fork 42 34 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246001020_2020222000200000 : Winning 27 0x246001020 0x2020222000200000 :=
  nodePacked 1 0 false
    [(0xddd1dd9db9df0ddd, .force 13 9 (.force 14 15 (.fork 38 50 51))),
    (0x20c00400000c200, .force 49 17 (.force 18 22 (.force 24 27 (.fork 48 3 36))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001022_2020222000202000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_246001022_2022222000200000,
     True.intro⟩

public theorem win_246208000_1700000040008 : Winning 27 0x246208000 0x1700000040008 :=
  nodePacked 47 0 false
    [(0x7ffe0ffd39da7ff7, .fork 31 16 63),
    (0x8000000080010000, .force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 17 29 (.fork 49 1 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246208000_1e00000040008 : Winning 27 0x246208000 0x1e00000040008 :=
  nodePacked 44 0 false
    [(0xfffe0ffd09d07ff7, .force 29 17 (.fork 31 16 28)),
    (0xb00b0000, .force 27 24 (.force 51 39 (.force 12 38 (.force 13 14 (.force 37 49 (.force 5 53 (.force 0 10 (.force 8 4 (.fork 42 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248008009_74c0000 : Winning 27 0x248008009 0x74c0000 :=
  nodePacked 28 1 false
    [(0xe008400000006, .force 31 29 (.force 63 47 (.force 43 23 (.fork 11 7 59)))),
    (0xfff1ff79a0b07ff0, .force 51 39 (.force 17 34 (.fork 1 2 49)))]
    [16, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_258008009_74d0000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_258008009_74e0000,
     True.intro⟩

public theorem win_248008009_17440000 : Winning 27 0x248008009 0x17440000 :=
  nodePacked 19 1 false
    [(0xfff7ff75a0a27ff6, .fork 51 35 39),
    (0x8008800000000, .force 23 31 (.force 43 63 (.fork 11 7 59)))]
    [16, 20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_248088009_17450000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_248088009_17540000,
     True.intro⟩

public theorem win_262001008_1000222000400080 : Winning 27 0x262001008 0x1000222000400080 :=
  nodePacked 52 0 false
    [(0x402a044400900027, .force 21 17 (.force 31 28 (.force 26 16 (.force 24 27 (.fork 48 18 36))))),
    (0xafc5d9999d0def50, .force 17 21 (.force 1 49 (.force 0 2 (.fork 51 34 38)))),
    (0x220000, .force 48 18 (.force 51 38 (.force 63 46 (.force 53 58 (.fork 55 54 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_262001008_1010222000400000 : Winning 27 0x262001008 0x1010222000400000 :=
  nodePacked 7 0 false
    [(0x6eee1ddd09bf6777, .force 15 11 (.force 31 28 (.fork 63 46 47))),
    (0x8100c00094008800, .force 48 18 (.force 17 21 (.force 51 38 (.fork 49 1 50))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_262001088_1011222000400000,
     True.intro⟩

public theorem win_280088009_806230000 : Winning 27 0x280088009 0x806230000 :=
  nodePacked 29 1 false
    [(0x7fff777550547ff6, .force 63 47 (.fork 23 27 43)),
    (0x8000888000800000, .force 1 2 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11))))),
    (0x1000000, .force 27 23 (.force 1 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0088009_80e230000,
     True.intro⟩

public theorem win_280088009_824230000 : Winning 27 0x280088009 0x824230000 :=
  nodePacked 25 1 false
    [(0x7fff77f551547ff6, .force 23 27 (.fork 63 43 47)),
    (0x8000880008800000, .force 7 11 (.force 22 28 (.force 37 52 (.fork 41 45 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28040000b_20004250004 : Winning 27 0x28040000b 0x20004250004 :=
  nodePacked 25 4 false
    [(0xfef1fdf16880f7f0, .force 17 49 (.force 19 28 (.fork 51 34 35))),
    (0x2000000020000, .force 19 28 (.force 27 23 (.force 51 35 (.force 15 39 (.force 5 10 (.force 9 13 (.fork 12 6 38))))))),
    (0x8000800000000, .force 19 28 (.force 23 27 (.force 49 17 (.force 37 13 (.force 7 52 (.force 63 43 (.fork 15 11 47)))))))]
    [11, 19, 20, 24, 28, 34, 50, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20004250804,
     moveForcesPacked 17 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 34 51 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61424000d_50400024b0002)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20004350004,
     moveForcesPacked 28 19 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 17 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29242000b_20200052d0004)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20014250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_20404250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_4020004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240000b_100020004250004,
     True.intro⟩

public theorem win_280428008_9000d00000001 : Winning 27 0x280428008 0x9000d00000001 :=
  nodePacked 16 1 false
    [(0xfff0fff03b907ff6, .force 18 19 (.fork 26 21 30)),
    (0x40000442c0000, .force 49 1 (.force 7 11 (.force 37 52 (.fork 41 45 60))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_280438008_b000d00000001,
     True.intro⟩

public theorem win_280480009_6270000 : Winning 27 0x280480009 0x6270000 :=
  nodePacked 29 1 false
    [(0xe0000d0001000006, .force 27 23 (.force 41 60 (.force 37 45 (.force 7 52 (.force 15 11 (.fork 51 35 39)))))),
    (0xffff0fd5010fff0, .force 2 1 (.force 41 60 (.force 42 62 (.force 43 40 (.fork 23 27 63))))),
    (0x800000, .force 1 2 (.force 28 30 (.force 60 41 (.force 40 20 (.force 44 12 (.force 32 36 (.fork 35 34 51))))))),
    (0x1000020000000000, .force 1 2 (.force 27 23 (.force 28 30 (.force 51 35 (.force 15 39 (.force 5 10 (.force 9 13 (.force 6 12 (.fork 7 4 11)))))))))]
    [27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0480009_e270000,
     True.intro⟩

public theorem win_280480009_2004258000 : Winning 27 0x280480009 0x2004258000 :=
  nodePacked 48 1 false
    [(0x6, .force 51 35 (.force 25 28 (.force 38 12 (.force 54 6 (.fork 60 41 57))))),
    (0xffd0ffd17b907fd0, .force 1 2 (.force 51 35 (.fork 17 34 49))),
    (0xe000c00020000, .force 2 1 (.force 42 62 (.force 41 60 (.force 43 40 (.fork 23 27 63)))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_284620001_1002000058088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_284620001_1002000058808,
     True.intro⟩

public theorem win_280480009_1000004258000 : Winning 27 0x280480009 0x1000004258000 :=
  nodePacked 37 1 false
    [(0xeffedddd7b927ff6, .fork 41 45 60),
    (0x1000220000000000, .force 1 2 (.force 17 49 (.fork 51 34 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_282028001_90000000d0008 : Winning 27 0x282028001 0x90000000d0008 :=
  nodePacked 35 1 false
    [(0x7ff07bf55dd07ff6, .force 21 29 (.fork 63 42 47)),
    (0x20200000, .force 49 1 (.force 37 13 (.force 32 34 (.fork 47 42 63)))),
    (0x8004840000000000, .force 49 1 (.force 5 10 (.force 37 13 (.fork 21 29 53))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_514041008_d0000000b0001,
     True.intro⟩

public theorem win_28240000a_4004230010 : Winning 27 0x28240000a 0x4004230010 :=
  nodePacked 55 0 false
    [(0x7773f7b56004b7e5, .force 19 28 (.force 23 27 (.force 63 43 (.fork 51 35 59)))),
    (0x8808080819980800, .force 18 48 (.force 41 60 (.force 57 9 (.force 37 45 (.force 49 13 (.force 52 7 (.fork 53 54 61)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2088408012_2080124000a00000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2088408012_2080024800a00000,
     True.intro⟩

public theorem win_28240000a_4004234000 : Winning 27 0x28240000a 0x4004234000 :=
  nodePacked 50 0 false
    [(0x1002500048005, .force 19 28 (.force 23 27 (.force 63 43 (.force 60 41 (.force 62 61 (.force 54 58 (.fork 51 35 57))))))),
    (0xff7aff9879983fe0, .force 18 48 (.fork 2 0 34))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2888408010_2080124000a00000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2888408010_80124000a00002,
     True.intro⟩

public theorem win_28240000a_4004250010 : Winning 27 0x28240000a 0x4004250010 :=
  nodePacked 55 0 false
    [(0xef79dd9d39901fe5, .force 41 60 (.force 37 45 (.fork 49 13 17))),
    (0x100222204002a000, .force 19 28 (.force 23 27 (.force 63 43 (.fork 51 35 59)))),
    (0x80000, .force 17 49 (.force 41 60 (.force 37 45 (.force 7 52 (.force 23 39 (.force 15 11 (.fork 63 43 47)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2088408012_208012c000200000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2088408012_208002c800200000,
     True.intro⟩

public theorem win_28240000a_4004254000 : Winning 27 0x28240000a 0x4004254000 :=
  nodePacked 50 0 false
    [(0x411180405, .force 17 49 (.force 41 60 (.force 37 45 (.force 7 52 (.force 9 57 (.force 5 13 (.fork 6 4 12))))))),
    (0xff71ffb16880bba0, .force 17 49 (.force 19 28 (.force 0 2 (.fork 51 34 35)))),
    (0xa000800020040, .force 19 28 (.force 23 27 (.force 63 43 (.force 2 0 (.force 62 42 (.fork 60 41 61))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2888408010_208012c000200000,
     transportedSparse sym132 (by decide +kernel) (by decide +kernel) win_2888408010_8012c000200002,
     True.intro⟩

public theorem win_28240000a_4004004230000 : Winning 27 0x28240000a 0x4004004230000 :=
  nodePacked 14 0 false
    [(0xed31dd9d79909dc5, .force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))),
    (0x1240220000002220, .force 18 48 (.force 28 19 (.force 30 29 (.force 62 46 (.fork 2 0 42))))),
    (0xa002000040000, .force 19 28 (.force 23 27 (.force 41 60 (.force 43 63 (.force 42 40 (.fork 2 0 62)))))),
    (0x80000, .force 18 48 (.force 41 60 (.force 9 57 (.force 13 5 (.fork 37 45 49)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_4004004230010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_84004004230000,
     True.intro⟩

public theorem win_28240000a_4004004250000 : Winning 27 0x28240000a 0x4004004250000 :=
  nodePacked 14 0 false
    [(0xef79dd9939901fe1, .force 41 60 (.force 37 45 (.fork 49 13 17))),
    (0x100022240000a000, .force 2 0 (.force 17 49 (.force 28 19 (.force 30 29 (.fork 62 42 46))))),
    (0x2000040020000, .force 19 28 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15))))),
    (0x80000, .force 17 49 (.force 41 60 (.force 9 57 (.force 12 6 (.fork 13 5 15)))))]
    [2, 4, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_4004004250004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_4004004250010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240400a_84004004250000,
     True.intro⟩

public theorem win_28240000a_80004004230000 : Winning 27 0x28240000a 0x80004004230000 :=
  nodePacked 4 0 false
    [(0xed79dd9d39901dc5, .force 41 60 (.force 37 45 (.force 13 49 (.fork 9 5 57)))),
    (0x2200040082020, .force 18 48 (.force 0 2 (.force 12 8 (.force 9 6 (.fork 41 57 60))))),
    (0x2000048200, .force 19 28 (.force 0 2 (.force 8 12 (.force 23 27 (.force 42 59 (.force 43 63 (.force 51 35 (.fork 41 40 60)))))))),
    (0x1200020000000000, .force 0 2 (.force 12 8 (.force 6 9 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240001a_80004004234000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28240001a_84004004230000,
     True.intro⟩

end TicTacToe.Qubic
