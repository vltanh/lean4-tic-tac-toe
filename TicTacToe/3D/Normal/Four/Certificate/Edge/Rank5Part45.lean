module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_2004600002_2000240000002020 : Winning 28 0x2004600002 0x2000240000002020 :=
  nodePacked 29 0 false
    [(0xdfffdbdf0b9adfdd, .force 30 18 (.fork 31 16 28)),
    (0xd0050000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2000240020000020 : Winning 28 0x2004600002 0x2000240020000020 :=
  nodePacked 13 0 false
    [(0xd7fddbdd0990dedd, .force 49 25 (.force 16 31 (.force 17 33 (.fork 18 19 30)))),
    (0x8020002d20f0100, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 12 14 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2022040200000000 : Winning 28 0x2004600002 0x2022040200000000 :=
  nodePacked 57 0 false
    [(0xddddfbdd2000fffd, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0xdb9f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_2220040200000000 : Winning 28 0x2004600002 0x2220040200000000 :=
  nodePacked 49 0 false
    [(0xddddfbdd6006dffd, .force 20 23 (.force 16 31 (.force 28 24 (.fork 25 13 19)))),
    (0x9b992000, .force 7 52 (.force 15 48 (.force 3 11 (.force 30 18 (.fork 60 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_4000070000000020 : Winning 28 0x2004600002 0x4000070000000020 :=
  nodePacked 43 0 false
    [(0x2eeef0dffb0f7755, .force 7 52 (.force 15 48 (.force 3 11 (.fork 23 20 63)))),
    (0x9111000000108888, .force 18 30 (.force 16 31 (.force 17 19 (.force 49 33 (.fork 25 13 29))))),
    (0x800000, .force 18 30 (.force 48 15 (.force 3 33 (.force 0 2 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_40000e0000000020 : Winning 28 0x2004600002 0x40000e0000000020 :=
  nodePacked 40 0 false
    [(0x1111000000008cd9, .force 30 18 (.force 23 20 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0xaeeef0dffb0f7304, .force 52 7 (.force 48 15 (.force 60 56 (.fork 20 0 23)))),
    (0x900000, .force 16 31 (.force 48 15 (.force 0 32 (.force 3 2 (.fork 18 30 33)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600002_7000040000000020 : Winning 28 0x2004600002 0x7000040000000020 :=
  nodePacked 63 0 false
    [(0xffe7bdf7b9e7fdd, .force 31 16 (.fork 15 47 48)),
    (0x1000000008000, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x800080010000, .force 23 20 (.force 3 43 (.force 15 48 (.fork 7 11 52))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_4003001080 : Winning 28 0x2004600010 0x4003001080 :=
  nodePacked 51 0 false
    [(0x8420840100006821, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.fork 48 15 33))))),
    (0x7bd67b9e789e0746, .force 48 15 (.force 16 31 (.force 0 32 (.force 53 5 (.fork 63 42 58))))),
    (0x80010008, .force 20 23 (.force 5 53 (.force 36 52 (.force 15 48 (.force 0 10 (.force 60 40 (.fork 30 18 45))))))),
    (0x8000, .force 18 30 (.force 16 31 (.force 17 19 (.force 0 34 (.force 48 32 (.force 49 50 (.fork 33 1 3)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004681000_800c002018000,
     True.intro⟩

public theorem win_2004600010_4003008080 : Winning 28 0x2004600010 0x4003008080 :=
  nodePacked 12 0 false
    [(0x101, .force 5 53 (.force 20 23 (.force 30 18 (.force 31 16 (.force 29 28 (.force 36 52 (.force 46 63 (.force 62 14 (.force 42 2 (.force 32 47 (.force 40 44 (.force 41 43 (.force 3 60 (.force 1 61 (.fork 9 6 13))))))))))))))),
    (0x76fe7a9e789e6666, .force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))),
    (0x80010000, .force 0 8 (.force 5 53 (.force 20 23 (.force 36 52 (.force 40 60 (.force 32 44 (.fork 42 47 63))))))),
    (0x8901840100000000, .force 5 53 (.force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.fork 0 8 40))))))),
    (0x10000000000, .force 5 53 (.force 20 23 (.force 30 18 (.force 31 16 (.force 29 28 (.force 63 46 (.fork 0 8 42)))))))]
    [3, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601010_4003008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601010_4003008880,
     True.intro⟩

public theorem win_2004600010_1004003000080 : Winning 28 0x2004600010 0x1004003000080 :=
  nodePacked 12 0 false
    [(0x72defa9ff89f6246, .force 0 8 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x8, .force 0 8 (.force 5 53 (.force 15 10 (.force 31 16 (.fork 63 42 47))))),
    (0x8420000000008c20, .force 0 8 (.force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 60 40 44)))))),
    (0x900050000000100, .force 20 23 (.force 30 18 (.force 31 16 (.force 28 29 (.force 60 44 (.force 45 15 (.fork 41 3 33)))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601010_1004003000081,
     True.intro⟩

public theorem win_2004600010_400400000d000 : Winning 28 0x2004600010 0x400400000d000 :=
  nodePacked 13 0 false
    [(0xffe3ff8ff90f0f6f, .force 20 23 (.fork 52 7 36)),
    (0x10001000900080, .force 25 49 (.force 16 31 (.force 17 29 (.fork 18 19 30))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004602010_400400200d000,
     moveForcesPacked 25 49 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_2006600082_1110020000008808),
     True.intro⟩

public theorem win_2004600010_400400000e000 : Winning 28 0x2004600010 0x400400000e000 :=
  nodePacked 12 0 false
    [(0xffcbff9ffb9f0f0f, .force 5 53 (.fork 7 6 52)),
    (0x300000000000e0, .force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_4004002001080 : Winning 28 0x2004600010 0x4004002001080 :=
  nodePacked 51 0 false
    [(0xfff2ff0f70066f6f, .force 23 20 (.force 15 48 (.force 27 39 (.fork 31 16 19)))),
    (0x908000, .force 18 30 (.force 16 31 (.force 19 17 (.force 3 35 (.force 33 48 (.fork 41 45 60)))))),
    (0x9089090000, .force 18 30 (.force 23 20 (.force 48 15 (.force 3 33 (.force 63 43 (.fork 53 5 58)))))),
    (0x1000000000000, .force 18 30 (.force 16 31 (.force 17 19 (.force 0 34 (.force 5 53 (.force 10 15 (.fork 42 58 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_4004002005000 : Winning 28 0x2004600010 0x4004002005000 :=
  nodePacked 51 0 false
    [(0xffc3ff9ff99f0f0f, .force 7 52 (.fork 5 6 53)),
    (0x300000000020e0, .force 15 48 (.force 23 20 (.force 27 39 (.fork 31 16 19))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_2004681000_b004002002000,
     True.intro⟩

public theorem win_2004600010_5004002000080 : Winning 28 0x2004600010 0x5004002000080 :=
  nodePacked 12 0 false
    [(0x101, .force 16 31 (.force 20 23 (.force 28 24 (.force 30 18 (.force 60 44 (.force 45 15 (.fork 41 3 33))))))),
    (0x73d0fb9ff99f6246, .force 0 8 (.force 5 53 (.force 10 15 (.fork 42 58 63)))),
    (0x8c20040000008c28, .force 16 31 (.force 20 23 (.force 28 24 (.force 60 44 (.fork 0 8 40)))))]
    [49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601010_7004002000080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601010_d004002000080,
     True.intro⟩

public theorem win_2004600010_8004003000080 : Winning 28 0x2004600010 0x8004003000080 :=
  nodePacked 12 0 false
    [(0x8900050000000101, .force 15 48 (.force 30 18 (.force 60 45 (.force 28 44 (.fork 31 16 29))))),
    (0x76f07a9e789eee6e, .force 0 8 (.force 16 31 (.force 32 48 (.fork 42 47 63)))),
    (0x7800180010000, .force 0 8 (.force 5 53 (.force 10 15 (.fork 42 58 63))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_1010004000010020 : Winning 28 0x2004600010 0x1010004000010020 :=
  nodePacked 0 1 false
    [(0x6fee9099aa0a7fc6, .force 48 15 (.force 23 20 (.force 63 42 (.force 3 43 (.fork 18 30 33))))),
    (0x2b0211900008, .force 42 63 (.force 12 8 (.force 62 2 (.force 30 18 (.force 14 46 (.fork 15 13 48)))))),
    (0x440008000, .force 8 12 (.force 42 63 (.force 10 58 (.force 11 9 (.force 25 59 (.force 24 27 (.fork 56 40 41))))))),
    (0x8000440000040000, .force 12 8 (.force 48 15 (.force 24 36 (.force 25 27 (.force 17 29 (.force 49 13 (.fork 51 34 50)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600011_1011004000010020,
     True.intro⟩

public theorem win_2004600010_1010004080000020 : Winning 28 0x2004600010 0x1010004080000020 :=
  nodePacked 24 0 false
    [(0xeeeeff9f6006ffcf, .force 20 23 (.force 28 16 (.fork 25 19 27))),
    (0x10000, .force 48 15 (.force 12 36 (.force 0 8 (.force 63 42 (.force 25 27 (.fork 29 17 46)))))),
    (0x10000001a980000, .force 48 15 (.force 12 36 (.force 0 8 (.force 32 16 (.fork 42 47 63)))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2005600010_1011004080000020,
     True.intro⟩

public theorem win_2004600010_1011004000000020 : Winning 28 0x2004600010 0x1011004000000020 :=
  nodePacked 56 0 false
    [(0xeee6ff8f2000efcf, .force 20 23 (.force 16 31 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0x101b901000, .force 41 11 (.force 1 61 (.force 33 45 (.force 17 49 (.force 16 31 (.fork 18 19 30)))))),
    (0x80090000, .force 41 11 (.force 61 1 (.force 45 33 (.force 13 29 (.force 49 25 (.force 57 53 (.force 58 59 (.force 42 10 (.force 62 2 (.force 47 32 (.force 0 63 (.force 46 44 (.fork 30 14 18))))))))))))),
    (0x60000, .force 31 16 (.force 23 20 (.force 41 11 (.force 61 1 (.force 19 27 (.force 28 25 (.force 29 30 (.fork 45 13 33)))))))),
    (0x8000040000000, .force 20 23 (.force 41 11 (.force 61 1 (.force 45 33 (.force 13 29 (.force 16 31 (.force 28 24 (.fork 25 19 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_1080000002800080 : Winning 28 0x2004600010 0x1080000002800080 :=
  nodePacked 39 0 false
    [(0x8001800080018001, .force 38 36 (.force 50 14 (.force 54 6 (.force 62 58 (.force 2 42 (.fork 18 30 34)))))),
    (0x6a0e7b5f791e7b4e, .force 5 53 (.force 15 48 (.force 0 10 (.force 31 16 (.fork 63 42 47))))),
    (0x570040000000420, .force 16 31 (.force 48 15 (.force 0 32 (.force 36 38 (.fork 12 8 24)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600010_1080040000800080 : Winning 28 0x2004600010 0x1080040000800080 :=
  nodePacked 39 0 false
    [(0xee60fb0ff11f0f6f, .force 38 36 (.force 14 50 (.force 15 48 (.force 12 13 (.fork 51 25 27))))),
    (0x1000008001000, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.force 20 24 (.fork 36 38 52)))))),
    (0x11e000002006000, .force 16 31 (.force 48 15 (.force 0 32 (.force 36 38 (.fork 12 8 24))))),
    (0x8000, .force 16 31 (.force 36 38 (.force 20 52 (.force 53 5 (.force 28 24 (.force 19 25 (.fork 18 17 30))))))),
    (0x5000000000, .force 16 31 (.force 18 30 (.force 15 48 (.force 17 19 (.force 27 51 (.fork 25 24 29))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000000000311 : Winning 28 0x2004600020 0x20000000000311 :=
  nodePacked 12 1 false
    [(0xffdeffcf6a0e60ce, .force 20 23 (.force 48 15 (.force 24 36 (.fork 16 28 31)))),
    (0x1000000008000, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x1091910000, .force 18 30 (.force 52 7 (.force 48 15 (.force 3 33 (.fork 60 41 56)))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601020_20000000000711,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601020_20000000000b11,
     True.intro⟩

public theorem win_2004600020_20000000001211 : Winning 28 0x2004600020 0x20000000001211 :=
  nodePacked 8 1 false
    [(0xeecefdddbb9b0406, .force 48 15 (.force 52 7 (.force 60 56 (.force 18 30 (.fork 3 33 41))))),
    (0x111102020000e880, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x40000, .force 16 31 (.force 20 23 (.force 52 7 (.force 24 28 (.force 56 40 (.fork 48 15 60)))))),
    (0x40000000, .force 48 15 (.force 52 7 (.force 23 20 (.force 31 16 (.force 27 19 (.force 24 25 (.fork 56 40 60)))))))]
    [3, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600120_20000000001219,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600120_20000000001251,
     True.intro⟩

public theorem win_2004600020_20000000002444 : Winning 28 0x2004600020 0x20000000002444 :=
  nodePacked 14 0 false
    [(0xff4bff0ffb0f9b0b, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 50)))),
    (0x9400d000000090, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x900000, .force 15 48 (.force 30 18 (.force 60 45 (.force 3 41 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000000006440 : Winning 28 0x2004600020 0x20000000006440 :=
  nodePacked 2 0 false
    [(0xffdfffdf20000b9b, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0xdb9f1000, .force 15 48 (.force 7 52 (.force 3 11 (.force 0 1 (.fork 42 62 63)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600024_2000000000e440,
     True.intro⟩

public theorem win_2004600020_20000000100700 : Winning 28 0x2004600020 0x20000000100700 :=
  nodePacked 11 0 false
    [(0x7bceffdffb8f7057, .force 15 48 (.fork 7 3 52)),
    (0x8411000000008088, .force 16 31 (.force 18 30 (.force 17 19 (.force 29 25 (.force 41 56 (.force 1 61 (.fork 33 45 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000000100e00 : Winning 28 0x2004600020 0x20000000100e00 :=
  nodePacked 8 0 false
    [(0xeeceddddbb8b7057, .force 18 30 (.force 48 15 (.force 3 33 (.force 52 7 (.fork 60 41 56))))),
    (0x1100220240040008, .force 7 52 (.force 16 31 (.force 48 15 (.force 0 32 (.fork 4 6 12))))),
    (0x10000000000080, .force 16 31 (.force 18 30 (.force 48 15 (.force 3 33 (.force 0 32 (.force 1 2 (.fork 41 60 61))))))),
    (0x1000000008000, .force 7 52 (.force 4 6 (.force 30 18 (.force 31 16 (.force 28 29 (.force 19 25 (.force 23 27 (.fork 55 38 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000020000444 : Winning 28 0x2004600020 0x20000020000444 :=
  nodePacked 14 0 false
    [(0xff4bff0fdb0fbb0b, .force 23 20 (.force 7 52 (.force 55 39 (.fork 38 4 50)))),
    (0x9400d000000090, .force 16 31 (.force 20 23 (.force 18 30 (.force 28 24 (.fork 19 17 25))))),
    (0x900000, .force 15 48 (.force 12 13 (.force 38 50 (.force 51 25 (.fork 39 27 36)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000020004440 : Winning 28 0x2004600020 0x20000020004440 :=
  nodePacked 2 0 false
    [(0xffdfffdf0000bb9b, .force 16 31 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))),
    (0xdb9f0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20000040000281 : Winning 28 0x2004600020 0x20000040000281 :=
  nodePacked 25 1 false
    [(0xffdfffdf2006fd5e, .force 24 27 (.force 16 31 (.fork 28 19 20))),
    (0x90990000, .force 48 15 (.force 49 13 (.force 51 50 (.force 12 38 (.fork 24 27 36))))),
    (0x9000000, .force 17 29 (.force 48 15 (.force 49 13 (.force 33 1 (.force 3 18 (.fork 41 45 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20004000004404 : Winning 28 0x2004600020 0x20004000004404 :=
  nodePacked 6 0 false
    [(0xffcfff9ffb9fbb0b, .fork 7 4 52),
    (0x10000000000090, .force 18 30 (.force 20 23 (.force 16 31 (.force 28 24 (.fork 19 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20004000004440 : Winning 28 0x2004600020 0x20004000004440 :=
  nodePacked 2 0 false
    [(0xffdfff9f0002bb9b, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29))))),
    (0xfb9d0000, .force 7 52 (.force 15 48 (.force 3 11 (.force 0 1 (.fork 42 62 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20020000000248 : Winning 28 0x2004600020 0x20020000000248 :=
  nodePacked 12 0 false
    [(0x7dcef5cff80f6507, .force 20 23 (.force 48 15 (.force 36 24 (.fork 52 4 7)))),
    (0x10081001900890, .force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42)))),
    (0x1000000008000, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x8000000000000000, .force 23 20 (.force 31 16 (.force 19 27 (.force 30 18 (.fork 28 25 29)))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601020_20020002000248,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004601020_220020000000248,
     True.intro⟩

public theorem win_2004600020_20020000001048 : Winning 28 0x2004600020 0x20020000001048 :=
  nodePacked 9 0 false
    [(0x7fdff5df0800ed97, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0xb20b0000, .force 15 48 (.force 0 10 (.force 20 23 (.force 60 40 (.fork 30 18 45))))),
    (0x40040000, .force 13 1 (.force 25 49 (.force 24 27 (.force 16 31 (.fork 20 23 28))))),
    (0x8000080001900000, .force 16 31 (.force 13 1 (.force 18 30 (.force 19 17 (.fork 25 28 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_20020000008880 : Winning 28 0x2004600020 0x20020000008880 :=
  nodePacked 3 0 false
    [(0xffdffddf01007757, .force 23 20 (.force 30 18 (.force 31 16 (.force 28 29 (.fork 19 25 27))))),
    (0xb0030000, .force 23 20 (.force 63 43 (.force 42 0 (.force 2 62 (.force 10 58 (.force 14 6 (.force 18 30 (.fork 50 34 38)))))))),
    (0x40040000, .force 23 20 (.force 31 16 (.force 19 27 (.force 51 35 (.force 63 43 (.force 59 55 (.force 42 0 (.fork 25 8 28)))))))),
    (0xa980000, .force 18 30 (.force 48 33 (.force 16 31 (.force 0 32 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_21040000800400 : Winning 28 0x2004600020 0x21040000800400 :=
  nodePacked 41 0 false
    [(0x5bdcd9ddd91dd9dd, .force 33 45 (.force 1 61 (.force 49 17 (.fork 13 9 25)))),
    (0x2, .force 3 60 (.force 30 18 (.force 31 16 (.force 29 28 (.force 45 33 (.force 13 61 (.fork 25 17 49))))))),
    (0x2000002000200, .force 30 18 (.force 31 16 (.force 29 28 (.force 61 1 (.fork 45 13 33))))),
    (0x2000, .force 1 61 (.force 3 60 (.force 30 18 (.force 31 16 (.force 29 28 (.force 17 25 (.fork 33 45 49))))))),
    (0x2000200220020000, .force 3 60 (.force 7 52 (.force 56 11 (.force 6 4 (.force 9 12 (.force 13 1 (.fork 25 49 57)))))))]
    [58, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6006200020_421040020000400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_6006200020_8021040020000400,
     True.intro⟩

public theorem win_2004600020_28000010020001 : Winning 28 0x2004600020 0x28000010020001 :=
  nodePacked 34 1 false
    [(0xff07ff1be90def0e, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))),
    (0xc000c002901050, .force 30 18 (.force 15 48 (.force 60 45 (.force 3 41 (.fork 7 11 52))))),
    (0x10000000000080, .force 18 30 (.force 2 50 (.force 42 62 (.force 32 47 (.force 33 35 (.fork 48 3 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_28000410000001 : Winning 28 0x2004600020 0x28000410000001 :=
  nodePacked 17 1 false
    [(0xffd7ffdb0b90ffde, .force 16 31 (.fork 18 19 30)),
    (0xe00d0000, .force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_30000040000201 : Winning 28 0x2004600020 0x30000040000201 :=
  nodePacked 4 1 false
    [(0xff0fff9fbb9ffd0e, .force 6 7 (.fork 38 54 55)),
    (0x40000000000040, .force 55 38 (.force 31 16 (.force 23 20 (.force 27 19 (.force 39 7 (.fork 15 48 51)))))),
    (0x80, .force 38 55 (.force 54 6 (.force 14 50 (.force 39 36 (.force 15 48 (.force 12 13 (.fork 51 25 27))))))),
    (0x4000000000, .force 7 6 (.force 15 48 (.force 3 11 (.force 23 20 (.force 63 43 (.fork 31 16 47))))))]
    [55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600030_b0000040000201,
     True.intro⟩

public theorem win_2004600020_70000000000201 : Winning 28 0x2004600020 0x70000000000201 :=
  nodePacked 55 1 false
    [(0xff0fff1ffb0fed06, .force 4 38 (.force 7 6 (.fork 23 20 39))),
    (0x1048, .force 23 20 (.force 39 7 (.fork 38 4 36))),
    (0xc000900090, .force 18 30 (.force 16 31 (.force 19 17 (.force 48 15 (.force 3 33 (.force 51 35 (.force 49 50 (.fork 25 13 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_70000000002400 : Winning 28 0x2004600020 0x70000000002400 :=
  nodePacked 55 0 false
    [(0xff0fff1ffb0fdb0f, .force 23 20 (.force 4 38 (.fork 7 6 39))),
    (0xc0009000d0, .force 18 30 (.force 16 31 (.force 48 15 (.force 3 33 (.force 0 32 (.force 2 1 (.fork 42 62 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_70020000000008 : Winning 28 0x2004600020 0x70020000000008 :=
  nodePacked 55 0 false
    [(0xff0ffd0ffb0fff07, .force 23 20 (.force 7 39 (.fork 4 6 38))),
    (0xd0009000d0, .force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_b0000000000201 : Winning 28 0x2004600020 0xb0000000000201 :=
  nodePacked 54 1 false
    [(0xff0fff5f2000fd5e, .force 20 23 (.force 18 30 (.force 16 31 (.force 28 24 (.fork 19 17 25))))),
    (0x809b9b0080, .force 38 6 (.force 18 30 (.force 50 14 (.force 62 58 (.fork 2 34 42))))),
    (0x40040000, .force 48 15 (.force 38 6 (.force 50 14 (.force 51 49 (.force 62 58 (.force 12 25 (.fork 36 24 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_b0000000000801 : Winning 28 0x2004600020 0xb0000000000801 :=
  nodePacked 54 1 false
    [(0x3b0afb9bbb9bb39a, .force 38 6 (.force 18 30 (.force 50 14 (.force 62 58 (.fork 2 34 42))))),
    (0xc405044000004444, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x440040000, .force 16 31 (.force 48 15 (.force 38 6 (.force 36 39 (.force 24 12 (.fork 20 23 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_b0000000002400 : Winning 28 0x2004600020 0xb0000000002400 :=
  nodePacked 54 0 false
    [(0xff0fffdf0800dbdf, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0xb39b0000, .force 18 30 (.force 38 6 (.force 50 14 (.force 2 34 (.fork 62 42 58))))),
    (0x40040000, .force 16 31 (.force 48 15 (.force 38 6 (.force 36 39 (.force 24 12 (.force 14 50 (.fork 20 23 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_b0020000000008 : Winning 28 0x2004600020 0xb0020000000008 :=
  nodePacked 54 0 false
    [(0x9101840300008401, .force 18 30 (.force 16 31 (.force 19 17 (.force 28 25 (.fork 20 23 24))))),
    (0x6e0e79dc7b9a7bd6, .force 31 16 (.force 15 48 (.force 63 47 (.fork 0 10 42)))),
    (0x80050000, .force 38 6 (.force 50 14 (.force 58 62 (.force 10 42 (.fork 15 0 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_222000000100400 : Winning 28 0x2004600020 0x222000000100400 :=
  nodePacked 61 0 false
    [(0xcddcddddbb8b7bd5, .force 18 30 (.force 41 1 (.force 33 45 (.fork 48 3 15)))),
    (0x22024004000a, .force 31 16 (.force 15 48 (.force 63 47 (.force 62 60 (.fork 42 0 2))))),
    (0x1001000000008000, .force 16 31 (.force 18 30 (.force 17 19 (.force 29 25 (.force 45 13 (.fork 41 1 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_421020000000800 : Winning 28 0x2004600020 0x421020000000800 :=
  nodePacked 63 0 false
    [(0x840180018401, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x7bde79de7b9e73de, .force 31 16 (.force 15 47 (.fork 0 10 42)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_421040000000400 : Winning 28 0x2004600020 0x421040000000400 :=
  nodePacked 63 0 false
    [(0x6a4efb0ffb0ffb0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x900000, .force 30 18 (.force 31 16 (.force 15 47 (.force 60 45 (.force 61 62 (.fork 41 1 3))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_2022000000100400 : Winning 28 0x2004600020 0x2022000000100400 :=
  nodePacked 57 0 false
    [(0xccccfdddbb8b7357, .force 52 7 (.force 48 15 (.force 60 56 (.force 18 30 (.fork 3 33 41))))),
    (0x1101020200008808, .force 30 18 (.force 31 16 (.force 28 29 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 19 25 27)))))))),
    (0x10000000000080, .force 30 18 (.force 31 16 (.force 28 29 (.force 15 48 (.force 63 47 (.force 19 25 (.force 23 27 (.force 3 43 (.fork 60 41 45))))))))),
    (0x40040000, .force 31 16 (.force 15 48 (.force 63 47 (.force 7 52 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 3 11 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_8021020000000800 : Winning 28 0x2004600020 0x8021020000000800 :=
  nodePacked 58 0 false
    [(0x6a0efd1ffb0ff70f, .force 23 20 (.force 7 52 (.force 4 6 (.fork 55 38 39)))),
    (0x11d000c0000000d0, .force 20 23 (.force 16 31 (.force 18 30 (.force 19 17 (.fork 28 24 25))))),
    (0x900000, .force 42 10 (.force 30 18 (.force 62 2 (.force 50 54 (.fork 14 38 46)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600020_8021040000000400 : Winning 28 0x2004600020 0x8021040000000400 :=
  nodePacked 58 0 false
    [(0x6a4efb0ffb0ffb0f, .force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))),
    (0x119000d0000000d0, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x100000, .force 30 18 (.force 31 16 (.force 28 29 (.force 7 52 (.force 4 6 (.force 55 38 (.force 19 25 (.fork 23 27 39))))))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym43 (by decide +kernel) (by decide +kernel) win_2244600000_1220000840008,
     True.intro⟩

public theorem win_2004600040_4000000780 : Winning 28 0x2004600040 0x4000000780 :=
  nodePacked 11 0 false
    [(0xeefedd9dbb9b7037, .force 15 48 (.force 30 18 (.force 60 45 (.fork 41 3 56)))),
    (0x1101220200008008, .force 16 31 (.force 18 30 (.force 19 17 (.force 20 23 (.fork 28 24 25))))),
    (0x40040000, .force 16 31 (.force 48 15 (.force 0 32 (.force 53 5 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000000b80 : Winning 28 0x2004600040 0x4000000b80 :=
  nodePacked 10 0 false
    [(0x21000000000021, .force 2 14 (.fork 42 58 62)),
    (0xffdeff9ffb9f701e, .force 15 48 (.fork 5 0 53))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2004600440_4000008b80,
     True.intro⟩

public theorem win_2004600040_4000010222 : Winning 28 0x2004600040 0x4000010222 :=
  nodePacked 13 0 false
    [(0x40000c09, .force 7 52 (.force 23 20 (.force 25 49 (.force 27 24 (.force 28 19 (.force 39 55 (.fork 15 48 51))))))),
    (0xeeeedd9dbb9a5114, .force 18 30 (.force 48 15 (.force 52 7 (.force 60 56 (.fork 3 33 41))))),
    (0x1110220000000080, .force 15 48 (.force 14 12 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x8000, .force 18 30 (.force 20 23 (.force 25 49 (.force 24 27 (.force 52 7 (.force 36 4 (.force 48 12 (.force 60 56 (.fork 3 33 41))))))))),
    (0x40000, .force 7 52 (.force 15 48 (.force 3 11 (.force 12 14 (.force 25 49 (.force 60 41 (.fork 28 19 44))))))),
    (0x1000200000000, .force 7 52 (.force 18 30 (.force 23 20 (.force 25 49 (.force 17 29 (.force 27 24 (.force 28 19 (.force 39 55 (.force 51 15 (.force 0 34 (.force 42 63 (.force 2 62 (.fork 10 14 58)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000010700 : Winning 28 0x2004600040 0x4000010700 :=
  nodePacked 11 0 false
    [(0xffcfff9ffb9ef00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 18 30 (.force 41 56 (.force 33 45 (.fork 3 48 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000010e00 : Winning 28 0x2004600040 0x4000010e00 :=
  nodePacked 8 0 false
    [(0xffcfff9ffb9ef00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 23 20 (.force 15 48 (.force 30 18 (.force 60 45 (.force 3 41 (.force 63 43 (.force 47 31 (.fork 42 0 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000080222 : Winning 28 0x2004600040 0x4000080222 :=
  nodePacked 13 0 false
    [(0xeeeedd9dbb905515, .force 7 52 (.force 15 48 (.force 30 18 (.force 60 45 (.fork 3 11 41))))),
    (0x1110220200030088, .force 15 48 (.force 14 12 (.force 2 10 (.force 62 42 (.fork 30 18 46))))),
    (0x1000040040800, .force 7 52 (.force 23 20 (.force 25 49 (.force 17 29 (.force 27 24 (.force 39 55 (.force 51 15 (.force 0 34 (.force 42 63 (.force 2 62 (.fork 10 14 58))))))))))),
    (0x8000, .force 18 30 (.force 20 23 (.force 25 49 (.force 17 29 (.force 24 27 (.force 31 16 (.force 52 7 (.force 36 4 (.force 48 12 (.force 3 33 (.fork 60 41 56)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000080700 : Winning 28 0x2004600040 0x4000080700 :=
  nodePacked 11 0 false
    [(0xffcfff9ffb97f00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 18 30 (.force 41 56 (.force 33 45 (.fork 3 48 60))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000080e00 : Winning 28 0x2004600040 0x4000080e00 :=
  nodePacked 8 0 false
    [(0xffcfff9ffb97f00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 15 48 (.force 20 23 (.force 31 16 (.force 63 47 (.force 0 42 (.force 60 40 (.fork 30 18 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000100222 : Winning 28 0x2004600040 0x4000100222 :=
  nodePacked 13 0 false
    [(0xfffdff9f0980dd9d, .force 16 31 (.force 18 30 (.force 25 49 (.fork 17 19 29)))),
    (0x20000b20b0000, .force 48 15 (.force 52 7 (.force 60 56 (.force 18 30 (.fork 3 33 41))))),
    (0x40040000, .force 7 52 (.force 15 48 (.force 3 11 (.force 12 14 (.force 25 49 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4000800222 : Winning 28 0x2004600040 0x4000800222 :=
  nodePacked 13 0 false
    [(0xfffdff9f0910dd9d, .force 18 30 (.force 25 49 (.force 17 29 (.fork 16 19 31)))),
    (0x20000b20b0000, .force 7 52 (.force 15 48 (.force 30 18 (.force 60 45 (.fork 3 11 41))))),
    (0x40040000, .force 7 52 (.force 15 48 (.force 3 11 (.force 12 14 (.force 25 49 (.force 28 19 (.fork 60 41 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4010000222 : Winning 28 0x2004600040 0x4010000222 :=
  nodePacked 13 0 false
    [(0xeeeedd9dab9b5515, .force 7 52 (.force 15 48 (.force 30 18 (.force 60 45 (.fork 3 11 41))))),
    (0x1000000000040808, .force 7 52 (.force 16 31 (.force 23 20 (.force 25 49 (.force 27 24 (.force 39 55 (.fork 15 48 51))))))),
    (0x110220000000080, .force 15 48 (.force 14 12 (.force 2 10 (.force 30 18 (.fork 62 42 46))))),
    (0x8000, .force 18 30 (.force 20 23 (.force 25 49 (.force 24 27 (.force 52 7 (.force 36 4 (.force 48 12 (.force 60 56 (.fork 3 33 41))))))))),
    (0x240000000, .force 7 52 (.force 15 48 (.force 3 11 (.force 12 14 (.force 23 20 (.force 63 43 (.fork 31 16 47))))))),
    (0x1000000000000, .force 7 52 (.force 16 31 (.force 23 20 (.force 25 49 (.force 17 29 (.force 30 18 (.force 27 24 (.force 39 55 (.force 51 15 (.force 0 34 (.force 42 63 (.force 47 32 (.force 2 62 (.fork 10 14 58))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2004600040_4010000700 : Winning 28 0x2004600040 0x4010000700 :=
  nodePacked 11 0 false
    [(0xffcfff9feb9ff00f, .force 5 53 (.fork 7 4 52)),
    (0x300000000000b0, .force 15 48 (.force 30 18 (.force 60 45 (.fork 41 3 56))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
