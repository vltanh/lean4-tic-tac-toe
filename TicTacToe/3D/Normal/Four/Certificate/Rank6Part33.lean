module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002e00400_400040004108020 : Winning 27 0x2002e00400 0x400040004108020 :=
  nodePacked 38 0 false
    [(0xfb6ffb0ff90f7b4f, .force 7 52 (.fork 39 36 55)),
    (0x90009000000090, .force 19 28 (.force 51 12 (.force 3 35 (.force 60 41 (.fork 54 6 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_1411000a : Winning 27 0x2003680000 0x1411000a :=
  nodePacked 0 2 false
    [(0xff07ff9fe886ee04, .force 5 53 (.force 7 52 (.force 4 6 (.force 12 8 (.fork 38 51 55))))),
    (0xf00000000001f0, .force 29 17 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 36 39 48))))),
    (0x8004000001000, .force 42 63 (.force 2 62 (.force 7 52 (.force 5 53 (.force 10 15 (.fork 6 4 14))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_14110028 : Winning 27 0x2003680000 0x14110028 :=
  nodePacked 38 0 false
    [(0xfff6ff0fe886efd7, .force 36 39 (.fork 12 48 51)),
    (0x8000000001000, .force 17 29 (.force 49 13 (.force 1 33 (.force 52 7 (.force 61 41 (.force 53 57 (.fork 54 6 55))))))),
    (0x1009000000000, .force 4 55 (.force 29 17 (.force 12 51 (.force 0 8 (.fork 63 42 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_14112008 : Winning 27 0x2003680000 0x14112008 :=
  nodePacked 38 0 false
    [(0xfff6ff0fe886cff7, .force 36 39 (.fork 12 48 51)),
    (0x9009000001000, .force 4 55 (.force 5 53 (.fork 6 7 54)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_34110008 : Winning 27 0x2003680000 0x34110008 :=
  nodePacked 63 0 false
    [(0x7707ff9f08866707, .force 53 5 (.force 52 7 (.force 55 54 (.force 51 59 (.fork 38 4 12))))),
    (0x8d80040000018d0, .force 53 5 (.force 49 13 (.force 61 57 (.force 42 0 (.fork 62 2 60))))),
    (0x20000000008020, .force 49 13 (.force 42 0 (.force 59 8 (.force 51 55 (.force 48 50 (.fork 12 36 38))))))]
    [30, 31] (by decide +kernel)
    ⟨transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_201a600001_10000000848e0000,
     transportedSparse sym4 (by decide +kernel) (by decide +kernel) win_201a600001_10000000848b0000,
     True.intro⟩

public theorem win_2003680000_2000014110008 : Winning 27 0x2003680000 0x2000014110008 :=
  nodePacked 38 0 false
    [(0xfff4ff0fe886eff7, .force 36 39 (.fork 12 48 51)),
    (0x9009000001000, .force 4 55 (.force 6 54 (.fork 5 7 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_20000014110008 : Winning 27 0x2003680000 0x20000014110008 :=
  nodePacked 12 0 false
    [(0xffd6ff0fe886eff7, .force 38 51 (.fork 36 39 48)),
    (0x1009000000000, .force 29 17 (.force 63 46 (.force 0 42 (.force 38 51 (.fork 4 8 55))))),
    (0x8004000000000, .force 17 29 (.force 52 7 (.force 48 36 (.force 56 60 (.force 8 40 (.force 0 4 (.fork 42 59 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2003680000_2000000014110008 : Winning 27 0x2003680000 0x2000000014110008 :=
  nodePacked 38 0 false
    [(0xdff6ff0fe886eff7, .force 36 39 (.fork 12 48 51)),
    (0x9009000001000, .force 4 55 (.force 6 54 (.fork 5 7 53)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400001b_80024800200004 : Winning 27 0x200400001b 0x80024800200004 :=
  nodePacked 44 5 false
    [(0xce0, .force 12 8 (.force 48 15 (.force 32 16 (.fork 36 24 40)))),
    (0xff7eed97fbdf7300, .force 15 48 (.force 7 11 (.fork 5 6 10))),
    (0x1000000008000, .force 12 8 (.force 6 9 (.force 7 5 (.force 52 22 (.force 20 36 (.fork 60 28 40))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400001b_80124000200004 : Winning 27 0x200400001b 0x80124000200004 :=
  nodePacked 35 5 false
    [(0x7000e010f3d07fe0, .force 48 15 (.force 32 16 (.fork 33 18 34))),
    (0x8f7e0d87080f0000, .force 15 48 (.force 7 11 (.fork 5 10 6))),
    (0x8000, .force 12 8 (.force 9 6 (.force 13 5 (.force 49 25 (.force 17 33 (.fork 51 19 34)))))),
    (0x1000000000000, .force 51 19 (.force 17 34 (.force 49 33 (.force 13 25 (.force 9 5 (.fork 12 8 6))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400001b_81024000200004 : Winning 27 0x200400001b 0x81024000200004 :=
  nodePacked 15 5 false
    [(0x60, .force 7 11 (.force 12 8 (.force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45))))))))),
    (0x880, .force 5 10 (.force 9 13 (.fork 12 6 8))),
    (0xff7eed97fbdf7300, .force 7 11 (.fork 5 6 10)),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200400801b_81024800200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200400801b_81124000200004,
     True.intro⟩

public theorem win_200400002b_1024800000804 : Winning 27 0x200400002b 0x1024800000804 :=
  nodePacked 44 4 false
    [(0x7bdee997fbdf73d0, .force 10 15 (.force 42 58 (.fork 21 53 63))),
    (0x400000000000400, .force 9 13 (.force 6 12 (.force 7 4 (.force 22 52 (.force 21 53 (.force 63 42 (.fork 23 20 43))))))),
    (0x40000008000, .force 9 13 (.force 12 6 (.force 4 8 (.force 28 60 (.force 21 53 (.force 16 31 (.force 20 24 (.force 22 23 (.fork 52 7 36))))))))),
    (0x8020000000200000, .force 10 15 (.force 9 13 (.force 12 6 (.force 60 28 (.force 40 20 (.force 32 36 (.fork 42 47 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400002b_1124000000804 : Winning 27 0x200400002b 0x1124000000804 :=
  nodePacked 35 4 false
    [(0x7bdee997fbdf73d0, .force 21 53 (.force 10 15 (.fork 42 58 63))),
    (0x8420000000208400, .force 51 19 (.force 17 34 (.force 49 33 (.fork 13 9 25)))),
    (0x40000000000, .force 51 19 (.force 13 9 (.force 25 49 (.force 27 24 (.fork 15 10 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000069_60000404404 : Winning 27 0x2004000069 0x60000404404 :=
  nodePacked 62 1 false
    [(0xbffff0dffbbfa802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 21 53 (.force 16 31 (.fork 48 15 32)))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100040220a002_880a000200020001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100040220a002_808a000200020001,
     True.intro⟩

public theorem win_2004000069_70000004404 : Winning 27 0x2004000069 0x70000004404 :=
  nodePacked 43 1 false
    [(0xbffff0dffbbfa802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 21 53 (.force 16 31 (.fork 48 15 32)))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004800609_20000702022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004800609_2000000000702022,
     True.intro⟩

public theorem win_2004000069_e0000004404 : Winning 27 0x2004000069 0xe0000004404 :=
  nodePacked 40 1 false
    [(0xbffff0dffbbfa802, .force 4 7 (.fork 12 8 9)),
    (0x1390, .force 21 53 (.force 16 31 (.fork 48 15 32)))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021441_40222000b0,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021441_800000222000b0,
     True.intro⟩

public theorem win_2004000069_1060000400404 : Winning 27 0x2004000069 0x1060000400404 :=
  nodePacked 62 1 false
    [(0xbffef0dffbbfe802, .force 4 7 (.fork 12 8 9)),
    (0x190, .force 21 53 (.force 16 31 (.force 9 12 (.force 13 1 (.force 25 49 (.force 17 29 (.force 19 18 (.fork 51 34 35)))))))),
    (0x200, .force 4 7 (.force 21 53 (.force 38 55 (.force 14 50 (.force 30 46 (.force 31 16 (.force 29 28 (.force 25 17 (.fork 12 8 51))))))))),
    (0x1000, .force 7 4 (.force 21 53 (.force 31 16 (.force 15 11 (.force 63 47 (.force 60 61 (.force 40 20 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100040220a002_880a000004020001,
     transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_100040220a002_808a000004020001,
     True.intro⟩

public theorem win_2004000069_1070000400400 : Winning 27 0x2004000069 0x1070000400400 :=
  nodePacked 43 1 false
    [(0x1202, .force 7 4 (.force 21 53 (.force 63 23 (.force 31 16 (.fork 15 11 47))))),
    (0xbffef0cffabfc990, .force 9 12 (.fork 1 2 13)),
    (0x4000001001002000, .force 2 1 (.force 4 7 (.fork 12 8 9)))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004800609_1020000700022,
     True.intro⟩

public theorem win_2004000069_10e0000400400 : Winning 27 0x2004000069 0x10e0000400400 :=
  nodePacked 40 1 false
    [(0xbffef0dffbbfe802, .force 4 7 (.fork 12 8 9)),
    (0x190, .force 9 12 (.fork 1 2 13)),
    (0x4000000000001200, .force 2 1 (.force 4 7 (.force 20 60 (.force 21 53 (.force 38 55 (.fork 36 39 52))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021441_1004022200030,
     True.intro⟩

public theorem win_2004000069_4000060000004404 : Winning 27 0x2004000069 0x4000060000004404 :=
  nodePacked 22 1 false
    [(0xbfebf0dbbbbbbb02, .force 30 18 (.fork 7 4 52)),
    (0x14000400040090, .force 21 53 (.force 16 31 (.fork 48 15 32)))]
    [30, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004260009_2022060200000002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004260009_20020e0200000002,
     transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004260009_2002070200000002,
     True.intro⟩

public theorem win_2004000129_60002001600 : Winning 27 0x2004000129 0x60002001600 :=
  nodePacked 57 1 false
    [(0xfdd6f09e79de68d6, .force 21 53 (.force 16 31 (.fork 48 15 32))),
    (0x8000, .force 2 1 (.force 21 53 (.force 16 31 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))))),
    (0x20000180210000, .force 15 48 (.force 7 11 (.force 6 4 (.force 22 52 (.force 30 18 (.force 60 45 (.fork 54 38 51))))))),
    (0x1000000000000, .force 1 2 (.force 53 21 (.force 49 61 (.force 17 33 (.force 51 34 (.force 54 60 (.force 52 55 (.force 22 7 (.force 18 30 (.fork 19 16 35))))))))))]
    [38, 40, 43, 51] (by decide +kernel)
    ⟨transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2224080009_8004002660000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2224080009_8000002e60000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2224080009_8000002760000,
     transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_2224080009_8000002661000,
     True.intro⟩

public theorem win_2004000129_70000001600 : Winning 27 0x2004000129 0x70000001600 :=
  nodePacked 43 1 false
    [(0xfddef0de79de68d6, .force 21 53 (.force 16 31 (.fork 48 15 32))),
    (0x80008000, .force 23 63 (.force 21 53 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))),
    (0x20000100210000, .force 63 23 (.force 15 48 (.force 11 7 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x1000000000000, .force 21 53 (.force 31 16 (.force 63 23 (.force 15 47 (.force 7 11 (.force 4 6 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004800419_4000701060,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2004800419_40000000701060,
     True.intro⟩

public theorem win_2004000129_e0000001600 : Winning 27 0x2004000129 0xe0000001600 :=
  nodePacked 40 1 false
    [(0xfddef0de79de68d6, .force 21 53 (.force 16 31 (.fork 48 15 32))),
    (0x1000000008000, .force 24 56 (.force 21 53 (.force 16 31 (.fork 20 28 60)))),
    (0x20000180210000, .force 48 15 (.force 56 24 (.fork 60 20 52)))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021403_20022200228,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021403_200000022200228,
     True.intro⟩

public theorem win_2004000129_1060000001600 : Winning 27 0x2004000129 0x1060000001600 :=
  nodePacked 25 1 false
    [(0x400200122042e046, .force 24 27 (.force 40 56 (.force 21 53 (.force 16 31 (.fork 20 28 60))))),
    (0xbfdcf0cdd89d0890, .force 1 2 (.force 49 13 (.force 17 33 (.fork 21 29 53)))),
    (0x20000000000000, .force 1 2 (.force 49 13 (.force 17 33 (.force 21 29 (.force 16 31 (.force 19 18 (.fork 51 34 35)))))))]
    [21, 24, 40, 43] (by decide +kernel)
    ⟨moveForcesPacked 24 27 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 40 56 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym39 (by decide +kernel) (by decide +kernel) win_220e880009_8020081668000)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004401025_1044000040448,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004401025_1044400000448,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004401025_1444000000448,
     True.intro⟩

public theorem win_2004000129_200060000001600 : Winning 27 0x2004000129 0x200060000001600 :=
  nodePacked 25 1 false
    [(0xfddef0de79de08d6, .force 48 15 (.force 16 32 (.fork 21 31 53))),
    (0x100000000e000, .force 24 27 (.force 40 56 (.force 21 53 (.force 16 31 (.fork 20 28 60))))),
    (0x20000180210000, .force 1 2 (.force 49 13 (.force 33 17 (.fork 48 15 18))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004401025_40044400000448,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004401025_40444000000448,
     True.intro⟩

public theorem win_2004000229_70000002c00 : Winning 27 0x2004000229 0x70000002c00 :=
  nodePacked 43 1 false
    [(0xffdef0de7bde51d6, .force 21 53 (.force 16 31 (.fork 48 15 32))),
    (0x8000, .force 21 53 (.force 23 63 (.force 22 20 (.force 7 52 (.fork 6 4 12))))),
    (0x20000180210000, .force 6 12 (.force 7 4 (.force 22 52 (.force 18 30 (.fork 48 15 33))))),
    (0x1000000000000, .force 6 12 (.force 7 4 (.force 22 52 (.force 21 53 (.fork 23 20 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004000229_e0000002c00 : Winning 27 0x2004000229 0xe0000002c00 :=
  nodePacked 40 1 false
    [(0xf7def0de73de51d6, .force 21 53 (.force 16 31 (.fork 48 15 32))),
    (0x1000000008000, .force 12 6 (.force 8 4 (.force 24 56 (.force 21 53 (.force 16 31 (.fork 20 28 60)))))),
    (0x20000180210000, .force 12 6 (.force 8 4 (.force 24 56 (.fork 48 15 36))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021601_200022202820,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004021601_2000000022202820,
     True.intro⟩

public theorem win_2004001481_2220070 : Winning 27 0x2004001481 0x2220070 :=
  nodePacked 29 1 false
    [(0x7b5ebb9fd9dd6b0e, .force 48 15 (.force 63 46 (.fork 58 42 53))),
    (0x1000000008000, .force 22 52 (.force 30 18 (.force 46 63 (.force 62 14 (.fork 42 2 58))))),
    (0x8420440000000000, .force 15 48 (.force 13 14 (.force 11 3 (.force 41 56 (.fork 45 33 61)))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004802409_20000700222,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004802409_2000000000700222,
     True.intro⟩

public theorem win_2004001481_22200070 : Winning 27 0x2004001481 0x22200070 :=
  nodePacked 17 1 false
    [(0xfb7e7b9ed9dc6b0e, .force 42 58 (.force 32 47 (.fork 48 15 16))),
    (0x1000100018000, .force 34 51 (.force 22 52 (.force 42 58 (.force 2 62 (.fork 18 30 50))))),
    (0x400840000000000, .force 48 15 (.force 16 32 (.force 18 19 (.fork 22 30 52))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021481_4022200070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021481_80000022200070,
     True.intro⟩

public theorem win_2004001481_4002200070 : Winning 27 0x2004001481 0x4002200070 :=
  nodePacked 55 1 false
    [(0xfb3e7b9ed99c6b0e, .force 48 15 (.force 32 16 (.fork 42 47 58))),
    (0x8000, .force 22 52 (.force 23 39 (.force 42 58 (.force 2 62 (.force 3 1 (.force 41 60 (.fork 43 40 63))))))),
    (0x440840100010000, .force 22 52 (.force 30 18 (.force 15 48 (.force 3 11 (.fork 60 41 45))))),
    (0x1000000000000, .force 23 39 (.force 22 52 (.force 42 58 (.force 2 62 (.force 3 1 (.force 11 15 (.fork 41 56 60)))))))]
    [17, 22, 29] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000482248000_80000000b1011,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000482248000_80000000b1009,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000482248000_80000000b1101,
     True.intro⟩

public theorem win_2004001481_80000002200070 : Winning 27 0x2004001481 0x80000002200070 :=
  nodePacked 38 1 false
    [(0xff7eff0fd8dd6b0e, .force 36 39 (.fork 48 15 24)),
    (0x1009001008000, .force 14 50 (.force 42 58 (.force 46 34 (.force 62 30 (.fork 22 2 52)))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004404029_4000070000000444,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004404029_40000e0000000444,
     True.intro⟩

public theorem win_200400800b_1024000200014 : Winning 27 0x200400800b 0x1024000200014 :=
  nodePacked 55 5 false
    [(0x420, .force 7 11 (.force 22 52 (.force 18 30 (.force 39 23 (.force 51 27 (.force 17 34 (.fork 19 16 35))))))),
    (0x7b5e61167b5f7340, .force 7 11 (.force 23 39 (.force 10 5 (.force 42 58 (.force 47 32 (.fork 63 31 43)))))),
    (0x80, .force 5 10 (.force 13 9 (.force 25 49 (.force 27 24 (.force 51 39 (.force 63 59 (.force 23 43 (.fork 19 31 35)))))))),
    (0x800, .force 10 5 (.force 42 58 (.force 47 32 (.force 63 31 (.force 51 59 (.force 39 27 (.fork 43 23 35))))))),
    (0x800000, .force 11 7 (.force 5 10 (.force 13 9 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 59 43 63))))))),
    (0x84208c0180000000, .force 5 10 (.force 7 11 (.force 39 23 (.force 27 51 (.force 25 24 (.fork 13 9 49)))))),
    (0x8000000000, .force 10 5 (.force 42 58 (.force 47 32 (.force 63 31 (.force 59 51 (.force 43 23 (.fork 11 7 27)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404708000_1048002000820001,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000404708000_1208002000820001,
     True.intro⟩

public theorem win_200400800b_1024000200404 : Winning 27 0x200400800b 0x1024000200404 :=
  nodePacked 13 4 false
    [(0x220, .force 11 7 (.force 25 49 (.force 27 24 (.force 43 59 (.force 23 63 (.force 19 31 (.fork 51 35 39))))))),
    (0x40, .force 14 12 (.force 9 5 (.force 7 11 (.force 22 52 (.force 18 30 (.force 25 49 (.force 19 28 (.force 17 16 (.fork 51 34 35))))))))),
    (0xff7eed97fbdf0980, .force 9 5 (.fork 12 6 14)),
    (0x1000, .force 25 49 (.force 7 11 (.force 22 52 (.force 18 30 (.force 19 28 (.force 17 16 (.fork 51 34 35)))))))]
    [4, 14, 35, 44, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004009091_1024000200502,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004009091_1024000200d00,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004009091_1124000200500,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004009091_1024800200500,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004009091_2001024000200500,
     True.intro⟩

public theorem win_200400800b_1024000200804 : Winning 27 0x200400800b 0x1024000200804 :=
  nodePacked 35 4 false
    [(0x84208c0180800420, .force 51 19 (.force 27 39 (.force 25 24 (.force 49 13 (.fork 17 33 34))))),
    (0x7b5e71167b5f73c0, .force 10 5 (.force 42 58 (.force 47 32 (.force 43 39 (.fork 63 23 31))))),
    (0x8000000000, .force 10 5 (.force 42 58 (.force 32 47 (.force 34 33 (.fork 51 17 19)))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408800d_1040002400182,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408800d_801040002400082,
     True.intro⟩

public theorem win_200400800b_1024800200004 : Winning 27 0x200400800b 0x1024800200004 :=
  nodePacked 44 4 false
    [(0x420, .force 7 11 (.force 22 52 (.force 30 18 (.force 60 45 (.force 20 40 (.force 28 12 (.force 25 19 (.fork 24 16 27)))))))),
    (0x7240, .force 10 5 (.force 7 11 (.force 42 58 (.force 47 32 (.force 45 46 (.force 22 52 (.fork 30 18 60))))))),
    (0x880, .force 10 5 (.force 42 58 (.force 32 47 (.force 40 36 (.force 60 20 (.force 12 28 (.force 13 14 (.force 25 49 (.fork 8 4 59))))))))),
    (0xff7eed97fbdf0100, .force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004089101_1040012400014,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_2004089101_4001040012400010,
     True.intro⟩

public theorem win_200400800b_1124000200004 : Winning 27 0x200400800b 0x1124000200004 :=
  nodePacked 35 4 false
    [(0x7ee0, .force 51 19 (.force 34 17 (.force 32 33 (.force 39 27 (.fork 47 42 43))))),
    (0xff7eed97fbdf0100, .force 5 10 (.force 9 13 (.force 7 11 (.fork 6 4 12))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408800d_1040012400102,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200408800d_801040012400002,
     True.intro⟩

public theorem win_200400800b_81024000200004 : Winning 27 0x200400800b 0x81024000200004 :=
  nodePacked 4 5 false
    [(0x60, .force 7 11 (.force 12 8 (.force 14 13 (.force 22 52 (.force 30 18 (.force 46 62 (.force 29 63 (.force 28 31 (.fork 60 44 45))))))))),
    (0x880, .force 5 10 (.force 9 13 (.fork 12 6 8))),
    (0xff7eed97fbdf7300, .force 7 11 (.fork 5 6 10)),
    (0x400, .force 7 11 (.force 6 5 (.fork 12 8 9)))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200400801b_81024800200004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200400801b_81124000200004,
     True.intro⟩

public theorem win_2004008023_1220000200c00 : Winning 27 0x2004008023 0x1220000200c00 :=
  nodePacked 25 2 false
    [(0xfffcdddff9df50dc, .fork 13 9 49),
    (0x2000000000100, .force 9 13 (.force 3 2 (.force 27 24 (.force 51 39 (.fork 12 6 38))))),
    (0x2000, .force 3 2 (.force 27 24 (.force 51 39 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 22 28 30)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2004408031_100c000204440,
     True.intro⟩

public theorem win_200400808a_2001020000200801 : Winning 27 0x200400808a 0x2001020000200801 :=
  nodePacked 63 2 false
    [(0x5f76705673567774, .force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))),
    (0x800880080000, .force 23 43 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 51 25 27)))))),
    (0x880d8008800000, .force 31 47 (.force 22 52 (.force 30 18 (.force 29 28 (.force 12 46 (.force 9 6 (.fork 13 5 14)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2004089808_b000012400080,
     transportedSparse sym166 (by decide +kernel) (by decide +kernel) win_2004089808_d000012400080,
     True.intro⟩

public theorem win_2004008228_1020001401800 : Winning 27 0x2004008228 0x1020001401800 :=
  nodePacked 36 0 false
    [(0x401, .force 13 1 (.force 39 38 (.force 25 49 (.force 21 53 (.force 16 31 (.force 17 29 (.force 19 18 (.fork 51 27 35)))))))),
    (0x2006, .force 0 10 (.force 21 53 (.force 31 16 (.fork 63 42 47)))),
    (0xfffefdcffabf41d0, .force 0 10 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008228_1021000401800 : Winning 27 0x2004008228 0x1021000401800 :=
  nodePacked 24 0 false
    [(0xf7fcf5cff0bf45d5, .force 25 27 (.fork 13 1 49)),
    (0x80208000a002002, .force 0 10 (.force 21 53 (.force 31 16 (.fork 63 42 47))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008228_20010040004000c0 : Winning 27 0x2004008228 0x20010040004000c0 :=
  nodePacked 54 0 false
    [(0x401, .force 13 1 (.force 25 49 (.force 27 24 (.force 51 39 (.fork 57 41 60))))),
    (0x6006, .force 21 53 (.force 31 16 (.force 63 47 (.fork 0 10 42)))),
    (0xdfbeff9ffbbf1910, .force 0 10 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008288_201020000000860 : Winning 27 0x2004008288 0x201020000000860 :=
  nodePacked 51 0 false
    [(0x7d76755773777517, .force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))),
    (0x8080880880880000, .force 27 39 (.force 25 24 (.force 13 49 (.fork 12 14 38)))),
    (0x8008000000, .force 19 35 (.force 22 52 (.force 25 28 (.force 13 49 (.fork 12 14 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004008488_111000000200820 : Winning 27 0x2004008488 0x111000000200820 :=
  nodePacked 60 0 false
    [(0xeeeedddfbb9b7357, .force 30 45 (.fork 22 18 41)),
    (0x220040440000, .force 42 58 (.force 47 32 (.force 63 31 (.force 23 43 (.force 39 55 (.force 38 36 (.force 14 50 (.force 12 13 (.fork 6 2 9)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040090c0_1004000402810 : Winning 27 0x20040090c0 0x1004000402810 :=
  nodePacked 21 0 false
    [(0x7f700b1a4000472e, .force 31 16 (.force 63 47 (.force 29 46 (.force 25 17 (.force 27 24 (.force 39 51 (.fork 23 19 55))))))),
    (0x88008108890000, .force 5 53 (.force 0 10 (.force 63 42 (.force 46 29 (.force 47 31 (.force 45 44 (.force 41 33 (.force 1 61 (.fork 3 2 9))))))))),
    (0x6740433160000, .force 3 9 (.force 5 53 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51)))))))]
    [0, 31, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042090c0_1004000402811,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042090c0_1004080402810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042090c0_1804000402810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20042090c0_8001004000402810,
     True.intro⟩

public theorem win_20040090c0_1004000404810 : Winning 27 0x20040090c0 0x1004000404810 :=
  nodePacked 63 0 false
    [(0x400040100010021, .force 31 47 (.force 3 9 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x7b7e7b9e7b9e230e, .force 47 31 (.force 42 32 (.force 10 58 (.fork 0 5 21)))),
    (0x400, .force 29 46 (.force 31 47 (.force 30 28 (.force 45 60 (.force 61 13 (.force 21 16 (.fork 41 1 33)))))))]
    [21, 31, 47, 55] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800002680080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800000682080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800000684080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800010680080,
     True.intro⟩

public theorem win_20040090c0_1004000600810 : Winning 27 0x20040090c0 0x1004000600810 :=
  nodePacked 55 0 false
    [(0xff70ff1ff00f072f, .force 13 14 (.force 25 49 (.force 27 24 (.fork 39 23 51)))),
    (0xe000003102000, .force 23 39 (.force 3 9 (.force 63 43 (.force 47 31 (.force 42 32 (.force 10 58 (.force 2 14 (.fork 0 1 5)))))))),
    (0x4000, .force 23 39 (.force 3 9 (.force 63 43 (.force 46 29 (.force 47 31 (.force 45 44 (.force 30 60 (.force 42 32 (.force 10 58 (.force 59 51 (.force 25 8 (.force 0 5 (.force 49 13 (.force 1 2 (.fork 33 17 41))))))))))))))),
    (0x8008000000, .force 14 13 (.force 10 2 (.force 42 58 (.force 47 32 (.force 63 31 (.force 46 29 (.force 30 62 (.fork 45 44 60))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2094808008_1800022680000,
     True.intro⟩

public theorem win_20040090c0_1004000604800 : Winning 27 0x20040090c0 0x1004000604800 :=
  nodePacked 63 0 false
    [(0x400040100010021, .force 31 47 (.force 3 9 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x7b7e7b9e7b0e230e, .force 47 31 (.force 42 32 (.force 10 58 (.fork 5 0 4)))),
    (0x80000000000400, .force 4 5 (.force 46 29 (.force 47 31 (.force 44 45 (.force 9 3 (.force 32 42 (.force 40 36 (.force 0 8 (.fork 60 20 28))))))))),
    (0x800000000000, .force 29 46 (.force 4 5 (.force 3 9 (.force 23 43 (.force 39 55 (.force 27 51 (.force 31 19 (.force 30 28 (.force 25 24 (.force 45 60 (.fork 13 49 61)))))))))))]
    [4, 20, 23, 31] (by decide +kernel)
    ⟨transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800002680080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800002620080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800022600080,
     transportedSparse sym107 (by decide +kernel) (by decide +kernel) win_2084809008_1800002602080,
     True.intro⟩

public theorem win_20040090c0_1024800000420 : Winning 27 0x20040090c0 0x1024800000420 :=
  nodePacked 44 0 false
    [(0xfffeed97fbff6117, .fork 3 9 11),
    (0xa08, .force 22 52 (.force 60 28 (.fork 30 18 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040090c0_1124000000420 : Winning 27 0x20040090c0 0x1124000000420 :=
  nodePacked 35 0 false
    [(0xfffeed97fbff6117, .fork 3 9 11),
    (0xa08, .force 13 14 (.force 25 49 (.force 27 24 (.force 22 52 (.force 19 28 (.force 23 31 (.fork 39 51 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040090c0_81004000400810 : Winning 27 0x20040090c0 0x81004000400810 :=
  nodePacked 21 0 false
    [(0x8070840180010421, .force 9 3 (.force 13 14 (.force 25 49 (.force 24 27 (.force 29 17 (.force 41 57 (.fork 61 1 45))))))),
    (0x7f0e7b9e7b9e630e, .force 31 16 (.force 63 47 (.force 5 53 (.fork 0 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400a0a0_81000000410801 : Winning 27 0x200400a0a0 0x81000000410801 :=
  nodePacked 32 1 false
    [(0x25e, .force 25 49 (.force 27 24 (.force 12 14 (.fork 51 38 39)))),
    (0xff7effdefbbe0500, .force 9 1 (.force 12 14 (.fork 6 3 4))),
    (0x5000, .force 1 9 (.force 21 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200400a0a0_81000100400801 : Winning 27 0x200400a0a0 0x81000100400801 :=
  nodePacked 16 1 false
    [(0xff5effde7b9e575e, .fork 21 31 53),
    (0x20000080200000, .force 9 1 (.force 12 14 (.fork 6 3 4)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004021401_22200070 : Winning 27 0x2004021401 0x22200070 :=
  nodePacked 7 1 false
    [(0xfb7e7b9ed9dc6b0e, .force 42 58 (.force 32 47 (.fork 48 15 16))),
    (0x1000100018000, .force 34 51 (.force 22 52 (.force 42 58 (.force 2 62 (.fork 18 30 50))))),
    (0x400840000000000, .force 48 15 (.force 16 32 (.force 18 19 (.fork 22 30 52))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021481_4022200070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021481_80000022200070,
     True.intro⟩

public theorem win_2004021401_222000b0 : Winning 27 0x2004021401 0x222000b0 :=
  nodePacked 6 1 false
    [(0x420e, .force 42 58 (.force 32 47 (.fork 48 15 16))),
    (0xff7fff9fd9dda900, .force 2 14 (.fork 3 1 9))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021441_40222000b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004021441_800000222000b0,
     True.intro⟩

public theorem win_2004021401_4022200030 : Winning 27 0x2004021401 0x4022200030 :=
  nodePacked 55 1 false
    [(0xfb7e7b9ed9dc6b0e, .force 48 15 (.force 32 16 (.fork 42 47 58))),
    (0x8000, .force 34 51 (.force 42 58 (.force 32 47 (.force 33 35 (.force 1 49 (.force 3 2 (.fork 48 16 18))))))),
    (0x800100010000, .force 48 15 (.force 51 34 (.force 63 59 (.fork 58 42 53)))),
    (0x400040000000000, .force 34 51 (.force 48 15 (.force 16 32 (.force 18 19 (.force 22 30 (.force 3 33 (.fork 2 1 50))))))),
    (0x1000000000000, .force 34 51 (.force 42 58 (.force 32 47 (.force 33 35 (.force 41 45 (.force 11 56 (.force 9 8 (.force 3 6 (.force 7 15 (.fork 22 52 60))))))))))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000482208010_80000000b1101,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1000482208010_8000000071101,
     True.intro⟩

public theorem win_2004021401_80000022200030 : Winning 27 0x2004021401 0x80000022200030 :=
  nodePacked 38 1 false
    [(0xff7eff0fd8dd6b0e, .force 48 15 (.fork 36 24 39)),
    (0x1009001008000, .force 42 58 (.fork 34 46 51))]
    [6, 7] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2406001021_800444000000700,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_2406001021_800444000000d00,
     True.intro⟩

public theorem win_2004048c00_1028200400008 : Winning 27 0x2004048c00 0x1028200400008 :=
  nodePacked 60 0 false
    [(0x21, .force 8 9 (.force 45 30 (.force 42 58 (.force 25 59 (.force 13 49 (.force 12 14 (.force 44 28 (.fork 47 32 46)))))))),
    (0x6bde79507b9b73d6, .force 0 5 (.force 42 58 (.force 47 32 (.fork 63 21 31)))),
    (0x8420840d80200000, .force 8 9 (.force 0 5 (.force 12 4 (.force 13 14 (.force 25 49 (.force 24 27 (.fork 40 20 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004081101_1240a010 : Winning 27 0x2004081101 0x1240a010 :=
  nodePacked 3 1 false
    [(0x400e000e00060006, .force 9 6 (.force 10 11 (.force 42 58 (.force 32 47 (.force 16 48 (.fork 21 31 63)))))),
    (0xbff0fbd1e9b04ee0, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x1040000010000, .force 2 1 (.force 51 35 (.force 34 17 (.force 50 18 (.force 14 38 (.fork 6 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004081101_40012400014 : Winning 27 0x2004081101 0x40012400014 :=
  nodePacked 62 1 false
    [(0x88e0adf09960a8a, .force 15 48 (.force 5 10 (.force 21 53 (.force 14 13 (.force 46 30 (.force 63 29 (.fork 31 16 47))))))),
    (0xb770f100e0202460, .force 48 15 (.force 36 24 (.force 38 39 (.force 16 32 (.force 17 18 (.force 51 34 (.fork 50 14 49))))))),
    (0x4000, .force 48 15 (.force 24 36 (.force 56 40 (.force 41 11 (.force 33 45 (.force 3 18 (.force 6 9 (.force 51 35 (.force 50 49 (.force 54 58 (.fork 60 52 57))))))))))),
    (0x10000, .force 15 48 (.force 10 5 (.force 11 9 (.force 41 56 (.force 45 33 (.force 60 30 (.force 20 40 (.force 63 61 (.force 31 47 (.force 23 27 (.fork 3 7 43)))))))))))]
    [15, 48] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_1080022208040_8000000004821208,
     transportedSparse sym182 (by decide +kernel) (by decide +kernel) win_1080022208040_8000000004821208,
     True.intro⟩

public theorem win_2004081101_40012408010 : Winning 27 0x2004081101 0x40012408010 :=
  nodePacked 48 1 false
    [(0xbff0fb0ae0b02eea, .force 16 32 (.force 17 18 (.force 36 24 (.force 38 39 (.force 50 14 (.fork 51 34 49)))))),
    (0xe00c408004000, .force 24 36 (.force 16 32 (.force 18 17 (.force 33 3 (.force 41 45 (.fork 56 11 40)))))),
    (0x10000, .force 24 36 (.force 56 40 (.force 41 11 (.force 33 45 (.force 3 18 (.force 51 35 (.force 17 34 (.fork 1 2 49)))))))),
    (0x20000, .force 32 16 (.force 24 36 (.force 56 40 (.force 41 11 (.force 33 45 (.force 3 18 (.fork 35 34 51))))))),
    (0x40000, .force 36 24 (.force 38 39 (.force 50 14 (.force 51 49 (.force 35 3 (.force 34 17 (.fork 32 16 33))))))),
    (0x1001000000, .force 16 32 (.force 21 31 (.force 5 53 (.force 18 17 (.force 3 33 (.force 9 6 (.fork 1 2 13))))))),
    (0x100000000, .force 36 24 (.force 38 39 (.force 50 14 (.force 51 49 (.force 3 35 (.force 18 33 (.fork 34 2 17)))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000404708000_1048002000820001,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_1000404708000_1208002000820001,
     True.intro⟩

public theorem win_2004081101_1000012402010 : Winning 27 0x2004081101 0x1000012402010 :=
  nodePacked 3 1 false
    [(0x7b9efb9fe9974006, .force 9 6 (.force 10 11 (.force 5 15 (.force 21 53 (.fork 42 58 63))))),
    (0x4000200020, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.force 41 45 (.force 11 56 (.fork 9 6 10))))))),
    (0x640, .force 1 2 (.force 51 35 (.force 17 34 (.force 33 49 (.force 41 45 (.force 56 11 (.force 40 24 (.force 42 43 (.fork 21 61 63))))))))),
    (0x8460040000008880, .force 2 1 (.force 51 35 (.force 34 17 (.force 50 18 (.force 14 38 (.fork 6 9 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004081101_1040012400010 : Winning 27 0x2004081101 0x1040012400010 :=
  nodePacked 15 1 false
    [(0xbffefbdfe9b70002, .force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))),
    (0xac8, .force 5 10 (.force 14 13 (.force 21 53 (.force 31 16 (.force 27 23 (.force 38 50 (.fork 39 36 51))))))),
    (0x420, .force 14 13 (.force 38 50 (.force 39 36 (.force 51 27 (.force 34 17 (.force 35 3 (.force 41 44 (.fork 33 32 45)))))))),
    (0x6000, .force 5 10 (.force 21 53 (.force 16 31 (.force 17 18 (.force 51 34 (.force 3 35 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004089101_1040012400014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004089101_4001040012400010,
     True.intro⟩

public theorem win_2004081101_4000040012400010 : Winning 27 0x2004081101 0x4000040012400010 :=
  nodePacked 2 1 false
    [(0xbffefbdfe9b70a8a, .force 15 48 (.force 14 13 (.fork 10 5 6))),
    (0x6460, .force 3 1 (.force 48 15 (.force 16 32 (.fork 18 17 33)))),
    (0x1000000008000, .force 3 1 (.force 6 9 (.force 14 10 (.force 50 38 (.force 34 18 (.fork 51 17 35))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
