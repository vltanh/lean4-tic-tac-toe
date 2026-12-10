module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank8

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2006380002_b800000d : Winning 26 0x2006380002 0xb800000d :=
  nodePacked 30 4 false
    [(0xffffffdf0103fff0, .fork 22 18 23),
    (0xc40000, .force 5 53 (.fork 13 9 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380004_b800000b : Winning 26 0x2006380004 0xb800000b :=
  nodePacked 30 4 false
    [(0xffffffdf0103fff0, .fork 22 18 23),
    (0x40000, .force 13 49 (.force 22 23 (.force 62 42 (.force 14 46 (.fork 15 12 48))))),
    (0x400000, .force 5 53 (.force 13 49 (.force 15 48 (.force 14 12 (.force 6 10 (.force 4 7 (.fork 38 50 55))))))),
    (0x800000, .force 13 49 (.force 22 18 (.force 62 42 (.force 14 46 (.fork 15 12 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006380004_800000182000b : Winning 26 0x2006380004 0x800000182000b :=
  nodePacked 34 4 false
    [(0x7ff1f7dba801ddd0, .force 49 13 (.force 18 50 (.fork 22 28 30))),
    (0x50402220, .force 50 18 (.force 38 14 (.force 4 55 (.fork 36 39 52)))),
    (0x4000000040000, .force 22 28 (.force 42 62 (.force 38 46 (.force 4 55 (.fork 36 39 52)))))]
    [43, 49, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406380004_808000182000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406380004_a00000182000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406380004_800800000182000b,
     True.intro⟩

public theorem win_2006380004_808000180000b : Winning 26 0x2006380004 0x808000180000b :=
  nodePacked 63 4 false
    [(0x7ff7f7df5840fff0, .force 17 29 (.fork 16 18 31)),
    (0xa0050000, .force 53 5 (.fork 48 15 58))]
    [17] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_102a000604010_100180b021,
     True.intro⟩

public theorem win_2006380004_800800000180000b : Winning 26 0x2006380004 0x800800000180000b :=
  nodePacked 43 4 false
    [(0x7777b7df5840eff0, .force 17 29 (.fork 16 18 31)),
    (0x4000a0051000, .force 22 28 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [17, 55, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14006c10002_100100000814000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14006c10002_101100000810000d,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_14006c10002_110100000810000d,
     True.intro⟩

public theorem win_2006400051_81044000240008 : Winning 26 0x2006400051 0x81044000240008 :=
  nodePacked 33 1 false
    [(0xff6ebb99f99bff06, .fork 7 5 52),
    (0x100000000000a0, .force 8 12 (.force 24 27 (.force 41 45 (.fork 56 11 40))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400051_81044400240008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206400051_81444000240008,
     True.intro⟩

public theorem win_2006400051_81044400200008 : Winning 26 0x2006400051 0x81044400200008 :=
  nodePacked 46 1 false
    [(0xff6ebb9bb99bff06, .force 18 30 (.fork 7 5 52)),
    (0x100000400000a0, .force 12 8 (.force 28 19 (.force 24 27 (.force 20 16 (.fork 60 40 44)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1400620040c_40080e0008408000,
     True.intro⟩

public theorem win_2006400051_81444000200008 : Winning 26 0x2006400051 0x81444000200008 :=
  nodePacked 34 1 false
    [(0xff6ebb99f99bff06, .fork 7 5 52),
    (0x100002000000a0, .force 18 30 (.force 19 28 (.fork 17 16 51)))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2406400051_81444000240008,
     True.intro⟩

public theorem win_2006400052_2000024800208200 : Winning 26 0x2006400052 0x2000024800208200 :=
  nodePacked 44 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400052_2000124000208200 : Winning 26 0x2006400052 0x2000124000208200 :=
  nodePacked 35 0 false
    [(0xdfefed97f99f7d0d, .fork 7 5 52),
    (0x100000000000a0, .force 18 30 (.force 49 13 (.force 17 33 (.fork 19 16 28))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400052_2080024800200200 : Winning 26 0x2006400052 0x2080024800200200 :=
  nodePacked 44 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 18 30 (.force 19 28 (.force 17 16 (.fork 49 13 33))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400052_2080124000200200 : Winning 26 0x2006400052 0x2080124000200200 :=
  nodePacked 35 0 false
    [(0xdf6fed97f99ffd0d, .fork 7 5 52),
    (0x100000000000a0, .force 15 48 (.force 19 28 (.force 51 3 (.fork 27 24 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20064000d0_10004000211021 : Winning 26 0x20064000d0 0x10004000211021 :=
  nodePacked 42 1 false
    [(0xbbeefb9ef99eab0a, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 15 48 (.force 32 47 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x100000000, .force 48 15 (.force 10 58 (.fork 2 14 62))),
    (0x1000000000000, .force 32 47 (.force 10 58 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400403_a000070000200020 : Winning 26 0x2006400403 0xa000070000200020 :=
  nodePacked 43 2 false
    [(0x1100000000888c, .force 19 28 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0xfeef0dff99f7350, .force 3 2 (.force 7 52 (.fork 15 11 48)))]
    [60, 62] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400620020c_d0000e0000400040,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1400620020c_70000e0000400040,
     True.intro⟩

public theorem win_2006400403_a0000e0000200020 : Winning 26 0x2006400403 0xa0000e0000200020 :=
  nodePacked 40 2 false
    [(0x4ffed0dfb90b7bd4, .force 60 20 (.force 30 18 (.fork 15 45 48))),
    (0x1200040948000, .force 3 2 (.force 24 27 (.force 8 56 (.force 12 4 (.fork 9 6 11)))))]
    [3, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400411_8080444000201020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406400411_8088444000200020,
     True.intro⟩

public theorem win_2006400403_b000060000200020 : Winning 26 0x2006400403 0xb000060000200020 :=
  nodePacked 62 2 false
    [(0x40446004504c, .force 28 19 (.force 24 27 (.force 16 20 (.fork 48 15 32)))),
    (0xfffb09b999bab90, .force 30 18 (.force 14 46 (.fork 2 3 6)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_23814201000_8004003480048,
     transportedSparse sym162 (by decide +kernel) (by decide +kernel) win_23814201000_48004003480008,
     True.intro⟩

public theorem win_2006400403_e000060000200020 : Winning 26 0x2006400403 0xe000060000200020 :=
  nodePacked 60 2 false
    [(0xffed0dfb99b7bdc, .force 30 18 (.fork 15 45 48)),
    (0x1280040048000, .force 40 20 (.force 28 19 (.force 12 44 (.force 8 4 (.fork 24 27 56)))))]
    [40] (by decide +kernel)
    ⟨transportedSparse sym130 (by decide +kernel) (by decide +kernel) win_6204281008_1000120012440200,
     True.intro⟩

public theorem win_2006400409_b040000240020 : Winning 26 0x2006400409 0xb040000240020 :=
  nodePacked 50 1 false
    [(0x80404400004056, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0xff70bb9bf99bbb80, .force 14 38 (.fork 2 1 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400409_b040000280020 : Winning 26 0x2006400409 0xb040000280020 :=
  nodePacked 50 1 false
    [(0x440040006, .force 7 52 (.force 11 15 (.fork 41 56 60))),
    (0xfff0fbdbb993fbd0, .force 18 30 (.fork 2 1 34))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400409_1011040000240020 : Winning 26 0x2006400409 0x1011040000240020 :=
  nodePacked 56 1 false
    [(0xeeeef0dff09bf0d6, .force 24 27 (.force 8 40 (.fork 11 9 41))),
    (0xb0009000b00, .force 1 2 (.force 49 13 (.force 17 33 (.force 19 28 (.fork 51 34 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006400441_80000440002000b0 : Winning 26 0x2006400441 0x80000440002000b0 :=
  nodePacked 55 1 false
    [(0x7f7ebb9a09907b0e, .force 19 28 (.force 18 30 (.force 16 17 (.fork 48 15 32)))),
    (0x10001f00f8000, .force 2 14 (.force 3 1 (.force 41 60 (.fork 9 12 57))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220008_10000200024d0200,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6214220008_12000200024d0000,
     True.intro⟩

public theorem win_20064020c0_12004040008028 : Winning 26 0x20064020c0 0x12004040008028 :=
  nodePacked 45 0 false
    [(0x5dcdd79f00045b16, .force 27 24 (.force 29 61 (.force 19 28 (.force 31 23 (.fork 21 16 17))))),
    (0xa0200000b0b90000, .force 24 27 (.force 41 33 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58)))))),
    (0x20000, .force 28 19 (.force 24 27 (.force 61 29 (.force 41 33 (.force 1 21 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58))))))))),
    (0x8000000, .force 41 33 (.force 11 56 (.force 9 57 (.force 10 8 (.force 2 14 (.fork 42 58 62)))))),
    (0x200080000000000, .force 28 19 (.force 24 27 (.force 20 16 (.force 41 33 (.force 61 29 (.fork 21 1 23))))))]
    [0, 10, 24] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006204410_84040001009048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006204410_84040001009240,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_5006204410_84040001029040,
     True.intro⟩

public theorem win_2006418400_1840108200001 : Winning 26 0x2006418400 0x1840108200001 :=
  nodePacked 63 1 false
    [(0x7ffe7bdea1907bfe, .force 19 28 (.fork 18 17 30)),
    (0x500e0000, .force 13 49 (.force 14 12 (.force 6 2 (.fork 38 50 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440003_3060040010008 : Winning 26 0x2006440003 0x3060040010008 :=
  nodePacked 50 2 false
    [(0x400020004, .force 7 52 (.force 38 14 (.force 6 54 (.force 4 5 (.fork 12 8 51))))),
    (0xfff0f09bb9b8aff0, .force 34 2 (.force 51 17 (.fork 38 12 14))),
    (0x8000000001000, .force 2 34 (.force 7 52 (.force 38 14 (.force 6 54 (.force 4 5 (.force 55 21 (.fork 39 23 36))))))),
    (0x4000004000, .force 34 2 (.force 51 17 (.force 7 52 (.force 27 24 (.force 39 15 (.force 23 55 (.fork 19 28 31)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404043_40070000003018,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_6002404043_400e0000003018,
     True.intro⟩

public theorem win_2006440042_100404001000d : Winning 26 0x2006440042 0x100404001000d :=
  nodePacked 32 4 false
    [(0x1c000000000290, .force 49 13 (.force 17 33 (.force 21 29 (.force 53 5 (.fork 61 41 57))))),
    (0x2000000002020, .force 19 28 (.force 24 27 (.force 42 47 (.force 8 59 (.force 10 58 (.force 56 40 (.fork 11 9 41))))))),
    (0xffe0ff9eb9badd00, .force 13 49 (.force 5 9 (.fork 7 4 52)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440044_100404001000b : Winning 26 0x2006440044 0x100404001000b :=
  nodePacked 32 4 false
    [(0xbffe7b9eb9baffb0, .fork 42 47 62),
    (0x40000000000, .force 34 50 (.force 10 14 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 11 8 56)))))),
    (0x800000000000, .force 42 62 (.fork 10 14 58)),
    (0x4000000000000000, .force 42 47 (.fork 10 14 58))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006440044_1004040010029 : Winning 26 0x2006440044 0x1004040010029 :=
  nodePacked 32 1 false
    [(0xbffe7b9eb9ba7b92, .fork 42 47 62),
    (0x8000, .force 10 14 (.fork 42 47 58)),
    (0x40000000000, .force 7 52 (.force 10 14 (.force 34 50 (.force 33 35 (.force 41 45 (.force 9 57 (.fork 11 8 56))))))),
    (0x800000000000, .force 10 14 (.fork 42 58 62)),
    (0x4000000000000000, .force 42 47 (.fork 10 14 58))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106440044_1004040010429,
     True.intro⟩

public theorem win_2006440840_404001008b : Winning 26 0x2006440840 0x404001008b :=
  nodePacked 2 4 false
    [(0x37fef39ea02af630, .force 27 24 (.force 59 43 (.fork 42 8 62))),
    (0xc8000c0119900100, .force 48 15 (.force 49 13 (.fork 50 34 51)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440844_100404001008b,
     True.intro⟩

public theorem win_2006440840_404001008d : Winning 26 0x2006440840 0x404001008d :=
  nodePacked 1 4 false
    [(0xfefcdd9cb9b8d730, .force 41 56 (.force 49 13 (.fork 33 17 45))),
    (0x2000100002000, .force 48 15 (.force 41 56 (.force 21 61 (.force 9 57 (.force 53 5 (.force 10 8 (.fork 58 42 63))))))),
    (0x100220200020000, .force 13 49 (.force 9 5 (.force 27 24 (.force 59 43 (.fork 8 10 42)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006440842_100404001008d,
     True.intro⟩

public theorem win_2006440840_1004040010089 : Winning 26 0x2006440840 0x1004040010089 :=
  nodePacked 32 1 false
    [(0xbbfe3b9eb9bab330, .force 42 47 (.force 2 62 (.fork 10 14 58))),
    (0x4400c40000004400, .force 41 56 (.force 33 45 (.force 49 13 (.force 1 17 (.force 57 9 (.fork 61 21 53))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106440840_100404001008b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106440840_100404001008d,
     True.intro⟩

public theorem win_2006441100_1001220240000008 : Winning 26 0x2006441100 0x1001220240000008 :=
  nodePacked 15 0 false
    [(0xeeecddddb9bb0ef7, .fork 13 14 49),
    (0x102000000006000, .force 52 7 (.force 27 24 (.fork 51 38 39)))]
    [52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006449100_1011220240000008,
     True.intro⟩

public theorem win_2006442040_2005040010009 : Winning 26 0x2006442040 0x2005040010009 :=
  nodePacked 42 1 false
    [(0xbbfcbb8eb9ba9bb2, .force 2 62 (.fork 10 14 58)),
    (0x4400000000004400, .force 8 59 (.force 24 27 (.force 52 7 (.force 56 40 (.fork 48 15 60))))),
    (0x100000000, .force 48 15 (.force 10 58 (.fork 2 14 62))),
    (0x1400000000000, .force 32 47 (.force 10 58 (.fork 2 14 62)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004700820_100202010801011,
     True.intro⟩

public theorem win_2006448040_1204040010009 : Winning 26 0x2006448040 0x1204040010009 :=
  nodePacked 32 1 false
    [(0xbbfe0b9eb9ba3bb0, .force 42 47 (.force 2 62 (.fork 10 14 58))),
    (0x4400d40000004400, .force 7 52 (.force 27 24 (.force 39 51 (.force 23 55 (.fork 19 28 31)))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106448040_120404001000b,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106448040_120404001000d,
     True.intro⟩

public theorem win_2006448200_9020048010001 : Winning 26 0x2006448200 0x9020048010001 :=
  nodePacked 32 1 false
    [(0x73d479dab1b850fe, .force 49 13 (.force 42 47 (.force 10 58 (.fork 8 11 59)))),
    (0x8420840000000500, .force 7 52 (.force 3 11 (.force 12 6 (.fork 13 14 49)))),
    (0x800000000002800, .force 42 47 (.force 10 58 (.force 2 62 (.force 14 6 (.fork 50 34 38)))))]
    [17, 34, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106448200_9020048030001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106448200_9020448010001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2106448200_b020048010001,
     True.intro⟩

public theorem win_200648000a_2001024010200010 : Winning 26 0x200648000a 0x2001024010200010 :=
  nodePacked 55 0 false
    [(0xce6eed076007ff65, .force 7 52 (.force 23 39 (.fork 27 24 31))),
    (0x1110109089900080, .force 35 51 (.force 49 13 (.force 17 33 (.fork 18 16 30))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_6014200015_4080040002488100,
     True.intro⟩

public theorem win_200648000a_2001024810200000 : Winning 26 0x200648000a 0x2001024810200000 :=
  nodePacked 44 0 false
    [(0xdf7ccd950990dfe5, .force 18 30 (.force 49 13 (.fork 17 16 33))),
    (0x22002e0072000, .force 0 2 (.force 7 52 (.force 15 11 (.force 10 5 (.force 24 27 (.force 42 58 (.force 32 47 (.force 40 36 (.fork 8 56 59)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401010_81124000280002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401010_2081124000280000,
     True.intro⟩

public theorem win_200648000a_2081024010200000 : Winning 26 0x200648000a 0x2081024010200000 :=
  nodePacked 4 0 false
    [(0x5774dd958990dfe5, .force 35 51 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0x880a200260072000, .force 0 2 (.force 12 8 (.force 6 9 (.fork 7 5 52))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648001a_2081024810200000,
     True.intro⟩

public theorem win_2006480012_2080024810200000 : Winning 26 0x2006480012 0x2080024810200000 :=
  nodePacked 44 0 false
    [(0xdf7dcd950990dfed, .force 18 30 (.force 49 13 (.fork 17 16 33))),
    (0x22002e0072000, .force 24 27 (.force 52 7 (.force 36 20 (.fork 48 12 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006480012_2080124010200000 : Winning 26 0x2006480012 0x2080124010200000 :=
  nodePacked 35 0 false
    [(0xcf7dcd958990cfed, .force 49 13 (.force 17 33 (.fork 18 16 30))),
    (0x2200260072000, .force 7 52 (.force 15 48 (.fork 3 11 51)))]
    [12, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806480012_2080124010201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2806480012_3080124010200000,
     True.intro⟩

public theorem win_2006480018_81024010200002 : Winning 26 0x2006480018 0x81024010200002 :=
  nodePacked 61 0 false
    [(0xce00cd9589915765, .force 30 18 (.force 13 49 (.force 7 52 (.force 15 11 (.fork 45 29 60))))),
    (0x170000000000880, .force 27 24 (.force 23 31 (.force 30 18 (.force 13 49 (.force 63 43 (.force 60 62 (.fork 45 15 29))))))),
    (0xe200200062000, .force 27 24 (.force 23 31 (.force 7 52 (.force 11 15 (.fork 43 59 63))))),
    (0x8000, .force 27 24 (.force 23 31 (.force 49 13 (.force 57 53 (.force 63 43 (.force 60 62 (.fork 51 35 54))))))),
    (0x100060000000, .force 35 51 (.force 24 27 (.force 7 52 (.force 15 11 (.force 6 5 (.force 12 9 (.fork 13 14 49))))))),
    (0x1000000000000000, .force 52 7 (.force 49 13 (.force 27 24 (.force 23 31 (.force 35 51 (.force 43 63 (.force 59 11 (.force 47 39 (.fork 42 8 32)))))))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_1000402109208_1208012000020041,
     True.intro⟩

public theorem win_2006480018_81024810200000 : Winning 26 0x2006480018 0x81024810200000 :=
  nodePacked 44 0 false
    [(0xce00ed97e9970505, .force 13 49 (.force 7 52 (.force 6 5 (.force 12 9 (.fork 15 11 14))))),
    (0x16600000000ea60, .force 52 7 (.force 36 20 (.force 32 40 (.force 42 47 (.force 8 59 (.force 0 12 (.fork 2 1 62))))))),
    (0x1018000000000080, .force 30 18 (.force 27 24 (.force 23 31 (.force 43 63 (.force 59 11 (.force 42 8 (.force 47 32 (.force 46 45 (.fork 62 2 14))))))))),
    (0x1000, .force 13 49 (.force 7 52 (.force 5 6 (.force 1 9 (.force 0 2 (.fork 15 10 11))))))]
    [1, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401002_2001124000280010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2816401002_2081124000280000,
     True.intro⟩

public theorem win_2006480018_2081024010200000 : Winning 26 0x2006480018 0x2081024010200000 :=
  nodePacked 1 0 false
    [(0x5774dd958990dfe5, .force 35 51 (.force 49 13 (.force 17 33 (.fork 18 16 30)))),
    (0x880a200260072000, .force 0 2 (.force 12 8 (.force 6 9 (.fork 7 5 52))))]
    [35] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648001a_2081024810200000,
     True.intro⟩

public theorem win_2006480202_2024010208040 : Winning 26 0x2006480202 0x2024010208040 :=
  nodePacked 3 0 false
    [(0x5, .force 5 13 (.force 7 52 (.force 27 24 (.force 23 31 (.force 55 39 (.force 63 43 (.fork 51 35 59))))))),
    (0x4c00140000000d20, .force 35 51 (.force 18 30 (.force 48 33 (.force 16 17 (.fork 0 2 32))))),
    (0xb37de997e9977080, .force 2 0 (.force 42 62 (.force 8 59 (.fork 10 11 58))))]
    [4, 35, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648020a_2024010208050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648020a_2024810208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200648020a_82024010208040,
     True.intro⟩

public theorem win_2006480401_9040010200028 : Winning 26 0x2006480401 0x9040010200028 :=
  nodePacked 38 1 false
    [(0x200002202, .force 18 30 (.force 6 54 (.fork 14 2 50))),
    (0x42000000000044, .force 50 14 (.force 7 52 (.force 27 24 (.force 23 31 (.fork 39 36 55))))),
    (0xffb0fb9de9939990, .force 14 50 (.force 49 13 (.fork 6 2 54))),
    (0x4000000004000, .force 49 13 (.force 7 52 (.force 27 24 (.force 23 31 (.fork 39 36 55)))))]
    [18] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_6006210208_9020080420041,
     True.intro⟩

public theorem win_2006520040_1000004009880001 : Winning 26 0x2006520040 0x1000004009880001 :=
  nodePacked 31 1 false
    [(0xefffff9f5004ffbe, .fork 21 16 29),
    (0x20210000, .force 18 30 (.force 49 13 (.force 33 1 (.fork 48 3 15))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006520040_1000004081880001 : Winning 26 0x2006520040 0x1000004081880001 :=
  nodePacked 27 1 false
    [(0xefcfff9f0005ff0e, .force 21 29 (.force 5 53 (.fork 7 4 52))),
    (0x30000030200090, .force 48 15 (.force 49 13 (.force 33 1 (.fork 18 3 30)))),
    (0x40000020, .force 13 49 (.force 15 48 (.force 12 14 (.force 3 9 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600028_70004000001240 : Winning 26 0x2006600028 0x70004000001240 :=
  nodePacked 55 0 false
    [(0xff0eff9db99b6d97, .force 18 30 (.fork 48 15 33)),
    (0x1000240048000, .force 16 31 (.force 20 23 (.fork 24 27 28)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600041_400044400008420 : Winning 26 0x2006600041 0x400044400008420 :=
  nodePacked 46 1 false
    [(0xfbffbb9b09907b9e, .force 28 19 (.force 29 17 (.fork 30 18 31))),
    (0xf00f0000, .force 20 23 (.force 60 40 (.force 52 7 (.force 56 48 (.fork 41 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600041_400444000008420 : Winning 26 0x2006600041 0x400444000008420 :=
  nodePacked 34 1 false
    [(0xfbf7bb9bd99d7b9e, .fork 17 29 51),
    (0x8000020020000, .force 19 28 (.force 23 20 (.fork 27 24 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600050_8004000021181 : Winning 26 0x2006600050 0x8004000021181 :=
  nodePacked 34 1 false
    [(0xfff7ff936004ee26, .force 16 31 (.force 28 19 (.fork 20 23 24))),
    (0x899990008, .force 18 30 (.force 2 50 (.force 42 62 (.fork 10 14 58))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600140_8004000021091 : Winning 26 0x2006600140 0x8004000021091 :=
  nodePacked 34 1 false
    [(0x3377fb9bf99daa2a, .force 42 59 (.force 2 62 (.fork 10 14 58))),
    (0xcc80040000004404, .force 16 31 (.force 28 19 (.fork 20 23 24)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006600440_41040008041008 : Winning 26 0x2006600440 0x41040008041008 :=
  nodePacked 33 0 false
    [(0xffbcfbcdd0990bb5, .force 49 13 (.fork 17 1 29)),
    (0x200002002e002, .force 7 52 (.fork 5 4 53))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206600440_41040009041008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2206600440_41041008041008,
     True.intro⟩

public theorem win_2006608040_1004080040488 : Winning 26 0x2006608040 0x1004080040488 :=
  nodePacked 33 0 false
    [(0xfffcff9d59995b35, .force 49 13 (.fork 17 1 29)),
    (0x2000020022002, .force 5 53 (.force 24 27 (.force 41 45 (.force 56 11 (.force 8 40 (.force 57 9 (.fork 59 42 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006620002_220021002009 : Winning 26 0x2006620002 0x220021002009 :=
  nodePacked 61 2 false
    [(0xdfffdddf0890dff4, .force 19 28 (.fork 16 18 31)),
    (0xd00d0000, .force 53 5 (.fork 49 33 57))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006620002_2000020021002009 : Winning 26 0x2006620002 0x2000020021002009 :=
  nodePacked 45 2 false
    [(0xdfffdddf0890dff4, .force 16 31 (.fork 18 19 30)),
    (0xd00d0000, .force 5 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006620010_10400020041101 : Winning 26 0x2006620010 0x10400020041101 :=
  nodePacked 63 1 false
    [(0x7fee3fde59986eee, .force 31 16 (.fork 15 47 48)),
    (0x1800180018000, .force 5 53 (.force 6 7 (.fork 38 54 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006620010_8010000020041101 : Winning 26 0x2006620010 0x8010000020041101 :=
  nodePacked 46 1 false
    [(0x7fefbfdf4000eeee, .force 28 19 (.force 24 27 (.fork 20 16 23))),
    (0x99990000, .force 5 53 (.force 6 7 (.fork 38 54 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006620100_10000020141011 : Winning 26 0x2006620100 0x10000020141011 :=
  nodePacked 36 1 false
    [(0x66ef22ced089e6ee, .force 42 59 (.force 32 47 (.force 24 27 (.fork 40 44 56)))),
    (0x9009c0109000800, .force 49 13 (.force 53 5 (.force 61 57 (.fork 1 33 41))))]
    [40, 46, 60, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206700004_200040182000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206700004_208000182000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206700004_a00000182000b,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2206700004_800200000182000b,
     True.intro⟩

public theorem win_2006620100_10400020041011 : Winning 26 0x2006620100 0x10400020041011 :=
  nodePacked 63 1 false
    [(0x7bcebfcfd9890ace, .force 48 15 (.fork 53 5 58)),
    (0x42100100000e420, .force 20 23 (.force 24 27 (.fork 16 28 31)))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym38 (by decide +kernel) (by decide +kernel) win_1026080600020_8420808800008040,
     True.intro⟩

public theorem win_2006620100_8010000020041011 : Winning 26 0x2006620100 0x8010000020041011 :=
  nodePacked 46 1 false
    [(0x7fefb7df4000eee6, .force 20 23 (.force 28 19 (.fork 24 16 27))),
    (0x80099890008, .force 53 5 (.force 49 13 (.force 61 57 (.fork 1 33 41))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_14006e00002_100400000814000d,
     True.intro⟩

public theorem win_2006620200_8030020140001 : Winning 26 0x2006620200 0x8030020140001 :=
  nodePacked 60 1 false
    [(0x22000000002022, .force 52 7 (.fork 48 15 56)),
    (0xefd5f0dfd989dddc, .force 5 53 (.fork 13 1 49))]
    [42, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6002748000_1000041004800421,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_6002748000_1400001004800421,
     True.intro⟩

public theorem win_2006620200_1008020020140001 : Winning 26 0x2006620200 0x1008020020140001 :=
  nodePacked 40 1 false
    [(0x22000000002022, .force 24 27 (.force 8 56 (.force 10 11 (.fork 42 58 59)))),
    (0xed95fcdfd989dddc, .force 5 53 (.fork 13 1 49))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406700040_1208004001820001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2406700040_1048004001820001,
     True.intro⟩

public theorem win_2006640040_1004068000028 : Winning 26 0x2006640040 0x1004068000028 :=
  nodePacked 42 0 false
    [(0x180010001, .force 28 19 (.force 23 20 (.force 2 62 (.fork 10 14 58)))),
    (0xbbfebb9e119abb92, .force 31 16 (.force 2 62 (.fork 10 14 58))),
    (0x4400400000004404, .force 7 52 (.force 23 20 (.force 55 39 (.force 59 8 (.fork 63 0 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2006640040_21004068000008 : Winning 26 0x2006640040 0x21004068000008 :=
  nodePacked 42 0 false
    [(0x80000001, .force 28 19 (.force 23 20 (.force 2 62 (.fork 10 14 58)))),
    (0x3bdebb9e119abbb2, .force 31 16 (.force 2 62 (.fork 10 14 58))),
    (0x4000400100014404, .force 7 52 (.force 4 5 (.force 8 59 (.fork 0 12 63)))),
    (0x400000000000000, .force 63 0 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 59 8 51))))),
    (0x8000000000000000, .force 58 10 (.force 7 52 (.force 59 8 (.force 31 16 (.force 5 4 (.force 13 49 (.force 9 1 (.fork 57 41 56))))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
