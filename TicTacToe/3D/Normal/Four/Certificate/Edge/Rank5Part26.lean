module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_605001_24800008040 : Winning 28 0x605001 0x24800008040 :=
  nodePacked 44 1 false
    [(0xefffecb7ef0f2fbe, .force 20 23 (.fork 60 28 40)),
    (0x10000900000, .force 8 4 (.force 28 60 (.force 25 19 (.fork 42 59 63)))),
    (0x1000000010000000, .force 4 8 (.force 20 23 (.force 36 52 (.force 48 24 (.fork 32 16 40)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605001_104800008040 : Winning 28 0x605001 0x104800008040 :=
  nodePacked 41 1 false
    [(0x300000000000000e, .force 8 4 (.force 42 63 (.force 25 59 (.force 9 57 (.force 11 10 (.force 56 26 (.fork 40 24 43))))))),
    (0xcfffedb7ff9f2fb0, .force 1 61 (.fork 3 2 60))]
    [] (by decide +kernel)
    True.intro

public theorem win_605001_124000008040 : Winning 28 0x605001 0x124000008040 :=
  nodePacked 35 1 false
    [(0xfffa0b70f0f2fbe, .force 20 23 (.force 63 42 (.force 46 29 (.force 62 30 (.fork 60 40 61))))),
    (0x1000010050900000, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 51 34 (.force 3 19 (.fork 2 1 62))))))),
    (0xe0004c00a0000000, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605001_444000002010 : Winning 28 0x605001 0x444000002010 :=
  nodePacked 34 1 false
    [(0xcff780bbcd058fee, .force 17 51 (.force 20 23 (.force 25 29 (.force 60 40 (.fork 28 19 44))))),
    (0x2008000022020000, .force 20 23 (.force 60 40 (.force 28 44 (.force 16 24 (.force 26 31 (.force 18 30 (.force 2 50 (.fork 3 1 41)))))))),
    (0x200010080000, .force 20 23 (.force 51 17 (.force 60 40 (.force 41 3 (.force 57 54 (.force 9 25 (.force 61 1 (.force 63 62 (.force 59 55 (.force 58 56 (.fork 53 48 49))))))))))),
    (0x10001b0000800000, .force 17 51 (.force 25 29 (.force 19 28 (.force 18 16 (.force 2 50 (.force 3 1 (.fork 6 9 10)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20060a008_222000804080,
     True.intro⟩

public theorem win_605001_444000008040 : Winning 28 0x605001 0x444000008040 :=
  nodePacked 34 1 false
    [(0xeff7a03bc5052fbe, .force 17 51 (.force 20 23 (.force 25 29 (.force 60 40 (.fork 28 19 44))))),
    (0x81a802a0a0000, .force 8 4 (.force 20 23 (.force 40 60 (.force 24 56 (.force 16 28 (.fork 48 32 36)))))),
    (0x1000000000900000, .force 17 51 (.force 25 29 (.force 19 28 (.force 16 18 (.force 48 32 (.force 24 36 (.fork 26 27 31))))))),
    (0x10010000000, .force 4 8 (.force 17 51 (.force 20 23 (.force 25 29 (.force 52 36 (.force 37 7 (.force 5 53 (.force 13 49 (.force 1 9 (.force 3 2 (.fork 41 60 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605008_6000000070 : Winning 28 0x605008 0x6000000070 :=
  nodePacked 7 0 false
    [(0xffffff0fff9f0707, .fork 15 11 13),
    (0xa800, .force 41 60 (.force 1 61 (.force 0 2 (.force 23 20 (.fork 63 42 43)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605088_7000000070,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605088_e000000070,
     True.intro⟩

public theorem win_605008_60000000d0 : Winning 28 0x605008 0x60000000d0 :=
  nodePacked 5 0 false
    [(0xcffefd0ffb9f0d05, .force 13 15 (.force 1 9 (.fork 41 60 61))),
    (0x300102000400a202, .force 23 20 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 42 0 2)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605028_70000000d0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605028_e0000000d0,
     True.intro⟩

public theorem win_605008_60000000e0 : Winning 28 0x605008 0x60000000e0 :=
  nodePacked 4 0 false
    [(0xc000040000000107, .force 20 23 (.force 36 52 (.force 24 48 (.force 60 41 (.fork 28 16 44))))),
    (0x3ffffb0fff9fae00, .force 0 8 (.force 42 63 (.fork 2 1 62)))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605018_70000000e0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_605018_e0000000e0,
     True.intro⟩

public theorem win_605008_7000000050 : Winning 28 0x605008 0x7000000050 :=
  nodePacked 39 0 false
    [(0xff6dff0ffd0f0707, .force 15 13 (.force 7 11 (.fork 23 20 55))),
    (0x9200000200a800, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x800000, .force 15 13 (.force 51 27 (.force 60 41 (.force 45 30 (.force 44 28 (.force 47 46 (.fork 35 19 43)))))))]
    [5, 7, 20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_222000002220,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_222000002022,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_222020002020,
     True.intro⟩

public theorem win_605008_7000000060 : Winning 28 0x605008 0x7000000060 :=
  nodePacked 39 0 false
    [(0xff6fff0fff0f0707, .force 23 20 (.force 7 55 (.fork 15 11 13))),
    (0x9000000000a800, .force 60 41 (.force 20 23 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x900000, .force 15 13 (.force 51 27 (.force 60 41 (.force 45 30 (.force 44 28 (.force 47 46 (.fork 35 19 43)))))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_222000002220,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_222000000222,
     True.intro⟩

public theorem win_605008_e000000050 : Winning 28 0x605008 0xe000000050 :=
  nodePacked 36 0 false
    [(0x80110110900001, .force 15 13 (.force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45))))),
    (0xef7fcc0cef0faf06, .force 20 23 (.force 60 41 (.force 44 28 (.fork 40 0 32)))),
    (0x1000220200000000, .force 23 20 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 42 0 2)))))]
    [5, 7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201808_222000000222,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201808_222000002202,
     True.intro⟩

public theorem win_605008_e000000060 : Winning 28 0x605008 0xe000000060 :=
  nodePacked 36 0 false
    [(0x90010000900101, .force 15 13 (.force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45))))),
    (0xef6ffc0fff0fae06, .force 20 23 (.force 4 52 (.force 0 8 (.fork 60 40 41)))),
    (0x1000020000000000, .force 20 23 (.force 4 52 (.force 0 8 (.force 42 63 (.fork 2 1 62)))))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201808_222000000222,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201808_222000002220,
     True.intro⟩

public theorem win_605008_10007000000040 : Winning 28 0x605008 0x10007000000040 :=
  nodePacked 39 0 false
    [(0xff6dff0ffd0f0727, .force 15 13 (.force 7 11 (.fork 23 20 55))),
    (0x8200000200a890, .force 20 23 (.force 60 41 (.force 0 40 (.force 42 63 (.fork 2 1 62))))),
    (0x800000, .force 15 13 (.force 51 27 (.force 60 41 (.force 45 30 (.force 44 28 (.force 47 46 (.fork 35 19 43)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_2000222020000020,
     True.intro⟩

public theorem win_605008_1000e000000040 : Winning 28 0x605008 0x1000e000000040 :=
  nodePacked 36 0 false
    [(0x80110110900081, .force 15 13 (.force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45))))),
    (0xef6fcc0cef0faf36, .force 20 23 (.force 60 41 (.force 44 28 (.fork 40 0 32)))),
    (0x1000220200000000, .force 23 20 (.force 63 43 (.force 46 29 (.force 62 30 (.fork 42 0 2)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_605008_80007000000010 : Winning 28 0x605008 0x80007000000010 :=
  nodePacked 39 0 false
    [(0xc010040000000f47, .force 20 23 (.force 15 13 (.force 51 27 (.force 19 35 (.force 25 28 (.force 17 29 (.force 18 16 (.force 30 26 (.fork 60 41 45))))))))),
    (0x3f6ffb0fff8fa0a0, .force 6 9 (.force 2 10 (.force 42 62 (.fork 0 1 63))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_202208081_2222020002000,
     True.intro⟩

public theorem win_605008_8000e000000010 : Winning 28 0x605008 0x8000e000000010 :=
  nodePacked 36 0 false
    [(0xc000040000000fc7, .force 23 20 (.force 15 13 (.force 48 24 (.force 18 33 (.force 30 26 (.fork 60 41 45)))))),
    (0x3f7ffb0fff1fa020, .force 6 9 (.force 2 10 (.force 42 62 (.fork 0 1 63))))]
    [23] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_202201808_2000222020000002,
     True.intro⟩

public theorem win_610401_400040004100020 : Winning 28 0x610401 0x400040004100020 :=
  nodePacked 3 1 false
    [(0x6, .force 41 60 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 9 57 (.force 8 11 (.fork 12 4 6)))))))),
    (0xcbfff9fffb8efbd0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610401_400040004800020 : Winning 28 0x610401 0x400040004800020 :=
  nodePacked 3 1 false
    [(0x6, .force 48 32 (.force 60 41 (.force 40 20 (.force 56 52 (.force 8 24 (.force 9 11 (.fork 12 4 6))))))),
    (0xcbfff9fffb1efbd0, .force 1 2 (.fork 41 60 61)),
    (0x3000020000000000, .force 48 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610401_400040005000020 : Winning 28 0x610401 0x400040005000020 :=
  nodePacked 25 1 false
    [(0xfbfffbffc890fbde, .force 17 29 (.fork 19 18 28)),
    (0x300e0000, .force 20 23 (.force 60 40 (.force 48 32 (.force 41 3 (.force 9 57 (.force 8 11 (.force 1 61 (.force 4 12 (.fork 52 36 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_610401_400840104000000 : Winning 28 0x610401 0x400840104000000 :=
  nodePacked 37 1 false
    [(0xfbdf7bdefb9e7bde, .fork 5 15 53),
    (0x20000000008020, .force 20 23 (.force 52 7 (.force 4 36 (.force 8 12 (.force 24 28 (.fork 40 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_614001_40004000444 : Winning 28 0x614001 0x40004000444 :=
  nodePacked 58 1 false
    [(0xe02180310000000a, .force 20 23 (.force 28 24 (.force 25 19 (.force 17 29 (.force 51 34 (.force 60 40 (.fork 12 38 44))))))),
    (0xbde60cefb0ebbb0, .force 48 32 (.force 20 23 (.force 63 53 (.force 60 40 (.force 61 62 (.fork 41 1 3)))))),
    (0x10001b0000000000, .force 20 23 (.force 28 24 (.force 25 19 (.force 29 17 (.force 48 32 (.force 63 53 (.force 46 12 (.fork 30 31 62))))))))]
    [20, 23] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_104028408_10000000d0801,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_104028408_10000000d0081,
     True.intro⟩

public theorem win_618001_840180000020 : Winning 28 0x618001 0x840180000020 :=
  nodePacked 37 1 false
    [(0x301002000000088e, .force 20 23 (.force 28 24 (.force 19 25 (.force 18 17 (.fork 26 30 48))))),
    (0xcfef79de7f9e7750, .force 7 52 (.force 3 11 (.force 1 2 (.fork 41 60 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_618001_1002004100020 : Winning 28 0x618001 0x1002004100020 :=
  nodePacked 3 1 false
    [(0x3000020000000006, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59)))))),
    (0xcffefddffb8e7fd0, .force 1 2 (.fork 41 60 61))]
    [] (by decide +kernel)
    True.intro

public theorem win_620401_4404040004000000 : Winning 28 0x620401 0x4404040004000000 :=
  nodePacked 54 1 false
    [(0xa9b3f0bbfb0dbbfe, .force 20 23 (.force 60 40 (.fork 51 34 57))),
    (0x12080b0400904000, .force 38 6 (.force 55 4 (.force 5 15 (.fork 53 37 52))))]
    [38] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_102083001_9000e00000008,
     True.intro⟩

public theorem win_620401_4440040004000000 : Winning 28 0x620401 0x4440040004000000 :=
  nodePacked 50 1 false
    [(0xa9b3fbfbc990fbfa, .force 34 51 (.force 18 2 (.force 19 16 (.fork 25 28 29)))),
    (0x80004320d0004, .force 5 15 (.force 20 23 (.force 37 53 (.force 60 40 (.force 41 3 (.force 33 45 (.fork 1 49 61))))))),
    (0x1200000000000000, .force 25 29 (.force 19 28 (.force 18 16 (.fork 34 2 51))))]
    [] (by decide +kernel)
    True.intro

public theorem win_624001_4004404000004 : Winning 28 0x624001 0x4004404000004 :=
  nodePacked 18 1 false
    [(0xfffbbbbbc990bffa, .force 19 16 (.fork 25 28 29)),
    (0x32090000, .force 20 23 (.force 60 40 (.force 41 3 (.force 61 1 (.fork 63 42 62))))),
    (0x400000000000, .force 42 63 (.force 19 16 (.fork 25 28 29)))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_662008_2022202000002,
     True.intro⟩

public theorem win_1081009_800000e008000 : Winning 28 0x1081009 0x800000e008000 :=
  nodePacked 39 1 false
    [(0xfff6ff6cf0f06ff6, .force 48 36 (.force 18 33 (.fork 16 17 32))),
    (0x200070000, .force 8 4 (.force 40 56 (.force 60 20 (.force 44 28 (.fork 36 32 48))))),
    (0x100000000, .force 2 1 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 17 (.fork 48 33 36))))))),
    (0x1000000000, .force 2 1 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 17 (.fork 48 32 33)))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_240019001_1001000004440008,
     True.intro⟩

public theorem win_1081009_800800e000000 : Winning 28 0x1081009 0x800800e000000 :=
  nodePacked 15 1 false
    [(0x6666, .force 48 36 (.force 16 32 (.fork 18 17 33))),
    (0xfff7ff7ff0f70990, .force 1 2 (.force 9 6 (.fork 5 10 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_400e004000 : Winning 28 0x1088009 0x400e004000 :=
  nodePacked 50 1 false
    [(0x40401006, .force 51 35 (.force 48 49 (.force 16 32 (.fork 18 17 33)))),
    (0xfff3ffb3b0b12ff0, .force 2 1 (.force 34 18 (.fork 51 17 35))),
    (0xc00060000, .force 7 11 (.force 5 10 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_202600820_1002000048088,
     True.intro⟩

public theorem win_1088009_400400e000000 : Winning 28 0x1088009 0x400400e000000 :=
  nodePacked 14 1 false
    [(0x8000000000466, .force 12 13 (.force 48 36 (.force 16 32 (.fork 18 17 33)))),
    (0xfff3ffbff0f72b90, .force 2 1 (.fork 10 5 6)),
    (0x1000, .force 51 35 (.force 2 1 (.fork 10 5 6)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110002 : Winning 28 0x1088009 0x8000010110002 :=
  nodePacked 26 2 false
    [(0x77f7f7bf00666774, .force 27 25 (.force 23 31 (.force 11 7 (.fork 43 59 63)))),
    (0x80000000880, .force 37 48 (.force 10 5 (.force 42 58 (.force 47 32 (.fork 63 21 31))))),
    (0x88000040ea801000, .force 11 7 (.force 56 41 (.force 8 40 (.fork 10 5 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110020 : Winning 28 0x1088009 0x8000010110020 :=
  nodePacked 63 1 false
    [(0x7ff777ff66667fd6, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 7 11 (.force 21 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 37 52 (.force 48 26 (.fork 33 18 45))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110040 : Winning 28 0x1088009 0x8000010110040 :=
  nodePacked 63 1 false
    [(0x7ff777ff66667fb6, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 21 42 (.force 11 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110080 : Winning 28 0x1088009 0x8000010110080 :=
  nodePacked 63 1 false
    [(0x7ff777ff66667f76, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 21 42 (.force 1 2 (.force 41 61 (.force 5 10 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110200 : Winning 28 0x1088009 0x8000010110200 :=
  nodePacked 63 1 false
    [(0x7ff777ff66667df6, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 21 42 (.force 11 7 (.force 5 10 (.force 37 53 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110400 : Winning 28 0x1088009 0x8000010110400 :=
  nodePacked 63 1 false
    [(0x7ff777ff66667bf6, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 7 11 (.force 21 42 (.force 1 2 (.force 41 61 (.force 22 60 (.force 37 52 (.force 53 5 (.fork 48 26 58))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_8000010110800 : Winning 28 0x1088009 0x8000010110800 :=
  nodePacked 63 1 false
    [(0x7ff777ff666677f6, .force 31 47 (.fork 23 27 43)),
    (0x880088800000, .force 21 42 (.force 1 2 (.force 5 10 (.force 41 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1088009_800400e000000 : Winning 28 0x1088009 0x800400e000000 :=
  nodePacked 12 1 false
    [(0xffb3ffbff0b72006, .force 11 7 (.force 9 6 (.fork 8 4 10))),
    (0x44000000400ff0, .force 14 13 (.force 48 36 (.force 16 32 (.fork 18 17 33))))]
    [14] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1089009_800400e004000,
     True.intro⟩

public theorem win_1400a08_100000000081180 : Winning 28 0x1400a08 0x100000000081180 :=
  nodePacked 0 1 false
    [(0xee5800000a000006, .force 60 41 (.force 20 40 (.force 16 28 (.force 48 32 (.force 18 33 (.force 26 30 (.fork 21 23 31))))))),
    (0xa6e0ffe0b7e470, .force 2 1 (.force 41 60 (.force 25 57 (.force 27 26 (.force 42 62 (.fork 43 40 59)))))),
    (0xc0004000000, .force 1 2 (.force 13 5 (.force 41 60 (.force 25 57 (.force 37 49 (.force 45 33 (.fork 61 21 29))))))),
    (0x1001100010000000, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.force 27 59 (.force 25 26 (.fork 41 40 57))))))),
    (0x10000000000, .force 2 1 (.force 42 62 (.force 63 21 (.force 43 23 (.force 27 59 (.force 25 26 (.fork 41 57 60))))))),
    (0x20000000000, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.force 16 28 (.force 48 32 (.force 18 33 (.fork 26 30 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140100c_100011100000100 : Winning 28 0x140100c 0x100011100000100 :=
  nodePacked 44 0 false
    [(0xeeffeceeeebfeef3, .fork 60 28 41),
    (0x1000020010000000, .force 0 1 (.force 6 9 (.force 10 14 (.force 42 62 (.force 26 58 (.force 25 27 (.fork 38 51 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140100c_100111000000100 : Winning 28 0x140100c 0x100111000000100 :=
  nodePacked 32 0 false
    [(0xecb3ee2ef0bf20b3, .force 6 9 (.force 38 54 (.force 25 51 (.force 26 27 (.fork 14 10 50))))),
    (0x124c00c00e00ce40, .force 0 1 (.force 42 62 (.force 37 47 (.force 16 48 (.force 52 7 (.force 20 28 (.fork 21 23 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_140100c_1000000010110001 : Winning 28 0x140100c 0x1000000010110001 :=
  nodePacked 40 1 false
    [(0x4b6f0feecaeecb2, .force 9 6 (.force 42 62 (.force 41 43 (.force 25 57 (.fork 8 56 59))))),
    (0xeb480c0100000340, .force 48 36 (.force 18 33 (.force 26 30 (.force 15 37 (.force 14 13 (.fork 50 34 38)))))),
    (0x20002000000, .force 36 48 (.force 32 44 (.force 6 9 (.force 38 54 (.force 37 39 (.fork 42 47 62))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204028801_90000000d0008,
     True.intro⟩

public theorem win_1409080_1000000010110001 : Winning 28 0x1409080 0x1000000010110001 :=
  nodePacked 40 1 false
    [(0xefeefecfeaae6f6e, .force 48 36 (.fork 37 26 52)),
    (0x10003004000010, .force 3 11 (.force 6 9 (.force 38 54 (.force 51 25 (.force 39 27 (.force 35 19 (.force 41 44 (.fork 43 42 47))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_204025001_90000000d0008,
     True.intro⟩

public theorem win_1409080_1000010010110000 : Winning 28 0x1409080 0x1000010010110000 :=
  nodePacked 0 1 false
    [(0xefeefecfeaae6f6e, .force 37 52 (.fork 48 26 36)),
    (0x11003004000010, .force 3 11 (.force 1 2 (.force 5 10 (.fork 9 6 13))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1441008_1100010000000101 : Winning 28 0x1441008 0x1100010000000101 :=
  nodePacked 20 1 false
    [(0xeefefeedfeabeef6, .fork 48 33 36),
    (0x1200000000, .force 16 28 (.force 21 23 (.fork 26 30 31)))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1541008_1101010000000101,
     True.intro⟩

public theorem win_1441008_1101010000000100 : Winning 28 0x1441008 0x1101010000000100 :=
  nodePacked 52 0 false
    [(0xeee6deb7a0a36ef6, .force 26 30 (.force 25 27 (.force 51 38 (.fork 19 28 35)))),
    (0x4008000, .force 6 9 (.force 37 7 (.force 38 54 (.force 36 39 (.force 20 4 (.force 28 16 (.fork 25 19 51))))))),
    (0x8204858080000, .force 7 37 (.force 15 11 (.force 14 13 (.force 6 9 (.force 10 2 (.fork 5 0 4)))))),
    (0x2000000, .force 6 9 (.force 38 54 (.force 7 37 (.force 4 5 (.force 21 55 (.fork 20 23 36))))))]
    [0, 20] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202402088_2000222020200000,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_202402088_2000222020000002,
     True.intro⟩

public theorem win_1808009_800000000e000020 : Winning 28 0x1808009 0x800000000e000020 :=
  nodePacked 20 1 false
    [(0x6ffffcfff00f7fd6, .force 60 40 (.fork 22 21 41)),
    (0x20000600000, .force 11 7 (.force 40 60 (.force 8 56 (.force 9 10 (.fork 12 4 6))))),
    (0x1000010000000000, .force 2 1 (.force 7 11 (.force 16 28 (.force 48 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1808009_800000000e000040 : Winning 28 0x1808009 0x800000000e000040 :=
  nodePacked 22 1 false
    [(0x6ffffcff500c7fb6, .force 20 21 (.fork 60 40 41)),
    (0x10000300a0030000, .force 5 10 (.force 21 20 (.force 37 53 (.fork 7 11 52)))),
    (0x300000, .force 7 11 (.force 37 52 (.force 39 55 (.force 41 60 (.force 33 45 (.force 48 18 (.fork 36 12 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1808009_800000000e000080 : Winning 28 0x1808009 0x800000000e000080 :=
  nodePacked 12 1 false
    [(0x4004000006666, .force 48 36 (.force 16 32 (.force 20 28 (.force 22 21 (.fork 60 40 41))))),
    (0x7ffbffbff07f0910, .force 13 14 (.force 9 6 (.fork 5 1 10)))]
    [] (by decide +kernel)
    True.intro

public theorem win_1808009_800000000e000200 : Winning 28 0x1808009 0x800000000e000200 :=
  nodePacked 41 1 false
    [(0x6000000000200006, .force 5 10 (.force 60 22 (.force 40 20 (.force 8 56 (.force 7 11 (.fork 4 6 12)))))),
    (0xffffdfff00f7df0, .force 1 2 (.force 21 61 (.fork 22 20 60))),
    (0x500000, .force 7 11 (.force 1 2 (.force 21 61 (.force 55 39 (.force 4 38 (.fork 5 6 10))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2008109008_9000000e00020,
     True.intro⟩

public theorem win_1808009_800000000e000400 : Winning 28 0x1808009 0x800000000e000400 :=
  nodePacked 42 1 false
    [(0xffff8ff500c7bf0, .force 2 1 (.force 22 62 (.force 20 21 (.fork 60 40 41)))),
    (0x20330000, .force 7 11 (.force 2 1 (.force 22 62 (.force 39 55 (.force 37 52 (.force 47 32 (.force 43 35 (.fork 41 40 60)))))))),
    (0x10080000000, .force 2 1 (.force 22 62 (.force 20 21 (.force 16 28 (.force 32 48 (.force 37 47 (.fork 7 11 52)))))))]
    [1, 2, 22, 41, 60, 61, 62] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_1000000704020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_1000000702020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_1000002700020,
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809011_1004000700120),
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_9000000700020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_5000000700020,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_2001809001_3000000700020,
     True.intro⟩

public theorem win_1808009_800000000e000800 : Winning 28 0x1808009 0x800000000e000800 :=
  nodePacked 41 1 false
    [(0x6000000000200006, .force 60 22 (.force 40 20 (.force 8 56 (.force 12 4 (.force 36 48 (.fork 44 28 32)))))),
    (0x7fff5fff00f77f0, .force 1 2 (.force 21 61 (.fork 22 20 60))),
    (0x500000, .force 5 10 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 61 (.force 37 53 (.force 45 33 (.force 38 55 (.force 44 35 (.force 36 39 (.force 32 40 (.fork 47 42 46)))))))))))))]
    [43, 59, 60] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2008109008_8008000e00080,
     transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2008109008_88000000e00080,
     moveForcesPacked 10 5 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_2008109048_9000000e00280),
     True.intro⟩

public theorem win_1808009_800000000e001000 : Winning 28 0x1808009 0x800000000e001000 :=
  nodePacked 51 1 false
    [(0x3000e000f2002, .force 7 11 (.force 5 10 (.force 4 6 (.force 55 39 (.force 21 38 (.force 22 20 (.fork 37 52 53))))))),
    (0x4002000000004, .force 19 35 (.force 17 34 (.force 10 5 (.force 11 7 (.force 8 9 (.force 40 56 (.force 20 60 (.fork 16 18 28)))))))),
    (0x7ff0bfd1d0704ff0, .force 1 2 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002600810_400400c088,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_2002600810_4004004008088,
     True.intro⟩

public theorem win_2081009_2800402080 : Winning 28 0x2081009 0x2800402080 :=
  nodePacked 52 1 false
    [(0x7767bb17dd15ce66, .force 4 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))),
    (0xa00110, .force 1 2 (.force 51 38 (.force 17 34 (.force 33 49 (.fork 18 16 48))))),
    (0x20000, .force 38 51 (.force 8 4 (.force 42 59 (.force 46 34 (.fork 63 21 29))))),
    (0x888844c020000000, .force 4 8 (.force 36 20 (.force 48 24 (.force 18 33 (.fork 16 17 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_20004420800 : Winning 28 0x2081009 0x20004420800 :=
  nodePacked 56 1 false
    [(0xfef7fdb7b9b1e7f6, .fork 51 35 38),
    (0x8000800000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x4000000000, .force 8 4 (.force 24 40 (.force 48 36 (.force 32 16 (.force 35 51 (.fork 33 18 34))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200401_1000000048908,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200401_1000000048188,
     True.intro⟩

public theorem win_2081009_20004460000 : Winning 28 0x2081009 0x20004460000 :=
  nodePacked 30 1 false
    [(0xfef7fdb7b9b1e7f6, .fork 51 35 38),
    (0x8004800000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2189008_20008e00002,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_2189008_2000020008e00000,
     True.intro⟩

public theorem win_2081009_20014020800 : Winning 28 0x2081009 0x20014020800 :=
  nodePacked 56 1 false
    [(0xfef7fdb7e9f5e7f6, .fork 51 35 38),
    (0x8004800000000, .force 8 4 (.force 2 1 (.force 40 24 (.force 20 60 (.force 42 59 (.force 22 62 (.fork 21 23 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_20044420000 : Winning 28 0x2081009 0x20044420000 :=
  nodePacked 18 1 false
    [(0xfef7fdb7b9b1e7f6, .fork 51 35 38),
    (0x8004800000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [11, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c1009_20044420800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20c1009_100020044420000,
     True.intro⟩

public theorem win_2081009_200b0020000 : Winning 28 0x2081009 0x200b0020000 :=
  nodePacked 30 1 false
    [(0xfff7fdb70df5eff6, .fork 51 35 38),
    (0x8004800000000, .force 6 9 (.force 4 8 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_200d0020000 : Winning 28 0x2081009 0x200d0020000 :=
  nodePacked 29 1 false
    [(0xfff7fdb70df5eff6, .fork 51 35 38),
    (0x8004800000000, .force 8 4 (.force 42 59 (.fork 63 21 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_20414000800 : Winning 28 0x2081009 0x20414000800 :=
  nodePacked 56 1 false
    [(0xfef7fdb3e9f7e7f6, .fork 51 35 38),
    (0x8000800000000, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15))))),
    (0x4000000000, .force 8 4 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 17 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_204b0000000 : Winning 28 0x2081009 0x204b0000000 :=
  nodePacked 30 1 false
    [(0xfff7fdb30df7eff6, .fork 51 35 38),
    (0x8004800000000, .force 6 9 (.force 2 1 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_204d0000000 : Winning 28 0x2081009 0x204d0000000 :=
  nodePacked 29 1 false
    [(0xfff7fdb30df7eff6, .fork 51 35 38),
    (0x8004800000000, .force 21 17 (.fork 63 42 46))]
    [] (by decide +kernel)
    True.intro

public theorem win_2081009_20804000a00 : Winning 28 0x2081009 0x20804000a00 :=
  nodePacked 56 1 false
    [(0xeeefeca7e8a7e4e6, .force 8 4 (.force 40 24 (.force 60 20 (.fork 28 22 44)))),
    (0x10, .force 28 22 (.force 60 44 (.force 38 51 (.force 20 40 (.force 16 24 (.fork 48 32 52)))))),
    (0x1010111011500000, .force 38 51 (.force 8 4 (.force 42 59 (.force 46 34 (.fork 63 21 29)))))]
    [8, 38] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200401_401000000070008,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206200401_8401000000050008,
     True.intro⟩

end TicTacToe.Qubic
