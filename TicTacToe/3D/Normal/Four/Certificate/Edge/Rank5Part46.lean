module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600040_4010000e00 : Winning 28 0x2004600040 0x4010000e00 :=
  nodePacked 8 0 false
    [(0xffcfff9feb9ff00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 15 48 (.force 20 23 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4010008021 : Winning 28 0x2004600040 0x4010008021 :=
  nodePacked 10 1 false
    [(0xbbfffb9feb9f3b9a, .force 42 58 (.fork 2 14 62)),
    (0x4000000000004004, .force 42 58 (.force 7 52 (.force 23 20 (.force 39 55 (.force 47 32 (.force 43 35 (.force 3 63 (.fork 41 40 60)))))))),
    (0x400000000000000, .force 2 14 (.force 7 52 (.force 23 20 (.force 39 55 (.force 42 62 (.force 47 32 (.force 43 35 (.force 3 63 (.fork 41 40 60)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600440_44010008021,
     True.intro⟩

public theorem win_2004600040_4080000222 : Winning 28 0x2004600040 0x4080000222 :=
  nodePacked 13 0 false
    [(0xeeeedd9f3b9b5015, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x40808, .force 20 23 (.force 25 49 (.force 19 28 (.force 24 27 (.force 52 7 (.force 36 4 (.fork 48 12 15))))))),
    (0x1110220000000080, .force 15 48 (.force 14 12 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x40000500, .force 7 52 (.force 15 48 (.force 11 3 (.force 12 14 (.force 23 20 (.force 25 49 (.force 27 24 (.fork 39 51 55)))))))),
    (0x8000, .force 20 23 (.force 25 49 (.force 19 28 (.force 24 27 (.force 52 7 (.force 36 4 (.force 48 12 (.force 60 56 (.force 0 40 (.force 3 41 (.fork 18 30 33))))))))))),
    (0x1000000000000, .force 7 52 (.force 23 20 (.force 25 49 (.force 17 29 (.force 27 24 (.force 28 19 (.force 39 55 (.force 51 15 (.force 0 34 (.force 42 63 (.force 47 32 (.force 2 62 (.fork 10 14 58)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080000418 : Winning 28 0x2004600040 0x4080000418 :=
  nodePacked 25 0 false
    [(0xdddddd9f599dd085, .force 5 53 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45))))),
    (0x2220220020022b22, .force 7 52 (.force 15 48 (.force 27 24 (.force 39 51 (.fork 23 20 55))))),
    (0x2000000000000, .force 18 30 (.force 24 27 (.force 29 17 (.force 48 15 (.force 12 36 (.force 63 46 (.fork 53 5 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080000428 : Winning 28 0x2004600040 0x4080000428 :=
  nodePacked 0 1 false
    [(0x7ffe7b9e7b9e7316, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x840100010880, .force 15 48 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x8000, .force 7 52 (.force 18 30 (.force 42 63 (.force 47 32 (.force 2 62 (.force 34 50 (.force 17 51 (.force 19 16 (.fork 25 28 29))))))))),
    (0x1000000000000, .force 18 30 (.force 20 23 (.force 40 60 (.force 52 7 (.force 36 4 (.force 32 44 (.fork 42 47 63))))))),
    (0x8000000000000000, .force 7 52 (.force 15 48 (.force 18 30 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 19 16 (.fork 25 28 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080000700 : Winning 28 0x2004600040 0x4080000700 :=
  nodePacked 11 0 false
    [(0xffcfff9f7b9ff00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 15 48 (.force 30 18 (.force 60 45 (.fork 41 3 56))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080000828 : Winning 28 0x2004600040 0x4080000828 :=
  nodePacked 42 0 false
    [(0xbbeffb9f7b9fb313, .force 7 52 (.force 2 62 (.fork 10 14 58))),
    (0x4400000000004404, .force 15 48 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63))))))),
    (0x10000000000080, .force 15 48 (.force 2 62 (.fork 10 14 58)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080000e00 : Winning 28 0x2004600040 0x4080000e00 :=
  nodePacked 8 0 false
    [(0xffcfff9f7b9ff00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 23 20 (.force 15 48 (.force 30 18 (.force 60 45 (.force 3 41 (.force 63 43 (.force 42 0 (.fork 62 2 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080004028 : Winning 28 0x2004600040 0x4080004028 :=
  nodePacked 0 1 false
    [(0x7ffe7b9e7b9e0716, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x840100013880, .force 15 48 (.force 20 23 (.force 60 40 (.fork 30 18 45)))),
    (0x8000, .force 42 63 (.force 47 32 (.force 2 62 (.force 7 52 (.force 23 20 (.force 39 55 (.force 43 35 (.force 10 58 (.force 41 40 (.force 11 56 (.force 59 27 (.fork 8 9 25)))))))))))),
    (0x1000000000000, .force 18 30 (.force 20 23 (.force 40 60 (.force 52 7 (.force 36 4 (.force 32 44 (.fork 42 47 63))))))),
    (0x8000000000000000, .force 7 52 (.force 15 48 (.force 18 30 (.force 23 20 (.force 39 55 (.force 51 27 (.force 17 34 (.force 19 16 (.fork 25 28 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4080008021 : Winning 28 0x2004600040 0x4080008021 :=
  nodePacked 10 1 false
    [(0x3bff7b9f7b9f3b9a, .force 42 58 (.fork 2 14 62)),
    (0x4000000000004004, .force 7 52 (.force 23 20 (.force 39 55 (.force 42 58 (.force 47 32 (.force 43 35 (.force 3 63 (.fork 41 40 60)))))))),
    (0x400000000000000, .force 2 14 (.force 7 52 (.force 23 20 (.force 39 55 (.force 42 62 (.force 47 32 (.force 43 35 (.force 3 63 (.fork 41 40 60)))))))))]
    [42, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600440_44080008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600440_804080008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600440_8000004080008021,
     True.intro⟩

public theorem win_2004600040_4080020028 : Winning 28 0x2004600040 0x4080020028 :=
  nodePacked 60 0 false
    [(0xeeeeff9f7b9d7717, .force 52 7 (.fork 48 15 56)),
    (0x110000000000880, .force 15 48 (.fork 30 18 45)),
    (0x8000, .force 30 18 (.force 20 23 (.force 0 40 (.force 63 42 (.force 62 61 (.force 46 14 (.force 12 29 (.force 4 8 (.fork 52 7 36))))))))),
    (0x1000000000000, .force 52 7 (.force 20 23 (.force 36 4 (.force 40 0 (.force 32 44 (.force 42 47 (.force 10 58 (.fork 2 14 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4200010088 : Winning 28 0x2004600040 0x4200010088 :=
  nodePacked 11 0 false
    [(0x8001, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.force 42 58 (.fork 2 14 62))))))),
    (0x2202200021002702, .force 20 23 (.force 48 15 (.force 56 41 (.force 60 52 (.force 0 40 (.force 53 5 (.fork 63 42 58))))))),
    (0xdcdcdc9dda9a5014, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.fork 15 0 48)))))),
    (0x20000000000020, .force 20 23 (.force 30 18 (.force 48 15 (.force 56 41 (.force 52 60 (.force 36 4 (.force 24 12 (.force 8 40 (.force 10 9 (.force 25 27 (.fork 42 58 59))))))))))),
    (0x40000, .force 48 15 (.force 20 23 (.force 53 5 (.force 56 41 (.force 60 52 (.force 0 40 (.fork 63 42 58))))))),
    (0x100030000000000, .force 5 53 (.force 15 48 (.force 18 30 (.force 0 10 (.force 23 20 (.force 63 42 (.force 31 47 (.force 27 19 (.force 24 25 (.force 51 39 (.fork 59 43 55))))))))))),
    (0x1000000000000, .force 18 30 (.force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.force 0 15 (.fork 42 58 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4280000028 : Winning 28 0x2004600040 0x4280000028 :=
  nodePacked 42 0 false
    [(0xbbfefb9d7b9bbb93, .force 2 62 (.fork 10 14 58)),
    (0x4401000000004404, .force 18 30 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63))))))),
    (0x40000, .force 48 15 (.force 10 58 (.fork 2 14 62)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4800080408 : Winning 28 0x2004600040 0x4800080408 :=
  nodePacked 51 0 false
    [(0xffc7ed97fb97fb07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_40202000111,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_800000202000111,
     True.intro⟩

public theorem win_2004600040_4800084008 : Winning 28 0x2004600040 0x4800084008 :=
  nodePacked 51 0 false
    [(0xffc7ed97fb97bf07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 16 31 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))]
    [41, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_2040002000111,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_802000002000111,
     True.intro⟩

public theorem win_2004600040_4a00080008 : Winning 28 0x2004600040 0x4a00080008 :=
  nodePacked 51 0 false
    [(0xffc7ed90bb93ff07, .force 18 30 (.force 7 52 (.fork 5 4 53))),
    (0x300000000000b0, .force 16 31 (.force 18 30 (.force 15 48 (.force 27 39 (.force 24 25 (.fork 20 23 28)))))),
    (0x40040000, .force 48 15 (.force 7 52 (.fork 5 4 53)))]
    [32, 34, 41, 44] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_2000d11,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_2000711,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_40002000511,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_800000002000511,
     True.intro⟩

public theorem win_2004600040_5000008088 : Winning 28 0x2004600040 0x5000008088 :=
  nodePacked 11 0 false
    [(0x7f76770f20006737, .force 20 23 (.force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x80898880999d1000, .force 41 56 (.force 1 61 (.force 33 45 (.force 5 53 (.force 49 17 (.fork 13 9 25)))))),
    (0x42020000, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.force 42 58 (.fork 2 14 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_5000040088 : Winning 28 0x2004600040 0x5000040088 :=
  nodePacked 41 0 false
    [(0xdddddd8dd9995515, .force 33 45 (.force 1 61 (.force 5 53 (.force 13 9 (.fork 49 17 25))))),
    (0x2000000000000002, .force 5 53 (.force 11 56 (.force 15 48 (.force 33 45 (.force 0 10 (.force 31 16 (.fork 63 42 47))))))),
    (0x20000000000020, .force 1 61 (.force 16 31 (.force 20 23 (.force 24 28 (.force 33 45 (.force 49 17 (.fork 25 13 27))))))),
    (0x202200222022200, .force 48 15 (.force 11 56 (.force 1 61 (.force 16 31 (.force 0 32 (.force 53 5 (.fork 63 42 58))))))),
    (0x800, .force 15 48 (.force 33 45 (.force 16 31 (.force 1 61 (.force 49 17 (.force 13 25 (.fork 5 9 53))))))),
    (0x8000, .force 11 56 (.force 1 61 (.force 16 31 (.force 33 45 (.force 49 17 (.force 13 25 (.fork 5 9 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44400010200 : Winning 28 0x2004600040 0x44400010200 :=
  nodePacked 46 0 false
    [(0xffcfbb9bfb9efd0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 30 18 (.force 62 14 (.force 15 48 (.force 60 45 (.force 63 61 (.force 29 12 (.fork 31 28 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44400040200 : Winning 28 0x2004600040 0x44400040200 :=
  nodePacked 46 0 false
    [(0xffcbbb9bfb9bfd0b, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.force 28 30 (.fork 25 17 19))))))]
    [2, 50] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_e0084000400000,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_70084000400000,
     True.intro⟩

public theorem win_2004600040_44400080200 : Winning 28 0x2004600040 0x44400080200 :=
  nodePacked 46 0 false
    [(0xffcfbb9bfb97fd0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 31 16 (.force 15 48 (.force 63 47 (.force 29 12 (.fork 30 18 28)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44410000001 : Winning 28 0x2004600040 0x44410000001 :=
  nodePacked 46 1 false
    [(0xffc7bb9beb9dff0e, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 15 48 (.force 30 18 (.force 60 45 (.force 14 62 (.force 12 13 (.fork 3 9 41))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_248004000400002,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_1048004000400002,
     True.intro⟩

public theorem win_2004600040_44410000200 : Winning 28 0x2004600040 0x44410000200 :=
  nodePacked 46 0 false
    [(0xffcfbb9beb9ffd0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 30 18 (.force 62 14 (.force 31 16 (.force 15 48 (.force 60 45 (.fork 63 47 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_44440000001 : Winning 28 0x2004600040 0x44440000001 :=
  nodePacked 46 1 false
    [(0xffc7bb9bbb9dff0e, .force 5 53 (.fork 7 4 52)),
    (0x20000000000030, .force 15 48 (.force 20 23 (.force 7 52 (.force 3 11 (.force 12 9 (.force 63 29 (.fork 31 16 47))))))),
    (0x80, .force 31 16 (.force 48 15 (.force 23 20 (.force 27 19 (.force 24 25 (.force 12 36 (.force 63 29 (.fork 3 9 43)))))))),
    (0x10000000000000, .force 15 48 (.force 5 53 (.force 7 4 (.force 3 11 (.force 12 9 (.force 63 29 (.fork 31 16 47)))))))]
    [17, 51] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_248004000400020,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00040_1048004000400020,
     True.intro⟩

public theorem win_2004600040_44480000200 : Winning 28 0x2004600040 0x44480000200 :=
  nodePacked 46 0 false
    [(0xffcfbb9b7b9ffd0f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 30 18 (.force 62 14 (.force 15 48 (.force 60 45 (.force 63 61 (.force 23 20 (.fork 3 41 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_45400000008 : Winning 28 0x2004600040 0x45400000008 :=
  nodePacked 46 0 false
    [(0xffcfbb8bfb9fff07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 20 23 (.force 16 31 (.force 28 24 (.force 18 30 (.fork 19 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_80040800018 : Winning 28 0x2004600040 0x80040800018 :=
  nodePacked 63 0 false
    [(0x7ffe77df3b1e7fa7, .force 31 16 (.fork 15 47 48)),
    (0x1800080018000, .force 54 38 (.force 53 5 (.fork 52 7 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_404000080028 : Winning 28 0x2004600040 0x404000080028 :=
  nodePacked 42 0 false
    [(0xbbf7bb97fb97bb93, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 31 16 (.force 47 32 (.fork 15 48 63)))]
    [35, 51] (by decide +kernel)
    ⟨transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6006300000_1040400007,
     transportedSparse sym175 (by decide +kernel) (by decide +kernel) win_6006300000_104040000b,
     True.intro⟩

public theorem win_2004600040_404000100028 : Winning 28 0x2004600040 0x404000100028 :=
  nodePacked 42 0 false
    [(0xbbffbb9ffb8fbb93, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 15 48 (.force 47 32 (.fork 31 16 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_404040004008 : Winning 28 0x2004600040 0x404040004008 :=
  nodePacked 62 0 false
    [(0xbfcfbb9bbb9fbf07, .force 5 53 (.fork 7 4 52)),
    (0x300004000000b0, .force 42 2 (.force 31 16 (.force 47 32 (.fork 63 0 15))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a00010_80000040004000e0,
     True.intro⟩

public theorem win_2004600040_404080000028 : Winning 28 0x2004600040 0x404080000028 :=
  nodePacked 51 0 false
    [(0xff66bb19730b7f17, .force 23 20 (.force 15 48 (.force 39 27 (.fork 7 52 55)))),
    (0x80, .force 15 48 (.force 27 39 (.force 25 24 (.force 13 49 (.force 29 17 (.force 45 61 (.fork 30 18 60))))))),
    (0x1000200048000, .force 7 52 (.force 23 20 (.force 55 39 (.force 63 59 (.force 42 0 (.force 10 58 (.fork 2 14 62))))))),
    (0x90008008900000, .force 18 30 (.force 48 15 (.force 50 49 (.force 34 2 (.force 0 17 (.force 32 16 (.fork 42 47 63)))))))]
    [34, 42] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_210000002040201,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004621000_210020002040001,
     True.intro⟩

public theorem win_2004600040_404400000018 : Winning 28 0x2004600040 0x404400000018 :=
  nodePacked 42 0 false
    [(0xbbffbb9bfb9fbba3, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 31 16 (.force 47 32 (.fork 15 48 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_404400000028 : Winning 28 0x2004600040 0x404400000028 :=
  nodePacked 42 0 false
    [(0xbbffbb9bfb9fbb93, .force 10 58 (.fork 2 14 62)),
    (0x4400000000004404, .force 31 16 (.force 47 32 (.fork 15 48 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000000028 : Winning 28 0x2004600040 0x444000000028 :=
  nodePacked 34 0 false
    [(0x3fffb39b2000bf97, .force 20 23 (.force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x4000000040064000, .force 48 15 (.force 20 23 (.force 16 31 (.force 0 32 (.force 60 40 (.fork 52 7 56)))))),
    (0x10000, .force 7 52 (.force 23 20 (.force 39 55 (.force 15 48 (.force 27 51 (.force 19 31 (.fork 25 24 28))))))),
    (0x800008001b980000, .force 18 30 (.force 50 2 (.force 48 15 (.force 51 49 (.force 0 17 (.fork 16 31 32)))))),
    (0x80000000, .force 18 30 (.force 50 2 (.force 48 15 (.force 51 49 (.force 0 17 (.force 16 32 (.force 20 23 (.force 60 40 (.fork 52 7 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000010200 : Winning 28 0x2004600040 0x444000010200 :=
  nodePacked 34 0 false
    [(0xffcfbb9bfb9efd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 18 30 (.force 2 50 (.force 48 15 (.force 3 33 (.force 20 23 (.force 60 41 (.fork 0 1 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000040200 : Winning 28 0x2004600040 0x444000040200 :=
  nodePacked 34 0 false
    [(0xffcfbb9bfb9bfd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 16 31 (.force 20 23 (.force 24 28 (.force 48 15 (.force 0 32 (.force 17 51 (.fork 25 27 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444000080200 : Winning 28 0x2004600040 0x444000080200 :=
  nodePacked 34 0 false
    [(0xffcfbb9bfb97fd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 18 30 (.force 2 50 (.force 16 31 (.force 48 15 (.force 3 33 (.fork 0 1 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444010000001 : Winning 28 0x2004600040 0x444010000001 :=
  nodePacked 34 1 false
    [(0xffcfbb9beb9fff0e, .force 7 52 (.fork 5 4 53)),
    (0x20000000000030, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45))))),
    (0x10000000000080, .force 18 30 (.force 50 2 (.force 48 15 (.force 3 33 (.force 51 49 (.force 19 35 (.fork 16 17 31)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444010000200 : Winning 28 0x2004600040 0x444010000200 :=
  nodePacked 34 0 false
    [(0xffcfbb9beb9ffd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 16 31 (.force 48 15 (.force 0 32 (.force 17 51 (.fork 18 19 30)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_444040000001 : Winning 28 0x2004600040 0x444040000001 :=
  nodePacked 34 1 false
    [(0xbfcfbb9bbb9fbf0e, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 16 31 (.force 20 23 (.force 15 48 (.force 28 24 (.force 19 25 (.force 18 17 (.force 2 50 (.force 14 10 (.force 12 13 (.force 60 44 (.fork 3 9 41)))))))))))]
    [14, 62] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620200_222020002000008,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620200_2220020002000008,
     True.intro⟩

public theorem win_2004600040_444080000200 : Winning 28 0x2004600040 0x444080000200 :=
  nodePacked 34 0 false
    [(0xffcfbb9b7b9ffd0f, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 18 30 (.force 50 2 (.force 48 15 (.force 3 33 (.force 51 49 (.force 19 35 (.fork 17 0 16)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_445000000008 : Winning 28 0x2004600040 0x445000000008 :=
  nodePacked 34 0 false
    [(0xffcfbb8bfb9fff07, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 18 30 (.force 16 31 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_804000008088 : Winning 28 0x2004600040 0x804000008088 :=
  nodePacked 11 0 false
    [(0xfff77f1f00026737, .force 31 16 (.force 23 20 (.force 19 27 (.force 28 25 (.fork 30 18 29))))),
    (0x80080399d1000, .force 5 53 (.force 41 56 (.force 1 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x42000000, .force 5 53 (.force 41 56 (.force 1 61 (.force 9 13 (.force 10 8 (.force 42 58 (.fork 2 14 62)))))))]
    [31] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600840_804080008088,
     True.intro⟩

public theorem win_2004600040_804080008001 : Winning 28 0x2004600040 0x804080008001 :=
  nodePacked 63 1 false
    [(0x7fcf7f9f7b9f7f0e, .force 5 53 (.fork 7 4 52)),
    (0x30000000000090, .force 23 20 (.force 18 30 (.force 3 43 (.force 33 48 (.fork 41 45 60)))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2006a01000_800000840e000,
     True.intro⟩

public theorem win_2004600040_4004000010028 : Winning 28 0x2004600040 0x4004000010028 :=
  nodePacked 42 0 false
    [(0xbbbbfb9ffb9ebb93, .force 2 62 (.fork 10 14 58)),
    (0x4440000000004404, .force 15 48 (.force 32 47 (.force 20 23 (.force 52 7 (.force 36 4 (.force 40 44 (.fork 0 60 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4004080000028 : Winning 28 0x2004600040 0x4004080000028 :=
  nodePacked 0 1 false
    [(0x7ffa7b9e7b9e7716, .force 48 15 (.force 32 16 (.fork 42 47 63))),
    (0x840100010880, .force 20 23 (.force 30 18 (.force 60 40 (.fork 15 45 48)))),
    (0x1000000008000, .force 42 63 (.force 47 32 (.force 2 62 (.fork 10 14 58)))),
    (0x8000000000000000, .force 7 52 (.force 18 30 (.force 23 20 (.force 39 55 (.force 15 48 (.force 51 27 (.force 17 34 (.force 19 16 (.fork 25 28 29)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_8001040020001 : Winning 28 0x2004600040 0x8001040020001 :=
  nodePacked 34 1 false
    [(0xffc7ffcbbb9dff0e, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 38 54 (.force 42 46 (.force 2 62 (.fork 14 10 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_8001440000001 : Winning 28 0x2004600040 0x8001440000001 :=
  nodePacked 17 1 false
    [(0xffc7ffcbbb9dff0e, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 16 31 (.force 19 18 (.fork 25 28 29)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_8004000001081 : Winning 28 0x2004600040 0x8004000001081 :=
  nodePacked 25 1 false
    [(0xff77ff1b6004ee2e, .force 20 23 (.force 16 31 (.fork 24 27 28))),
    (0x80008499990000, .force 17 29 (.force 49 13 (.force 1 33 (.force 53 5 (.fork 61 41 57)))))]
    [4, 8, 17] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600040_8004000001091,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600040_8004000001181,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2006600040_8004000021081,
     True.intro⟩

public theorem win_2004600040_8004000020081 : Winning 28 0x2004600040 0x8004000020081 :=
  nodePacked 34 1 false
    [(0xbbf0bb9bb999ab3a, .force 18 30 (.force 2 50 (.force 10 14 (.fork 42 58 62)))),
    (0x4406440000004404, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0x40000, .force 16 31 (.force 48 15 (.force 20 23 (.force 24 28 (.force 27 25 (.force 12 36 (.force 3 9 (.force 41 60 (.force 11 56 (.force 43 59 (.force 42 40 (.force 2 62 (.fork 10 14 58)))))))))))))]
    [12, 25, 30, 48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620200_8000002011048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620200_4002011048,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620200_20000002011048,
     moveForcesPacked 18 30 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620220_20000002019048),
     True.intro⟩

public theorem win_2004600040_8004000080408 : Winning 28 0x2004600040 0x8004000080408 :=
  nodePacked 35 0 false
    [(0xffc7ff97f997eb07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 20 23 (.force 60 40 (.fork 30 18 45)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000202001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_4202001011,
     True.intro⟩

public theorem win_2004600040_8004000084008 : Winning 28 0x2004600040 0x8004000084008 :=
  nodePacked 35 0 false
    [(0xffc7ff97f997af07, .force 7 52 (.fork 5 4 53)),
    (0x300000000000b0, .force 20 23 (.force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_a000002001011,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_2004002001011,
     True.intro⟩

public theorem win_2004600040_8004002000081 : Winning 28 0x2004600040 0x8004002000081 :=
  nodePacked 12 1 false
    [(0xfdf6fd99b9996d36, .force 3 9 (.force 18 30 (.fork 48 15 33))),
    (0x200020200040208, .force 16 31 (.force 20 23 (.force 24 28 (.fork 48 15 36)))),
    (0x1000040008000, .force 16 31 (.force 20 23 (.force 28 24 (.force 60 44 (.fork 3 9 41)))))]
    [17, 34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601040_8004002020081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601040_8004402000081,
     True.intro⟩

public theorem win_2004600040_8004200080008 : Winning 28 0x2004600040 0x8004200080008 :=
  nodePacked 35 0 false
    [(0xffc7ff95b993ef07, .force 18 30 (.force 7 52 (.fork 5 4 53))),
    (0x10000000000090, .force 18 30 (.force 15 48 (.force 31 16 (.force 63 47 (.force 5 53 (.fork 0 10 42)))))),
    (0x40040020, .force 48 15 (.force 16 31 (.force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.fork 32 0 42))))))),
    (0x20000000000000, .force 16 31 (.force 48 15 (.force 32 0 (.force 7 52 (.force 23 20 (.force 47 42 (.fork 39 43 55)))))))]
    [12, 25] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_8000002001411,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620100_4002001411,
     True.intro⟩

public theorem win_2004600040_8004400000081 : Winning 28 0x2004600040 0x8004400000081 :=
  nodePacked 17 1 false
    [(0xfff7bb9b3990ef3e, .force 18 30 (.fork 16 19 31)),
    (0xc00d1000, .force 25 29 (.force 49 13 (.force 1 33 (.force 61 41 (.fork 53 5 57)))))]
    [25, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620040_4002011208,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004620040_20002011208,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004620040_8404400000081,
     True.intro⟩

public theorem win_2004600040_1000400000000d : Winning 28 0x2004600040 0x1000400000000d :=
  nodePacked 1 4 false
    [(0x7feff79f2000ffb0, .force 20 23 (.force 16 31 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x80000800d99d0000, .force 5 53 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))),
    (0x20000, .force 23 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))),
    (0x2000000, .force 16 31 (.force 41 61 (.force 18 30 (.force 33 45 (.fork 17 19 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_1000400000000e : Winning 28 0x2004600040 0x1000400000000e :=
  nodePacked 0 4 false
    [(0xff0eff9ffb9f7b90, .force 5 53 (.fork 15 10 48)),
    (0xe1000000008420, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10004000000700 : Winning 28 0x2004600040 0x10004000000700 :=
  nodePacked 11 0 false
    [(0xeeeefd9ffb9f7037, .force 15 48 (.force 3 7 (.fork 41 56 60))),
    (0x1101020000008088, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10004000000b00 : Winning 28 0x2004600040 0x10004000000b00 :=
  nodePacked 10 0 false
    [(0xbbeffb9ffb9fb0bb, .force 2 14 (.fork 42 58 62)),
    (0x4400040000004004, .force 15 48 (.fork 5 0 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10004010008001 : Winning 28 0x2004600040 0x10004010008001 :=
  nodePacked 27 1 false
    [(0xffeeff9e62067b9e, .force 31 16 (.fork 23 19 20)),
    (0x1000180090400, .force 5 53 (.force 25 24 (.force 20 23 (.force 13 49 (.force 1 9 (.force 61 41 (.fork 29 17 45))))))),
    (0x900000, .force 5 53 (.force 16 31 (.force 25 24 (.force 13 49 (.force 1 9 (.force 29 17 (.fork 61 41 45)))))))]
    [5, 24] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600040_10004010008021,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200c600040_10004011008001,
     True.intro⟩

public theorem win_2004600040_10004080000408 : Winning 28 0x2004600040 0x10004080000408 :=
  nodePacked 60 0 false
    [(0xefeedf9d3b9b7bb7, .force 30 18 (.fork 15 45 48)),
    (0x1000000008000, .force 20 23 (.force 53 5 (.force 0 40 (.force 63 42 (.force 61 62 (.force 41 1 (.force 49 57 (.force 13 25 (.fork 45 29 33))))))))),
    (0x200240040000, .force 20 23 (.force 53 5 (.force 0 40 (.force 48 15 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10005000100008 : Winning 28 0x2004600040 0x10005000100008 :=
  nodePacked 4 0 false
    [(0xffcfff8ffb8fff07, .fork 5 7 53),
    (0x200000000000a0, .force 15 48 (.force 31 16 (.force 63 47 (.force 0 42 (.force 12 8 (.force 14 13 (.force 46 29 (.fork 30 18 62))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10005000100200 : Winning 28 0x2004600040 0x10005000100200 :=
  nodePacked 4 0 false
    [(0xffcfff8ffb8ffd0f, .fork 5 7 53),
    (0x200000000000a0, .force 16 31 (.force 18 30 (.force 48 15 (.force 0 32 (.force 3 33 (.force 1 2 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_10104800000008 : Winning 28 0x2004600040 0x10104800000008 :=
  nodePacked 41 0 false
    [(0x7fe7e5972000ffb7, .force 16 31 (.force 20 23 (.force 28 24 (.force 18 30 (.fork 19 17 25))))),
    (0x80000800d9950000, .force 1 61 (.force 5 53 (.force 13 9 (.force 49 25 (.fork 33 17 45))))),
    (0x2020000, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47)))))]
    [19, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6006200200_2120810001000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6006200200_1002120800001000,
     True.intro⟩

end TicTacToe.Qubic
