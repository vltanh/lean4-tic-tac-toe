module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_244623000_1101200030040008 : Winning 25 0x244623000 0x1101200030040008 :=
  nodePacked 52 0 false
    [(0xeeecdfdd89994775, .force 37 7 (.fork 49 1 25)),
    (0x2002000000082, .force 20 23 (.force 4 36 (.force 0 8 (.force 51 34 (.fork 38 25 55))))),
    (0x2008800, .force 1 49 (.force 5 9 (.fork 37 7 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_245001089_1011222000408000 : Winning 25 0x245001089 0x1011222000408000 :=
  nodePacked 56 1 false
    [(0xeeeedcddbabf6e66, .fork 8 4 40),
    (0x10000000110, .force 1 2 (.force 25 27 (.force 17 49 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246001029_1011222000008100 : Winning 25 0x246001029 0x1011222000008100 :=
  nodePacked 56 1 false
    [(0x22c6, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9bf4c10, .force 1 2 (.fork 9 6 13))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100c001424009_800200e00b004,
     True.intro⟩

public theorem win_246001029_1101222000008100 : Winning 25 0x246001029 0x1101222000008100 :=
  nodePacked 52 1 false
    [(0x10000002246, .force 24 27 (.force 22 18 (.force 19 28 (.fork 51 35 38)))),
    (0xeeeedcddb8ff4c90, .force 1 2 (.fork 9 6 13))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100c001422009_800000e00d044,
     True.intro⟩

public theorem win_246001409_1011222000008200 : Winning 25 0x246001409 0x1011222000008200 :=
  nodePacked 56 1 false
    [(0x62ced9ddb9bf6866, .force 42 58 (.fork 8 4 59)),
    (0x8c20040000000190, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_281220804a_1048124000403000,
     True.intro⟩

public theorem win_246001409_1101222000008200 : Winning 25 0x246001409 0x1101222000008200 :=
  nodePacked 52 1 false
    [(0xe2eed9ddb9ff68e6, .force 8 4 (.fork 42 58 59)),
    (0xc00040000000110, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246001809_1011222000008200 : Winning 25 0x246001809 0x1011222000008200 :=
  nodePacked 56 1 false
    [(0xeeeedccdb0af6466, .force 8 4 (.fork 24 27 40)),
    (0x11009100190, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym116 (by decide +kernel) (by decide +kernel) win_2812208248_1048124000403000,
     True.intro⟩

public theorem win_246001809_1101222000008200 : Winning 25 0x246001809 0x1101222000008200 :=
  nodePacked 52 1 false
    [(0xe6eed1ddb0ff64e6, .force 27 24 (.force 8 4 (.fork 59 42 43))),
    (0x8000c0009000110, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246003009_1011222000008100 : Winning 25 0x246003009 0x1011222000008100 :=
  nodePacked 56 1 false
    [(0x2e6, .force 22 18 (.force 19 28 (.fork 51 35 38))),
    (0xeeeeddddb9bf4c10, .force 9 6 (.fork 1 2 5))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22810221041_1048004002480028,
     True.intro⟩

public theorem win_246003009_1011222000008200 : Winning 25 0x246003009 0x1011222000008200 :=
  nodePacked 56 1 false
    [(0xeeeedccdb0af4c66, .force 8 4 (.fork 24 27 40)),
    (0x11009100190, .force 22 18 (.force 19 28 (.fork 51 35 38)))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym114 (by decide +kernel) (by decide +kernel) win_22810221041_104800400248000a,
     True.intro⟩

public theorem win_246003009_1101222000008100 : Winning 25 0x246003009 0x1101222000008100 :=
  nodePacked 52 1 false
    [(0x10000000266, .force 24 27 (.force 22 18 (.force 19 28 (.fork 51 35 38)))),
    (0xeeeedcddb8ff4c90, .force 1 2 (.fork 9 5 6))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100c001482009_800000e00d044,
     True.intro⟩

public theorem win_246003009_1101222000008200 : Winning 25 0x246003009 0x1101222000008200 :=
  nodePacked 52 1 false
    [(0xeee6dd00b9f54df6, .force 51 38 (.force 35 19 (.fork 34 17 32))),
    (0x800dd000a0000, .force 8 4 (.force 2 1 (.force 22 18 (.fork 42 59 62))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200288_1011222000408000 : Winning 25 0x246200288 0x1011222000408000 :=
  nodePacked 56 0 false
    [(0xeeeedddd099c7d77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 8 40 (.force 10 11 (.fork 42 58 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246200488_1011222000408000 : Winning 25 0x246200488 0x1011222000408000 :=
  nodePacked 56 0 false
    [(0xeeeedddd099c7b77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 42 58 (.force 8 59 (.fork 24 27 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246608040_1000009061208 : Winning 25 0x246608040 0x1000009061208 :=
  nodePacked 36 0 false
    [(0xefbedd0db0906db7, .force 38 54 (.force 37 39 (.fork 45 41 60))),
    (0x40004000010000, .force 19 28 (.force 20 23 (.force 52 4 (.force 37 7 (.fork 45 41 60))))),
    (0x80000, .force 16 31 (.force 23 20 (.force 38 54 (.force 37 39 (.fork 45 41 60))))),
    (0x100022a000000000, .force 38 54 (.force 4 55 (.fork 20 23 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246608040_1001008061208 : Winning 25 0x246608040 0x1001008061208 :=
  nodePacked 24 0 false
    [(0xfffeffed20006db7, .force 16 31 (.fork 20 23 28)),
    (0x80910000, .force 19 28 (.force 38 54 (.force 14 50 (.force 62 46 (.fork 2 10 42))))),
    (0x10080000, .force 16 31 (.force 23 20 (.force 38 54 (.force 14 50 (.force 2 10 (.fork 62 42 46))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a00088_1011222000408000 : Winning 25 0x246a00088 0x1011222000408000 :=
  nodePacked 56 0 false
    [(0xeeeedddd091c7f77, .force 29 17 (.fork 31 16 28)),
    (0xb0030000, .force 24 27 (.force 8 40 (.force 63 43 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a09000_80214000a0040008 : Winning 25 0x246a09000 0x80214000a0040008 :=
  nodePacked 58 0 false
    [(0x7bd6bf3d105b6ff7, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 22 20 (.force 60 45 (.fork 28 19 44)))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a09000_84014000a0040008 : Winning 25 0x246a09000 0x84014000a0040008 :=
  nodePacked 53 0 false
    [(0x7bd6bf3d105b6ff7, .force 27 24 (.fork 51 38 39)),
    (0x800c009000000, .force 13 14 (.fork 37 5 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a88000_8021080080060008 : Winning 25 0x246a88000 0x8021080080060008 :=
  nodePacked 58 0 false
    [(0x7bdef7fd29017ff7, .fork 22 20 28),
    (0x10500000, .force 45 60 (.force 41 37 (.force 56 11 (.fork 57 9 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_246a88000_8401080080060008 : Winning 25 0x246a88000 0x8401080080060008 :=
  nodePacked 53 0 false
    [(0x7bdef7fd29017ff7, .fork 22 20 28),
    (0x10500000, .force 37 5 (.fork 45 41 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_24a001809_1048222000008200 : Winning 25 0x24a001809 0x1048222000008200 :=
  nodePacked 57 1 false
    [(0xedb6ddddb0bb65f6, .force 26 24 (.fork 18 22 48)),
    (0x1000000040000, .force 26 24 (.force 8 4 (.fork 59 42 43))),
    (0x5400000, .force 48 18 (.force 8 4 (.fork 59 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24a001809_1208222000008200 : Winning 25 0x24a001809 0x1208222000008200 :=
  nodePacked 54 1 false
    [(0xedb6ddddb0bb65f6, .force 26 24 (.fork 18 22 48)),
    (0x1000000040000, .force 26 24 (.force 8 4 (.fork 59 42 43))),
    (0x5400000, .force 48 18 (.force 8 4 (.fork 59 42 43)))]
    [] (by decide +kernel)
    True.intro

public theorem win_24e201200_100022202100a000 : Winning 25 0x24e201200 0x100022202100a000 :=
  nodePacked 61 0 false
    [(0xcffedddd909b4db7, .force 3 6 (.fork 18 22 48)),
    (0x1000000000048, .force 22 18 (.force 31 16 (.fork 19 23 28))),
    (0x440000, .force 3 6 (.force 31 16 (.force 19 23 (.fork 51 35 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24e201200_3000222021008000 : Winning 25 0x24e201200 0x3000222021008000 :=
  nodePacked 13 0 false
    [(0xfffdddd00024dff, .force 22 18 (.force 19 28 (.fork 23 20 31))),
    (0x90dd0000, .force 3 6 (.force 1 5 (.force 0 2 (.force 4 8 (.fork 38 51 55)))))]
    [62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24e203200_7000222021008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24e203200_b000222021008000,
     True.intro⟩

public theorem win_260418009_20122e0020 : Winning 25 0x260418009 0x20122e0020 :=
  nodePacked 53 1 false
    [(0xefdddddd8d905fd6, .fork 60 41 45),
    (0x220000000000, .force 48 32 (.force 63 58 (.force 46 12 (.force 62 14 (.fork 2 1 42))))),
    (0x1000000000000000, .force 2 1 (.force 62 42 (.force 14 46 (.force 6 10 (.fork 12 9 13)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980640801_80084000b8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2980640801_80004080b8088,
     True.intro⟩

public theorem win_260418009_200000122e0020 : Winning 25 0x260418009 0x200000122e0020 :=
  nodePacked 37 1 false
    [(0xefdfdddd8d907fd6, .fork 41 45 60),
    (0x1000220000000000, .fork 48 26 32)]
    [] (by decide +kernel)
    True.intro

public theorem win_264088009_2082270020 : Winning 25 0x264088009 0x2082270020 :=
  nodePacked 53 1 false
    [(0xeecddddd19005756, .force 60 45 (.force 41 22 (.fork 11 7 56))),
    (0x110000000d00880, .force 35 51 (.force 34 32 (.force 45 60 (.force 13 61 (.force 14 12 (.force 38 50 (.fork 46 42 62))))))),
    (0x20000000000, .force 7 11 (.force 1 2 (.force 51 35 (.force 39 27 (.force 55 23 (.force 54 52 (.fork 60 45 57))))))),
    (0x1000200000000000, .force 11 7 (.force 41 56 (.force 35 51 (.force 38 44 (.force 14 50 (.force 34 32 (.fork 46 42 62)))))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002980620800_80082000d8088,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_1002980620800_80002080d8088,
     True.intro⟩

public theorem win_266008022_2022222000202000 : Winning 25 0x266008022 0x2022222000202000 :=
  nodePacked 57 0 false
    [(0x100000044444d, .force 27 24 (.force 51 39 (.force 60 54 (.force 28 31 (.fork 12 38 44))))),
    (0xdddcdddd999b1b90, .force 0 10 (.force 3 2 (.fork 18 22 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2826a0040_9002034040008 : Winning 25 0x2826a0040 0x9002034040008 :=
  nodePacked 15 0 false
    [(0xfff0ffdd41017fb7, .fork 23 20 27),
    (0x8900000, .force 54 38 (.force 63 47 (.force 42 0 (.force 62 2 (.force 1 49 (.force 50 58 (.fork 61 41 60))))))),
    (0x4000000000000, .force 49 1 (.fork 23 20 27))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2826a8040_b002034040008,
     True.intro⟩

public theorem win_2826a0040_b002030040008 : Winning 25 0x2826a0040 0xb002030040008 :=
  nodePacked 50 0 false
    [(0xfff0ffdd41017fb7, .fork 23 20 27),
    (0x8000, .force 26 16 (.fork 23 20 27)),
    (0x8900000, .force 38 54 (.fork 26 14 16))]
    [26] (by decide +kernel)
    ⟨transportedSparse sym143 (by decide +kernel) (by decide +kernel) win_17010220090_1080128000501001,
     True.intro⟩

public theorem win_286428008_8222028082000 : Winning 25 0x286428008 0x8222028082000 :=
  nodePacked 61 0 false
    [(0xdff6dddd11b15ff7, .fork 18 30 48),
    (0x1000040040000, .force 21 16 (.force 23 20 (.fork 63 43 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_286428008_2008222028080000 : Winning 25 0x286428008 0x2008222028080000 :=
  nodePacked 13 0 false
    [(0xddd0dddd11b15ff5, .force 1 49 (.fork 18 30 48)),
    (0x227000040040002, .force 21 16 (.force 23 20 (.fork 63 43 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a0488009_4e270000 : Winning 25 0x2a0488009 0x4e270000 :=
  nodePacked 24 1 false
    [(0xefefdddd10907776, .force 41 60 (.force 37 45 (.fork 7 11 52))),
    (0x10200000000880, .force 2 1 (.force 62 42 (.force 63 47 (.fork 60 41 61)))),
    (0x1000022000000000, .force 1 2 (.force 5 10 (.force 63 47 (.force 12 46 (.fork 9 6 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2a1088009_4e270000 : Winning 25 0x2a1088009 0x4e270000 :=
  nodePacked 22 1 false
    [(0xefefdddd10907776, .force 41 60 (.force 37 45 (.fork 7 11 52))),
    (0x10200000000880, .force 2 1 (.force 62 42 (.force 63 47 (.fork 60 41 61)))),
    (0x1000022000000000, .force 1 2 (.force 5 10 (.force 63 47 (.force 12 46 (.fork 9 6 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2c6220001_10000200d8088 : Winning 25 0x2c6220001 0x10000200d8088 :=
  nodePacked 11 1 false
    [(0x2106020400000006, .force 42 63 (.force 59 8 (.fork 27 24 43))),
    (0xdef0fdf919d07770, .force 51 34 (.force 1 49 (.fork 41 56 61)))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c6220801_90000200d8088,
     True.intro⟩

public theorem win_2c6220001_10000200d8808 : Winning 25 0x2c6220001 0x10000200d8808 :=
  nodePacked 7 1 false
    [(0x77f2bbb919d06662, .force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63)))),
    (0x804004000000114, .force 42 63 (.force 49 1 (.force 37 13 (.force 32 47 (.fork 34 35 51))))),
    (0x1000, .force 51 34 (.force 49 1 (.force 63 42 (.force 55 59 (.force 23 39 (.force 22 20 (.fork 37 13 52))))))),
    (0x8000440400000000, .force 49 1 (.force 37 13 (.force 22 52 (.force 23 20 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2c6220081_90000200d8808,
     True.intro⟩

public theorem win_2c6220001_90000200d8008 : Winning 25 0x2c6220001 0x90000200d8008 :=
  nodePacked 35 1 false
    [(0x80a500002006, .force 27 24 (.force 42 63 (.force 59 8 (.force 58 10 (.force 56 57 (.fork 11 41 43)))))),
    (0x5ff05b5011d00550, .force 32 34 (.force 49 1 (.force 37 13 (.fork 42 47 63)))),
    (0x2000200000004220, .force 32 34 (.force 42 63 (.force 37 47 (.fork 49 1 13)))),
    (0x4000000001000, .force 49 1 (.force 34 32 (.force 42 63 (.force 46 38 (.force 59 8 (.force 58 10 (.force 57 56 (.force 53 61 (.fork 37 5 13))))))))),
    (0x8000000000000000, .force 27 24 (.force 32 34 (.force 49 1 (.force 37 13 (.force 42 47 (.force 59 8 (.force 58 10 (.force 56 57 (.fork 11 41 43)))))))))]
    [7, 11, 27, 42, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440008_90000400b1011,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440008_90000400b1101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440008_90000410b1001,
     moveForcesPacked 49 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1000a34110009_201036e8000),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_536440008_d0000400b1001,
     True.intro⟩

public theorem win_30200c00b_862000402204 : Winning 25 0x30200c00b 0x862000402204 :=
  nodePacked 62 4 false
    [(0xbfee70dcfdba1d70, .fork 48 16 18),
    (0x11000000050000, .force 7 11 (.force 17 49 (.fork 34 35 51)))]
    [7, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000ea8000_1048008400100089,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000ea8000_100800840010008b,
     transportedSparse sym52 (by decide +kernel) (by decide +kernel) win_15000ea8000_100800840010008d,
     True.intro⟩

public theorem win_30200c00b_872000002204 : Winning 25 0x30200c00b 0x872000002204 :=
  nodePacked 43 4 false
    [(0xbffe70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20001a500b_40012e02024,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20001a500b_4000000012e02024,
     True.intro⟩

public theorem win_30200c00b_8e2000002204 : Winning 25 0x30200c00b 0x8e2000002204 :=
  nodePacked 40 4 false
    [(0xbffe7054fdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51)),
    (0x8000000000, .force 35 34 (.fork 48 16 18))]
    [22, 35, 62] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1500409811_c460020001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1500409811_d460000001c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1500409811_800c460000001c0,
     True.intro⟩

public theorem win_30200c00b_4000862000002204 : Winning 25 0x30200c00b 0x4000862000002204 :=
  nodePacked 22 4 false
    [(0xbffe70dcfdba1df0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_4000872000002204,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30240c00b_40008e2000002204,
     True.intro⟩

public theorem win_304620044_410008000d0009 : Winning 25 0x304620044 0x410008000d0009 :=
  nodePacked 51 1 false
    [(0xbbb6fbf4fb90bbb2, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 1 49 (.force 41 61 (.force 37 45 (.force 7 52 (.fork 5 4 53)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_304680044_41000400070009 : Winning 25 0x304680044 0x41000400070009 :=
  nodePacked 51 1 false
    [(0xbbb6fbf8fb90bbb2, .force 10 14 (.fork 42 58 62)),
    (0x4400040000004400, .force 23 20 (.force 27 31 (.fork 25 24 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_306003009_1272000004400 : Winning 25 0x306003009 0x1272000004400 :=
  nodePacked 43 1 false
    [(0x2008404c00280006, .force 6 9 (.force 27 24 (.force 11 59 (.force 7 15 (.fork 4 5 8))))),
    (0xdff69090f9d78bf0, .force 2 1 (.force 35 34 (.fork 51 19 38)))]
    [] (by decide +kernel)
    True.intro

public theorem win_306003009_12e2000004400 : Winning 25 0x306003009 0x12e2000004400 :=
  nodePacked 40 1 false
    [(0xfefed0dcf0ff88a6, .force 6 9 (.force 8 4 (.fork 24 27 56))),
    (0x100000009000350, .force 2 1 (.force 60 20 (.fork 44 28 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_306009003_222000212820 : Winning 25 0x306009003 0x222000212820 :=
  nodePacked 53 2 false
    [(0xdfd5dd98d9dc47dc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [29, 61] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204a01_20100b0b8,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204a01_20100b0e8,
     True.intro⟩

public theorem win_306009003_222020212800 : Winning 25 0x306009003 0x222020212800 :=
  nodePacked 61 2 false
    [(0xdff5dd98d9dc40dc, .force 5 10 (.force 17 49 (.fork 51 34 38))),
    (0xa004400020700, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym115 (by decide +kernel) (by decide +kernel) win_5504428008_d0080000d0401,
     True.intro⟩

public theorem win_306009003_2000222000212800 : Winning 25 0x306009003 0x2000222000212800 :=
  nodePacked 29 2 false
    [(0xdff7cd90d9dc40dc, .force 5 10 (.force 34 35 (.fork 51 17 38))),
    (0x8104c00020700, .force 3 2 (.force 24 27 (.fork 48 18 36)))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_326009003_2000222000212820,
     True.intro⟩

public theorem win_306009003_2000222000214020 : Winning 25 0x306009003 0x2000222000214020 :=
  nodePacked 53 2 false
    [(0xdfd5dd98d9dc0fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 24 27 (.force 3 2 (.fork 48 18 36)))]
    [13, 29] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0e8,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_100200a204a01_2000000100b0d8,
     True.intro⟩

public theorem win_306009003_2000222000216000 : Winning 25 0x306009003 0x2000222000216000 :=
  nodePacked 29 2 false
    [(0xdfd7cd90d9dc0fdc, .force 34 35 (.fork 51 17 38)),
    (0x28104c00020000, .force 5 10 (.force 3 2 (.force 6 9 (.fork 4 7 8))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_326009003_2000222000216020,
     True.intro⟩

public theorem win_306009003_2000222020214000 : Winning 25 0x306009003 0x2000222020214000 :=
  nodePacked 13 2 false
    [(0xdfffdddcd9de09dc, .fork 5 9 10),
    (0x600, .force 17 49 (.fork 51 34 38))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30600b003_2000222020214020,
     True.intro⟩

public theorem win_30600c009_8872000002200 : Winning 25 0x30600c009 0x8872000002200 :=
  nodePacked 43 1 false
    [(0x4001000000450006, .force 5 10 (.force 27 24 (.fork 11 7 59))),
    (0xbff670dcf9ba1df0, .force 1 2 (.fork 48 16 18))]
    [] (by decide +kernel)
    True.intro

public theorem win_30600c009_88e2000002200 : Winning 25 0x30600c009 0x88e2000002200 :=
  nodePacked 40 1 false
    [(0xfff67054f9fa10d6, .force 5 10 (.fork 48 16 18)),
    (0xd20, .force 1 2 (.fork 48 16 18)),
    (0x1008000050000, .force 35 34 (.force 5 10 (.force 24 27 (.force 8 56 (.force 4 12 (.fork 7 6 11))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1504409801_1000d460000000c0,
     True.intro⟩

public theorem win_306200484_1000000078809 : Winning 25 0x306200484 0x1000000078809 :=
  nodePacked 19 1 false
    [(0x3bdefbf0e9907372, .force 34 35 (.force 42 58 (.fork 22 28 62))),
    (0xc420040810400000, .force 6 14 (.force 4 5 (.force 55 38 (.force 23 39 (.fork 27 24 31)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_306280484_1000400078809,
     True.intro⟩

public theorem win_306380002_1000480070009 : Winning 25 0x306380002 0x1000480070009 :=
  nodePacked 51 2 false
    [(0xfff2fff86900fff0, .fork 22 23 28),
    (0x10c00000, .force 41 61 (.force 9 57 (.force 37 45 (.fork 13 5 49))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5000604588_8000000000b271,
     transportedSparse sym41 (by decide +kernel) (by decide +kernel) win_5000604588_80000000009273,
     True.intro⟩

public theorem win_322009003_2001222000202020 : Winning 25 0x322009003 0x2001222000202020 :=
  nodePacked 53 2 false
    [(0xdfd4dd98dddd4fdc, .force 17 49 (.fork 51 34 38)),
    (0xa004400020000, .force 63 46 (.force 3 2 (.force 11 7 (.force 43 23 (.force 59 27 (.fork 8 4 42))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_354481000_100000305000b : Winning 25 0x354481000 0x100000305000b :=
  nodePacked 2 4 false
    [(0x37febbfc0892aef0, .force 29 31 (.force 62 42 (.fork 46 14 63))),
    (0x88004000a0204100, .force 42 62 (.force 37 47 (.force 60 44 (.fork 45 15 41)))),
    (0x4000040000000000, .force 60 44 (.force 15 45 (.force 14 13 (.force 6 10 (.fork 38 50 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_354481000_100000305000d : Winning 25 0x354481000 0x100000305000d :=
  nodePacked 1 4 false
    [(0xbda33b008122ff0, .force 29 31 (.force 34 35 (.force 46 63 (.force 14 62 (.fork 38 42 50))))),
    (0xc420cc4800004000, .force 31 29 (.force 23 27 (.force 21 20 (.force 60 44 (.force 41 61 (.fork 45 15 37)))))),
    (0x4000000008000, .force 34 35 (.force 44 60 (.force 29 31 (.force 46 63 (.force 47 45 (.fork 42 37 38)))))),
    (0x80a00000, .force 60 44 (.force 15 45 (.force 14 13 (.force 46 62 (.force 34 35 (.fork 38 42 50)))))),
    (0x2000000020000000, .force 60 44 (.force 45 15 (.force 37 41 (.force 7 52 (.force 42 47 (.force 34 35 (.force 38 46 (.force 6 54 (.force 39 36 (.force 55 23 (.fork 4 5 21)))))))))))]
    [34, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_354481002_100040305000d,
     moveForcesPacked 31 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 34 35 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_7d4c81002_100100082b05000d))),
     True.intro⟩

public theorem win_384001809_8000872000008400 : Winning 25 0x384001809 0x8000872000008400 :=
  nodePacked 43 1 false
    [(0x7ffe70dc7bde63f6, .fork 16 21 48),
    (0x1000000210000, .force 27 59 (.force 19 23 (.fork 35 34 51)))]
    [] (by decide +kernel)
    True.intro

public theorem win_384001809_80008e2000008400 : Winning 25 0x384001809 0x80008e2000008400 :=
  nodePacked 40 1 false
    [(0x7ffe70547bde63f6, .fork 16 21 48),
    (0x1008000210000, .force 35 34 (.force 60 20 (.fork 44 28 36)))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1584005009_8000d46000008400,
     True.intro⟩

public theorem win_500601029_1464800000042 : Winning 25 0x500601029 0x1464800000042 :=
  nodePacked 44 2 false
    [(0xeffea0b2ef0fef94, .force 20 23 (.fork 60 28 40)),
    (0x1000080010900000, .force 40 36 (.force 37 53 (.force 15 10 (.fork 7 11 52))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym113 (by decide +kernel) (by decide +kernel) win_501450800c_1011100001245000,
     True.intro⟩

public theorem win_500601029_1474000000042 : Winning 25 0x500601029 0x1474000000042 :=
  nodePacked 43 2 false
    [(0x7ffea0b2ff0fef94, .fork 23 20 63),
    (0x8000100000900000, .force 35 33 (.fork 51 17 19))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_6038009041_1000000087224020,
     True.intro⟩

public theorem win_500601029_14e4000000042 : Winning 25 0x500601029 0x14e4000000042 :=
  nodePacked 40 2 false
    [(0xeffea0b2ff0fef94, .fork 20 23 60),
    (0x1000100000900000, .force 35 33 (.fork 51 17 19)),
    (0x800000000, .force 44 36 (.fork 60 20 28))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
