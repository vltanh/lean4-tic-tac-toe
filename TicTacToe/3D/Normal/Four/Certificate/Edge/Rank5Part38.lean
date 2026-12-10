module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2002400028_8000820000008080 : Winning 28 0x2002400028 0x8000820000008080 :=
  nodePacked 31 0 false
    [(0x7fd77d5f65077f57, .force 19 28 (.force 23 27 (.fork 21 20 53))),
    (0x8008008980000, .force 21 53 (.force 29 17 (.force 30 28 (.fork 26 16 18)))),
    (0x20000000200000, .force 19 28 (.force 27 23 (.force 26 24 (.force 18 30 (.force 48 33 (.force 49 13 (.fork 51 35 50))))))),
    (0x10000000, .force 21 53 (.force 23 20 (.force 27 19 (.fork 26 16 24))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400048_200024000000280 : Winning 28 0x2002400048 0x200024000000280 :=
  nodePacked 42 0 false
    [(0xb022000000200023, .force 2 62 (.force 10 14 (.force 26 58 (.force 48 15 (.fork 18 30 33))))),
    (0x4401000000006404, .force 19 28 (.force 35 51 (.force 47 32 (.force 43 39 (.force 23 63 (.force 27 31 (.fork 59 8 11))))))),
    (0x9dce997fd9f1910, .force 2 62 (.force 0 1 (.force 21 63 (.force 5 53 (.fork 10 14 15))))),
    (0x8000, .force 2 62 (.force 10 14 (.force 0 1 (.force 19 28 (.force 21 63 (.force 17 29 (.fork 51 34 35)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004200021_400042100000402,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_24004200021_400842000000402,
     True.intro⟩

public theorem win_2002400048_200024800000200 : Winning 28 0x2002400048 0x200024800000200 :=
  nodePacked 44 0 false
    [(0xcc84ed97edb70537, .force 13 49 (.force 7 52 (.force 28 19 (.force 12 60 (.fork 15 11 14))))),
    (0x111000000000080, .force 13 49 (.force 28 19 (.force 12 60 (.force 14 15 (.force 2 10 (.force 0 1 (.force 8 4 (.fork 42 59 62)))))))),
    (0xd800, .force 19 28 (.force 7 52 (.force 5 4 (.force 21 53 (.force 17 29 (.force 18 16 (.force 33 48 (.fork 49 1 13)))))))),
    (0x306a000010082000, .force 7 52 (.force 5 4 (.force 15 11 (.force 10 0 (.force 2 14 (.force 42 62 (.fork 26 48 58)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400048_200124000000200 : Winning 28 0x2002400048 0x200124000000200 :=
  nodePacked 35 0 false
    [(0xfdf7ed97edb7fdb7, .fork 19 28 51),
    (0x8000010080000, .force 7 52 (.force 5 4 (.force 15 11 (.force 10 0 (.force 14 2 (.fork 13 12 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400048_210024000000200 : Winning 28 0x2002400048 0x210024000000200 :=
  nodePacked 42 0 false
    [(0x6024400044207027, .force 59 8 (.force 19 28 (.force 35 51 (.force 47 32 (.force 43 39 (.force 23 63 (.fork 27 11 31))))))),
    (0x1dcba997b99f0990, .force 2 62 (.force 0 1 (.force 10 14 (.force 5 15 (.fork 21 53 63))))),
    (0x8000000000008400, .force 2 62 (.force 1 0 (.force 19 28 (.force 35 51 (.force 32 47 (.force 49 13 (.fork 33 17 34)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200021_480042100000400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_24004200021_480842000000400,
     True.intro⟩

public theorem win_2002400088_10000024210000 : Winning 28 0x2002400088 0x10000024210000 :=
  nodePacked 31 0 false
    [(0x77ef77df40067777, .force 19 28 (.force 23 27 (.force 63 43 (.fork 15 11 47)))),
    (0x8800880019988800, .force 13 49 (.force 41 60 (.force 9 57 (.force 5 1 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400088_100000a4200000 : Winning 28 0x2002400088 0x100000a4200000 :=
  nodePacked 16 0 false
    [(0xfea0fd9f099e0537, .force 13 49 (.force 15 11 (.force 12 14 (.force 38 51 (.fork 6 9 54))))),
    (0x48004000001a40, .force 28 19 (.force 41 60 (.force 33 45 (.force 48 18 (.force 0 32 (.force 1 2 (.fork 49 13 17))))))),
    (0x700004000e000, .force 28 19 (.force 60 41 (.force 12 44 (.force 38 51 (.fork 6 9 54))))),
    (0x100000000000000, .force 11 15 (.force 28 19 (.force 60 41 (.force 12 44 (.force 38 51 (.fork 6 9 54))))))]
    [28, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002410088_100000b4200000,
     moveForcesPacked 13 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2002412088_120200a4200000),
     True.intro⟩

public theorem win_2002400088_10020000220002 : Winning 28 0x2002400088 0x10020000220002 :=
  nodePacked 61 0 false
    [(0xd6e5e505e1956775, .force 15 11 (.force 19 28 (.force 51 35 (.force 39 27 (.fork 38 12 36))))),
    (0x90008920c008800, .force 49 13 (.force 19 28 (.force 51 35 (.force 57 53 (.force 54 60 (.force 48 50 (.fork 38 6 12))))))),
    (0x8004800001000, .force 15 11 (.force 26 48 (.force 30 18 (.force 60 45 (.force 63 62 (.force 31 47 (.fork 28 19 29))))))),
    (0x100010080000, .force 15 11 (.force 26 48 (.force 27 24 (.force 39 51 (.force 23 55 (.force 63 43 (.force 60 62 (.fork 30 18 45))))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002418080_100000b4200000,
     True.intro⟩

public theorem win_2002400088_10020200200002 : Winning 28 0x2002400088 0x10020200200002 :=
  nodePacked 61 0 false
    [(0xd6e5e500e1956775, .force 15 11 (.force 19 28 (.force 51 35 (.force 39 27 (.fork 38 12 36))))),
    (0x10000000c028800, .force 49 13 (.force 19 28 (.force 51 35 (.force 57 53 (.force 54 60 (.force 48 50 (.fork 38 6 12))))))),
    (0x80818dd00001000, .force 15 11 (.force 26 48 (.force 30 18 (.force 28 19 (.force 29 31 (.fork 13 45 49)))))),
    (0x10080000, .force 15 11 (.force 26 48 (.force 27 24 (.force 51 39 (.force 12 38 (.fork 13 14 49))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym164 (by decide +kernel) (by decide +kernel) win_2002418080_100000d4200000,
     True.intro⟩

public theorem win_2002400088_210020000200002 : Winning 28 0x2002400088 0x210020000200002 :=
  nodePacked 61 0 false
    [(0xcce0dddd99995775, .force 13 49 (.force 15 11 (.force 45 29 (.force 26 48 (.fork 30 18 60))))),
    (0x106200264062800, .force 19 28 (.force 51 35 (.force 38 12 (.force 54 6 (.force 39 36 (.force 23 55 (.fork 27 15 31))))))),
    (0x8000, .force 19 28 (.force 51 35 (.force 49 13 (.force 48 50 (.force 18 33 (.force 26 30 (.force 24 27 (.fork 12 36 38)))))))),
    (0x1009000000000000, .force 28 19 (.force 13 49 (.force 29 45 (.force 31 30 (.force 15 11 (.force 63 47 (.fork 12 14 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400088_2010020000220000 : Winning 28 0x2002400088 0x2010020000220000 :=
  nodePacked 1 0 false
    [(0xddcdfddffd9d0515, .force 13 49 (.force 9 5 (.force 12 6 (.fork 15 11 14)))),
    (0x222000000007260, .force 19 28 (.force 51 35 (.force 15 11 (.force 26 48 (.fork 27 24 39))))),
    (0x8800, .force 13 49 (.force 9 5 (.force 12 6 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400088_2010020200200000 : Winning 28 0x2002400088 0x2010020200200000 :=
  nodePacked 1 0 false
    [(0x222000000002625, .force 15 11 (.force 26 48 (.force 27 24 (.force 51 39 (.fork 19 28 35))))),
    (0xddcdfdddfd9f5150, .force 0 2 (.force 13 49 (.force 5 9 (.fork 15 10 11)))),
    (0x8800, .force 13 49 (.force 9 5 (.force 12 6 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002400088_2210020000200000 : Winning 28 0x2002400088 0x2210020000200000 :=
  nodePacked 1 0 false
    [(0xdcecddddd9995775, .force 49 13 (.force 15 11 (.force 33 17 (.fork 48 18 26)))),
    (0x1000000008800, .force 49 13 (.force 0 2 (.force 19 28 (.force 17 33 (.fork 51 34 35))))),
    (0x100200224062000, .force 19 28 (.force 51 35 (.force 38 12 (.force 39 36 (.fork 15 11 27)))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200240008a_2212020000200000,
     True.intro⟩

public theorem win_2002400820_20040000008088 : Winning 28 0x2002400820 0x20040000008088 :=
  nodePacked 26 0 false
    [(0xdcddf9dff9bf5555, .force 13 49 (.force 41 56 (.fork 9 1 57))),
    (0x2302020000002202, .force 18 30 (.force 19 28 (.force 16 17 (.force 27 24 (.fork 31 21 23)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_202d00 : Winning 28 0x2002408020 0x202d00 :=
  nodePacked 9 0 false
    [(0xedffddddbd9f50d7, .force 41 57 (.force 45 33 (.fork 60 3 30))),
    (0x8, .force 41 57 (.force 45 33 (.force 30 60 (.fork 26 18 48)))),
    (0x1200220240000000, .force 7 52 (.force 6 4 (.force 12 3 (.fork 38 51 54))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_202e00 : Winning 28 0x2002408020 0x202e00 :=
  nodePacked 8 0 false
    [(0xff07ff0ff58f400f, .force 7 52 (.force 6 4 (.force 38 54 (.force 51 12 (.fork 39 27 36))))),
    (0xe800d008100010, .force 48 26 (.force 52 7 (.force 60 56 (.force 41 3 (.fork 45 30 33))))),
    (0x100000000010c0, .force 26 48 (.force 30 18 (.force 42 59 (.force 28 19 (.force 47 32 (.fork 31 29 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_40000200281 : Winning 28 0x2002408020 0x40000200281 :=
  nodePacked 63 1 false
    [(0x7ffe7bde60167d5e, .force 31 47 (.force 19 28 (.force 26 48 (.fork 27 23 24)))),
    (0x180019d890000, .force 13 49 (.force 12 14 (.force 29 46 (.force 45 61 (.force 41 33 (.fork 60 3 30))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_4000c002400 : Winning 28 0x2002408020 0x4000c002400 :=
  nodePacked 58 0 false
    [(0xfb4ffb0ff10f5b0f, .force 21 53 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x100000000000d0, .force 53 21 (.force 63 48 (.force 31 47 (.force 28 19 (.force 30 29 (.force 60 45 (.force 61 62 (.force 57 49 (.fork 41 3 9))))))))),
    (0xa000d000b00000, .force 7 52 (.force 3 11 (.force 41 60 (.force 9 57 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_2000000200d00 : Winning 28 0x2002408020 0x2000000200d00 :=
  nodePacked 9 0 false
    [(0xcdddddddbd9f70d7, .force 41 57 (.force 60 3 (.fork 45 30 33))),
    (0x3220220240000008, .force 26 48 (.force 27 24 (.force 51 39 (.force 12 38 (.fork 13 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_2000000200e00 : Winning 28 0x2002408020 0x2000000200e00 :=
  nodePacked 8 0 false
    [(0xff05ff0ff58f600f, .force 7 52 (.force 6 4 (.force 38 54 (.force 51 12 (.fork 39 27 36))))),
    (0xe800d008100010, .force 48 26 (.force 52 7 (.force 60 56 (.force 41 3 (.fork 45 30 33))))),
    (0x100000000010c0, .force 26 48 (.force 30 18 (.force 42 59 (.force 28 19 (.force 47 32 (.fork 31 29 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_400000004200480 : Winning 28 0x2002408020 0x400000004200480 :=
  nodePacked 42 0 false
    [(0xa9b0fb9f799e0911, .force 13 49 (.force 12 14 (.force 38 51 (.force 6 54 (.fork 9 1 3))))),
    (0x1202000000002206, .force 47 32 (.force 31 63 (.force 19 28 (.force 27 23 (.force 39 51 (.force 43 35 (.fork 59 8 11))))))),
    (0x8, .force 13 49 (.force 9 1 (.force 12 14 (.force 47 32 (.force 38 51 (.force 46 34 (.fork 63 29 31))))))),
    (0x404d004000005040, .force 13 49 (.force 9 1 (.force 41 57 (.force 60 3 (.fork 45 30 33)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24004200021_400842000000402,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_24004200021_400042100000402,
     True.intro⟩

public theorem win_2002408020_40000000c002400 : Winning 28 0x2002408020 0x40000000c002400 :=
  nodePacked 42 0 false
    [(0x8020800180200001, .force 7 52 (.force 3 11 (.force 6 4 (.force 41 60 (.fork 9 12 57))))),
    (0x7bdf7bde719f5bde, .force 47 32 (.force 21 53 (.fork 63 0 31)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002408020_8000000000200281 : Winning 28 0x2002408020 0x8000000000200281 :=
  nodePacked 42 1 false
    [(0x7770fb0bf81d0d5e, .force 13 49 (.force 12 14 (.force 38 51 (.force 36 39 (.fork 48 24 26))))),
    (0x2000000803000, .force 2 62 (.force 8 59 (.force 26 48 (.force 18 30 (.force 50 34 (.force 14 38 (.fork 10 6 58))))))),
    (0x4000, .force 13 49 (.force 8 59 (.force 28 19 (.force 26 48 (.force 30 18 (.force 45 60 (.fork 29 31 61))))))),
    (0x88500d405020000, .force 13 49 (.force 2 62 (.force 12 14 (.force 28 19 (.force 60 44 (.force 41 3 (.fork 45 30 33))))))),
    (0x8000000000000, .force 13 49 (.force 14 12 (.force 2 62 (.force 6 10 (.force 38 54 (.force 50 26 (.fork 34 18 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_400040004080008 : Winning 28 0x2002410400 0x400040004080008 :=
  nodePacked 41 0 false
    [(0x200020001, .force 52 7 (.force 49 13 (.force 57 9 (.force 53 61 (.force 54 55 (.force 51 60 (.fork 38 6 12))))))),
    (0x59d5d9d5d994d9f4, .force 33 45 (.force 49 13 (.force 1 17 (.force 61 21 (.fork 57 9 53))))),
    (0x200, .force 52 7 (.force 33 45 (.force 49 13 (.force 1 17 (.force 61 21 (.force 53 57 (.force 54 55 (.force 38 6 (.force 12 51 (.force 35 44 (.force 32 34 (.force 0 48 (.force 4 8 (.fork 36 20 39)))))))))))))),
    (0x8000200020200000, .force 9 57 (.force 8 11 (.force 13 49 (.force 5 1 (.force 0 15 (.force 7 52 (.fork 4 6 12))))))),
    (0x220000000000000, .force 13 49 (.force 45 33 (.force 61 29 (.force 1 21 (.force 5 9 (.force 7 52 (.force 6 4 (.force 14 2 (.fork 15 0 12)))))))))]
    [1, 13, 35, 49, 51, 61] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_11444000010000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_11444000080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_111444000000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_11444010000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_1011444000000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_2406400010_11444080000000,
     True.intro⟩

public theorem win_2002410400_400040004081000 : Winning 28 0x2002410400 0x400040004081000 :=
  nodePacked 41 0 false
    [(0xe0a6e9dfe9b66077, .force 9 57 (.force 3 60 (.force 7 52 (.fork 11 8 15)))),
    (0x1959100010008988, .force 13 49 (.force 45 33 (.force 61 29 (.force 1 21 (.fork 9 5 57))))),
    (0x200000000000200, .force 3 60 (.force 33 45 (.force 48 18 (.force 0 32 (.force 1 2 (.fork 49 13 17))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_400040104080000 : Winning 28 0x2002410400 0x400040104080000 :=
  nodePacked 38 0 false
    [(0xbbb1fb9ef9b60bbb, .force 6 54 (.force 13 49 (.force 14 2 (.fork 12 15 51)))),
    (0x400e00000000f004, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53))))),
    (0x40000000000040, .force 36 39 (.force 12 51 (.force 24 48 (.force 20 28 (.fork 52 4 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_400840004080000 : Winning 28 0x2002410400 0x400840004080000 :=
  nodePacked 38 0 false
    [(0xbbb17b9ff9b60bbb, .force 6 54 (.force 13 49 (.force 14 2 (.fork 12 15 51)))),
    (0x400e00000000f004, .force 36 39 (.force 52 7 (.force 4 20 (.force 54 6 (.fork 55 21 53))))),
    (0x40000000000040, .force 36 39 (.force 12 51 (.force 24 48 (.force 20 28 (.fork 52 4 7)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_401040004080000 : Winning 28 0x2002410400 0x401040004080000 :=
  nodePacked 53 0 false
    [(0xd9dcd9ddd990dbd5, .force 21 5 (.force 17 29 (.force 49 13 (.force 1 33 (.fork 61 41 57))))),
    (0x220222022006200a, .force 52 7 (.force 55 54 (.force 21 5 (.force 4 38 (.fork 20 23 36))))),
    (0x200020, .force 49 13 (.force 52 7 (.force 54 55 (.force 57 61 (.force 51 60 (.fork 38 6 12))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002410400_421040004000000 : Winning 28 0x2002410400 0x421040004000000 :=
  nodePacked 63 0 false
    [(0x280ec0cfa8066067, .force 7 52 (.force 28 19 (.force 20 24 (.force 23 21 (.force 3 43 (.force 11 15 (.force 9 8 (.fork 41 57 60)))))))),
    (0x51903b1041900b90, .force 13 49 (.force 19 28 (.force 17 18 (.force 29 21 (.force 12 46 (.force 14 15 (.force 6 2 (.fork 38 54 51)))))))),
    (0x40000000008008, .force 49 13 (.force 52 7 (.force 28 19 (.force 20 24 (.force 21 23 (.force 36 4 (.force 29 17 (.force 12 46 (.fork 38 39 51))))))))),
    (0x200000000001000, .force 52 7 (.force 49 13 (.force 19 28 (.force 17 18 (.force 21 29 (.force 33 1 (.force 23 20 (.force 3 43 (.fork 41 45 60))))))))),
    (0x200000, .force 19 28 (.force 49 13 (.force 17 18 (.force 33 1 (.force 41 45 (.force 3 60 (.force 51 35 (.force 9 57 (.fork 12 6 38)))))))))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym102 (by decide +kernel) (by decide +kernel) win_1024008202000_1007001002,
     transportedSparse sym171 (by decide +kernel) (by decide +kernel) win_1024008202000_1007001002,
     True.intro⟩

public theorem win_2002410400_8401040004000000 : Winning 28 0x2002410400 0x8401040004000000 :=
  nodePacked 53 0 false
    [(0x8ce88cfa80688cf, .force 21 5 (.force 28 19 (.fork 20 23 24))),
    (0x7310731041907310, .force 21 5 (.force 19 28 (.fork 17 29 18))),
    (0x20, .force 52 7 (.force 55 54 (.force 28 19 (.force 20 24 (.force 21 23 (.fork 4 36 38)))))),
    (0x80000, .force 21 5 (.force 17 29 (.force 49 13 (.force 61 57 (.fork 1 33 41))))),
    (0x10000000, .force 21 5 (.force 20 23 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2422400010_8000444000201000,
     True.intro⟩

public theorem win_2002421000_8088000020000002 : Winning 28 0x2002421000 0x8088000020000002 :=
  nodePacked 59 0 false
    [(0x7770ffdf08a00ffd, .force 13 49 (.force 15 14 (.force 19 28 (.force 18 16 (.fork 26 30 48))))),
    (0x2000, .force 7 52 (.force 8 42 (.force 28 19 (.force 60 44 (.force 3 41 (.force 9 6 (.fork 11 10 15))))))),
    (0x700000000c000, .force 7 52 (.force 28 19 (.force 60 44 (.force 3 41 (.force 8 42 (.force 6 9 (.fork 4 0 5))))))),
    (0xd51d0000, .force 13 49 (.force 7 52 (.force 15 14 (.force 3 11 (.force 9 6 (.fork 41 57 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002421000_8088000020040000 : Winning 28 0x2002421000 0x8088000020040000 :=
  nodePacked 59 0 false
    [(0x4775cdd5cdb1cdd5, .force 28 19 (.force 60 44 (.force 49 13 (.force 33 1 (.fork 41 3 45))))),
    (0x2002220200002222, .force 28 19 (.force 52 7 (.force 60 44 (.force 48 56 (.force 24 36 (.fork 26 15 27)))))),
    (0x1000100810080008, .force 52 7 (.force 13 49 (.force 15 14 (.force 48 26 (.force 8 42 (.force 36 24 (.fork 4 0 20)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002421000_8808000020000002 : Winning 28 0x2002421000 0x8808000020000002 :=
  nodePacked 55 0 false
    [(0x7770ffdf08a00ffd, .force 13 49 (.force 15 14 (.force 19 28 (.force 18 16 (.fork 26 30 48))))),
    (0x70000d51de000, .force 7 52 (.force 39 23 (.force 38 36 (.force 4 21 (.fork 6 5 54)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002421000_8808000020040000 : Winning 28 0x2002421000 0x8808000020040000 :=
  nodePacked 55 0 false
    [(0x47104d0003000d1, .force 28 19 (.force 60 44 (.force 49 13 (.force 33 1 (.fork 41 3 45))))),
    (0x7306fb0fdd89ef2e, .force 52 7 (.force 54 53 (.force 38 6 (.force 4 21 (.fork 36 20 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8000008002022 : Winning 28 0x2002428000 0x8000008002022 :=
  nodePacked 9 0 false
    [(0xeda7fddff5bd5555, .force 7 52 (.force 41 57 (.fork 3 11 60))),
    (0x1250020000000888, .force 19 28 (.force 26 48 (.fork 18 16 30)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8000008002220 : Winning 28 0x2002428000 0x8000008002220 :=
  nodePacked 1 0 false
    [(0xfff0ffdfa1b05ddd, .force 19 28 (.force 26 48 (.fork 18 16 30))),
    (0x70000540d0000, .force 7 52 (.force 3 11 (.force 21 29 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8200028002000 : Winning 28 0x2002428000 0x8200028002000 :=
  nodePacked 61 0 false
    [(0xdff6dfdf00a05fff, .force 19 28 (.force 18 16 (.fork 26 30 48))),
    (0xd51d0000, .force 7 52 (.force 3 11 (.force 41 60 (.force 57 9 (.force 1 21 (.fork 49 33 53)))))),
    (0x1000000000000, .force 7 52 (.force 3 11 (.force 60 41 (.force 63 62 (.force 47 31 (.force 42 32 (.force 59 8 (.force 23 43 (.fork 21 0 20)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_b000008000020 : Winning 28 0x2002428000 0xb000008000020 :=
  nodePacked 50 0 false
    [(0xe6e0d5dfa1b07757, .force 19 28 (.force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.fork 18 16 26)))))),
    (0x19102a0000000888, .force 19 28 (.force 18 16 (.force 26 30 (.force 38 14 (.force 2 34 (.force 62 42 (.fork 54 6 58))))))),
    (0x100d0000, .force 7 52 (.force 3 11 (.force 29 21 (.force 60 41 (.force 45 30 (.force 61 13 (.force 63 62 (.force 46 12 (.fork 47 31 44))))))))),
    (0x44000000, .force 19 28 (.force 7 52 (.force 3 11 (.force 18 16 (.force 2 34 (.force 42 62 (.force 0 1 (.fork 21 29 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_b000008002000 : Winning 28 0x2002428000 0xb000008002000 :=
  nodePacked 50 0 false
    [(0xce40df0fd50d5f0f, .force 21 29 (.force 23 20 (.force 7 52 (.force 55 39 (.force 4 38 (.fork 5 6 53)))))),
    (0xa000d000b00070, .force 19 28 (.force 7 52 (.force 3 11 (.force 60 41 (.force 30 45 (.fork 18 16 26)))))),
    (0x3110200020000080, .force 19 28 (.force 18 16 (.force 2 34 (.force 62 42 (.force 54 58 (.force 38 6 (.fork 26 14 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_d000008002000 : Winning 28 0x2002428000 0xd000008002000 :=
  nodePacked 49 0 false
    [(0xddd0fdddd5995fd5, .force 1 33 (.force 21 29 (.force 61 41 (.fork 53 5 57)))),
    (0x20200000002, .force 19 28 (.force 7 52 (.force 21 29 (.force 23 20 (.force 55 39 (.force 5 53 (.fork 4 6 38))))))),
    (0x28, .force 19 28 (.force 18 16 (.force 30 26 (.force 45 60 (.fork 33 1 41))))),
    (0x2220000020240000, .force 7 52 (.force 3 11 (.force 33 1 (.fork 41 45 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_2008000028002000 : Winning 28 0x2002428000 0x2008000028002000 :=
  nodePacked 45 0 false
    [(0xcfe7ddddd5bd5777, .force 7 52 (.force 41 33 (.fork 3 11 60))),
    (0x1010020200000888, .force 19 28 (.force 18 16 (.fork 26 30 48)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8088000080040000 : Winning 28 0x2002428000 0x8088000080040000 :=
  nodePacked 59 0 false
    [(0x525dddd5db95555, .force 49 13 (.force 33 1 (.force 41 45 (.force 3 60 (.fork 7 11 52))))),
    (0x7202220200002a8a, .force 21 29 (.force 5 53 (.force 42 8 (.force 10 0 (.fork 26 48 58))))),
    (0x50000020000020, .force 26 48 (.force 27 24 (.force 11 43 (.force 3 7 (.fork 41 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8088000081000000 : Winning 28 0x2002428000 0x8088000081000000 :=
  nodePacked 59 0 false
    [(0x6705dddd7cbd5555, .force 7 52 (.force 3 11 (.force 49 13 (.force 33 1 (.fork 41 45 60))))),
    (0x1072220200002aaa, .force 19 28 (.force 42 8 (.force 48 26 (.force 16 18 (.fork 32 0 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_80880000c0000000 : Winning 28 0x2002428000 0x80880000c0000000 :=
  nodePacked 59 0 false
    [(0x1040024001011, .force 28 19 (.force 7 52 (.force 3 11 (.force 49 13 (.force 33 1 (.fork 41 45 60)))))),
    (0x77767bde09b06eee, .force 42 8 (.force 32 47 (.force 48 26 (.force 16 0 (.fork 19 18 28))))),
    (0x8001100d0100, .force 29 21 (.force 26 48 (.force 27 24 (.force 11 43 (.fork 7 3 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8808000080040000 : Winning 28 0x2002428000 0x8808000080040000 :=
  nodePacked 55 0 false
    [(0x7767ff5f5d097f7f, .force 7 52 (.force 23 39 (.fork 21 20 29))),
    (0x10000000000080, .force 49 13 (.force 1 33 (.force 21 29 (.force 61 41 (.fork 53 5 57))))),
    (0x8020b00000, .force 49 13 (.force 7 52 (.force 3 11 (.force 33 1 (.fork 41 45 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_8808000081000000 : Winning 28 0x2002428000 0x8808000081000000 :=
  nodePacked 55 0 false
    [(0x7767ff5f5c0d7f7f, .force 7 52 (.force 23 39 (.fork 21 20 29))),
    (0x10008020b00080, .force 49 13 (.force 33 1 (.force 26 48 (.force 30 18 (.fork 45 41 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002428000_88080000c0000000 : Winning 28 0x2002428000 0x88080000c0000000 :=
  nodePacked 55 0 false
    [(0x7767ff5f0d0d7f7f, .force 7 52 (.force 23 39 (.fork 21 20 29))),
    (0x10008010900080, .force 29 21 (.force 49 13 (.force 33 1 (.force 41 45 (.force 3 60 (.fork 48 18 26)))))),
    (0x20200000, .force 28 19 (.force 7 52 (.force 23 39 (.force 3 11 (.force 49 13 (.force 33 1 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2000008b000 : Winning 28 0x2002600002 0x2000008b000 :=
  nodePacked 14 0 false
    [(0xff47fd0ff5070f0d, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0x40, .force 20 23 (.force 52 7 (.force 4 36 (.force 55 38 (.fork 53 5 54))))),
    (0xc000800000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 0 3 (.fork 42 62 63)))))),
    (0x8001008000000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x20000000000000, .force 7 52 (.force 23 20 (.force 55 39 (.force 4 38 (.force 6 5 (.force 2 10 (.force 0 3 (.fork 42 62 63))))))))]
    [4, 5, 7, 20, 52, 55] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_401000808a,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_40100080a8,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_401000a088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_4010028088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_2004010008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_2000004010008088,
     True.intro⟩

public theorem win_2002600002_20004009800 : Winning 28 0x2002600002 0x20004009800 :=
  nodePacked 56 0 false
    [(0xfeddfddff99f4555, .force 13 49 (.fork 5 9 53)),
    (0x2000000000008, .force 7 52 (.force 23 20 (.force 55 39 (.force 5 53 (.fork 4 6 38))))),
    (0x20000000000220, .force 17 29 (.fork 49 13 33))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002610800_1110020004001000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_2002610800_1100020014001000,
     True.intro⟩

public theorem win_2002600002_2000400b000 : Winning 28 0x2002600002 0x2000400b000 :=
  nodePacked 14 0 false
    [(0xfe47fd0ff10f070d, .force 23 20 (.force 5 53 (.force 7 52 (.force 55 39 (.fork 4 6 38))))),
    (0xb000c0088000f0, .force 17 29 (.force 19 28 (.force 18 16 (.force 33 49 (.force 3 48 (.force 0 2 (.fork 51 34 35))))))),
    (0x8001000100000, .force 5 53 (.force 7 52 (.force 28 19 (.force 29 17 (.force 30 31 (.force 62 46 (.force 2 42 (.fork 6 4 10))))))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_400400c088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_4004004008088,
     True.intro⟩

public theorem win_2002600002_2020000008088 : Winning 28 0x2002600002 0x2020000008088 :=
  nodePacked 11 0 false
    [(0xfff5fd5f40007775, .force 23 20 (.force 17 29 (.force 19 28 (.force 31 27 (.fork 16 18 26))))),
    (0x9d190000, .force 5 53 (.force 9 13 (.force 8 10 (.force 17 29 (.force 42 59 (.force 0 63 (.force 47 32 (.force 12 4 (.fork 51 34 38))))))))),
    (0x8008020060000, .force 5 53 (.force 9 13 (.force 8 10 (.force 19 28 (.force 23 20 (.force 59 42 (.fork 27 31 43))))))),
    (0x800000, .force 5 53 (.force 9 13 (.force 8 10 (.force 17 29 (.force 19 28 (.force 16 18 (.force 42 59 (.force 32 47 (.fork 0 48 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2220040008000 : Winning 28 0x2002600002 0x2220040008000 :=
  nodePacked 60 0 false
    [(0xc0008d008000000d, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x2ffd50df3d0f7ff0, .force 20 23 (.force 0 40 (.force 42 63 (.fork 2 3 62)))),
    (0x900000, .force 28 19 (.force 12 44 (.force 52 7 (.force 48 56 (.force 38 51 (.fork 36 24 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_802000000b000 : Winning 28 0x2002600002 0x802000000b000 :=
  nodePacked 14 0 false
    [(0xff07fd1ff50f0d05, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0xf00040000002f8, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x100000, .force 5 53 (.force 7 52 (.force 4 6 (.force 17 29 (.force 19 28 (.force 16 18 (.force 31 26 (.force 55 38 (.fork 23 27 39))))))))),
    (0x800000, .force 5 53 (.force 7 52 (.force 6 4 (.force 2 10 (.force 42 62 (.fork 0 3 63))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_1000004040008088,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600810_1000204000008088,
     True.intro⟩

public theorem win_2002600002_802000000e000 : Winning 28 0x2002600002 0x802000000e000 :=
  nodePacked 12 0 false
    [(0xdff7dd5f01000ffd, .force 17 29 (.force 19 28 (.force 16 18 (.force 23 20 (.fork 31 26 27))))),
    (0x20002000f40f0000, .force 5 53 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))),
    (0x900000, .force 5 53 (.force 7 52 (.force 4 6 (.force 0 8 (.force 29 17 (.fork 63 42 46))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600018_1000004040008880,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2002600018_1000204000008880,
     True.intro⟩

public theorem win_2002600002_802000800a000 : Winning 28 0x2002600002 0x802000800a000 :=
  nodePacked 39 0 false
    [(0xff07fd0ff59f0f0d, .force 5 53 (.force 7 52 (.force 4 6 (.fork 38 36 55)))),
    (0xf00050000000f0, .force 20 23 (.force 29 17 (.force 28 19 (.force 31 30 (.fork 16 24 26)))))]
    [12, 14] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a600002_b028000008000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_200a600002_e028000008000,
     True.intro⟩

public theorem win_2002600002_802800000a000 : Winning 28 0x2002600002 0x802800000a000 :=
  nodePacked 27 0 false
    [(0xdff7dd5f00900ffd, .force 17 29 (.force 19 28 (.force 16 18 (.fork 26 24 31)))),
    (0x20002000f50f0000, .force 20 23 (.force 53 5 (.force 52 7 (.force 55 54 (.fork 4 36 38)))))]
    [12, 14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600002_802800000b000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200a600002_802800000e000,
     True.intro⟩

public theorem win_2002600002_9124000000000 : Winning 28 0x2002600002 0x9124000000000 :=
  nodePacked 35 0 false
    [(0xfff4ed95dd9ddffd, .force 49 13 (.fork 17 29 33)),
    (0x220022000, .force 7 52 (.force 23 20 (.force 39 55 (.force 47 43 (.force 42 32 (.force 2 62 (.fork 0 3 63)))))))]
    [49] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600802_10002000400b000,
     True.intro⟩

public theorem win_2002600002_b020020000000 : Winning 28 0x2002600002 0xb020020000000 :=
  nodePacked 50 0 false
    [(0xff00fd0fdc0fef4d, .force 20 23 (.force 52 7 (.force 4 36 (.force 53 5 (.fork 55 38 54))))),
    (0xf00010000010b0, .force 19 28 (.force 23 20 (.force 31 27 (.force 16 26 (.force 18 17 (.force 2 34 (.force 0 3 (.fork 42 62 63)))))))),
    (0x1100000, .force 52 7 (.force 53 5 (.force 54 55 (.force 62 58 (.force 2 42 (.force 18 34 (.force 26 30 (.fork 38 6 14)))))))),
    (0xc000800000, .force 5 53 (.force 7 52 (.force 6 4 (.force 9 13 (.force 3 12 (.force 0 2 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600002_2022240000000000 : Winning 28 0x2002600002 0x2022240000000000 :=
  nodePacked 57 0 false
    [(0xdddddbdf0004fffd, .force 29 17 (.force 20 23 (.force 28 19 (.force 16 24 (.fork 31 26 30))))),
    (0xcd930000, .force 41 9 (.force 28 19 (.force 60 3 (.force 12 44 (.fork 51 38 54))))),
    (0x10080000, .force 20 23 (.force 41 9 (.force 60 3 (.force 0 40 (.force 51 54 (.fork 17 29 34))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_200a610000_400e0880000,
     True.intro⟩

public theorem win_2002600004_40004801400 : Winning 28 0x2002600004 0x40004801400 :=
  nodePacked 58 0 false
    [(0x2202020000002b1b, .force 19 28 (.force 52 7 (.force 17 29 (.force 18 16 (.force 50 34 (.force 54 62 (.fork 53 5 55))))))),
    (0x1020000000000020, .force 49 13 (.force 17 29 (.force 1 33 (.force 0 3 (.force 34 51 (.force 18 50 (.fork 19 16 28))))))),
    (0xc9ddf9dff91fc0c0, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600004_1044420000000 : Winning 28 0x2002600004 0x1044420000000 :=
  nodePacked 46 0 false
    [(0x8400000000000001, .force 23 20 (.force 19 28 (.force 31 27 (.force 53 5 (.force 49 13 (.force 61 57 (.force 1 41 (.force 17 33 (.fork 16 18 26))))))))),
    (0x220e00000000220a, .force 5 53 (.force 7 52 (.force 6 4 (.force 14 10 (.force 28 19 (.force 20 23 (.force 24 16 (.force 30 62 (.fork 26 18 27))))))))),
    (0x49d0b99add9cddd0, .force 13 49 (.force 5 53 (.force 1 9 (.force 3 0 (.fork 41 60 61))))),
    (0x20000000000020, .force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.force 17 18 (.force 49 13 (.force 1 33 (.force 3 0 (.fork 41 60 61))))))))),
    (0x1000020100030000, .force 13 49 (.force 5 53 (.force 1 9 (.force 0 3 (.force 10 15 (.force 6 14 (.fork 7 4 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600004_1444000800000 : Winning 28 0x2002600004 0x1444000800000 :=
  nodePacked 34 0 false
    [(0x7ffabb9b0d10effb, .force 17 29 (.force 19 28 (.fork 18 16 50))),
    (0x80040000d00d1000, .force 49 13 (.force 53 5 (.force 61 57 (.force 1 41 (.fork 17 29 33))))),
    (0x20020000, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2002600004_1444020000000 : Winning 28 0x2002600004 0x1444020000000 :=
  nodePacked 34 0 false
    [(0x7bfabb9b4000abfb, .force 23 20 (.force 19 28 (.force 31 27 (.force 16 26 (.fork 18 17 50))))),
    (0x9d9e4400, .force 5 53 (.force 13 49 (.force 1 9 (.force 3 0 (.fork 41 60 61))))),
    (0x404000000010000, .force 49 13 (.force 7 52 (.force 53 5 (.force 61 57 (.force 1 41 (.force 0 3 (.fork 17 33 51)))))))]
    [12, 63] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600404_421040004001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2002600404_8420040004001000,
     True.intro⟩

public theorem win_2002600004_8000000024101000 : Winning 28 0x2002600004 0x8000000024101000 :=
  nodePacked 46 0 false
    [(0xb0bbb8bd98fef0b, .force 7 52 (.force 42 62 (.force 38 34 (.force 6 54 (.fork 4 5 55))))),
    (0x10, .force 13 49 (.force 5 53 (.force 9 1 (.force 42 62 (.force 47 32 (.force 45 44 (.fork 41 33 57))))))),
    (0x420000000000020, .force 42 62 (.force 38 34 (.force 47 32 (.force 44 45 (.force 39 36 (.fork 35 41 43)))))),
    (0x40d40454000000c0, .force 13 49 (.force 5 53 (.force 1 9 (.force 3 0 (.fork 41 60 61))))),
    (0x3000000000000000, .force 5 53 (.force 7 52 (.force 62 42 (.force 14 30 (.fork 6 4 10)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
