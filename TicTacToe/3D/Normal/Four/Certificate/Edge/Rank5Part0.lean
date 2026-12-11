module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_3d_1020000000442 : Winning 28 0x3d 0x1020000000442 :=
  nodePacked 21 7 false
    [(0x7430003001d00080, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xbcef9cffe0feb00, .force 42 63 (.force 22 62 (.force 20 23 (.force 52 36 (.fork 37 7 53))))),
    (0x1000, .force 38 55 (.force 42 63 (.force 22 62 (.force 20 23 (.force 36 52 (.fork 37 39 53)))))),
    (0x40000000000, .force 12 8 (.force 37 53 (.force 38 55 (.force 25 51 (.force 29 17 (.force 39 36 (.force 63 46 (.force 43 23 (.force 47 35 (.force 15 31 (.fork 13 14 49))))))))))),
    (0x8000000000000000, .force 12 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.force 22 62 (.force 20 23 (.force 36 52 (.fork 37 39 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_3d_10040000000142 : Winning 28 0x3d 0x10040000000142 :=
  nodePacked 34 7 false
    [(0xf7e2fbf8fdf0fe80, .force 18 50 (.force 17 51 (.force 48 33 (.fork 16 19 32)))),
    (0x5000100050000, .force 15 10 (.force 11 7 (.force 51 17 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x20000, .force 15 10 (.force 11 7 (.force 18 50 (.force 33 48 (.force 35 32 (.force 51 19 (.force 27 39 (.force 59 43 (.force 55 63 (.force 38 21 (.force 41 44 (.force 25 12 (.fork 26 24 56))))))))))))),
    (0x8000000080000, .force 15 10 (.force 11 7 (.force 18 50 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60))))))),
    (0x200000000, .force 15 10 (.force 11 7 (.force 50 18 (.force 51 17 (.force 49 48 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2050b_100004000200214,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2050b_180000000200214,
     True.intro⟩

public theorem win_79_82680 : Winning 28 0x79 0x82680 :=
  nodePacked 21 1 false
    [(0x70002b0000500006, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0x8000040020000800, .force 8 12 (.force 1 2 (.force 38 55 (.force 22 54 (.fork 41 60 61))))),
    (0xfffd0ffdf87d000, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200079_82780,
     True.intro⟩

public theorem win_79_80000002680 : Winning 28 0x79 0x80000002680 :=
  nodePacked 21 1 false
    [(0x5200030000500006, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0x8000040002800800, .force 8 12 (.force 1 2 (.force 37 53 (.force 38 55 (.force 39 36 (.force 41 61 (.fork 22 54 60))))))),
    (0x2dfff0fffd0fd000, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200079_80000002780,
     True.intro⟩

public theorem win_14d_40000400212 : Winning 28 0x14d 0x40000400212 :=
  nodePacked 15 5 false
    [(0xfffffbffffbf1880, .fork 10 5 14)]
    [5, 10, 13, 14] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_148d_40000400a22,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_148d_40000400862,
     moveForcesPacked 5 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_168d_40000402862),
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_148d_40000404822,
     True.intro⟩

public theorem win_14d_40000400412 : Winning 28 0x14d 0x40000400412 :=
  nodePacked 48 5 false
    [(0xfbf0fbf8fbb0faa0, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0006000e0000, .force 12 9 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 12 9 (.force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10004100d_40400410012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10004100d_44400410002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10004100d_440400410002,
     True.intro⟩

public theorem win_14d_40000400812 : Winning 28 0x14d 0x40000400812 :=
  nodePacked 48 5 false
    [(0xfff0fbf8ffb0f6a0, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0x10000, .force 18 33 (.force 50 34 (.force 49 51 (.force 12 9 (.force 36 24 (.force 14 10 (.force 13 15 (.force 37 25 (.fork 38 26 39))))))))),
    (0xe0006000e0000, .force 12 9 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 12 9 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14d_40000404012 : Winning 28 0x14d 0x40000404012 :=
  nodePacked 48 5 false
    [(0xfff0fbb8fbb0bea0, .force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))),
    (0xe0046040e0000, .force 12 9 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 12 9 (.force 18 33 (.force 34 50 (.force 17 51 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_10004100d_4040000410012,
     True.intro⟩

public theorem win_101b_40000000200184 : Winning 28 0x101b 0x40000000200184 :=
  nodePacked 51 5 false
    [(0xffb0fff1ffd0ee60, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x800080000, .force 9 6 (.force 13 5 (.force 14 15 (.force 38 25 (.force 17 34 (.force 50 26 (.fork 49 33 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_101d_c00182 : Winning 28 0x101d 0xc00182 :=
  nodePacked 21 5 false
    [(0x7765bb19dd1dee60, .force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))),
    (0x80a404622020000, .force 6 9 (.force 10 14 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))))),
    (0x8000000000, .force 55 38 (.force 42 63 (.force 6 9 (.force 10 14 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37)))))))),
    (0x40000000000, .force 6 9 (.force 10 14 (.force 5 15 (.force 55 38 (.force 53 37 (.force 52 54 (.force 36 20 (.force 48 24 (.force 18 33 (.force 56 60 (.force 63 58 (.force 46 29 (.force 50 34 (.fork 51 49 59)))))))))))))),
    (0x8000000000000000, .force 6 9 (.force 10 14 (.force 5 15 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 25 (.force 34 17 (.force 42 46 (.force 47 32 (.fork 35 19 43)))))))))))]
    [37, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20101d_2000c00182,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20101d_10000000c00182,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20101d_80000000c00182,
     True.intro⟩

public theorem win_102b_1000002008044 : Winning 28 0x102b 0x1000002008044 :=
  nodePacked 21 4 false
    [(0x880104814000110, .force 37 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc77ee997e99f2a80, .force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28))))),
    (0x400000, .force 61 41 (.force 63 42 (.force 62 60 (.force 29 46 (.fork 13 9 45))))),
    (0x3000020000000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 32 33 (.fork 37 47 53)))))))),
    (0x40000000000, .force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.fork 4 8 36)))))))]
    [10, 14, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20102b_1000002008444,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20102b_100000200c044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20102b_1002002008044,
     True.intro⟩

public theorem win_102d_400000c042 : Winning 28 0x102d 0x400000c042 :=
  nodePacked 22 4 false
    [(0xffbe0b7fb0f2f90, .force 60 41 (.force 20 40 (.force 21 23 (.fork 42 62 63)))),
    (0x3000000000100000, .force 8 4 (.force 42 62 (.force 25 59 (.force 19 28 (.force 51 35 (.force 17 34 (.fork 21 29 63))))))),
    (0x200000, .force 62 42 (.force 60 41 (.force 61 63 (.force 40 20 (.force 44 28 (.force 36 32 (.force 24 48 (.fork 8 4 56)))))))),
    (0xc0000c0000800000, .force 60 41 (.force 40 20 (.force 44 28 (.force 8 4 (.force 24 56 (.fork 36 32 48)))))),
    (0x130800000000, .force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.force 37 53 (.fork 52 7 36))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_2002003024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20804b_2002000003024,
     True.intro⟩

public theorem win_102d_1000000002442 : Winning 28 0x102d 0x1000000002442 :=
  nodePacked 42 4 false
    [(0xffef0ffff1fcb90, .force 63 21 (.force 43 23 (.force 22 62 (.fork 41 40 60)))),
    (0xb0000b0000a00000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000400000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_1000000004442 : Winning 28 0x102d 0x1000000004442 :=
  nodePacked 42 4 false
    [(0xffef0ffff0fab90, .force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))),
    (0xb0000b0000b00000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000400000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_102d_401000000000442 : Winning 28 0x102d 0x401000000000442 :=
  nodePacked 42 4 false
    [(0xbfef0ffff0feb90, .force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))),
    (0x70000b0000d00000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20140b_8021000000000224,
     True.intro⟩

public theorem win_102d_8000000000008442 : Winning 28 0x102d 0x8000000000008442 :=
  nodePacked 51 4 false
    [(0x7ff07ff07ff16b90, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x7000700060000, .force 19 35 (.force 25 38 (.force 22 28 (.force 8 4 (.fork 42 59 62))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 8 4 (.force 42 59 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004780000_20012810200,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004780000_200020012810000,
     True.intro⟩

public theorem win_102d_8000004000000442 : Winning 28 0x102d 0x8000004000000442 :=
  nodePacked 60 4 false
    [(0x10000110, .force 22 41 (.force 42 62 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))),
    (0x6a9eeeaeeeaeea80, .force 44 28 (.force 40 20 (.force 36 32 (.force 24 48 (.fork 8 4 56))))),
    (0x561011101110000, .force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.fork 28 19 44)))))]
    [22, 44] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_1004018010001,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_4018010021,
     True.intro⟩

public theorem win_102d_8001000000000442 : Winning 28 0x102d 0x8001000000000442 :=
  nodePacked 60 4 false
    [(0x110, .force 44 28 (.force 40 20 (.force 41 22 (.force 38 35 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x356f9b7ed97ea80, .force 22 41 (.force 42 62 (.force 8 4 (.force 25 59 (.force 19 28 (.fork 51 35 38)))))),
    (0x6888004812080000, .force 20 40 (.force 22 41 (.force 21 23 (.force 4 8 (.force 52 36 (.fork 37 7 53)))))),
    (0x40000200000, .force 44 28 (.force 41 22 (.force 38 35 (.force 4 8 (.force 20 40 (.force 36 52 (.force 37 39 (.force 45 33 (.force 15 30 (.force 13 14 (.fork 25 49 51)))))))))))]
    [22, 41, 53, 58] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_1024018010000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_24018018000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_24818010000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2007280000_124018010000,
     True.intro⟩

public theorem win_104b_200000a204 : Winning 28 0x104b 0x200000a204 :=
  nodePacked 25 4 false
    [(0xedb6ed1fe1b74db0, .force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))),
    (0x1240128018480000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 41 61 (.force 60 22 (.fork 40 20 43)))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.force 38 34 (.force 22 54 (.force 28 19 (.fork 60 41 44))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208489_4002001830,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208489_8004000001830,
     True.intro⟩

public theorem win_104b_2004000224 : Winning 28 0x104b 0x2004000224 :=
  nodePacked 21 4 false
    [(0xffef0dffb8f6d90, .force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))),
    (0xc0000d0000100000, .force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))),
    (0x3000020000400000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20104b_2004008224,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20104b_1002004000224,
     True.intro⟩

public theorem win_104b_6000000224 : Winning 28 0x104b 0x6000000224 :=
  nodePacked 21 4 false
    [(0xffff00fff8fed90, .force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))),
    (0x7000030000500000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 41 61 (.force 22 60 (.force 20 23 (.force 36 52 (.force 48 24 (.force 18 33 (.force 26 30 (.fork 16 31 32))))))))),
    (0x8000080000000000, .force 4 8 (.force 41 61 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20104b_7000000224,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20104b_e000000224,
     True.intro⟩

public theorem win_104b_100000084204 : Winning 28 0x104b 0x100000084204 :=
  nodePacked 21 4 false
    [(0x4fffe1ffff07adb0, .force 41 61 (.force 63 42 (.force 22 60 (.fork 23 20 43)))),
    (0x80000c0000900000, .force 4 8 (.force 38 55 (.force 41 61 (.fork 22 54 60)))),
    (0x3000020000400000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_104b_800000000a204 : Winning 28 0x104b 0x800000000a204 :=
  nodePacked 60 4 false
    [(0x4ff7f07ff70f4db0, .force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63)))),
    (0x10000100000, .force 41 22 (.force 44 28 (.force 38 35 (.force 4 8 (.fork 21 55 61))))),
    (0xa0000e0000e00000, .force 44 28 (.force 40 20 (.force 36 32 (.force 8 4 (.fork 24 48 56)))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_200e210000_4000040081c00000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_200e210000_40081c00004,
     True.intro⟩

public theorem win_104b_9000000000000224 : Winning 28 0x104b 0x9000000000000224 :=
  nodePacked 51 4 false
    [(0xff0fff1fff0ed90, .force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))),
    (0x7000600070000, .force 35 19 (.force 4 8 (.force 38 25 (.force 41 44 (.fork 21 55 61))))),
    (0x80000, .force 17 34 (.force 49 33 (.force 25 38 (.force 21 29 (.force 37 13 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 48 16 50))))))))),
    (0x800000000, .force 4 8 (.force 38 25 (.force 21 55 (.force 22 54 (.force 17 34 (.force 33 49 (.force 18 48 (.force 16 19 (.fork 26 30 31)))))))))]
    [61, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700080_10070000800010,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700080_100e0000800010,
     True.intro⟩

public theorem win_1069_2000002282 : Winning 28 0x1069 0x2000002282 :=
  nodePacked 25 2 false
    [(0xeda7ed9fedb7cd14, .force 38 51 (.force 22 54 (.force 28 19 (.fork 60 41 44)))),
    (0x1240120010080000, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8004000000000, .force 8 4 (.force 10 15 (.force 2 14 (.force 42 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))))]
    [22, 52] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208449_40040040b0,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208449_40040000040b0,
     True.intro⟩

public theorem win_1069_2004000212 : Winning 28 0x1069 0x2004000212 :=
  nodePacked 22 2 false
    [(0xedb6ed9fe9b76d84, .force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44)))),
    (0x49004000080000, .force 15 10 (.force 60 41 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61))))))),
    (0x2000000, .force 15 10 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 42 46 (.force 43 40 (.fork 39 27 47))))))))),
    (0x200000010000000, .force 38 54 (.force 41 60 (.force 51 25 (.fork 35 19 44)))),
    (0x20000000000, .force 15 10 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.force 29 17 (.fork 30 31 45))))))))),
    (0x1000100000000000, .force 38 54 (.force 51 25 (.force 19 35 (.force 34 17 (.force 42 46 (.force 2 62 (.fork 10 14 15)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_4002001484,
     True.intro⟩

public theorem win_1069_2004000282 : Winning 28 0x1069 0x2004000282 :=
  nodePacked 22 2 false
    [(0xedb6ed97f9b76d14, .force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25)))),
    (0x1208120802080000, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))),
    (0x41004000000000, .force 15 10 (.force 60 41 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_4002001414,
     True.intro⟩

public theorem win_1069_2004008202 : Winning 28 0x1069 0x2004008202 :=
  nodePacked 48 2 false
    [(0xfffeffdffbff6c04, .fork 4 7 8),
    (0x10, .force 36 24 (.force 33 18 (.force 32 16 (.force 35 34 (.force 44 40 (.force 41 38 (.fork 60 22 28))))))),
    (0x80, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 8 52))))),
    (0x100, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.fork 4 7 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1069_4000408300 : Winning 28 0x1069 0x4000408300 :=
  nodePacked 48 1 false
    [(0xe0006040e4006, .force 4 7 (.force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0xfff0ffb8fbb02090, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [10, 11, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600090_b0004000008008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600090_70004000008008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600090_30004000028008,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600090_30004020008008,
     True.intro⟩

public theorem win_1069_6000000282 : Winning 28 0x1069 0x6000000282 :=
  nodePacked 22 2 false
    [(0xc0044c004080c404, .force 8 4 (.force 60 41 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))),
    (0xffa900fbb1f2910, .force 41 60 (.force 10 15 (.force 2 14 (.force 42 62 (.force 43 40 (.fork 63 21 23)))))),
    (0x200000, .force 10 15 (.force 2 14 (.force 42 62 (.force 26 58 (.force 41 60 (.force 56 11 (.force 40 43 (.fork 8 4 24)))))))),
    (0x1000004000000, .force 8 4 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.fork 28 19 44))))))),
    (0x3000230000000000, .force 10 15 (.force 2 14 (.force 8 4 (.force 42 62 (.force 26 58 (.force 25 59 (.force 24 27 (.force 30 18 (.force 28 19 (.force 16 20 (.fork 48 32 36)))))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_e000000414,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_7000000414,
     True.intro⟩

public theorem win_1069_42000000212 : Winning 28 0x1069 0x42000000212 :=
  nodePacked 22 2 false
    [(0xedb76996fdb7ed84, .force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25)))),
    (0x100802080000, .force 15 10 (.force 11 7 (.force 38 54 (.force 41 60 (.force 26 56 (.fork 14 13 50)))))),
    (0x248004000000000, .force 15 10 (.force 11 7 (.force 14 13 (.force 41 60 (.force 26 56 (.force 30 18 (.force 46 62 (.force 63 29 (.force 23 43 (.force 21 20 (.fork 31 16 47))))))))))),
    (0x20000000000, .force 10 15 (.force 14 2 (.force 38 54 (.force 26 50 (.force 18 30 (.force 25 51 (.force 19 28 (.force 16 17 (.fork 48 32 33))))))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 38 54 (.force 51 25 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_24800000484,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_124000000484,
     True.intro⟩

public theorem win_1069_42000000282 : Winning 28 0x1069 0x42000000282 :=
  nodePacked 22 2 false
    [(0xedb76996fdb7ed14, .force 38 54 (.force 41 60 (.force 35 44 (.fork 51 19 25)))),
    (0x1200100800080000, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 43 (.force 29 46 (.fork 25 17 51))))))),
    (0x2000000, .force 10 15 (.force 2 14 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.force 34 17 (.force 18 50 (.fork 33 32 48))))))))),
    (0x48004000000000, .force 10 15 (.force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))))),
    (0x20000000000, .force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_24800000414,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208069_124000000414,
     True.intro⟩

public theorem win_1069_42100000202 : Winning 28 0x1069 0x42100000202 :=
  nodePacked 47 2 false
    [(0xffff7bdeffffec04, .fork 4 7 8),
    (0x90, .force 15 10 (.force 14 13 (.force 63 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))),
    (0x100, .force 7 4 (.fork 15 10 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_1069_842000000202 : Winning 28 0x1069 0x842000000202 :=
  nodePacked 32 2 false
    [(0xffff7bdeffff6104, .force 7 4 (.fork 15 10 11)),
    (0x8c90, .force 48 16 (.force 36 24 (.force 44 40 (.force 33 18 (.force 35 34 (.force 28 60 (.force 19 51 (.force 22 25 (.fork 38 41 54)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108b_10020000008014 : Winning 28 0x108b 0x10020000008014 :=
  nodePacked 51 5 false
    [(0xffe4eda0ffe06f60, .force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))),
    (0x1000000090000, .force 9 6 (.force 13 5 (.force 25 38 (.force 17 34 (.fork 49 33 37))))),
    (0x20000, .force 25 38 (.force 9 6 (.force 13 5 (.force 49 37 (.force 48 50 (.force 36 24 (.force 32 16 (.force 19 35 (.force 44 40 (.fork 28 22 60)))))))))),
    (0xa00040000, .force 38 25 (.force 34 17 (.force 9 6 (.force 5 13 (.force 42 46 (.force 21 63 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 32 16 47)))))))))),
    (0x104100000000, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x400000000, .force 35 19 (.force 25 38 (.force 9 6 (.force 13 5 (.force 49 37 (.force 33 17 (.fork 48 18 50))))))),
    (0x2000000000000, .force 38 25 (.force 35 19 (.force 34 17 (.force 32 33 (.force 9 6 (.force 42 46 (.force 21 63 (.force 5 13 (.fork 37 47 53)))))))))]
    [20, 36] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700040_1000004000800222,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700040_1000004000802220,
     True.intro⟩

public theorem win_108b_10020000008024 : Winning 28 0x108b 0x10020000008024 :=
  nodePacked 51 4 false
    [(0xeee0fdd1fbf06f50, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x1107000e040d0000, .force 4 8 (.force 38 25 (.force 55 21 (.force 23 39 (.fork 63 43 59))))),
    (0x2000020000, .force 25 38 (.force 9 6 (.force 8 4 (.force 10 11 (.force 42 59 (.force 21 63 (.force 26 58 (.force 31 16 (.force 27 24 (.fork 19 23 35))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108b_10020000008044 : Winning 28 0x108b 0x10020000008044 :=
  nodePacked 25 4 false
    [(0x8880001020300110, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7767b9abddcf2a20, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x400000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 38)))))))),
    (0x404000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x40000000000, .force 4 8 (.force 38 51 (.force 21 55 (.force 17 29 (.force 33 49 (.force 48 18 (.force 24 36 (.force 16 32 (.fork 26 27 31))))))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 36 37 (.force 48 24 (.force 32 16 (.force 44 40 (.force 28 60 (.force 22 19 (.force 18 33 (.force 45 47 (.force 26 30 (.fork 58 10 53)))))))))))))))))]
    [10, 14] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20b801_100002000004448,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_20b801_10000200000440c,
     True.intro⟩

public theorem win_108b_10020000008104 : Winning 28 0x108b 0x10020000008104 :=
  nodePacked 51 4 false
    [(0xeee0fdd1fbf06e70, .force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))),
    (0x1107002a040d0000, .force 38 25 (.force 34 17 (.force 42 46 (.force 21 63 (.force 4 55 (.fork 6 5 9)))))),
    (0x400000000, .force 9 6 (.force 13 5 (.force 25 38 (.force 49 37 (.force 33 17 (.fork 48 18 50))))))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2004700040_1020004000810200,
     True.intro⟩

public theorem win_108b_10020000008204 : Winning 28 0x108b 0x10020000008204 :=
  nodePacked 25 4 false
    [(0x8880001020300110, .force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x7767b9abddcf6c60, .force 8 4 (.force 42 59 (.force 63 21 (.force 46 29 (.fork 38 34 51))))),
    (0x440400000000, .force 4 8 (.force 5 6 (.force 38 51 (.force 21 55 (.force 17 29 (.force 49 33 (.fork 37 13 53))))))),
    (0x4000000000, .force 8 4 (.force 42 59 (.force 21 63 (.force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))),
    (0x8000000000000, .force 8 4 (.force 42 59 (.force 63 21 (.force 23 43 (.force 46 29 (.force 38 34 (.force 39 55 (.force 36 37 (.force 48 24 (.force 32 16 (.force 44 40 (.force 28 60 (.force 22 19 (.force 18 33 (.force 45 47 (.force 26 30 (.fork 58 10 53)))))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_108d_40c042 : Winning 28 0x108d 0x40c042 :=
  nodePacked 38 4 false
    [(0x8080448008000110, .force 51 25 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x7f77bb3fd59d2e20, .force 4 8 (.force 21 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))),
    (0x20000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 19 25)))))))),
    (0x200000, .force 8 4 (.force 25 51 (.force 42 59 (.force 34 46 (.force 18 50 (.force 48 33 (.force 36 24 (.force 32 16 (.fork 37 39 47))))))))),
    (0x22000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 34 46 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19))))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_20a089_8000002000001830,
     True.intro⟩

public theorem win_108d_400000c042 : Winning 28 0x108d 0x400000c042 :=
  nodePacked 22 4 false
    [(0xffb90bfbb1f2f30, .force 42 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0xe0006c0040a00000, .force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.fork 60 41 56))))),
    (0x30000000000, .force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 52 36 37))))),
    (0x1000000000000000, .force 8 4 (.force 37 52 (.force 42 62 (.force 59 25 (.force 63 21 (.force 55 51 (.fork 23 39 43)))))))]
    [26, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_2002003024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_2002000003024,
     True.intro⟩

public theorem win_108d_4004008042 : Winning 28 0x108d 0x4004008042 :=
  nodePacked 22 4 false
    [(0x2efa68977b0f2730, .force 42 62 (.force 21 63 (.force 60 41 (.fork 20 23 40)))),
    (0x100130800000800, .force 4 8 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 52 36 37))))),
    (0x300000, .force 37 52 (.force 42 62 (.force 47 32 (.force 41 60 (.force 43 40 (.force 39 35 (.fork 23 55 63))))))),
    (0xc000840080800000, .force 8 4 (.force 60 41 (.force 40 20 (.force 56 24 (.fork 52 37 48))))),
    (0x1001000000000000, .force 37 52 (.force 42 62 (.force 8 4 (.force 59 25 (.force 63 21 (.force 55 51 (.fork 23 39 43)))))))]
    [14, 37, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_2002003024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_6002001024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_2002002001024,
     True.intro⟩

public theorem win_108d_200000408012 : Winning 28 0x108d 0x200000408012 :=
  nodePacked 51 5 false
    [(0xeff0dff0adb16f60, .force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48)))),
    (0x20000, .force 6 9 (.force 14 10 (.force 38 25 (.force 50 26 (.force 18 34 (.fork 48 33 49)))))),
    (0x2000c0000, .force 25 38 (.force 6 9 (.force 10 14 (.force 17 34 (.force 21 29 (.force 42 63 (.force 8 59 (.force 26 58 (.force 24 27 (.force 48 36 (.fork 16 31 32))))))))))),
    (0x12000000, .force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))),
    (0x1000900000000, .force 6 9 (.force 14 10 (.force 34 17 (.force 50 18 (.fork 38 25 26))))),
    (0x6000000000000, .force 19 35 (.force 17 34 (.force 16 18 (.force 25 38 (.force 21 29 (.force 26 31 (.force 24 27 (.fork 48 32 36))))))))]
    [30, 34, 60] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004720000_800000002840101,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004720000_810000002840001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004720000_800040002840001,
     True.intro⟩

public theorem win_108d_1000004000008042 : Winning 28 0x108d 0x1000004000008042 :=
  nodePacked 22 4 false
    [(0xac800802aa00110, .force 37 52 (.force 42 62 (.force 32 47 (.force 48 16 (.force 33 18 (.force 36 24 (.force 40 44 (.fork 41 43 45)))))))),
    (0x537d13f951d6e20, .force 8 4 (.force 42 62 (.force 59 25 (.force 63 21 (.force 55 51 (.fork 23 39 43)))))),
    (0x20000020000, .force 8 4 (.force 37 52 (.force 42 62 (.force 25 59 (.force 19 28 (.force 35 51 (.force 32 47 (.force 33 34 (.fork 48 16 18))))))))),
    (0xe0000c0000000000, .force 4 8 (.force 52 37 (.force 36 20 (.force 48 24 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_8000002020001024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20801b_8000402000001024,
     True.intro⟩

public theorem win_1099_608120 : Winning 28 0x1099 0x608120 :=
  nodePacked 48 1 false
    [(0xefceeece6a0e6e46, .force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))),
    (0x10000, .force 6 9 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x1010111095000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51)))))]
    [20, 23, 32, 37, 53] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600060_2000400000001b,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600060_2000400000001d,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600060_20004020000019,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600060_20004000001019,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2002600060_20004000000119,
     True.intro⟩

public theorem win_1099_400408140 : Winning 28 0x1099 0x400408140 :=
  nodePacked 38 1 false
    [(0x77777733f51f6e26, .force 55 21 (.force 23 39 (.force 63 43 (.fork 51 25 59)))),
    (0x888808800000, .force 21 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))),
    (0x2000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 42 63 (.force 40 43 (.force 60 20 (.fork 44 28 35))))))),
    (0x8000000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 44 35 (.force 60 28 (.force 40 20 (.fork 42 43 63))))))),
    (0x8800000000000000, .force 1 2 (.force 21 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))]
    [21, 55] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209091_6020000128,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_209091_80002020000128,
     True.intro⟩

public theorem win_1099_2000400122 : Winning 28 0x1099 0x2000400122 :=
  nodePacked 21 2 false
    [(0x4040889500802004, .force 9 6 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))),
    (0x88000000000040, .force 15 11 (.force 13 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x3737330aff1fcc00, .force 55 38 (.force 63 42 (.force 59 51 (.fork 23 39 43)))),
    (0x404000000000, .force 15 11 (.force 13 14 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))),
    (0x40000000000, .force 9 6 (.force 15 11 (.force 14 13 (.force 38 55 (.force 25 51 (.force 26 50 (.force 16 31 (.force 24 27 (.fork 48 32 36))))))))),
    (0x8800000000000000, .force 9 6 (.force 15 11 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 25 27 51)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201099_2000400322,
     True.intro⟩

public theorem win_1099_4000200142 : Winning 28 0x1099 0x4000200142 :=
  nodePacked 60 2 false
    [(0xceafec0efe8fee24, .force 20 40 (.force 52 36 (.fork 22 37 41))),
    (0x11001b101100000, .force 15 11 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61)))))),
    (0x100000000000, .force 15 11 (.force 14 13 (.force 30 45 (.force 46 62 (.force 20 40 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 29 31 63)))))))))]
    [22, 41, 54, 61] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005700000_1001000040810001,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005700000_1000000040818001,
     moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_200ce08000_8001800080140008),
     moveForcesPacked 41 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_2005708000_1001200040810001),
     True.intro⟩

public theorem win_1099_80008000800120 : Winning 28 0x1099 0x80008000800120 :=
  nodePacked 48 1 false
    [(0xef6eee6eee6eee46, .force 32 16 (.force 36 24 (.force 40 44 (.fork 20 52 60)))),
    (0x1000110110010000, .force 15 11 (.force 37 26 (.force 52 22 (.fork 36 20 24)))),
    (0x10001001100000, .force 16 32 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1099_80008000800140 : Winning 28 0x1099 0x80008000800140 :=
  nodePacked 48 1 false
    [(0xfe6efc4ff02f6026, .force 36 24 (.force 15 11 (.force 37 26 (.fork 52 20 22)))),
    (0x11003300f508e00, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_10b1_20000008148 : Winning 28 0x10b1 0x20000008148 :=
  nodePacked 37 1 false
    [(0xff0ffd1fff0f6e06, .force 22 52 (.force 21 53 (.force 23 20 (.fork 55 38 39)))),
    (0x50008000900000, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x80000000000000, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.force 13 49 (.force 61 45 (.force 60 62 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 38 39 51)))))))))))]
    [21, 22, 38, 53] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080b8_2002001841,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080b8_4002001841,
     moveForcesPacked 22 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 21 53 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000201079_1020004000408380)),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080b8_20000002001841,
     True.intro⟩

public theorem win_10b1_1000000008148 : Winning 28 0x10b1 0x1000000008148 :=
  nodePacked 37 1 false
    [(0x6b4efd0dff8b6e06, .force 21 53 (.force 38 55 (.force 52 22 (.fork 36 20 39)))),
    (0x1410029000500000, .force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x4000000000, .force 22 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 29 17 (.fork 63 42 46)))))))),
    (0x20000000000000, .force 52 22 (.force 36 20 (.force 38 39 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 21 55 63))))))),
    (0x80000000000000, .force 52 22 (.force 36 20 (.force 38 39 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 21 53 63))))))),
    (0x8000000000000000, .force 52 22 (.force 36 20 (.force 38 39 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 21 53 55)))))))]
    [18, 21, 33] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080b8_8000400000001841,
     moveForcesPacked 22 52 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_2000201078_20004002400281),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_2080b8_8000000020001841,
     True.intro⟩

public theorem win_10c9_8000000404210 : Winning 28 0x10c9 0x8000000404210 :=
  nodePacked 42 1 false
    [(0x20000000002002, .force 15 11 (.force 63 21 (.force 47 31 (.force 37 32 (.force 26 48 (.fork 10 5 58)))))),
    (0x7bd6fbde7b9e0104, .force 15 11 (.force 10 5 (.force 26 58 (.force 48 37 (.force 16 32 (.fork 21 31 63)))))),
    (0x400000100010420, .force 1 2 (.force 11 15 (.force 21 63 (.force 41 61 (.force 40 43 (.force 56 26 (.force 24 8 (.force 48 36 (.fork 60 20 52))))))))),
    (0x84008800, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 44 28 (.force 38 35 (.force 46 34 (.force 47 45 (.fork 32 36 37)))))))))),
    (0x200000, .force 1 2 (.force 15 11 (.force 10 5 (.force 26 58 (.force 37 48 (.force 47 32 (.force 63 31 (.force 46 29 (.force 38 34 (.force 39 36 (.fork 43 23 35))))))))))),
    (0x1002000000000, .force 2 1 (.force 15 11 (.force 63 21 (.force 46 29 (.force 38 34 (.force 47 31 (.force 44 45 (.force 41 35 (.fork 43 23 40))))))))),
    (0x8000000000000000, .force 1 2 (.force 15 11 (.force 10 5 (.force 26 58 (.force 48 37 (.force 33 18 (.force 16 32 (.force 17 49 (.force 24 36 (.force 25 27 (.fork 21 29 31)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1189_8400a10 : Winning 28 0x1189 0x8400a10 :=
  nodePacked 17 1 false
    [(0x77b7b3bbd59de426, .force 51 34 (.force 25 38 (.force 21 29 (.fork 42 59 63)))),
    (0x8040444022200040, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 21 29 (.fork 42 59 63)))))))),
    (0x8000000000000, .force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))]
    [43, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21189_80008400a10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21189_800000008400a10,
     True.intro⟩

public theorem win_1189_80000400a10 : Winning 28 0x1189 0x80000400a10 :=
  nodePacked 17 1 false
    [(0x77b7b3bbd59de426, .force 51 34 (.force 25 38 (.force 21 29 (.fork 42 59 63)))),
    (0x8040444022200040, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 25 38 (.force 21 29 (.fork 42 59 63)))))))),
    (0x8000000000000, .force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21189_80008400a10,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21189_800080000400a10,
     True.intro⟩

public theorem win_1189_8000000400a10 : Winning 28 0x1189 0x8000000400a10 :=
  nodePacked 48 1 false
    [(0xeee6fceeeaaee466, .force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))),
    (0x10020004000000, .force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))),
    (0x100000000000000, .force 33 18 (.force 36 24 (.force 32 16 (.force 44 40 (.force 28 60 (.force 35 34 (.force 41 38 (.force 37 45 (.force 42 47 (.force 21 63 (.fork 1 2 61))))))))))),
    (0x1000000000000000, .force 33 18 (.force 36 24 (.force 32 16 (.force 44 40 (.force 35 34 (.force 38 41 (.force 39 37 (.force 23 55 (.fork 43 47 63)))))))))]
    [16, 20, 24, 28, 32, 36, 40] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_20008181020,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_20008181010,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_20008181080,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_20008181040,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_20020008181000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_10020008181000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2003e00000_80020008181000,
     True.intro⟩

public theorem win_1489_420a40 : Winning 28 0x1489 0x420a40 :=
  nodePacked 38 1 false
    [(0x7777b3bbd59de026, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x88804c0428200110, .force 15 5 (.force 13 14 (.force 25 51 (.force 37 49 (.force 36 39 (.fork 48 24 26)))))),
    (0x8000002000000, .force 15 5 (.force 14 13 (.force 1 2 (.force 4 8 (.force 21 55 (.force 26 50 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_4400320 : Winning 28 0x1489 0x4400320 :=
  nodePacked 51 1 false
    [(0x4007040600030004, .force 15 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47))))),
    (0xbff0fbf1bbb0e850, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 17 34 (.force 25 38 (.force 21 29 (.force 15 11 (.force 39 27 (.force 23 55 (.fork 63 42 43)))))))]
    [1, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006380000_b8000009,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006380000_9800000b,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2006380000_9800000d,
     True.intro⟩

public theorem win_1489_4408300 : Winning 28 0x1489 0x4408300 :=
  nodePacked 48 1 false
    [(0xfff2ff70e1b06870, .force 18 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0xc0006000a0000, .force 32 16 (.force 36 24 (.force 40 44 (.force 2 1 (.force 20 60 (.force 4 52 (.fork 6 5 14))))))),
    (0x881a000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 16 32 (.fork 17 19 51)))))]
    [1, 2, 16, 18, 32] (by decide +kernel)
    ⟨moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082640080_10000034108008),
     moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082640080_10000034808008),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 18 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 6 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 5 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2082ed0080_1000003c128028)))),
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_b000014100000,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_9000014100020,
     True.intro⟩

public theorem win_1489_4440300 : Winning 28 0x1489 0x4440300 :=
  nodePacked 30 1 false
    [(0xffffffffbbbb6056, .fork 15 5 11),
    (0x20, .force 15 11 (.force 13 14 (.force 45 60 (.force 29 61 (.force 63 46 (.fork 31 28 47)))))),
    (0x800, .force 15 5 (.force 13 14 (.force 45 60 (.force 29 61 (.force 63 46 (.fork 31 28 47)))))),
    (0x8000, .force 2 1 (.force 14 6 (.force 46 62 (.force 63 29 (.force 23 43 (.force 21 42 (.force 55 39 (.force 38 4 (.fork 51 25 59)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_44400300 : Winning 28 0x1489 0x44400300 :=
  nodePacked 18 1 false
    [(0xffffffffbbbb6056, .fork 15 5 11),
    (0x8820, .force 48 33 (.force 16 32 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_400400a20 : Winning 28 0x1489 0x400400a20 :=
  nodePacked 42 1 false
    [(0xc004000000000004, .force 8 4 (.force 26 58 (.force 25 59 (.force 27 24 (.force 51 38 (.force 15 39 (.force 13 14 (.fork 37 48 49)))))))),
    (0x88004002000110, .force 1 2 (.force 26 58 (.force 21 63 (.force 41 61 (.force 40 43 (.force 16 31 (.force 48 32 (.force 24 36 (.fork 20 28 60))))))))),
    (0xf4308000c006040, .force 1 2 (.force 4 8 (.force 21 63 (.force 41 61 (.force 38 55 (.force 51 25 (.fork 35 19 44))))))),
    (0x3030f3bbf1bf8000, .force 8 4 (.force 26 58 (.force 25 59 (.force 38 51 (.force 14 50 (.fork 2 1 6))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_201829_200000204c4,
     True.intro⟩

public theorem win_1489_400400a40 : Winning 28 0x1489 0x400400a40 :=
  nodePacked 38 1 false
    [(0xfef4fd0bb8bb0116, .force 15 5 (.force 13 14 (.force 25 51 (.force 37 49 (.force 48 26 (.fork 36 24 39)))))),
    (0x200600e020, .force 4 8 (.force 1 2 (.force 21 55 (.force 42 63 (.force 41 61 (.force 44 35 (.force 40 43 (.fork 60 20 28)))))))),
    (0x10b029041040000, .force 15 5 (.force 4 8 (.force 21 55 (.force 63 42 (.force 31 47 (.force 26 16 (.fork 14 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1489_44000000a20 : Winning 28 0x1489 0x44000000a20 :=
  nodePacked 48 1 false
    [(0x400e000a00460004, .force 4 8 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60))))),
    (0xbff0bbb0ffb8e150, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 1 2 (.force 36 24 (.force 33 18 (.force 4 8 (.force 20 52 (.force 40 60 (.force 17 49 (.force 34 51 (.fork 32 35 44))))))))),
    (0x100000000, .force 8 4 (.force 18 33 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))))))]
    [1, 34, 46] (by decide +kernel)
    ⟨transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_b1000009,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_9100000b,
     transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_200a610000_9100000d,
     True.intro⟩

end TicTacToe.Qubic
