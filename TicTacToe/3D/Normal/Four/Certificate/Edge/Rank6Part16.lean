module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20040100b_4022000040084 : Winning 27 0x20040100b 0x4022000040084 :=
  nodePacked 34 4 false
    [(0xfff1fdd9ffb9ef70, .fork 17 49 51),
    (0xa000000020000, .force 6 9 (.force 4 8 (.force 38 54 (.force 42 46 (.fork 21 55 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040100b_8062000000014 : Winning 27 0x20040100b 0x8062000000014 :=
  nodePacked 60 5 false
    [(0xefe268c8eeaaefe0, .force 40 20 (.force 48 18 (.force 36 24 (.fork 32 16 44)))),
    (0x10101411110000, .force 9 6 (.force 5 13 (.force 18 48 (.force 30 26 (.fork 15 10 45))))),
    (0x40000, .force 28 44 (.force 17 49 (.force 25 19 (.force 21 29 (.fork 20 23 40))))),
    (0x4000000000000, .force 49 17 (.force 18 48 (.force 28 44 (.force 30 26 (.force 15 45 (.force 9 6 (.fork 5 10 13)))))))]
    [32, 40, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_60022a1000_8008000024800028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_60022a1000_8088000024000028,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_60022a1000_8008080024000028,
     moveForcesPacked 49 17 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_60022e1000_8008000024410028),
     True.intro⟩

public theorem win_200401089_44000208014 : Winning 27 0x200401089 0x44000208014 :=
  nodePacked 55 1 false
    [(0xef6f9999bf9f6f62, .force 41 60 (.fork 37 45 52)),
    (0x10202040000000, .force 60 41 (.force 48 18 (.force 36 24 (.force 44 28 (.fork 32 16 40))))),
    (0x1000020000000000, .force 52 37 (.force 53 54 (.force 48 18 (.force 63 58 (.fork 23 39 43)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002281600_80000200a0008021,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002281600_8000820020008021,
     True.intro⟩

public theorem win_200401089_44400008014 : Winning 27 0x200401089 0x44400008014 :=
  nodePacked 46 1 false
    [(0xef6b9999bf9b6f62, .force 41 60 (.fork 37 45 52)),
    (0x4000040000000, .force 18 48 (.force 37 52 (.fork 41 45 60))),
    (0x10002000000000, .force 60 41 (.force 63 29 (.force 62 61 (.force 30 14 (.fork 18 26 48))))),
    (0x1000200000000000, .force 6 9 (.force 63 29 (.force 23 43 (.force 55 39 (.force 51 59 (.force 48 18 (.force 50 49 (.force 53 58 (.fork 52 37 54)))))))))]
    [18, 21, 41, 55] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200810a009_8000e01082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200810a009_20000e01082,
     moveForcesPacked 63 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym57 (by decide +kernel) (by decide +kernel) win_6102488020_9008810200048),
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200810a009_2000000000e01082,
     True.intro⟩

public theorem win_200401089_444000008014 : Winning 27 0x200401089 0x444000008014 :=
  nodePacked 34 1 false
    [(0xff7ebbb0ff9a6f62, .force 48 18 (.fork 32 16 35)),
    (0x1000900050000, .force 41 60 (.fork 37 45 52))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600208019_222000401082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600208019_10222000001082,
     True.intro⟩

public theorem win_200401089_80044000008014 : Winning 27 0x200401089 0x80044000008014 :=
  nodePacked 21 1 false
    [(0xff7abb08ee0a6f62, .force 20 23 (.force 48 18 (.force 24 36 (.fork 16 28 32)))),
    (0x500b111950000, .force 9 6 (.force 41 60 (.force 1 61 (.force 17 49 (.fork 25 29 57)))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200601089_80044400008014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200601089_80444000008014,
     True.intro⟩

public theorem win_200401109_222040008010 : Winning 27 0x200401109 0x222040008010 :=
  nodePacked 60 1 false
    [(0xeeeedccdbeab6ee6, .force 48 18 (.force 40 20 (.fork 24 36 56))),
    (0x110011001140000, .force 6 9 (.force 38 54 (.force 25 51 (.fork 28 19 44))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1000204009011_1000222040000108,
     True.intro⟩

public theorem win_200401109_1222000008010 : Winning 27 0x200401109 0x1222000008010 :=
  nodePacked 26 1 false
    [(0x1000000000000006, .force 30 18 (.force 9 6 (.force 10 11 (.force 42 58 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))),
    (0xc420040000000ee0, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 25 28 38))))),
    (0x2bded9ddbbbf6000, .force 9 6 (.force 10 11 (.force 42 58 (.fork 2 1 62))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204401109_1222040008010,
     True.intro⟩

public theorem win_200401109_1000222000008010 : Winning 27 0x200401109 0x1000222000008010 :=
  nodePacked 30 1 false
    [(0xeffeddddbbbb6ee6, .fork 18 26 48),
    (0x40000, .force 2 1 (.force 6 9 (.force 14 10 (.fork 62 42 46)))),
    (0x4000000, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x1000000000000, .force 26 18 (.force 9 6 (.force 10 11 (.force 42 58 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401405_1040004040048 : Winning 27 0x200401405 0x1040004040048 :=
  nodePacked 37 1 false
    [(0x73cef3cdf90b6202, .force 4 8 (.force 5 15 (.force 21 53 (.force 20 23 (.fork 52 7 36))))),
    (0x810081000900110, .force 41 45 (.force 5 15 (.force 21 53 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))),
    (0x8020, .force 8 4 (.force 7 52 (.force 41 45 (.force 9 11 (.force 25 57 (.force 49 13 (.force 17 1 (.fork 51 34 38)))))))),
    (0x8420000000200080, .force 15 5 (.force 4 8 (.force 13 14 (.force 25 49 (.force 28 19 (.force 60 44 (.fork 45 30 41))))))),
    (0x2000800, .force 7 52 (.force 5 15 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 8 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200401405_1040004048008 : Winning 27 0x200401405 0x1040004048008 :=
  nodePacked 37 1 false
    [(0xe6eefbddf9bb2a02, .force 7 52 (.force 4 8 (.fork 6 5 14))),
    (0x810000002000130, .force 41 45 (.force 6 14 (.force 38 54 (.force 44 35 (.force 36 39 (.force 40 32 (.fork 60 20 28))))))),
    (0x4040, .force 8 4 (.force 7 52 (.force 9 11 (.force 41 45 (.force 25 57 (.force 49 13 (.force 17 1 (.fork 51 34 38)))))))),
    (0x1100000000000000, .force 4 8 (.force 6 14 (.fork 7 5 52)))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_200a0000c9_800c00040b000,
     True.intro⟩

public theorem win_200401809_222040008100 : Winning 27 0x200401809 0x222040008100 :=
  nodePacked 60 1 false
    [(0xeffeccccaeaa66f6, .force 48 18 (.force 40 20 (.force 36 24 (.fork 44 28 32)))),
    (0x111111150000, .force 6 9 (.force 1 2 (.force 38 54 (.force 17 49 (.fork 51 25 34)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_100200800c009_8001007001004,
     True.intro⟩

public theorem win_200401809_1222000008100 : Winning 27 0x200401809 0x1222000008100 :=
  nodePacked 26 1 false
    [(0x6, .force 6 9 (.force 38 54 (.force 25 51 (.force 27 24 (.force 19 28 (.force 43 59 (.fork 23 31 63))))))),
    (0xb9ad9ddbb9f20b0, .force 2 1 (.force 42 62 (.force 10 58 (.fork 6 9 14)))),
    (0xe460040000204640, .force 1 2 (.force 17 49 (.force 51 34 (.force 19 35 (.fork 25 28 38))))),
    (0x1004000000000000, .force 30 18 (.force 2 1 (.force 6 9 (.force 14 10 (.fork 62 42 46)))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204401809_1222040008100,
     True.intro⟩

public theorem win_200401809_1000222000008100 : Winning 27 0x200401809 0x1000222000008100 :=
  nodePacked 30 1 false
    [(0xeffeddddbbbb66f6, .fork 18 26 48),
    (0x40000, .force 2 1 (.force 6 9 (.force 14 10 (.fork 62 42 46)))),
    (0x4000000, .force 48 18 (.force 1 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x1000000000000, .force 26 18 (.force 2 1 (.force 42 62 (.force 10 58 (.fork 6 9 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200408109_62000001084 : Winning 27 0x200408109 0x62000001084 :=
  nodePacked 32 1 false
    [(0xfffef0dcffba6e72, .fork 48 16 18),
    (0x10000, .force 18 48 (.force 30 26 (.force 35 34 (.force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.force 60 45 (.fork 20 21 40))))))))),
    (0x1000000040000, .force 10 5 (.force 11 9 (.force 34 35 (.force 51 17 (.force 27 39 (.force 43 59 (.force 23 63 (.force 19 31 (.force 25 28 (.force 24 26 (.force 40 56 (.fork 20 21 60))))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_300408109_72000001084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_300408109_e2000001084,
     True.intro⟩

public theorem win_200408109_62000041080 : Winning 27 0x200408109 0x62000041080 :=
  nodePacked 51 1 false
    [(0x6000400020006, .force 19 35 (.force 10 5 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 9 59)))))),
    (0xfff170d8ffb96e70, .force 1 2 (.fork 17 34 49))]
    [32, 40, 43, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000400201809_64800028010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000400201809_e4000028010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000400201809_74000028010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1000400201809_164000028010,
     True.intro⟩

public theorem win_200408109_62100001080 : Winning 27 0x200408109 0x62100001080 :=
  nodePacked 47 1 false
    [(0x7001401072006, .force 10 5 (.force 63 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 9 59)))))),
    (0xfff070c0fcb04e70, .force 1 2 (.force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))),
    (0x8000802080000, .force 2 1 (.force 10 5 (.force 18 48 (.force 26 30 (.force 50 34 (.fork 14 6 38))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_201800900c_64c2001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_201800900c_46482001,
     True.intro⟩

public theorem win_200408109_72000001080 : Winning 27 0x200408109 0x72000001080 :=
  nodePacked 43 1 false
    [(0xfff23010f7b06e72, .force 48 18 (.force 32 16 (.force 35 34 (.force 39 47 (.fork 51 19 27))))),
    (0x54044000f0004, .force 10 5 (.force 11 9 (.force 63 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x8008808000000, .force 10 5 (.force 2 1 (.force 9 11 (.force 18 48 (.force 26 30 (.force 50 34 (.fork 14 6 38)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_204800900c_64c2001,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_204800900c_16442001,
     True.intro⟩

public theorem win_200408109_e2000001080 : Winning 27 0x200408109 0xe2000001080 :=
  nodePacked 40 1 false
    [(0xeffe50dcbbab6e76, .force 60 20 (.force 30 45 (.fork 18 26 48))),
    (0x1000000040000, .force 1 2 (.force 20 60 (.force 17 49 (.force 21 23 (.force 25 29 (.force 28 19 (.fork 24 16 56))))))),
    (0x1000200044100000, .force 1 2 (.force 17 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402009005_446100002008,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402009005_c46000002008,
     True.intro⟩

public theorem win_200408109_862000001080 : Winning 27 0x200408109 0x862000001080 :=
  nodePacked 32 1 false
    [(0xfffe70dcffba6e76, .fork 48 16 18),
    (0x1000000050000, .force 1 2 (.force 17 49 (.fork 34 35 51)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_300408109_872000001080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_300408109_8e2000001080,
     True.intro⟩

public theorem win_200408409_1001044000000024 : Winning 27 0x200408409 0x1001044000000024 :=
  nodePacked 51 1 false
    [(0xeee6fbb0ffb57bd2, .force 34 17 (.fork 35 19 32)),
    (0x800020000, .force 11 7 (.force 8 9 (.force 27 39 (.force 43 59 (.force 23 63 (.force 21 20 (.force 31 19 (.force 26 16 (.force 18 30 (.force 24 25 (.fork 56 40 41))))))))))),
    (0x80000, .force 34 17 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 32 47)))))),
    (0x100000000, .force 34 17 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))))]
    [34, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000200201409_8000020002048202,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000200201409_8000020082048002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_1000200201409_8000820002048002,
     True.intro⟩

public theorem win_200409081_1000222000000028 : Winning 27 0x200409081 0x1000222000000028 :=
  nodePacked 21 1 false
    [(0xef7fdd1dff0f6e46, .force 4 8 (.force 23 20 (.fork 55 38 39))),
    (0x80008000900110, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0x4000000000, .force 23 20 (.force 39 55 (.force 27 51 (.force 63 42 (.fork 31 19 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409081_1000222000000048 : Winning 27 0x200409081 0x1000222000000048 :=
  nodePacked 51 1 false
    [(0x2000400026626, .force 4 8 (.force 39 27 (.force 55 23 (.fork 38 21 25)))),
    (0xeff5ddd9ffbd0910, .force 5 10 (.force 17 34 (.force 1 49 (.fork 13 9 14))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409201_1000222000000028 : Winning 27 0x200409201 0x1000222000000028 :=
  nodePacked 21 1 false
    [(0xefdd1ddd91f0002, .force 8 4 (.force 10 11 (.force 14 13 (.force 42 63 (.fork 2 6 62))))),
    (0x6102000004806dd4, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0x80022000000, .force 4 8 (.force 13 14 (.force 23 20 (.force 55 38 (.force 39 7 (.force 51 27 (.fork 63 42 59))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 20 23 (.force 36 52 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 24 28 48)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 50 26 (.force 51 25 (.force 49 48 (.fork 17 1 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409801_1000044040028 : Winning 27 0x200409801 0x1000044040028 :=
  nodePacked 51 1 false
    [(0x4006406402026006, .force 4 8 (.force 27 39 (.force 59 43 (.force 63 55 (.force 21 42 (.force 23 20 (.fork 31 19 47))))))),
    (0xbff0bf99b9b907d0, .force 13 14 (.force 17 34 (.force 49 1 (.fork 25 37 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200409801_1000044040408 : Winning 27 0x200409801 0x1000044040408 :=
  nodePacked 42 1 false
    [(0x77767375b11b62e6, .force 8 4 (.force 59 25 (.force 27 43 (.force 51 39 (.fork 63 21 55))))),
    (0x88888880a800110, .force 62 2 (.force 63 21 (.force 29 46 (.force 61 60 (.fork 13 14 45))))),
    (0x8000000000200000, .force 8 4 (.force 13 14 (.force 25 59 (.force 49 37 (.force 17 1 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200488009_b000000120002 : Winning 27 0x200488009 0xb000000120002 :=
  nodePacked 50 2 false
    [(0xeee0ddcdffa57764, .force 7 11 (.force 37 52 (.fork 41 45 60))),
    (0x110001000000890, .force 28 25 (.force 60 41 (.force 30 45 (.force 26 18 (.force 14 38 (.fork 12 13 44)))))),
    (0x1000222000000000, .force 11 7 (.force 10 5 (.force 9 8 (.force 6 12 (.force 2 14 (.force 62 42 (.fork 54 38 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200608021_1002000140408 : Winning 27 0x200608021 0x1002000140408 :=
  nodePacked 38 1 false
    [(0xff3eff9dff8b7b06, .force 6 54 (.fork 4 7 55)),
    (0xc00000000000d0, .force 42 63 (.force 34 46 (.force 51 17 (.force 39 27 (.force 35 32 (.force 43 47 (.fork 41 40 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20060a008_222000804080 : Winning 27 0x20060a008 0x222000804080 :=
  nodePacked 55 0 false
    [(0xbf76050500101f77, .force 18 48 (.force 26 30 (.force 16 31 (.force 19 17 (.force 51 35 (.force 27 39 (.fork 25 24 28))))))),
    (0x40015098ff0d0000, .force 38 4 (.force 6 54 (.force 9 12 (.force 1 5 (.force 17 49 (.force 0 2 (.force 63 42 (.fork 51 34 59)))))))),
    (0x4000020000, .force 18 48 (.force 26 30 (.force 31 16 (.force 63 47 (.force 51 59 (.force 39 27 (.force 35 19 (.force 42 0 (.force 32 34 (.force 62 2 (.force 60 61 (.force 54 57 (.fork 58 10 50))))))))))))),
    (0x8880000000000, .force 38 4 (.force 6 54 (.force 9 12 (.force 1 5 (.force 17 49 (.force 25 29 (.force 19 28 (.fork 18 16 48))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200100b_222020002004 : Winning 27 0x20200100b 0x222020002004 :=
  nodePacked 61 4 false
    [(0xdff4ddd0ddf8cff0, .force 17 49 (.force 48 18 (.force 34 51 (.fork 32 16 35)))),
    (0xb000d00070000, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 59 (.force 63 21 (.force 60 62 (.force 40 20 (.force 24 56 (.fork 26 27 58)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200100b_2000222000002004 : Winning 27 0x20200100b 0x2000222000002004 :=
  nodePacked 29 4 false
    [(0xdffdddddddddcff0, .fork 17 21 49),
    (0x2000000220000, .force 8 4 (.force 38 51 (.force 42 59 (.fork 46 34 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001029_222040008100 : Winning 27 0x202001029 0x222040008100 :=
  nodePacked 60 1 false
    [(0x2246, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006601082_1110020020008808),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004602018_400400280d000,
     True.intro⟩

public theorem win_202001029_222040008200 : Winning 27 0x202001029 0x222040008200 :=
  nodePacked 60 1 false
    [(0xa004400020006, .force 48 18 (.force 8 4 (.force 40 20 (.fork 24 36 56)))),
    (0xeff4dd99b9fd6dd0, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006601082_111002000000a808),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004602018_400400200d080,
     True.intro⟩

public theorem win_202001029_1222000008100 : Winning 27 0x202001029 0x1222000008100 :=
  nodePacked 26 1 false
    [(0x2246, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_1222040008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_1001222000008100,
     True.intro⟩

public theorem win_202001029_1222000008200 : Winning 27 0x202001029 0x1222000008200 :=
  nodePacked 26 1 false
    [(0xeff6dd00b9f56dd6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x99000a0000, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x8004400000000, .force 1 2 (.force 8 4 (.force 27 24 (.force 59 42 (.force 43 11 (.force 23 63 (.force 31 19 (.force 21 16 (.fork 17 29 49)))))))))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_1222040008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001029_1001222000008200,
     True.intro⟩

public theorem win_202001029_1000222000008100 : Winning 27 0x202001029 0x1000222000008100 :=
  nodePacked 30 1 false
    [(0x4002246, .force 48 18 (.force 32 16 (.force 34 35 (.fork 51 17 38)))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 6 13))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001029_1001222000008100,
     True.intro⟩

public theorem win_202001029_1000222000008200 : Winning 27 0x202001029 0x1000222000008200 :=
  nodePacked 30 1 false
    [(0xeff6dd00b9f56dd6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x800dd040a0000, .force 48 18 (.force 2 1 (.force 8 4 (.force 42 59 (.force 62 22 (.force 46 14 (.fork 63 21 29)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001029_1001222000008200,
     True.intro⟩

public theorem win_202001109_222020002010 : Winning 27 0x202001109 0x222020002010 :=
  nodePacked 61 1 false
    [(0xdff6cd90ddf0cee6, .force 48 18 (.force 32 16 (.force 34 35 (.fork 51 17 38)))),
    (0x9104d000f0000, .force 2 1 (.force 42 59 (.force 62 22 (.fork 63 21 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001109_2000222000002010 : Winning 27 0x202001109 0x2000222000002010 :=
  nodePacked 29 1 false
    [(0x57ffd9ddddddcee6, .force 21 17 (.fork 42 59 63)),
    (0x8800040000220000, .force 1 2 (.force 6 9 (.force 18 48 (.force 38 51 (.force 22 54 (.force 28 19 (.fork 30 26 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001809_222000400280 : Winning 27 0x202001809 0x222000400280 :=
  nodePacked 52 1 false
    [(0xffeeddcdb8abe466, .force 4 8 (.force 48 18 (.fork 36 20 24))),
    (0x1001045140110, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001809_222040008200 : Winning 27 0x202001809 0x222040008200 :=
  nodePacked 60 1 false
    [(0xa004400020006, .force 8 4 (.force 48 18 (.force 40 20 (.fork 24 36 56)))),
    (0xeff4dd99b9fd65f0, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5006604001_700200000b010),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_5002604001_200200400b010,
     True.intro⟩

public theorem win_202001809_1222000008200 : Winning 27 0x202001809 0x1222000008200 :=
  nodePacked 26 1 false
    [(0xa004400020006, .force 8 4 (.force 27 24 (.fork 59 42 43))),
    (0xeff4dd99b9fd65f0, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001809_1222040008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206001809_1001222000008200,
     True.intro⟩

public theorem win_202001809_10222000000280 : Winning 27 0x202001809 0x10222000000280 :=
  nodePacked 22 1 false
    [(0xffe7dd95edb7e576, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 8 4 (.force 42 59 (.fork 2 1 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001809_800222000400080 : Winning 27 0x202001809 0x800222000400080 :=
  nodePacked 52 1 false
    [(0xf7efddddfdbfe006, .force 8 4 (.fork 9 6 10)),
    (0x770, .force 1 2 (.force 17 49 (.fork 51 34 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001809_810222000000080 : Winning 27 0x202001809 0x810222000000080 :=
  nodePacked 22 1 false
    [(0xf7e7dd95edb7e776, .force 19 28 (.fork 51 35 38)),
    (0x8004810080000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_202001809_1000222000008200 : Winning 27 0x202001809 0x1000222000008200 :=
  nodePacked 30 1 false
    [(0xeff6dd00b9f565f6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x800dd040a0000, .force 48 18 (.force 2 1 (.force 8 4 (.force 42 59 (.force 62 22 (.force 46 14 (.fork 63 21 29)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242001809_1001222000008200,
     True.intro⟩

public theorem win_20200180a_222020002200 : Winning 27 0x20200180a 0x222020002200 :=
  nodePacked 61 0 false
    [(0x2000400020005, .force 15 7 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0xdff5dd99ddfdc5f0, .force 17 49 (.force 0 2 (.fork 51 34 38))),
    (0x8004000000000, .force 49 17 (.force 53 57 (.force 0 2 (.force 8 4 (.force 48 18 (.force 63 58 (.fork 42 21 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200180a_2000222000002200 : Winning 27 0x20200180a 0x2000222000002200 :=
  nodePacked 29 0 false
    [(0xdffdddddddddc5f5, .fork 17 21 49),
    (0x2000000220000, .force 63 46 (.force 43 23 (.force 59 27 (.fork 51 38 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202003009_222040008100 : Winning 27 0x202003009 0x222040008100 :=
  nodePacked 60 1 false
    [(0x266, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 5 6))]
    [26, 48] (by decide +kernel)
    ⟨moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2006601280_1110020020008808),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004602048_400400280d000,
     True.intro⟩

public theorem win_202003009_1222000008100 : Winning 27 0x202003009 0x1222000008100 :=
  nodePacked 26 1 false
    [(0x266, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 5 6))]
    [30, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206003009_1222040008100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_206003009_1001222000008100,
     True.intro⟩

public theorem win_202003009_1000222000008100 : Winning 27 0x202003009 0x1000222000008100 :=
  nodePacked 30 1 false
    [(0x4000266, .force 48 18 (.force 32 16 (.force 34 35 (.fork 51 17 38)))),
    (0xeffeddddb9ff4c90, .force 1 2 (.fork 9 5 6))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_242003009_1001222000008100,
     True.intro⟩

public theorem win_202008019_22000021300 : Winning 27 0x202008019 0x22000021300 :=
  nodePacked 22 1 false
    [(0xeff6edd0edb060e6, .force 19 28 (.force 35 51 (.force 32 34 (.fork 48 16 18)))),
    (0x1000000040400, .force 11 7 (.force 19 28 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x1008100d10090800, .force 10 5 (.force 18 48 (.force 26 30 (.force 42 58 (.fork 2 1 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202008019_22000400380 : Winning 27 0x202008019 0x22000400380 :=
  nodePacked 52 1 false
    [(0xeeeefccdb8ab7066, .force 48 18 (.force 60 56 (.fork 20 36 40))),
    (0x1101011045140800, .force 10 5 (.force 1 2 (.force 17 49 (.force 21 29 (.force 38 55 (.fork 51 12 34))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_6001302008_81001000809080,
     True.intro⟩

public theorem win_20200900a_22000402081 : Winning 27 0x20200900a 0x22000402081 :=
  nodePacked 52 2 false
    [(0xffe0fd9db9b04f74, .force 48 18 (.force 49 17 (.fork 51 38 50))),
    (0x5000044050000, .force 17 49 (.force 29 21 (.force 63 46 (.force 23 43 (.force 31 47 (.force 51 38 (.fork 19 27 35))))))),
    (0x2000000020000, .force 6 9 (.force 48 18 (.force 24 36 (.force 26 27 (.force 60 56 (.force 28 44 (.force 16 20 (.force 30 45 (.fork 31 21 29))))))))),
    (0x8004000080000, .force 17 49 (.force 48 18 (.force 36 24 (.force 60 56 (.force 30 45 (.force 29 21 (.fork 28 31 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200900a_26800002001 : Winning 27 0x20200900a 0x26800002001 :=
  nodePacked 44 2 false
    [(0xefacec05eda04f34, .force 28 60 (.force 17 49 (.force 19 22 (.fork 18 16 48)))),
    (0x510100005d00c0, .force 17 49 (.force 29 21 (.force 60 28 (.force 45 30 (.fork 46 47 63))))),
    (0x1002000010020000, .force 9 6 (.force 11 7 (.force 8 10 (.force 59 42 (.force 43 27 (.force 63 23 (.force 46 29 (.fork 47 31 45))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800409018_126200000081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1800409018_326000000081,
     True.intro⟩

public theorem win_20200900a_27000002001 : Winning 27 0x20200900a 0x27000002001 :=
  nodePacked 39 2 false
    [(0xfff0ed05f5f94ff4, .force 51 27 (.force 49 17 (.fork 48 18 50))),
    (0x7000000060000, .force 51 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55))))),
    (0x8000008000000, .force 17 49 (.force 29 21 (.force 63 46 (.force 23 43 (.fork 7 11 55)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1404009005_4e100004008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1404009005_84e000004008,
     True.intro⟩

public theorem win_20200900a_2e000002001 : Winning 27 0x20200900a 0x2e000002001 :=
  nodePacked 36 2 false
    [(0xfffeed05fcfb4ff4, .fork 48 18 24),
    (0x1000001040000, .force 9 6 (.force 11 7 (.force 8 10 (.force 17 49 (.force 59 42 (.force 43 27 (.force 29 21 (.fork 63 23 46))))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200409018_326000000081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1200409018_226800000081,
     True.intro⟩

public theorem win_20200900a_126000002001 : Winning 27 0x20200900a 0x126000002001 :=
  nodePacked 35 2 false
    [(0xfff0ed05fdf04ff4, .force 19 51 (.force 17 49 (.fork 18 16 48))),
    (0x7000000070000, .force 7 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x8000000080000, .force 17 49 (.force 29 21 (.force 63 46 (.force 47 31 (.fork 43 23 39)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009005_84e000004008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009005_847000004008,
     True.intro⟩

public theorem win_20200900a_222020002001 : Winning 27 0x20200900a 0x222020002001 :=
  nodePacked 61 2 false
    [(0xdff0dd9dddf04ff4, .force 48 18 (.force 49 17 (.fork 51 38 50))),
    (0xe0000000b0000, .force 9 6 (.force 48 18 (.force 24 36 (.force 11 7 (.force 27 26 (.force 59 43 (.fork 8 10 42))))))),
    (0x1000000040000, .force 9 6 (.force 49 17 (.force 57 53 (.force 11 7 (.force 8 10 (.force 59 42 (.force 43 27 (.force 63 23 (.force 60 62 (.fork 51 38 54)))))))))),
    (0x4000000000, .force 9 6 (.force 49 17 (.force 57 53 (.force 11 7 (.force 8 10 (.force 59 42 (.force 43 27 (.force 63 23 (.force 60 62 (.fork 51 54 55))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200900a_2026000002001 : Winning 27 0x20200900a 0x2026000002001 :=
  nodePacked 35 2 false
    [(0x7f75710475574774, .force 51 19 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55))))),
    (0x80, .force 32 34 (.force 51 19 (.force 39 27 (.force 48 18 (.force 36 24 (.force 44 40 (.force 60 28 (.force 45 30 (.fork 47 43 46))))))))),
    (0x8080880008a00800, .force 6 9 (.force 48 18 (.force 36 24 (.force 19 51 (.force 28 22 (.force 44 60 (.fork 32 34 40))))))),
    (0x80000, .force 7 11 (.force 6 9 (.force 4 5 (.force 32 34 (.force 48 18 (.force 36 24 (.force 44 40 (.force 52 20 (.fork 60 28 56))))))))),
    (0x40180000000, .force 7 11 (.force 51 19 (.force 39 27 (.force 23 55 (.fork 43 47 63))))),
    (0x8000000000000, .force 11 7 (.force 9 6 (.force 8 10 (.force 59 42 (.force 43 27 (.force 63 23 (.fork 47 31 39)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009005_404e000004008,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_504009005_4047000004008,
     True.intro⟩

public theorem win_20200900a_10022000002081 : Winning 27 0x20200900a 0x10022000002081 :=
  nodePacked 22 2 false
    [(0xffa7fd9dfdbf4d34, .force 6 9 (.fork 38 51 54)),
    (0x48004000000240, .force 17 49 (.force 19 28 (.fork 18 16 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20200900a_2000222000002001 : Winning 27 0x20200900a 0x2000222000002001 :=
  nodePacked 29 2 false
    [(0xdffddddddddd4ff4, .fork 17 21 49),
    (0x2000000220000, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009081_222000400208 : Winning 27 0x202009081 0x222000400208 :=
  nodePacked 60 1 false
    [(0xefffddddfdbf6006, .force 5 10 (.fork 4 6 8)),
    (0x10, .force 20 40 (.force 28 44 (.force 24 16 (.force 27 26 (.fork 51 38 39))))),
    (0xd60, .force 44 28 (.force 40 20 (.force 32 36 (.force 34 35 (.fork 51 17 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202009081_222004000a00 : Winning 27 0x202009081 0x222004000a00 :=
  nodePacked 56 1 false
    [(0x76779199d1df646e, .force 8 4 (.force 38 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x8880080008000110, .force 10 5 (.force 51 38 (.force 17 34 (.force 1 49 (.force 2 3 (.fork 14 6 13)))))),
    (0x400420200000, .force 51 38 (.force 39 27 (.force 8 4 (.force 55 23 (.fork 59 42 63))))),
    (0x4000000000, .force 5 10 (.force 8 4 (.force 24 40 (.force 42 59 (.force 21 63 (.force 17 29 (.force 1 49 (.force 3 2 (.fork 48 18 36))))))))),
    (0x40000000000, .force 8 4 (.force 40 24 (.force 60 20 (.force 51 38 (.force 34 17 (.force 32 35 (.fork 44 28 36))))))),
    (0x8000000000000, .force 5 10 (.force 8 4 (.force 24 40 (.force 48 36 (.force 3 18 (.force 1 2 (.force 17 49 (.force 21 29 (.fork 42 59 63)))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
