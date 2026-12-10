module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_208209_8020004000802 : Winning 28 0x208209 0x8020004000802 :=
  nodePacked 56 2 false
    [(0x6cb7f0bfb00b6404, .force 12 6 (.force 8 4 (.force 40 24 (.force 20 60 (.force 23 22 (.fork 63 42 43)))))),
    (0x24000000bd401b0, .force 12 6 (.force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x84000000040, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 60 52 (.force 40 20 (.force 24 8 (.fork 36 12 44))))))))),
    (0x10000001000, .force 5 10 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 18 33 (.force 52 60 (.force 7 22 (.force 4 6 (.force 36 20 (.fork 38 39 55))))))))))),
    (0x1000000040000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 5 10 (.force 48 36 (.force 53 37 (.fork 63 42 58))))))),
    (0x40000000000, .force 12 6 (.force 8 4 (.force 13 14 (.force 40 24 (.force 60 20 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47))))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 14 13 (.force 5 10 (.force 48 36 (.force 52 60 (.force 37 53 (.force 22 7 (.force 20 23 (.fork 16 28 32)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8024000001002 : Winning 28 0x208209 0x8024000001002 :=
  nodePacked 25 2 false
    [(0xfff7edb7fddf6054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609028_8000842000000081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609028_8000042100000081,
     True.intro⟩

public theorem win_208209_b020000000040 : Winning 28 0x208209 0xb020000000040 :=
  nodePacked 50 1 false
    [(0xfff0fdffffdf7006, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 2 1 (.force 18 34 (.force 63 42 (.force 31 47 (.force 26 16 (.force 22 30 (.fork 23 20 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_d020000000040 : Winning 28 0x208209 0xd020000000040 :=
  nodePacked 49 1 false
    [(0xfff0fdffffdf7006, .force 11 7 (.fork 10 5 8)),
    (0x9b0, .force 1 2 (.force 17 33 (.force 25 29 (.force 63 42 (.force 31 47 (.force 26 16 (.force 27 24 (.fork 23 19 43)))))))),
    (0x400, .force 11 7 (.force 63 42 (.force 31 47 (.force 26 16 (.force 43 23 (.force 27 59 (.force 25 24 (.force 17 29 (.fork 1 2 33)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_200200000000e0 : Winning 28 0x208209 0x200200000000e0 :=
  nodePacked 4 1 false
    [(0x7757b0bbdddd6c06, .force 63 42 (.force 12 8 (.force 29 46 (.force 25 17 (.fork 38 51 55))))),
    (0x10022021100, .force 63 42 (.force 43 23 (.force 47 31 (.force 35 39 (.force 55 38 (.fork 51 19 59)))))),
    (0x80004400000000, .force 1 2 (.force 8 12 (.force 10 11 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))))),
    (0x88084c0000000000, .force 1 2 (.force 12 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20024800000002 : Winning 28 0x208209 0x20024800000002 :=
  nodePacked 44 2 false
    [(0xffdfedb7ffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 63 42 (.force 46 29 (.fork 47 31 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20060000000060 : Winning 28 0x208209 0x20060000000060 :=
  nodePacked 4 1 false
    [(0xffdff0ffffdf6006, .force 8 12 (.fork 11 7 10)),
    (0xc80, .force 38 55 (.force 12 8 (.force 14 13 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x1100, .force 7 11 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 26 48 (.force 31 16 (.fork 63 43 47))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_20070000000060,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208219_200e0000000060,
     True.intro⟩

public theorem win_208209_20070000000002 : Winning 28 0x208209 0x20070000000002 :=
  nodePacked 43 2 false
    [(0xffdff0ffffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 23 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_200e0000000002 : Winning 28 0x208209 0x200e0000000002 :=
  nodePacked 40 2 false
    [(0xffdff0ffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 60 20 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20124000000002 : Winning 28 0x208209 0x20124000000002 :=
  nodePacked 35 2 false
    [(0xffdfedb7ffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 63 42 (.force 43 23 (.fork 47 31 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_28000002001020 : Winning 28 0x208209 0x28000002001020 :=
  nodePacked 38 1 false
    [(0x7f57f33ffd5f6546, .force 7 11 (.force 55 4 (.force 23 39 (.fork 63 42 43)))),
    (0x80008000800890, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000000000, .force 7 11 (.force 55 4 (.force 1 2 (.force 23 39 (.force 22 20 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_28004000001020 : Winning 28 0x208209 0x28004000001020 :=
  nodePacked 25 1 false
    [(0x2200020000000006, .force 11 7 (.force 8 10 (.fork 42 59 63))),
    (0xddd7fdbffddf6dd0, .force 1 2 (.fork 41 57 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_40020000400042 : Winning 28 0x208209 0x40020000400042 :=
  nodePacked 38 2 false
    [(0xffbffdbfff9f7004, .force 10 5 (.fork 11 7 8)),
    (0xdb0, .force 42 63 (.force 34 46 (.force 51 17 (.force 35 19 (.force 39 27 (.force 37 36 (.fork 32 33 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_40020004000802 : Winning 28 0x208209 0x40020004000802 :=
  nodePacked 56 2 false
    [(0x62bff0bff00f6004, .force 12 6 (.force 8 4 (.force 63 42 (.force 23 43 (.force 40 24 (.fork 20 22 60)))))),
    (0x401050, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 59 57 (.fork 51 27 55))))))))),
    (0x1c000900009004a0, .force 42 63 (.force 12 6 (.force 14 13 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))))),
    (0x4002000100, .force 5 10 (.force 6 12 (.force 7 4 (.force 42 63 (.force 37 53 (.force 52 22 (.force 48 60 (.fork 32 16 47)))))))),
    (0x40009000000, .force 12 6 (.force 13 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 37 49 (.fork 5 10 53))))))),
    (0x8000000000000000, .force 10 5 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 27 39 (.force 19 35 (.force 23 31 (.force 20 22 (.force 60 40 (.fork 52 36 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_40024000000042 : Winning 28 0x208209 0x40024000000042 :=
  nodePacked 22 2 false
    [(0x7fbfe1b7ff0f7db4, .force 23 20 (.fork 63 42 43)),
    (0x80000c0000900000, .force 11 7 (.fork 10 5 8))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601409_20042100000024,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_601409_20842000000024,
     True.intro⟩

public theorem win_208209_80004002001010 : Winning 28 0x208209 0x80004002001010 :=
  nodePacked 51 1 false
    [(0x2426, .force 35 19 (.force 39 27 (.force 43 47 (.fork 63 23 42)))),
    (0xff77ffbffddf49c0, .force 1 2 (.fork 5 10 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_80020004000802 : Winning 28 0x208209 0x80020004000802 :=
  nodePacked 56 2 false
    [(0x6a7ff0fff00f6004, .force 12 6 (.force 8 4 (.force 63 42 (.force 40 24 (.force 20 60 (.fork 23 22 43)))))),
    (0xa4001b0, .force 12 6 (.force 13 14 (.force 63 42 (.force 29 46 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x1040, .force 5 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 57 59 (.force 61 49 (.force 47 31 (.force 60 62 (.force 51 54 (.force 35 19 (.fork 43 23 39))))))))))),
    (0x1400010001900400, .force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))),
    (0xc0000000000, .force 12 6 (.force 8 4 (.force 13 14 (.force 40 24 (.force 60 20 (.force 45 30 (.force 29 61 (.force 46 63 (.fork 44 28 47))))))))),
    (0x8000000000000000, .force 12 6 (.force 8 4 (.force 24 40 (.force 5 10 (.force 48 36 (.force 32 16 (.force 37 53 (.force 42 47 (.force 25 59 (.force 51 38 (.fork 17 29 34)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_88004000001010 : Winning 28 0x208209 0x88004000001010 :=
  nodePacked 25 1 false
    [(0x2a00020000000006, .force 63 42 (.force 10 5 (.fork 11 7 8))),
    (0x5577fdbffddf6de0, .force 1 2 (.fork 41 57 61))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_609028_d000040000000005,
     True.intro⟩

public theorem win_208209_100020000080802 : Winning 28 0x208209 0x100020000080802 :=
  nodePacked 26 2 false
    [(0x7afff9fffbd771d4, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 48 37 (.fork 16 31 32))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100020000800802 : Winning 28 0x208209 0x100020000800802 :=
  nodePacked 26 2 false
    [(0x7afff9fffb5f71d4, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 16 31 (.fork 48 32 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100020040000802 : Winning 28 0x208209 0x100020040000802 :=
  nodePacked 26 2 false
    [(0xfedefddfbbdf71d4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100020080000802 : Winning 28 0x208209 0x100020080000802 :=
  nodePacked 26 2 false
    [(0xfedefddf7bdf71d4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 12 6 (.force 14 13 (.force 38 50 (.fork 4 8 55))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100020800000802 : Winning 28 0x208209 0x100020800000802 :=
  nodePacked 26 2 false
    [(0xfedeed97fbdf71d4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 31 16 (.fork 63 42 47))]
    [38, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800042100000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800840100000104,
     True.intro⟩

public theorem win_208209_100021000000802 : Winning 28 0x208209 0x100021000000802 :=
  nodePacked 26 2 false
    [(0x7afff9effbdf71d4, .force 10 5 (.fork 42 58 63)),
    (0x8400040000000420, .force 16 31 (.fork 48 32 37))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100022000000820 : Winning 28 0x208209 0x100022000000820 :=
  nodePacked 26 1 false
    [(0x7eff59dd7bde75d6, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 12 6 (.force 4 8 (.force 38 55 (.fork 14 13 50))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800044400000140,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800444000000140,
     True.intro⟩

public theorem win_208209_100024000000802 : Winning 28 0x208209 0x100024000000802 :=
  nodePacked 26 2 false
    [(0xfefeed967bde75f4, .force 16 31 (.fork 48 32 37)),
    (0x1002180010000, .force 10 5 (.fork 42 58 63))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800042100000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800842000000104,
     True.intro⟩

public theorem win_208209_100028000000802 : Winning 28 0x208209 0x100028000000802 :=
  nodePacked 26 2 false
    [(0xfedefd5ffbdf71d4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 31 16 (.fork 63 42 47))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_100120000000802 : Winning 28 0x208209 0x100120000000802 :=
  nodePacked 26 2 false
    [(0xfedeed97fbdf71d4, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 31 16 (.fork 63 42 47))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800840100000104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_800842000000104,
     True.intro⟩

public theorem win_208209_108020000000802 : Winning 28 0x208209 0x108020000000802 :=
  nodePacked 26 2 false
    [(0x7ef779ff7bde75f4, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 37 48 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_140020000000802 : Winning 28 0x208209 0x140020000000802 :=
  nodePacked 26 2 false
    [(0x7ebf79ff7bde75f4, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 37 48 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_180020000000802 : Winning 28 0x208209 0x180020000000802 :=
  nodePacked 26 2 false
    [(0x7e7f79ff7bde75f4, .force 31 16 (.fork 63 42 47)),
    (0x8000840080010000, .force 5 10 (.fork 37 48 53))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_200070000000002 : Winning 28 0x208209 0x200070000000002 :=
  nodePacked 43 2 false
    [(0xfdfff0ffffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 23 (.force 47 31 (.force 46 29 (.force 30 62 (.fork 45 44 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2000e0000000002 : Winning 28 0x208209 0x2000e0000000002 :=
  nodePacked 40 2 false
    [(0xfdfff0ffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 60 20 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_1000020010001002 : Winning 28 0x208209 0x1000020010001002 :=
  nodePacked 44 2 false
    [(0xefffedffefdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x980, .force 63 42 (.force 31 47 (.force 5 10 (.force 37 53 (.fork 26 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_1000120000001002 : Winning 28 0x208209 0x1000120000001002 :=
  nodePacked 28 2 false
    [(0xefffedb7efdf6054, .force 10 5 (.fork 11 7 8)),
    (0x420, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0x980, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [35, 38] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289041_8104800000018,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289041_8024800000018,
     True.intro⟩

public theorem win_208209_2000024800000002 : Winning 28 0x208209 0x2000024800000002 :=
  nodePacked 44 2 false
    [(0xdfffedb7ffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 63 42 (.force 46 29 (.fork 47 31 45))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2000070000000002 : Winning 28 0x208209 0x2000070000000002 :=
  nodePacked 43 2 false
    [(0xdffff0ffffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 63 23 (.force 47 31 (.force 46 29 (.force 45 44 (.fork 30 60 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_20000e0000000002 : Winning 28 0x208209 0x20000e0000000002 :=
  nodePacked 40 2 false
    [(0xdffff0ffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 12 6 (.force 14 13 (.force 60 20 (.force 28 44 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2000120800000002 : Winning 28 0x208209 0x2000120800000002 :=
  nodePacked 38 2 false
    [(0xdfffedb7ffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 6 12 (.force 22 54 (.force 23 20 (.fork 63 42 43))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_2000124000000002 : Winning 28 0x208209 0x2000124000000002 :=
  nodePacked 35 2 false
    [(0xdfffedb7ffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 63 42 (.force 43 23 (.fork 47 31 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8000020000000062 : Winning 28 0x208209 0x8000020000000062 :=
  nodePacked 4 2 false
    [(0x7ffffdffffdf6004, .force 11 7 (.fork 8 10 12)),
    (0xc80, .force 12 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x1100, .force 7 11 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 26 48 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8000020000000412 : Winning 28 0x208209 0x8000020000000412 :=
  nodePacked 26 2 false
    [(0x7ffefdde7bde79e4, .force 16 31 (.fork 48 32 37)),
    (0x1000080010000, .force 7 11 (.force 12 6 (.force 14 13 (.force 38 50 (.force 51 25 (.force 39 27 (.force 23 55 (.force 22 20 (.force 30 18 (.force 46 62 (.fork 34 17 42))))))))))),
    (0x100000000, .force 12 6 (.force 14 13 (.force 16 31 (.force 38 50 (.force 25 51 (.force 24 27 (.fork 48 36 37))))))),
    (0x2000000000, .force 12 6 (.force 14 13 (.force 16 31 (.force 38 50 (.force 25 51 (.force 24 27 (.fork 48 32 36)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8000020000000442 : Winning 28 0x208209 0x8000020000000442 :=
  nodePacked 51 2 false
    [(0x7ff2ed907bd039b0, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0xc00030000, .force 7 11 (.force 39 27 (.force 55 23 (.force 38 4 (.force 37 36 (.force 52 22 (.fork 53 5 54))))))),
    (0x5106300040000, .force 27 39 (.force 17 34 (.force 25 29 (.force 26 24 (.force 31 16 (.fork 19 23 35)))))),
    (0x84080000, .force 17 34 (.force 25 29 (.force 11 7 (.force 27 39 (.force 59 43 (.force 12 38 (.fork 8 4 42)))))))]
    [2, 14] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_2022000004000021,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_2202000004000021,
     True.intro⟩

public theorem win_208209_8000020000000842 : Winning 28 0x208209 0x8000020000000842 :=
  nodePacked 38 2 false
    [(0x7652fd9ffbdf0084, .force 4 55 (.force 12 8 (.force 14 13 (.force 26 50 (.force 5 10 (.fork 37 48 53)))))),
    (0x84000000001110, .force 5 10 (.force 37 53 (.force 39 36 (.force 51 27 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 48 26 33)))))))),
    (0x21002000006420, .force 4 55 (.force 12 8 (.force 51 25 (.force 19 35 (.force 17 34 (.force 16 18 (.force 27 39 (.fork 31 23 26)))))))),
    (0x808000000000000, .force 5 10 (.force 37 53 (.force 39 36 (.force 55 4 (.force 7 23 (.force 52 22 (.force 48 26 (.force 56 60 (.force 32 16 (.force 42 47 (.force 34 46 (.fork 33 18 35))))))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_1000040002000124,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401409_1800040000000124,
     True.intro⟩

public theorem win_208209_8000020000001022 : Winning 28 0x208209 0x8000020000001022 :=
  nodePacked 51 2 false
    [(0x51063840d0004, .force 17 34 (.force 11 7 (.force 27 39 (.force 59 43 (.force 8 10 (.fork 25 29 42)))))),
    (0x7ff2ad905bd06dd0, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0xc00020000, .force 39 27 (.force 7 11 (.force 55 23 (.force 38 4 (.force 37 36 (.force 52 22 (.force 54 53 (.force 60 57 (.fork 48 26 56)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_20004002821,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_100020004002021,
     True.intro⟩

public theorem win_208209_8000020000001082 : Winning 28 0x208209 0x8000020000001082 :=
  nodePacked 17 2 false
    [(0x7adeb9dcdbd06154, .force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 19 33))))),
    (0x521042004050c20, .force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.force 22 20 (.fork 25 28 29)))))),
    (0x300080000, .force 51 34 (.force 5 10 (.force 37 53 (.force 48 26 (.force 49 50 (.fork 25 13 29)))))),
    (0x400000000000, .force 29 25 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228209_8000020020001082,
     True.intro⟩

public theorem win_208209_8000020000001402 : Winning 28 0x208209 0x8000020000001402 :=
  nodePacked 51 2 false
    [(0x5002304040004, .force 27 39 (.force 19 35 (.force 23 31 (.force 22 20 (.force 25 28 (.fork 17 29 34)))))),
    (0x7ff2ad905bd069f0, .force 17 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))),
    (0x100c00030000, .force 39 27 (.force 7 11 (.force 55 23 (.force 38 4 (.force 37 36 (.force 53 5 (.fork 52 22 54))))))),
    (0x4000080000, .force 17 34 (.force 29 25 (.force 39 27 (.force 7 11 (.force 23 55 (.force 22 20 (.force 37 52 (.force 53 5 (.force 26 48 (.force 31 16 (.fork 30 18 28))))))))))),
    (0x80000000, .force 17 34 (.force 19 35 (.force 39 27 (.force 7 11 (.force 23 55 (.force 22 20 (.fork 25 28 29)))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_2020004000821,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2002608002_102020004000021,
     True.intro⟩

public theorem win_208209_8000020000001802 : Winning 28 0x208209 0x8000020000001802 :=
  nodePacked 26 2 false
    [(0x7ffebdde5bde65f4, .force 16 31 (.fork 48 32 37)),
    (0x180010000, .force 5 10 (.fork 37 48 53))]
    [29, 37, 46, 48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2401409_8040008008104,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 16 31 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 58 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym103 (by decide +kernel) (by decide +kernel) win_100400710d001_100c003008212010)))),
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_2401409_8048000008104,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2401409_1008040000008104,
     True.intro⟩

public theorem win_208209_8000020020001002 : Winning 28 0x208209 0x8000020020001002 :=
  nodePacked 46 2 false
    [(0x7fffbdffdfdf6054, .force 11 7 (.fork 10 5 8)),
    (0x180, .force 5 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 32 16 (.force 42 47 (.fork 34 35 38)))))))]
    [5, 10, 11] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204009041_1004000044408,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204009041_1004000044028,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_204009041_1004000044018,
     True.intro⟩

public theorem win_208209_8000420000001002 : Winning 28 0x208209 0x8000420000001002 :=
  nodePacked 29 2 false
    [(0x7fffbdffdfdf6054, .force 10 5 (.fork 11 7 8)),
    (0xda0, .force 17 25 (.force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_8020020000000060 : Winning 28 0x208209 0x8020020000000060 :=
  nodePacked 48 1 false
    [(0x7edefdde7bde7516, .force 7 11 (.force 16 32 (.fork 26 31 37))),
    (0x100002084000800, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 26 37 (.force 27 24 (.fork 51 34 39)))))))]
    [7] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2006280001_8040111010000,
     True.intro⟩

public theorem win_208209_b000020000000002 : Winning 28 0x208209 0xb000020000000002 :=
  nodePacked 62 2 false
    [(0xffffdffffdf7054, .force 10 5 (.fork 11 7 8)),
    (0xca0, .force 12 6 (.force 14 13 (.force 4 8 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37))))))),
    (0x100, .force 7 11 (.force 5 10 (.fork 6 4 12)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208209_e000020000000002 : Winning 28 0x208209 0xe000020000000002 :=
  nodePacked 60 2 false
    [(0xffffdffffdf7054, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 20 40 (.force 30 45 (.force 22 23 (.force 26 18 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208228_80004000800090 : Winning 28 0x208228 0x80004000800090 :=
  nodePacked 39 0 false
    [(0xff7fff3fff5f0d05, .force 13 1 (.fork 12 6 14)),
    (0x7042, .force 37 53 (.force 26 48 (.force 31 16 (.force 0 10 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208228_8000c000000090 : Winning 28 0x208228 0x8000c000000090 :=
  nodePacked 23 0 false
    [(0xff7fff0fff5f0d05, .force 13 1 (.fork 12 6 14)),
    (0x1000007042, .force 37 53 (.force 0 10 (.fork 63 42 43)))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_501441_10007000000090,
     True.intro⟩

public theorem win_208228_4000020004000802 : Winning 28 0x208228 0x4000020004000802 :=
  nodePacked 56 0 false
    [(0x400040008000001, .force 37 53 (.force 12 6 (.force 13 14 (.force 25 49 (.force 38 51 (.force 4 55 (.force 36 39 (.force 48 24 (.fork 52 20 60))))))))),
    (0x404, .force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.force 63 43 (.force 47 31 (.force 42 0 (.fork 37 32 53))))))))),
    (0x40004002005150, .force 53 37 (.force 0 10 (.force 63 42 (.force 58 48 (.force 59 57 (.force 43 23 (.force 51 55 (.force 35 19 (.fork 47 31 39))))))))),
    (0xba07f90ff1df2080, .force 37 53 (.force 0 10 (.force 12 6 (.force 4 8 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))),
    (0xb800b000000000, .force 0 10 (.force 12 6 (.force 8 4 (.force 40 24 (.force 20 60 (.force 23 22 (.fork 63 42 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208228_4100020000000802 : Winning 28 0x208228 0x4100020000000802 :=
  nodePacked 26 0 false
    [(0xbedefddffbdf75d5, .fork 37 48 53),
    (0x21002000000000, .force 0 10 (.force 31 16 (.fork 63 42 47)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_6004004020 : Winning 28 0x208409 0x6004004020 :=
  nodePacked 50 1 false
    [(0x7000010000500006, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xffbf00ffb8f3bd0, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x20000000000, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0x80000c0000000000, .force 11 7 (.force 9 8 (.force 1 2 (.force 41 61 (.force 25 57 (.force 17 29 (.force 49 33 (.fork 51 34 48))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202681000_1101000010040008,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202681000_1011000010040008,
     True.intro⟩

public theorem win_208409_1000005001020 : Winning 28 0x208409 0x1000005001020 :=
  nodePacked 36 1 false
    [(0x7000020000500006, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xffef1eff00f6bd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000800000, .force 1 2 (.force 7 11 (.force 41 61 (.force 60 22 (.force 20 40 (.force 4 52 (.force 38 55 (.force 37 39 (.fork 45 30 33))))))))),
    (0xc0000000000, .force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 52 37 (.fork 20 4 23))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209401_1000004440028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200209401_1000044040028,
     True.intro⟩

public theorem win_208409_1001004001020 : Winning 28 0x208409 0x1001004001020 :=
  nodePacked 24 1 false
    [(0x7000020000500006, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xffef1effa0f6bd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80000c0000800000, .force 1 2 (.force 11 7 (.force 8 9 (.force 41 61 (.force 40 56 (.fork 60 20 22))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_4002004004020 : Winning 28 0x208409 0x4002004004020 :=
  nodePacked 38 1 false
    [(0xff7bff9ffbdf2046, .force 4 55 (.force 8 12 (.fork 11 7 9))),
    (0x80000000001b90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_20002000000222 : Winning 28 0x208409 0x20002000000222 :=
  nodePacked 13 2 false
    [(0x77c7735777175104, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x818088808c808d0, .force 12 14 (.force 63 42 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47)))))),
    (0x840080000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 45 61 (.force 60 30 (.force 44 28 (.fork 41 22 35))))))))),
    (0x8000000000000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 16 18 (.force 27 39 (.fork 31 23 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_2000002000000222 : Winning 28 0x208409 0x2000002000000222 :=
  nodePacked 13 2 false
    [(0x5f773b9edddd08c4, .force 12 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46)))))),
    (0x10, .force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))),
    (0x88c04122025100, .force 11 7 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))),
    (0x40000000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 31 30 47)))))))))),
    (0x8000000000000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 16 18 (.force 27 39 (.fork 31 23 26)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208409_80200020000000a0 : Winning 28 0x208409 0x80200020000000a0 :=
  nodePacked 48 1 false
    [(0x2000000000006, .force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x7fc4ffd0ff907b00, .force 32 16 (.force 1 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 1 2 (.force 33 18 (.force 17 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 22 (.force 52 56 (.fork 51 34 54))))))))),
    (0x8000e000e0000, .force 16 32 (.force 26 31 (.force 1 2 (.force 41 61 (.force 56 11 (.fork 60 22 52))))))]
    [4, 6, 22, 52] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2084600001_1040100070000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2084600001_10401000d0000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2084600001_1040100050008,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_2084600001_1040300050000,
     True.intro⟩

end TicTacToe.Qubic
