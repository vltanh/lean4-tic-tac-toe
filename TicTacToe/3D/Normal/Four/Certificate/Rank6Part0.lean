module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_7d_4000000000a282 : Winning 27 0x7d 0x4000000000a282 :=
  nodePacked 42 8 false
    [(0xf3ff07fff0f0d00, .force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))),
    (0x8080008000a01000, .force 14 10 (.force 62 22 (.force 46 30 (.force 34 38 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 51 17 19)))))))),
    (0x70000b0000504000, .force 12 8 (.force 21 63 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_26b_20000000003c04 : Winning 27 0x26b 0x20000000003c04 :=
  nodePacked 41 4 false
    [(0x7dff0fff70f0190, .force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))),
    (0xa800090008b00000, .force 57 25 (.force 60 22 (.force 51 54 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))),
    (0x4000040000400000, .force 4 7 (.force 21 61 (.force 38 55 (.force 35 44 (.force 51 19 (.force 17 34 (.fork 25 29 57))))))),
    (0x1000000000000000, .force 4 7 (.force 21 61 (.force 38 55 (.force 44 35 (.force 63 42 (.force 23 43 (.fork 22 20 54)))))))]
    [14, 15] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20062b_20000000000e054,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20062b_20000000000b054,
     True.intro⟩

public theorem win_114b_2000a34 : Winning 27 0x114b 0x2000a34 :=
  nodePacked 41 7 false
    [(0x4ffff1fffd0fe480, .force 21 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))),
    (0x100000, .force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 22 28))))))),
    (0xa0000c0000200000, .force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 17 34 (.force 33 49 (.force 37 45 (.force 36 39 (.fork 48 18 24))))))))),
    (0x400000, .force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 28))))))),
    (0x800000, .force 21 61 (.force 42 63 (.force 40 43 (.force 24 56 (.force 36 48 (.force 44 32 (.fork 60 20 22))))))),
    (0x1000000000000000, .force 21 61 (.force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 35 44 (.force 51 19 (.force 34 17 (.force 33 32 (.force 37 45 (.force 7 52 (.force 36 39 (.fork 48 18 24)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_142b_200020a044 : Winning 27 0x142b 0x200020a044 :=
  nodePacked 48 4 false
    [(0xfff4ffd079d04b90, .force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))),
    (0x10000, .force 24 36 (.force 8 4 (.force 11 9 (.force 56 40 (.force 26 41 (.force 42 58 (.fork 25 27 59))))))),
    (0x8000e840e0000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))]
    [25, 32, 49] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2082630000_1000034040009,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2082630000_21000034040001,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2082630000_1000234040001,
     True.intro⟩

public theorem win_142b_22000008054 : Winning 27 0x142b 0x22000008054 :=
  nodePacked 48 7 false
    [(0xfff0fdd0fdf84b80, .force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51)))),
    (0x2002000, .force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))),
    (0xe000c00060000, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.force 8 56 (.fork 9 11 13))))))]
    [16, 32, 33] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2082630000_9000034100020,
     moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_2082ed0080_1000003c128028))),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2082630000_b000034100000,
     True.intro⟩

public theorem win_902d_6004442 : Winning 27 0x902d 0x6004442 :=
  nodePacked 24 4 false
    [(0x1100020000100910, .force 48 36 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xeafae8aee8ef2280, .force 8 4 (.force 40 56 (.force 36 48 (.force 60 20 (.fork 44 28 32))))),
    (0x100110000000, .force 4 8 (.force 36 48 (.force 20 52 (.force 60 40 (.force 22 41 (.force 21 23 (.fork 42 62 63))))))),
    (0x10000000000, .force 4 8 (.force 11 7 (.force 36 48 (.force 20 52 (.force 28 16 (.force 60 44 (.force 22 41 (.force 21 23 (.fork 42 62 63))))))))),
    (0x1000000000000, .force 8 4 (.force 40 56 (.force 60 20 (.force 28 44 (.force 30 45 (.force 29 31 (.force 41 22 (.force 42 43 (.fork 63 21 46)))))))))]
    [36, 38, 42, 50, 58] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2984b_402200784),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29849_40002200780,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29849_20002200780,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29849_800000002200780,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_29849_200000002200780,
     True.intro⟩

public theorem win_902d_2004000642 : Winning 27 0x902d 0x2004000642 :=
  nodePacked 42 4 false
    [(0x808004812080110, .force 11 7 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0xb7f7fb97e9b76880, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x4000000000400000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_2004004442 : Winning 27 0x902d 0x2004004442 :=
  nodePacked 42 4 false
    [(0xffbb09fbb1f2b90, .force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))),
    (0x8000000000200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x70004b0040c00000, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38)))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_2006002224,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_2002004002224,
     True.intro⟩

public theorem win_902d_6000000642 : Winning 27 0x902d 0x6000000642 :=
  nodePacked 22 4 false
    [(0xe080050000b00110, .force 11 7 (.force 14 13 (.force 41 60 (.force 26 56 (.force 18 30 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))))),
    (0xf7ff80fff0f6880, .force 8 4 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x1000020000000000, .force 11 7 (.force 14 13 (.force 62 42 (.force 46 30 (.force 63 29 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20904b_e000000624,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20904b_7000000624,
     True.intro⟩

public theorem win_902d_6000004442 : Winning 27 0x902d 0x6000004442 :=
  nodePacked 39 4 false
    [(0x77a37717733f2310, .force 11 7 (.force 27 51 (.force 43 59 (.force 63 23 (.fork 47 31 35))))),
    (0x8810080000000880, .force 51 27 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x800000, .force 11 7 (.force 4 8 (.force 27 51 (.force 43 59 (.force 47 35 (.force 63 31 (.force 42 21 (.force 41 40 (.fork 22 60 62))))))))),
    (0x800880000000, .force 11 7 (.force 27 51 (.force 43 59 (.force 63 23 (.force 42 21 (.force 41 40 (.fork 22 60 62))))))),
    (0x8000000000000, .force 7 11 (.force 23 55 (.force 63 43 (.force 47 31 (.force 46 29 (.force 45 44 (.force 21 42 (.force 22 20 (.fork 60 30 41)))))))))]
    [22, 26, 27, 50, 54] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_20002200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_40002200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_402200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_800000002200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_200000002200780,
     True.intro⟩

public theorem win_902d_a000004442 : Winning 27 0x902d 0xa000004442 :=
  nodePacked 38 4 false
    [(0x8880440000000110, .force 51 25 (.force 34 17 (.force 35 19 (.force 18 50 (.fork 33 32 48))))),
    (0x7777bb1bdddf2a80, .force 8 4 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x200000, .force 51 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 42 62 (.fork 34 17 46)))))),
    (0x422000000, .force 4 8 (.force 21 55 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x8000000000000, .force 4 8 (.force 21 55 (.force 63 42 (.force 46 29 (.force 47 31 (.force 44 45 (.force 41 35 (.fork 60 22 28))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_42000000642 : Winning 27 0x902d 0x42000000642 :=
  nodePacked 26 4 false
    [(0xeee96996e9bf0110, .force 11 7 (.force 14 13 (.force 38 50 (.force 41 56 (.force 44 35 (.fork 60 22 28)))))),
    (0x10020000400880, .force 8 4 (.force 14 13 (.force 38 50 (.force 25 51 (.force 24 27 (.force 40 56 (.force 20 60 (.force 48 36 (.fork 16 28 32))))))))),
    (0x2104812006000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.force 48 33 (.force 17 51 (.fork 16 19 32)))))))),
    (0x4000000000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 48 33 (.force 24 36 (.force 25 27 (.force 19 28 (.fork 16 17 32))))))))),
    (0x1100000000000000, .force 11 7 (.force 14 13 (.force 4 8 (.force 38 50 (.force 25 51 (.force 21 55 (.force 31 16 (.force 29 17 (.fork 63 46 47)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_842000000a60,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_42100000a60,
     True.intro⟩

public theorem win_902d_42000004442 : Winning 27 0x902d 0x42000004442 :=
  nodePacked 39 4 false
    [(0xfbf07b10f3f12b90, .force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x7004e00060000, .force 7 11 (.force 23 55 (.force 27 51 (.force 31 19 (.fork 63 43 47))))),
    (0x80000, .force 11 7 (.force 27 51 (.force 43 59 (.force 63 23 (.fork 47 31 35)))))]
    [26, 27, 32, 47, 51, 58] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_40004200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_404200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_84200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_4210780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_8000004200780,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_29829_400000004200780,
     True.intro⟩

public theorem win_902d_50000004442 : Winning 27 0x902d 0x50000004442 :=
  nodePacked 26 4 false
    [(0xfff050d8fbf02b90, .force 48 37 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0xe8005000f0000, .force 11 7 (.force 41 56 (.force 37 48 (.force 60 22 (.fork 45 30 33))))),
    (0x200000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 37)))))))),
    (0x202000000000, .force 11 7 (.force 41 56 (.force 22 60 (.force 18 30 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 33)))))))),
    (0x1000000000000, .force 11 7 (.force 41 56 (.force 60 22 (.force 45 30 (.force 37 33 (.force 21 53 (.force 31 16 (.force 44 28 (.fork 47 46 63)))))))))]
    [41, 43] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_222000000870,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_202200000870,
     True.intro⟩

public theorem win_902d_802000000642 : Winning 27 0x902d 0x802000000642 :=
  nodePacked 42 4 false
    [(0x2fff70dfff1f6110, .force 11 7 (.force 22 62 (.force 41 60 (.force 63 21 (.fork 43 23 40))))),
    (0x50000b0000c00880, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x8000000000200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_802000004442 : Winning 27 0x902d 0x802000004442 :=
  nodePacked 42 4 false
    [(0xfff70dfff0f2b90, .force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))),
    (0x70000b0000d00000, .force 8 4 (.force 25 59 (.force 21 63 (.force 17 29 (.fork 51 34 38))))),
    (0x8000000000200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_1000000404482 : Winning 27 0x902d 0x1000000404482 :=
  nodePacked 21 4 false
    [(0xa8005000000b10, .force 63 42 (.force 23 43 (.force 31 47 (.force 26 16 (.force 27 19 (.force 25 24 (.fork 29 17 46))))))),
    (0x7b06ff0ff59f2040, .force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))),
    (0x2000000, .force 4 8 (.force 37 53 (.force 38 55 (.force 39 36 (.force 51 27 (.force 34 17 (.fork 42 46 63))))))),
    (0x10008008000000, .force 37 53 (.force 4 8 (.force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55))))))),
    (0x8440000000000000, .force 4 8 (.force 38 55 (.force 51 25 (.force 39 27 (.fork 37 36 53)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20902d_1002000404482,
     True.intro⟩

public theorem win_902d_200000004004442 : Winning 27 0x902d 0x200000004004442 :=
  nodePacked 42 4 false
    [(0xdfbb8bfbb0f2b90, .force 21 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))),
    (0x7000430040d00000, .force 21 63 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38))))),
    (0x8000000000200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38)))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_40002002002224,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_42002000002224,
     True.intro⟩

public theorem win_902d_400002000004442 : Winning 27 0x902d 0x400002000004442 :=
  nodePacked 42 4 false
    [(0xbfff0dfff0f2b90, .force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))),
    (0x70000b0000d00000, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0x8000000000200000, .force 8 4 (.force 25 59 (.force 22 62 (.force 28 19 (.fork 60 41 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_1000004000004442 : Winning 27 0x902d 0x1000004000004442 :=
  nodePacked 26 4 false
    [(0x6a8e7b9f7b9e2b90, .force 37 48 (.force 21 53 (.force 31 16 (.fork 63 42 47)))),
    (0x1002000010000, .force 11 7 (.force 8 4 (.force 56 41 (.force 24 40 (.force 27 25 (.force 43 59 (.force 63 23 (.force 47 31 (.fork 39 35 51))))))))),
    (0x8530840080200000, .force 48 37 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32)))))]
    [22, 54] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_1000004000400870,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_209489_1040004000000870,
     True.intro⟩

public theorem win_902d_8000000004000642 : Winning 27 0x902d 0x8000000004000642 :=
  nodePacked 42 4 false
    [(0x80000000000110, .force 11 7 (.force 14 13 (.force 22 62 (.force 60 41 (.force 40 20 (.force 45 30 (.force 44 28 (.force 47 46 (.fork 32 36 37))))))))),
    (0x777fbb7e9b76880, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x808004812080000, .force 8 4 (.force 7 11 (.force 22 62 (.force 37 52 (.force 21 53 (.force 20 23 (.fork 60 40 41))))))),
    (0x4000000000400000, .force 8 4 (.force 13 14 (.force 25 59 (.force 37 49 (.force 21 53 (.force 17 29 (.fork 51 34 38))))))),
    (0x3000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 19 35 (.fork 22 28 62)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_902d_8000000004004442 : Winning 27 0x902d 0x8000000004004442 :=
  nodePacked 42 4 false
    [(0x888000812080110, .force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.fork 7 11 52)))))),
    (0x773bbb7a9b72a80, .force 8 4 (.force 25 59 (.force 22 62 (.force 19 28 (.fork 51 35 38))))),
    (0x400000, .force 8 4 (.force 11 7 (.force 59 25 (.force 27 43 (.force 51 39 (.force 34 17 (.force 38 46 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))),
    (0x7000400040000000, .force 8 4 (.force 11 7 (.force 59 25 (.force 27 43 (.force 51 39 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50)))))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_8000002002002224,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20940b_8002002000002224,
     True.intro⟩

public theorem win_11829_40084200600 : Winning 27 0x11829 0x40084200600 :=
  nodePacked 58 1 false
    [(0xf3fffbff79de6006, .force 4 8 (.fork 7 6 15)),
    (0x8000000020081d0, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_11829_400000084200600 : Winning 27 0x11829 0x400000084200600 :=
  nodePacked 42 1 false
    [(0xfbfffbff7bde6006, .force 4 8 (.fork 7 6 15)),
    (0x81d0, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1940a_84200221 : Winning 27 0x1940a 0x84200221 :=
  nodePacked 37 2 false
    [(0x6eecd8dd7b806154, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))))),
    (0x110000000100880, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.force 48 24 (.force 33 18 (.force 41 45 (.force 44 35 (.fork 60 22 28))))))))),
    (0x10032102000e0000, .force 7 11 (.force 14 13 (.force 6 2 (.force 22 52 (.force 38 54 (.force 39 36 (.fork 51 25 27))))))),
    (0x400000, .force 7 11 (.force 13 14 (.force 25 49 (.force 38 51 (.force 39 36 (.force 23 55 (.force 63 43 (.force 29 46 (.force 45 61 (.force 41 33 (.force 44 35 (.fork 60 28 30))))))))))))]
    [41, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400902c_842000400441,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400902c_842000200441,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_10400902c_8000842000000441,
     True.intro⟩

public theorem win_1940a_84200224 : Winning 27 0x1940a 0x84200224 :=
  nodePacked 37 0 false
    [(0xeeecdddd7b906151, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))))),
    (0x110020000480880, .force 13 14 (.force 25 49 (.force 38 51 (.force 36 39 (.force 48 24 (.force 32 0 (.force 42 47 (.force 34 46 (.fork 33 18 35))))))))),
    (0x1001200200060000, .force 7 11 (.force 13 14 (.force 25 49 (.force 22 52 (.force 19 28 (.fork 51 35 38)))))),
    (0x2000000000000, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 48 18 (.force 32 0 (.force 42 47 (.force 40 43 (.fork 36 24 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1940a_2084200220 : Winning 27 0x1940a 0x2084200220 :=
  nodePacked 53 0 false
    [(0xffddffdf79de0990, .force 14 13 (.fork 2 0 6)),
    (0x2000002006040, .force 0 2 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))))]
    [0, 2] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_186420020_1000000298401,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_186420020_1000020098401,
     True.intro⟩

public theorem win_1940a_20000084200220 : Winning 27 0x1940a 0x20000084200220 :=
  nodePacked 37 0 false
    [(0x6045, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 17 49 (.fork 18 19 48)))))),
    (0xffdfffdf7bde0990, .force 14 13 (.fork 2 0 6))]
    [] (by decide +kernel)
    True.intro

public theorem win_2101b_1004000208104 : Winning 27 0x2101b 0x1004000208104 :=
  nodePacked 37 5 false
    [(0x2000260, .force 51 34 (.force 19 35 (.force 33 49 (.force 41 45 (.force 60 22 (.force 54 57 (.force 20 40 (.force 28 44 (.fork 16 18 24))))))))),
    (0xf7fcfb9dfddd4c80, .force 49 33 (.force 13 25 (.fork 9 5 6))),
    (0x2000000002000, .force 6 9 (.force 7 5 (.force 22 52 (.force 51 34 (.force 19 35 (.force 28 25 (.fork 60 41 44))))))),
    (0x800040200000000, .force 9 6 (.force 13 5 (.force 25 49 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 34 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21829_20022200600 : Winning 27 0x21829 0x20022200600 :=
  nodePacked 57 1 false
    [(0xddfffdffdddd6004, .force 7 15 (.fork 4 6 8)),
    (0x81d0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x2000000000000000, .force 1 2 (.force 7 15 (.fork 4 6 8)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_105680004_100001005000b,
     True.intro⟩

public theorem win_21829_8000000200780 : Winning 27 0x21829 0x8000000200780 :=
  nodePacked 60 1 false
    [(0x6000600004046, .force 28 44 (.force 20 40 (.force 41 22 (.force 16 24 (.force 56 26 (.fork 48 32 52)))))),
    (0xeee0fdd9fb99a010, .force 1 2 (.force 33 49 (.force 48 18 (.force 56 52 (.fork 41 22 26))))),
    (0x40000, .force 28 44 (.force 20 40 (.force 24 16 (.force 1 2 (.force 41 22 (.force 26 56 (.force 33 49 (.force 37 45 (.fork 48 15 36))))))))),
    (0x400000, .force 28 44 (.force 20 40 (.force 24 16 (.force 1 2 (.force 33 49 (.fork 48 18 36)))))),
    (0x110022004000000, .force 40 20 (.force 44 28 (.force 36 32 (.force 1 2 (.force 33 49 (.fork 48 18 24)))))),
    (0x1000000000000, .force 2 1 (.force 41 22 (.force 26 56 (.force 44 28 (.force 38 35 (.force 50 14 (.force 34 18 (.force 42 46 (.fork 40 20 43)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21829_200000022200600 : Winning 27 0x21829 0x200000022200600 :=
  nodePacked 41 1 false
    [(0xfdfffdffdddd6006, .force 7 15 (.fork 4 6 8)),
    (0x81d0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900b_800d008000004 : Winning 27 0x2900b 0x800d008000004 :=
  nodePacked 37 4 false
    [(0xfff4ff0df3f96ff0, .force 33 49 (.fork 48 18 26)),
    (0x3000204040000, .force 5 10 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900b_800e008000004 : Winning 27 0x2900b 0x800e008000004 :=
  nodePacked 36 4 false
    [(0xfff7ff0ff7fd0990, .force 5 10 (.fork 9 6 13)),
    (0x6660, .force 48 24 (.fork 33 18 49))]
    [] (by decide +kernel)
    True.intro

public theorem win_29019_4004204104 : Winning 27 0x29019 0x4004204104 :=
  nodePacked 50 1 false
    [(0xfffbffbf7bdc2002, .force 6 9 (.fork 7 5 11)),
    (0x420, .force 6 9 (.force 11 7 (.force 51 34 (.force 19 35 (.force 16 18 (.fork 48 32 49)))))),
    (0xac0, .force 10 5 (.force 51 34 (.force 48 49 (.force 18 33 (.fork 19 16 35)))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_207602000_1000008061208,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_207602000_1000008061048,
     True.intro⟩

public theorem win_29019_4004210104 : Winning 27 0x29019 0x4004210104 :=
  nodePacked 31 1 false
    [(0xffffffbf7bdc0002, .force 14 13 (.force 6 9 (.fork 5 7 10))),
    (0x2ee0, .force 51 34 (.force 27 39 (.fork 19 23 35)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_108b009_2012404090,
     True.intro⟩

public theorem win_29019_4084200104 : Winning 27 0x29019 0x4084200104 :=
  nodePacked 16 1 false
    [(0xfffaffbc7bd02ee2, .force 48 32 (.fork 18 19 33)),
    (0x50003000c0000, .force 14 13 (.force 5 10 (.fork 6 7 9)))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39019_4084204104,
     True.intro⟩

public theorem win_29281_22200068 : Winning 27 0x29281 0x22200068 :=
  nodePacked 37 1 false
    [(0xe7aef98f00006c06, .force 4 8 (.force 48 26 (.force 52 22 (.fork 36 20 24)))),
    (0x18500600d1d90110, .force 14 13 (.force 26 48 (.force 51 34 (.force 39 27 (.fork 38 36 50))))),
    (0x4000040000, .force 4 8 (.force 14 13 (.force 51 34 (.force 27 39 (.force 48 26 (.force 36 24 (.fork 52 20 22))))))),
    (0x1000004000000, .force 4 8 (.force 13 14 (.force 51 34 (.force 52 22 (.force 20 36 (.force 60 40 (.force 54 57 (.force 55 53 (.fork 39 23 27))))))))),
    (0x1008000000, .force 8 4 (.force 10 11 (.force 14 13 (.force 34 51 (.force 26 48 (.force 42 58 (.fork 38 46 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29281_22200860 : Winning 27 0x29281 0x22200860 :=
  nodePacked 37 1 false
    [(0xdff0df0bd1dd051e, .force 14 13 (.force 26 48 (.force 38 50 (.force 39 36 (.fork 51 27 34))))),
    (0x200e208408006000, .force 8 4 (.force 48 26 (.force 24 36 (.force 56 40 (.fork 52 22 60))))),
    (0x1000004000000, .force 4 8 (.force 13 14 (.force 51 34 (.force 52 22 (.force 20 36 (.force 60 40 (.force 54 57 (.force 55 53 (.fork 39 23 27))))))))),
    (0x1000000000, .force 8 4 (.force 34 51 (.force 48 26 (.force 16 32 (.force 18 19 (.force 3 33 (.fork 2 1 50))))))),
    (0x4000000000, .force 4 8 (.force 14 13 (.force 51 34 (.force 27 39 (.force 48 26 (.force 36 24 (.fork 52 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29281_2022200060 : Winning 27 0x29281 0x2022200060 :=
  nodePacked 53 1 false
    [(0xffddffdfdddd4006, .force 11 3 (.fork 8 4 10)),
    (0xd18, .force 51 34 (.force 39 27 (.force 55 23 (.force 54 52 (.force 57 60 (.force 49 61 (.force 1 33 (.force 48 50 (.fork 63 58 59))))))))),
    (0x2000000000000, .force 13 14 (.force 11 3 (.fork 8 4 10)))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_105680002_100001005000d,
     True.intro⟩

public theorem win_29281_20000022200060 : Winning 27 0x29281 0x20000022200060 :=
  nodePacked 37 1 false
    [(0xffdfffdfdddd6006, .force 11 3 (.fork 8 4 10)),
    (0xd18, .force 14 13 (.force 26 48 (.force 51 34 (.force 39 27 (.fork 38 36 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2b201_22204028 : Winning 27 0x2b201 0x22204028 :=
  nodePacked 60 1 false
    [(0xe6ceeacfcccc0cc6, .force 4 8 (.force 28 44 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x810040000000010, .force 28 44 (.force 20 40 (.force 16 24 (.force 30 45 (.force 18 19 (.force 26 22 (.fork 48 32 37))))))),
    (0x100000000000100, .force 40 20 (.force 44 28 (.force 36 32 (.force 51 34 (.force 39 27 (.force 37 38 (.fork 48 24 26))))))),
    (0x110011010000, .force 8 4 (.force 11 10 (.force 51 34 (.force 57 54 (.force 27 39 (.force 59 43 (.force 56 58 (.force 48 52 (.fork 26 37 41))))))))),
    (0x100000, .force 8 4 (.force 11 10 (.force 51 34 (.force 57 54 (.force 27 39 (.force 59 43 (.force 56 58 (.force 24 40 (.fork 48 36 52))))))))),
    (0x1001000000000, .force 45 30 (.force 8 4 (.force 11 10 (.force 51 34 (.force 57 54 (.force 27 39 (.force 59 43 (.force 56 58 (.fork 40 20 24)))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002600034_2000400000808b,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002600034_2000400000088b,
     True.intro⟩

public theorem win_3100b_2000020004200804 : Winning 27 0x3100b 0x2000020004200804 :=
  nodePacked 56 4 false
    [(0xdef3fdf3fbd0e7f0, .force 51 34 (.fork 19 18 35)),
    (0xc000c000c0000, .force 48 32 (.force 24 36 (.fork 8 4 40)))]
    [] (by decide +kernel)
    True.intro

public theorem win_3100b_2100020004200004 : Winning 27 0x3100b 0x2100020004200004 :=
  nodePacked 11 4 false
    [(0xdefcfdfdfbd0e7f0, .force 18 19 (.fork 33 48 49)),
    (0x30002000c0000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_31809_100020004200006 : Winning 27 0x31809 0x100020004200006 :=
  nodePacked 61 4 false
    [(0xdefefdfcfbd0e7f0, .force 18 19 (.fork 48 32 33)),
    (0x10003000c0000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_31809_2100020004200004 : Winning 27 0x31809 0x2100020004200004 :=
  nodePacked 1 4 false
    [(0xdefcfdfdfbd0e7f0, .force 18 19 (.fork 33 48 49)),
    (0x30002000c0000, .force 9 6 (.fork 8 4 10))]
    [] (by decide +kernel)
    True.intro

public theorem win_63009_2002002480002 : Winning 27 0x63009 0x2002002480002 :=
  nodePacked 28 2 false
    [(0xffecdd0ceca0cf74, .force 48 33 (.force 24 36 (.fork 16 20 32))),
    (0x122d301110000, .force 4 8 (.force 15 14 (.force 5 10 (.fork 6 7 9))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1181089_10002012402010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1181089_12002012400010,
     True.intro⟩

public theorem win_63009_2002012080002 : Winning 27 0x63009 0x2002012080002 :=
  nodePacked 22 2 false
    [(0xfffdffdfedb10004, .force 9 6 (.force 8 4 (.force 10 11 (.fork 15 5 14)))),
    (0xcff0, .force 26 30 (.force 34 51 (.force 2 50 (.force 48 33 (.force 42 62 (.force 46 38 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12800b_21002200204 : Winning 27 0x12800b 0x21002200204 :=
  nodePacked 57 4 false
    [(0xedb7e0eafdcd7df0, .force 60 40 (.fork 51 34 54)),
    (0x10401d0100000000, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x400000000, .force 60 40 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 35 54))))),
    (0x8000000000000, .force 10 5 (.force 60 40 (.force 33 49 (.force 48 18 (.force 56 52 (.force 58 59 (.fork 26 37 42)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_12800b_200021000200204 : Winning 27 0x12800b 0x200021000200204 :=
  nodePacked 25 4 false
    [(0xddd4fde1fcc06df0, .force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))),
    (0x2023000200001000, .force 51 34 (.force 27 39 (.force 24 26 (.force 16 28 (.fork 19 18 35))))),
    (0x8000c010d0000, .force 10 5 (.force 7 11 (.force 60 40 (.force 49 33 (.force 37 13 (.force 52 22 (.fork 48 26 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_129028_1048010400000001 : Winning 27 0x129028 0x1048010400000001 :=
  nodePacked 57 1 false
    [(0x6202, .force 7 11 (.force 4 6 (.force 36 52 (.force 48 24 (.force 37 26 (.force 38 39 (.fork 21 53 55))))))),
    (0xedb7fefbffed0d94, .force 13 14 (.fork 9 1 6)),
    (0x40, .force 13 14 (.force 1 9 (.force 49 33 (.force 37 25 (.fork 53 21 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_129408_1008010400000041 : Winning 27 0x129408 0x1008010400000041 :=
  nodePacked 42 1 false
    [(0xe9b6d8c0eae06bb6, .force 26 58 (.force 48 37 (.force 18 33 (.force 16 19 (.fork 24 28 36))))),
    (0x221b110d0000, .force 11 7 (.force 13 14 (.force 8 9 (.force 26 58 (.force 25 59 (.fork 37 48 49)))))),
    (0x401002004000000, .force 11 7 (.force 8 9 (.force 25 59 (.force 29 21 (.force 63 46 (.force 31 47 (.force 23 43 (.force 19 27 (.fork 28 22 30)))))))))]
    [54, 57] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008040,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2048001029_1048208000008200,
     True.intro⟩

public theorem win_129408_1048010400000001 : Winning 27 0x129408 0x1048010400000001 :=
  nodePacked 57 1 false
    [(0xedb7fefbffed6036, .force 11 7 (.fork 9 6 8)),
    (0x40, .force 11 7 (.force 9 8 (.force 25 41 (.force 13 14 (.force 49 37 (.fork 1 5 33)))))),
    (0x980, .force 14 13 (.fork 6 2 9))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_104682100_802842002010000,
     True.intro⟩

public theorem win_181109_40012400014 : Winning 27 0x181109 0x40012400014 :=
  nodePacked 62 1 false
    [(0xaefefaececa0eee2, .force 40 60 (.force 24 56 (.force 48 36 (.force 18 33 (.fork 16 17 32))))),
    (0x101001301050000, .force 9 6 (.force 10 11 (.force 60 40 (.force 63 61 (.force 46 29 (.force 30 14 (.fork 15 5 45))))))),
    (0x20000, .force 35 51 (.force 40 60 (.force 24 56 (.force 48 36 (.force 32 16 (.fork 33 18 34)))))),
    (0x1000010000000000, .force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200079_2000408282 : Winning 27 0x200079 0x2000408282 :=
  nodePacked 52 2 false
    [(0x77643b19591d6c04, .force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))),
    (0xa0002a2021100, .force 55 38 (.force 53 54 (.force 63 42 (.force 23 43 (.force 48 58 (.force 60 56 (.fork 20 36 40))))))),
    (0x8800008000800000, .force 36 20 (.force 12 8 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 31 26 (.force 25 29 (.fork 38 51 55))))))))),
    (0xc40400000000, .force 36 20 (.force 38 55 (.force 12 8 (.force 48 24 (.force 18 33 (.force 25 51 (.force 17 29 (.fork 16 19 32)))))))),
    (0x80004000000000, .force 36 20 (.force 12 8 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 26 31 (.force 10 14 (.fork 42 58 63)))))))))))]
    [26, 48] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6002b1_18004000101048,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6002b1_10004002101048,
     True.intro⟩

public theorem win_200079_40000408282 : Winning 27 0x200079 0x40000408282 :=
  nodePacked 52 2 false
    [(0xbf0fbb9bff9f7d00, .force 55 38 (.fork 53 37 54)),
    (0x60402400000000, .force 36 20 (.force 38 55 (.force 12 8 (.force 48 24 (.force 18 33 (.force 25 51 (.force 17 29 (.fork 16 19 32)))))))),
    (0x80004000000000, .force 37 53 (.force 36 20 (.force 12 8 (.force 48 24 (.force 56 60 (.force 16 32 (.force 26 31 (.force 33 18 (.fork 41 11 45)))))))))]
    [2, 62] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6002b1_8010004000900048,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_6002b1_8010084000100048,
     True.intro⟩

public theorem win_200079_8040000000000682 : Winning 27 0x200079 0x8040000000000682 :=
  nodePacked 48 2 false
    [(0x7f9e7fde7bde7004, .force 16 32 (.force 26 31 (.fork 37 15 53))),
    (0x20000000000800, .force 8 12 (.force 18 33 (.force 16 32 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41))))))),
    (0x800180018000, .force 33 18 (.force 37 53 (.force 41 45 (.force 60 22 (.force 20 40 (.fork 52 36 56)))))),
    (0x2004000000, .force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 38 55 (.fork 51 12 34))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_271009_8000000740080002,
     True.intro⟩

public theorem win_2000e9_40000000002e10 : Winning 27 0x2000e9 0x40000000002e10 :=
  nodePacked 8 1 false
    [(0x3282200020000006, .force 63 42 (.force 23 43 (.force 22 20 (.fork 37 52 53)))),
    (0xcd0ddddfdf9fd000, .force 1 2 (.force 37 53 (.force 41 61 (.fork 22 52 60)))),
    (0x30022000400000, .force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 1 2 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2001ca_800042002002010 : Winning 27 0x2001ca 0x800042002002010 :=
  nodePacked 49 0 false
    [(0xf7fc7bdef9df0025, .force 11 15 (.fork 9 10 12)),
    (0x100000400de00, .force 0 2 (.force 17 33 (.force 41 61 (.force 22 60 (.force 51 34 (.force 35 19 (.fork 38 44 54)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002c200a_2842002010100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_1002c200a_802842002010000,
     True.intro⟩

public theorem win_2001ca_800042102000010 : Winning 27 0x2001ca 0x800042102000010 :=
  nodePacked 47 0 false
    [(0xf7fc7bdef9df4025, .force 11 15 (.fork 9 10 12)),
    (0x1000004009e00, .force 41 61 (.force 22 60 (.force 23 20 (.force 39 55 (.fork 43 35 63)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400284c_2842002004100,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400284c_802842002004000,
     True.intro⟩

public theorem win_2001ca_800842002000010 : Winning 27 0x2001ca 0x800842002000010 :=
  nodePacked 32 0 false
    [(0xf7f57b9efddf4025, .force 9 12 (.fork 11 10 15)),
    (0x9e00, .force 0 2 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x8004000000000, .force 11 15 (.fork 9 10 12))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002001ca_800842002002010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002001ca_802842002000010,
     True.intro⟩

public theorem win_2001ca_802042002000010 : Winning 27 0x2001ca 0x802042002000010 :=
  nodePacked 13 0 false
    [(0xf7fd7bdefddfcc05, .fork 9 5 12),
    (0x1220, .force 11 15 (.force 41 61 (.force 22 60 (.force 26 56 (.force 38 54 (.force 14 50 (.fork 2 0 10)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021ca_802042102000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021ca_802842002000010,
     True.intro⟩

public theorem win_20024d_60000401022 : Winning 27 0x20024d 0x60000401022 :=
  nodePacked 51 4 false
    [(0xfff0f0e0fe91ed90, .force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))),
    (0x7001701060000, .force 19 35 (.force 10 14 (.force 11 8 (.force 15 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))),
    (0x800080000, .force 17 34 (.force 10 14 (.force 11 8 (.force 25 29 (.force 15 7 (.force 27 39 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024800d_1070000420002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20024800d_10e0000420002,
     True.intro⟩

public theorem win_200649_42000001032 : Winning 27 0x200649 0x42000001032 :=
  nodePacked 22 2 false
    [(0xefff78deff0fe984, .force 20 23 (.fork 60 40 41)),
    (0x1000030000900000, .force 14 2 (.force 38 54 (.force 26 50 (.force 18 30 (.force 16 31 (.fork 48 32 33))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600629_248000080c4,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_600629_1240000080c4,
     True.intro⟩

end TicTacToe.Qubic
