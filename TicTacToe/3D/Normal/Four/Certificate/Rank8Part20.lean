module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank9

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_14016608000_10000020c8180001 : Winning 25 0x14016608000 0x10000020c8180001 :=
  nodePacked 23 1 false
    [(0xeff3fe9f21070ffe, .force 14 50 (.fork 12 13 51)),
    (0x4000000005000, .force 4 55 (.force 6 54 (.force 7 5 (.force 11 3 (.force 41 56 (.force 1 61 (.force 42 43 (.force 8 59 (.fork 9 10 57))))))))),
    (0x2000, .force 14 50 (.force 12 51 (.force 55 4 (.force 7 39 (.force 3 11 (.fork 6 9 54)))))),
    (0x8000000000000, .force 14 50 (.force 12 13 (.force 55 4 (.force 7 39 (.force 3 11 (.fork 6 9 54))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14028411001_1007320010 : Winning 25 0x14028411001 0x1007320010 :=
  nodePacked 52 1 false
    [(0xeeeeeca6c08cefe6, .force 48 32 (.force 60 56 (.force 41 3 (.fork 44 28 35)))),
    (0x1100120810000008, .force 46 63 (.force 42 34 (.force 37 7 (.fork 32 47 48)))),
    (0x1000100000000, .force 6 54 (.force 46 63 (.force 42 34 (.force 3 9 (.fork 41 43 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14028411001_10000007320010 : Winning 25 0x14028411001 0x10000007320010 :=
  nodePacked 36 1 false
    [(0xffeeeeaed08cefee, .fork 32 44 48),
    (0x1100100000000, .force 46 63 (.force 6 54 (.force 3 9 (.force 42 34 (.fork 41 43 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14042201009_8040004540104 : Winning 25 0x14042201009 0x8040004540104 :=
  nodePacked 62 1 false
    [(0x3bf3babb9980aaf2, .force 29 17 (.fork 46 14 63)),
    (0x8000000000004000, .force 29 17 (.force 28 31 (.force 44 60 (.force 41 35 (.fork 9 6 57))))),
    (0x4000200b0000, .force 9 6 (.force 41 57 (.force 44 35 (.force 61 1 (.fork 60 28 63)))))]
    [10, 34, 50, 58] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2001021_8000004750410,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2001021_8000004670410,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2001021_80000046d0410,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_10440c2001021_8000004e50410,
     True.intro⟩

public theorem win_14042201009_8040004540500 : Winning 25 0x14042201009 0x8040004540500 :=
  nodePacked 58 1 false
    [(0x3240020000004042, .force 29 17 (.force 63 46 (.force 48 53 (.force 36 24 (.fork 32 16 44))))),
    (0x89b7f8bfb98ba8b0, .force 9 6 (.force 41 57 (.fork 1 2 61))),
    (0x4000000000000000, .force 2 1 (.force 9 6 (.force 41 57 (.force 44 35 (.force 29 17 (.fork 28 31 60))))))]
    [2, 9] (by decide +kernel)
    ⟨transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1044042801021_8000004750410,
     transportedSparse sym168 (by decide +kernel) (by decide +kernel) win_1044042801021_8001004740410,
     True.intro⟩

public theorem win_14042201009_408040004540100 : Winning 25 0x14042201009 0x408040004540100 :=
  nodePacked 10 1 false
    [(0x4242, .force 15 5 (.force 29 17 (.force 28 31 (.fork 60 44 45)))),
    (0xfbf7fabfb98ba8b0, .force 2 1 (.fork 6 9 14))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_14042201409_408040004540104,
     True.intro⟩

public theorem win_14101681000_1101000010112001 : Winning 25 0x14101681000 0x1101000010112001 :=
  nodePacked 52 1 false
    [(0xeeeeee0eee86cf7e, .force 36 44 (.fork 37 7 39)),
    (0x10b000000080, .force 54 6 (.fork 55 4 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_14101681000_1101100010110001 : Winning 25 0x14101681000 0x1101100010110001 :=
  nodePacked 52 1 false
    [(0xee0eeebeee86efae, .force 54 6 (.fork 55 4 53)),
    (0xe0000000000050, .force 37 7 (.force 39 36 (.force 47 42 (.force 35 43 (.fork 51 3 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14232081000_8101d00420000 : Winning 25 0x14232081000 0x8101d00420000 :=
  nodePacked 0 1 false
    [(0x7f77aaa0cd95eeee, .force 4 8 (.force 21 55 (.fork 63 42 46))),
    (0x8080440000200110, .force 20 60 (.force 24 16 (.force 27 26 (.fork 31 23 30))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14400691000_1048000010122001 : Winning 25 0x14400691000 0x1048000010122001 :=
  nodePacked 57 1 false
    [(0xedb3febb0b808ffa, .force 26 31 (.force 50 14 (.fork 18 2 30))),
    (0x40000e4044004, .force 42 46 (.force 41 43 (.force 25 9 (.force 8 59 (.force 24 56 (.force 44 35 (.fork 36 32 48)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14400691000_1048100010120001 : Winning 25 0x14400691000 0x1048100010120001 :=
  nodePacked 57 1 false
    [(0xedb3eebb0b80affa, .force 26 31 (.force 50 14 (.fork 18 2 30))),
    (0x40000e4044004, .force 4 55 (.force 42 46 (.force 41 43 (.force 1 61 (.force 9 25 (.force 6 3 (.fork 5 7 13)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_14804601400_10080e0000880008 : Winning 25 0x14804601400 0x10080e0000880008 :=
  nodePacked 63 0 false
    [(0x6db7b0b70b10ebf7, .force 31 16 (.force 29 46 (.fork 30 18 28))),
    (0x200400070070000, .force 54 6 (.force 14 50 (.force 15 13 (.force 4 55 (.fork 0 5 8)))))]
    [31, 54] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1046018400408_1008101107001000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1046018400408_1048101007001000,
     True.intro⟩

public theorem win_14804601400_10480e0000080008 : Winning 25 0x14804601400 0x10480e0000080008 :=
  nodePacked 57 0 false
    [(0x8020000000000001, .force 23 20 (.force 16 31 (.force 55 4 (.force 7 39 (.force 14 50 (.force 15 13 (.fork 37 48 52))))))),
    (0x6503f0b7f9170ac6, .force 4 55 (.force 0 8 (.force 15 5 (.fork 14 13 50)))),
    (0x890000002000110, .force 14 50 (.force 15 13 (.force 5 0 (.fork 37 48 53)))),
    (0x400000000e020, .force 16 31 (.force 4 55 (.force 8 0 (.force 24 56 (.fork 20 23 28)))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_1038406204000_844402800b000,
     True.intro⟩

public theorem win_15006400082_101000000010101d : Winning 25 0x15006400082 0x101000000010101d :=
  nodePacked 8 5 false
    [(0xeee6fea7e0a7ec20, .force 28 19 (.fork 24 27 56)),
    (0x800080200, .force 6 54 (.fork 24 27 56)),
    (0x11000000, .force 44 32 (.force 41 35 (.fork 42 43 59))),
    (0x9000008000000, .force 56 24 (.force 41 11 (.fork 44 32 35)))]
    [6, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400182_101000000010105d,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_15006400182_111000000010101d,
     True.intro⟩

public theorem win_15006400082_101100000010001d : Winning 25 0x15006400082 0x101100000010001d :=
  nodePacked 56 5 false
    [(0xeeeeeeace0abee60, .force 32 44 (.fork 24 8 27)),
    (0x9000100, .force 12 51 (.force 41 11 (.fork 44 32 35))),
    (0x1000, .force 8 24 (.force 41 11 (.fork 42 43 59))),
    (0x100210000000, .force 18 30 (.fork 24 8 27))]
    [18, 32] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c16040010_80000000b1309,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_22c16040010_80000000b110d,
     True.intro⟩

public theorem win_15006400082_111000000010001d : Winning 25 0x15006400082 0x111000000010001d :=
  nodePacked 48 5 false
    [(0xeee6feaff8afef60, .fork 12 24 51),
    (0x8000001000000, .fork 37 15 39)]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_16005481002_100110001011000d,
     True.intro⟩

public theorem win_16008411001_7320018 : Winning 25 0x16008411001 0x7320018 :=
  nodePacked 29 1 false
    [(0xfffeee0ed08cefe6, .force 36 39 (.fork 32 44 48)),
    (0x1000100000000, .force 6 54 (.force 39 36 (.force 52 7 (.force 15 51 (.force 10 5 (.fork 14 2 13)))))),
    (0x109000000000, .force 52 7 (.force 46 63 (.force 42 34 (.fork 32 47 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_16008411001_27300018 : Winning 25 0x16008411001 0x27300018 :=
  nodePacked 17 1 false
    [(0xfffeee0ed08cefe6, .force 36 39 (.fork 32 44 48)),
    (0x1109100000000, .force 52 7 (.force 34 51 (.force 42 46 (.force 2 62 (.fork 18 19 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1600c400300_b000e0002000800 : Winning 25 0x1600c400300 0xb000e0002000800 :=
  nodePacked 58 0 false
    [(0xf0f6f00ff1bf74ff, .force 39 36 (.fork 15 48 51)),
    (0x9009000008000, .force 50 14 (.fork 54 6 62))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080e218000_8008800081880008 : Winning 25 0x2080e218000 0x8008800081880008 :=
  nodePacked 43 0 false
    [(0x77f770f7705676f7, .force 59 11 (.fork 42 8 40)),
    (0x50000000900, .force 9 57 (.force 1 61 (.force 13 5 (.fork 37 48 49))))]
    [59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20a86220001_b0001200d0008,
     True.intro⟩

public theorem win_2080e218000_8008880081080008 : Winning 25 0x2080e218000 0x8008880081080008 :=
  nodePacked 23 0 false
    [(0x7776050770567f07, .force 38 44 (.force 55 4 (.force 39 7 (.fork 37 36 48)))),
    (0x150f0000000d0, .force 1 61 (.force 9 57 (.force 11 56 (.force 5 13 (.fork 10 0 8))))),
    (0x200000000020, .force 22 20 (.force 37 48 (.force 7 52 (.force 55 39 (.fork 38 4 44)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080ea18000_8088880081080008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2080ea18000_8808880081080008,
     True.intro⟩

public theorem win_2080e218000_8088800081080008 : Winning 25 0x2080e218000 0x8088800081080008 :=
  nodePacked 59 0 false
    [(0x777770f770d676f7, .force 43 11 (.fork 42 8 40)),
    (0x50000000900, .force 29 17 (.force 61 1 (.force 13 45 (.fork 37 48 49))))]
    [43] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1000224111009_152e60000,
     True.intro⟩

public theorem win_2080e218000_8088800081080200 : Winning 25 0x2080e218000 0x8088800081080200 :=
  nodePacked 59 0 false
    [(0x767775f770d675ff, .fork 11 43 56),
    (0x100080000000800, .force 29 17 (.force 61 1 (.force 13 45 (.fork 37 48 49))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2080e218000_8808800081080008 : Winning 25 0x2080e218000 0x8808800081080008 :=
  nodePacked 55 0 false
    [(0x777765b770567fe7, .fork 38 4 44),
    (0x104000000010, .force 29 17 (.force 61 1 (.force 45 13 (.fork 37 33 48))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1000224811009_1427e0000,
     transportedSparse sym154 (by decide +kernel) (by decide +kernel) win_1000224811009_152760000,
     True.intro⟩

public theorem win_2080e218000_8808800081080200 : Winning 25 0x2080e218000 0x8808800081080200 :=
  nodePacked 55 0 false
    [(0x77776db770d67def, .fork 38 4 44),
    (0x104000000010, .force 17 29 (.force 1 61 (.force 49 33 (.fork 37 13 48))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201101_1048000002480018 : Winning 25 0x20814201101 0x1048000002480018 :=
  nodePacked 57 1 false
    [(0x68a6f9b7e997e0a6, .force 11 56 (.force 10 9 (.fork 42 58 63))),
    (0x100000000000840, .force 38 44 (.force 16 31 (.force 48 32 (.fork 24 20 36)))),
    (0x8411040000000600, .force 56 11 (.force 24 40 (.fork 16 20 31)))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1040424001418_8488004002220001,
     True.intro⟩

public theorem win_20814201101_1208000002480018 : Winning 25 0x20814201101 0x1208000002480018 :=
  nodePacked 54 1 false
    [(0xecb7fcf768866666, .force 56 11 (.force 24 40 (.fork 16 20 31))),
    (0x100010081118880, .force 38 44 (.force 50 14 (.force 58 62 (.fork 42 10 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201201_8004002480068 : Winning 25 0x20814201201 0x8004002480068 :=
  nodePacked 54 1 false
    [(0xffb6fda66006ed06, .force 16 31 (.force 48 32 (.fork 24 20 36))),
    (0x1001189910080, .force 4 8 (.force 61 1 (.force 60 44 (.fork 63 42 62))))]
    [4] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_204100a40c008_d00e004800080,
     True.intro⟩

public theorem win_20814201201_8004002480448 : Winning 25 0x20814201201 0x8004002480448 :=
  nodePacked 54 1 false
    [(0xf000140000000002, .force 16 31 (.force 48 32 (.fork 24 20 36))),
    (0xfb7e9b7e997a9b0, .force 60 44 (.force 61 1 (.fork 63 42 62)))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_204100a40c008_d08e804000000,
     transportedSparse sym161 (by decide +kernel) (by decide +kernel) win_204100a40c008_d88e004000000,
     True.intro⟩

public theorem win_20814201201_8004003480048 : Winning 25 0x20814201201 0x8004003480048 :=
  nodePacked 54 1 false
    [(0xfeb7fdb7e897e0a6, .force 11 56 (.fork 8 4 10)),
    (0x100000000000d10, .force 60 44 (.force 61 1 (.fork 63 42 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201201_8014002480048 : Winning 25 0x20814201201 0x8014002480048 :=
  nodePacked 54 1 false
    [(0xfeb7fcb7e997e0a6, .force 11 56 (.fork 8 4 10)),
    (0x100000000000d10, .force 16 31 (.force 24 20 (.fork 48 32 36)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20814201201_48004002480028 : Winning 25 0x20814201201 0x48004002480028 :=
  nodePacked 6 1 false
    [(0xecb7fdb7e997e086, .force 8 4 (.fork 11 10 56)),
    (0x300000000000d10, .force 60 44 (.force 40 20 (.fork 42 43 63)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201241_1048004002480028,
     True.intro⟩

public theorem win_20814201201_48004002480408 : Winning 25 0x20814201201 0x48004002480408 :=
  nodePacked 6 1 false
    [(0xe000140000000002, .force 16 31 (.force 24 20 (.fork 48 32 36))),
    (0xfb7e9b7e997e9b4, .force 60 44 (.force 61 1 (.fork 63 42 62)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201241_1048004002480408,
     True.intro⟩

public theorem win_20814201201_48004003480008 : Winning 25 0x20814201201 0x48004003480008 :=
  nodePacked 6 1 false
    [(0xecb7fdb7e897e0a6, .force 8 4 (.fork 11 10 56)),
    (0x300000000000d10, .force 60 44 (.force 40 20 (.fork 42 43 63)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201241_1048004003480008,
     True.intro⟩

public theorem win_20814201201_48014002480008 : Winning 25 0x20814201201 0x48014002480008 :=
  nodePacked 6 1 false
    [(0xecb7fcb7e997e0a6, .force 8 4 (.fork 11 10 56)),
    (0x300000000000d10, .force 60 44 (.force 61 1 (.fork 63 42 62)))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20814201241_1048014002480008,
     True.intro⟩

public theorem win_20816240001_80004000b1208 : Winning 25 0x20816240001 0x80004000b1208 :=
  nodePacked 6 1 false
    [(0xffb7edb3a990edb6, .force 22 30 (.fork 38 44 54)),
    (0x40104040400000, .force 11 56 (.force 27 24 (.force 59 43 (.fork 42 8 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20816240040_80000000b1209 : Winning 25 0x20816240040 0x80000000b1209 :=
  nodePacked 34 1 false
    [(0x104000000002, .force 2 50 (.force 10 14 (.force 42 58 (.fork 22 30 62)))),
    (0x6000200004004, .force 1 61 (.force 22 30 (.fork 38 44 54))),
    (0xfff1edb0e9d0aca0, .force 32 33 (.force 38 44 (.fork 50 2 14)))]
    [4, 8, 32] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240040_80000000b1219,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240040_80000000b1309,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c16240040_80001000b1209,
     True.intro⟩

public theorem win_20816240040_80004000b1208 : Winning 25 0x20816240040 0x80004000b1208 :=
  nodePacked 0 1 false
    [(0xffb7edb3a990edb6, .force 22 30 (.fork 38 44 54)),
    (0x40104040400000, .force 11 56 (.force 27 24 (.force 59 43 (.fork 42 8 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20822150008_d4e80000 : Winning 25 0x20822150008 0xd4e80000 :=
  nodePacked 27 0 false
    [(0xfdf7edb70102edb7, .force 9 57 (.force 12 6 (.fork 38 44 51))),
    (0x208004000001240, .force 33 48 (.force 32 34 (.force 37 45 (.force 42 47 (.force 43 40 (.fork 59 8 11)))))),
    (0x100000000000, .force 48 33 (.force 0 32 (.force 9 57 (.force 12 6 (.force 4 8 (.fork 36 24 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20826210008_d84e0000 : Winning 25 0x20826210008 0xd84e0000 :=
  nodePacked 23 0 false
    [(0xfdf7edb70110edb7, .force 9 57 (.force 12 6 (.fork 38 44 51))),
    (0x208104000001240, .force 1 61 (.force 63 43 (.fork 0 2 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20914220004_900020009000b : Winning 25 0x20914220004 0x900020009000b :=
  nodePacked 18 4 false
    [(0xfff2edb0ebd0bff0, .force 50 34 (.fork 38 14 44)),
    (0x104400004000, .force 30 22 (.fork 29 25 31))]
    [50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20914260004_d00020009000b,
     True.intro⟩

public theorem win_20914220004_b00000009000b : Winning 25 0x20914220004 0xb00000009000b :=
  nodePacked 50 4 false
    [(0xfff0edb4ebd0bff0, .fork 38 14 44),
    (0x104200004000, .force 18 34 (.force 30 22 (.fork 29 25 31))),
    (0x40000, .force 33 34 (.fork 38 14 44))]
    [] (by decide +kernel)
    True.intro

public theorem win_20914220004_d00000009000b : Winning 25 0x20914220004 0xd00000009000b :=
  nodePacked 49 4 false
    [(0xfff0ddd0c9d4dff0, .force 33 34 (.force 25 29 (.fork 37 13 45))),
    (0x202400002000, .force 25 29 (.force 24 27 (.force 56 11 (.force 44 38 (.fork 40 8 36))))),
    (0x22000000, .force 33 34 (.force 38 44 (.force 37 45 (.force 47 42 (.fork 39 36 43)))))]
    [33] (by decide +kernel)
    ⟨transportedSparse sym58 (by decide +kernel) (by decide +kernel) win_1000468111008_17e60000,
     True.intro⟩

public theorem win_20a14220001_b0001000d0008 : Winning 25 0x20a14220001 0xb0001000d0008 :=
  nodePacked 50 1 false
    [(0xfff0edb4ebd0bff6, .fork 38 14 44),
    (0x104000004000, .force 61 1 (.force 45 37 (.fork 29 13 25)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20a14228000_90001000d0808 : Winning 25 0x20a14228000 0x90001000d0808 :=
  nodePacked 0 1 false
    [(0x7bf0f9f4ebd073d6, .force 10 5 (.fork 42 58 63)),
    (0x8404040000000420, .force 49 1 (.force 25 29 (.fork 37 13 45)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228001_b0001000d0808,
     True.intro⟩

public theorem win_20a14228000_90081000d0008 : Winning 25 0x20a14228000 0x90081000d0008 :=
  nodePacked 0 1 false
    [(0x7bf0f974ebd07bd6, .force 10 5 (.fork 42 58 63)),
    (0x8404040000000420, .force 49 1 (.force 25 29 (.fork 37 13 45)))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20a14228001_b0081000d0008,
     True.intro⟩

public theorem win_20a14228000_b0000000d0808 : Winning 25 0x20a14228000 0xb0000000d0808 :=
  nodePacked 50 0 false
    [(0x104000004001, .force 32 34 (.force 45 37 (.force 30 60 (.fork 29 25 31)))),
    (0xfff0edb4ebd037f6, .fork 38 14 44)]
    [32] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100c814a00800_c800088088088,
     True.intro⟩

public theorem win_20a14228000_b0080000d0008 : Winning 25 0x20a14228000 0xb0080000d0008 :=
  nodePacked 50 0 false
    [(0xfff0ed30ebd03ff7, .force 32 34 (.fork 38 14 44)),
    (0x104400004000, .force 61 1 (.force 56 11 (.force 25 29 (.force 57 9 (.force 59 58 (.force 24 27 (.fork 8 40 42)))))))]
    [32] (by decide +kernel)
    ⟨transportedSparse sym68 (by decide +kernel) (by decide +kernel) win_100c814a00800_8800288088088,
     True.intro⟩

public theorem win_21904c08000_10008ce400000000 : Winning 25 0x21904c08000 0x10008ce400000000 :=
  nodePacked 46 0 false
    [(0x10090310001, .force 11 56 (.force 3 7 (.force 30 18 (.force 14 62 (.force 12 13 (.force 9 6 (.force 25 57 (.fork 24 27 48)))))))),
    (0xeee6300262067776, .force 11 56 (.force 3 7 (.force 21 20 (.force 31 16 (.fork 19 27 51))))),
    (0x119000009080888, .force 30 18 (.force 14 62 (.force 12 13 (.force 21 20 (.force 29 63 (.force 61 1 (.fork 31 16 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802401801_44500008288 : Winning 25 0x22802401801 0x44500008288 :=
  nodePacked 46 1 false
    [(0xa003200220062002, .force 8 4 (.force 28 19 (.force 60 44 (.force 40 20 (.fork 56 24 26))))),
    (0x5ffc9990ddb94574, .force 13 49 (.force 45 33 (.fork 29 61 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802401801_444100008288 : Winning 25 0x22802401801 0x444100008288 :=
  nodePacked 34 1 false
    [(0x200b008228262002, .force 28 19 (.force 56 26 (.force 60 44 (.force 40 20 (.fork 8 4 24))))),
    (0xdff4b910d5994574, .force 17 51 (.force 49 13 (.force 1 33 (.fork 21 29 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802441001_1004300000708 : Winning 25 0x22802441001 0x1004300000708 :=
  nodePacked 11 1 false
    [(0xfefefd94b9bbe0f6, .fork 26 30 56),
    (0x100000044000000, .force 28 19 (.force 60 44 (.force 40 20 (.force 42 43 (.force 63 21 (.fork 62 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802441001_1004300000b08 : Winning 25 0x22802441001 0x1004300000b08 :=
  nodePacked 10 1 false
    [(0xfffcfd94fdbb00d6, .force 15 5 (.fork 13 14 49)),
    (0x200000000e020, .force 7 52 (.force 19 28 (.force 17 16 (.force 21 29 (.force 42 63 (.fork 26 30 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22802601002_2000044400022208 : Winning 25 0x22802601002 0x2000044400022208 :=
  nodePacked 46 0 false
    [(0xcff60991ed91cdf4, .force 45 33 (.force 44 47 (.fork 28 19 60))),
    (0x10010000100c0000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 45 33 44))))),
    (0xb00200000000, .force 29 63 (.force 28 19 (.force 31 30 (.force 16 26 (.fork 20 23 24)))))]
    [0, 51] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26001681080_1000800e008058,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_26001681080_1800800e000058,
     True.intro⟩

public theorem win_22802601002_2000244000022208 : Winning 25 0x22802601002 0x2000244000022208 :=
  nodePacked 29 0 false
    [(0x5fff91930004cdf5, .force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 30)))),
    (0x98090000, .force 52 7 (.force 20 23 (.force 36 4 (.force 48 24 (.force 56 60 (.fork 26 11 15)))))),
    (0x8000080001900000, .force 5 53 (.force 28 19 (.force 31 30 (.force 52 7 (.force 60 44 (.force 48 56 (.fork 26 15 16))))))),
    (0x444000000, .force 46 63 (.force 28 19 (.force 52 7 (.force 60 44 (.force 48 56 (.force 24 36 (.fork 20 16 23)))))))]
    [46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22822601002_2000644000022208,
     True.intro⟩

public theorem win_22802601002_2000444000022208 : Winning 25 0x22802601002 0x2000444000022208 :=
  nodePacked 34 0 false
    [(0xdfff9990dd9dcdf5, .fork 33 32 45),
    (0x20000000, .force 45 33 (.force 20 23 (.force 28 19 (.force 52 7 (.force 36 4 (.fork 24 16 48)))))),
    (0x300000000, .force 20 23 (.force 28 19 (.force 52 7 (.force 36 4 (.fork 24 16 48)))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22c02601002_2000644000022208,
     True.intro⟩

public theorem win_22806200014_410000130b : Winning 25 0x22806200014 0x410000130b :=
  nodePacked 6 5 false
    [(0x200000000000a0, .force 13 49 (.force 17 29 (.force 24 27 (.force 16 31 (.force 19 18 (.fork 28 20 22)))))),
    (0x400, .force 11 56 (.fork 5 7 53)),
    (0x800, .force 10 14 (.fork 5 7 53)),
    (0xffdefd96f9dee000, .fork 5 7 53),
    (0x10000, .force 48 15 (.fork 5 7 53)),
    (0x1000000000000, .force 16 31 (.fork 5 7 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_22812401001_810400408400a : Winning 25 0x22812401001 0x810400408400a :=
  nodePacked 50 2 false
    [(0xf7730990e997aee4, .force 8 4 (.force 33 45 (.force 32 34 (.fork 42 47 59)))),
    (0x200110, .force 33 45 (.force 32 34 (.force 16 48 (.force 20 24 (.force 40 60 (.fork 42 43 47)))))),
    (0x880e40700000000, .force 4 8 (.force 49 13 (.force 7 52 (.force 5 6 (.force 53 21 (.fork 57 9 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22812401001_c10400408000a : Winning 25 0x22812401001 0xc10400408000a :=
  nodePacked 14 2 false
    [(0xfff0ed97e9b70ff4, .fork 13 15 49),
    (0xa000, .force 8 4 (.force 33 45 (.force 42 59 (.fork 32 34 47)))),
    (0x1000000000000, .force 49 13 (.force 8 4 (.force 42 59 (.force 32 47 (.fork 33 34 45)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_22812405001_e10400408000a,
     True.intro⟩

public theorem win_22812405000_c104004082008 : Winning 25 0x22812405000 0xc104004082008 :=
  nodePacked 48 0 false
    [(0x201701130005, .force 52 7 (.force 56 60 (.force 57 9 (.force 58 59 (.force 53 63 (.force 55 54 (.force 61 49 (.fork 21 1 5)))))))),
    (0x1010010000000012, .force 33 45 (.force 24 36 (.force 32 34 (.fork 16 0 20)))),
    (0xefe2cc80e8a48fe0, .force 24 36 (.force 16 20 (.force 32 0 (.fork 33 34 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_22812405000_e104004080008 : Winning 25 0x22812405000 0xe104004080008 :=
  nodePacked 48 0 false
    [(0xeee0cd95a9b70f77, .force 15 13 (.force 52 7 (.force 60 56 (.fork 45 30 33)))),
    (0x111020024000a080, .force 24 36 (.force 20 16 (.force 21 23 (.force 1 61 (.force 53 5 (.force 63 58 (.fork 29 17 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2284a100008_b4e80000 : Winning 25 0x2284a100008 0xb4e80000 :=
  nodePacked 16 0 false
    [(0xfdf7ed970106edb7, .force 9 57 (.force 12 6 (.fork 38 44 51))),
    (0x208104000001240, .force 33 45 (.force 32 34 (.fork 48 0 18)))]
    [] (by decide +kernel)
    True.intro

public theorem win_22c02401001_444100008288 : Winning 25 0x22c02401001 0x444100008288 :=
  nodePacked 11 1 false
    [(0x200b008228262002, .force 28 19 (.force 56 26 (.force 60 44 (.force 40 20 (.fork 8 4 24))))),
    (0xdff4b910d5994574, .force 17 51 (.force 49 13 (.force 1 33 (.fork 21 29 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_24001288050_81001012401020 : Winning 25 0x24001288050 0x81001012401020 :=
  nodePacked 26 0 false
    [(0xee66ed07e8176707, .force 11 56 (.force 3 7 (.fork 35 44 51))),
    (0x11000a800800888, .force 14 50 (.force 10 2 (.force 31 16 (.force 42 58 (.fork 63 0 47))))),
    (0x1008000000000000, .force 44 35 (.force 56 11 (.force 61 1 (.force 40 8 (.force 42 43 (.force 10 58 (.fork 14 2 50)))))))]
    [44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_24005288050_81101012401020,
     True.intro⟩

end TicTacToe.Qubic
