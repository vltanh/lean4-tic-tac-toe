module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_1029_40804000400 : Winning 29 0x1029 0x40804000400 :=
  nodePacked 58 1 false
    [(0xfbfffbf7fbffe006, .force 6 9 (.fork 4 7 8)),
    (0x990, .force 9 6 (.fork 1 2 13))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_1000020090201),
     moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_1000020090041),
     True.intro⟩

public theorem win_1029_44000008200 : Winning 29 0x1029 0x44000008200 :=
  nodePacked 22 1 false
    [(0x28600020000044c6, .force 8 4 (.force 60 41 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48)))))),
    (0x10000002000910, .force 1 2 (.force 41 60 (.force 21 61 (.force 23 20 (.force 63 43 (.force 53 37 (.force 48 58 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51))))))))))),
    (0xc70fb99bfd9f2000, .force 1 2 (.force 4 8 (.force 7 6 (.force 37 52 (.force 21 53 (.fork 41 60 61)))))),
    (0x1080020000200000, .force 1 2 (.force 4 8 (.force 7 6 (.force 52 37 (.force 36 20 (.force 48 24 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_22200001400,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_222000001400,
     True.intro⟩

public theorem win_1029_44002000100 : Winning 29 0x1029 0x44002000100 :=
  nodePacked 59 1 false
    [(0x40000000402006, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0xf7bfbbbbfdbfcc90, .force 9 6 (.fork 1 2 13)),
    (0x240, .force 15 10 (.force 11 7 (.force 43 27 (.force 63 23 (.force 46 29 (.force 14 13 (.force 30 62 (.force 45 60 (.fork 47 31 44)))))))))]
    [34, 46] (by decide +kernel)
    ⟨transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_214600000_1000000048088,
     transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_214600000_1000000048808,
     True.intro⟩

public theorem win_1029_44400000100 : Winning 29 0x1029 0x44400000100 :=
  nodePacked 46 1 false
    [(0x40000000402246, .force 15 10 (.force 11 7 (.force 63 29 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))),
    (0xf7bfbbbbfdbfcc90, .force 9 6 (.fork 1 2 13))]
    [25, 59] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29041_40022200100,
     transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29041_800000022200100,
     True.intro⟩

public theorem win_1029_44400008000 : Winning 29 0x1029 0x44400008000 :=
  nodePacked 46 1 false
    [(0xffffbbbbffff6c06, .force 6 9 (.fork 4 7 8)),
    (0x1d0, .force 1 2 (.force 13 9 (.force 29 63 (.force 61 45 (.force 21 41 (.force 25 17 (.fork 37 49 53)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym10 (by decide +kernel) (by decide +kernel) win_29041_22200408,
     True.intro⟩

public theorem win_1029_80000200012 : Winning 29 0x1029 0x80000200012 :=
  nodePacked 38 2 false
    [(0xcdb7e5b7fd97ed84, .force 6 9 (.force 22 54 (.force 41 60 (.force 35 44 (.fork 51 19 25))))),
    (0x1240100800480240, .force 15 10 (.force 14 13 (.force 26 50 (.force 48 37 (.force 25 51 (.fork 24 27 36)))))),
    (0x8000002000000, .force 15 10 (.force 14 13 (.force 6 9 (.force 11 7 (.force 26 50 (.force 41 56 (.fork 22 54 60)))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_20044000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_100020040000802,
     True.intro⟩

public theorem win_1029_80000200042 : Winning 29 0x1029 0x80000200042 :=
  nodePacked 41 2 false
    [(0x10000224004cc84, .force 60 22 (.force 20 40 (.force 28 44 (.force 4 8 (.force 24 16 (.fork 36 48 52)))))),
    (0xeefef5ddbb9b2310, .force 22 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1001000000400000, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 38 50 (.force 35 44 (.fork 51 19 25))))))),
    (0x4000000, .force 4 8 (.force 60 22 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000200044 : Winning 29 0x1029 0x80000200044 :=
  nodePacked 48 1 false
    [(0xeeeee6eefeceaa82, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110110100110110, .force 33 18 (.force 24 36 (.force 15 10 (.force 14 13 (.force 26 37 (.force 25 27 (.fork 38 50 51))))))),
    (0x1001004000, .force 10 15 (.force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.fork 8 4 11))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2022800000000001,
     True.intro⟩

public theorem win_1029_80000200440 : Winning 29 0x1029 0x80000200440 :=
  nodePacked 48 1 false
    [(0x200e0206000e0002, .force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56))))),
    (0xdff0f5f8ffd0eb90, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 33 18 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.force 16 19 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2022800000000001,
     True.intro⟩

public theorem win_1029_80000200600 : Winning 29 0x1029 0x80000200600 :=
  nodePacked 48 1 false
    [(0xee7ee6aeeecee8c6, .force 8 4 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))),
    (0x1180115011100010, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 36 24 (.force 34 51 (.force 32 35 (.force 40 44 (.force 20 60 (.fork 4 8 52))))))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 33 (.force 17 19 (.force 2 1 (.fork 34 50 51)))))))))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600002_2000800020002001,
     True.intro⟩

public theorem win_1029_80000208040 : Winning 29 0x1029 0x80000208040 :=
  nodePacked 48 1 false
    [(0xeeeee6ee7ace6e86, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111185100110, .force 1 2 (.force 33 18 (.force 13 9 (.force 49 17 (.force 25 37 (.fork 51 38 50)))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80000208200 : Winning 29 0x1029 0x80000208200 :=
  nodePacked 48 1 false
    [(0xe000f84060006, .force 4 8 (.force 36 24 (.force 7 6 (.force 52 20 (.force 22 37 (.fork 60 41 56)))))),
    (0xfff0f7f07bd86dd0, .force 1 2 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.force 32 44 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80004000012 : Winning 29 0x1029 0x80004000012 :=
  nodePacked 60 2 false
    [(0xedb7e5b7a9bbed84, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x240, .force 41 22 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x200000040040000, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x48024802400000, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100010000000, .force 20 40 (.force 6 9 (.force 10 15 (.force 2 14 (.force 22 41 (.force 42 62 (.fork 21 23 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_80004000042 : Winning 29 0x1029 0x80004000042 :=
  nodePacked 60 2 false
    [(0xeefee6eeeaeeee84, .force 8 4 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56))))),
    (0x1011111110110, .force 15 10 (.force 30 45 (.force 14 13 (.force 62 46 (.force 22 41 (.force 42 2 (.fork 63 21 61))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 15 10 (.force 7 11 (.fork 22 37 41))))))),
    (0x100000000000000, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_a0000200002 : Winning 29 0x1029 0xa0000200002 :=
  nodePacked 61 2 false
    [(0xdffff0ffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 40, 42] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_101000000840008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_101000080040008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_111000000040008,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_204680000_1101000000040008,
     True.intro⟩

public theorem win_1029_c0000400004 : Winning 29 0x1029 0xc0000400004 :=
  nodePacked 62 1 false
    [(0xbffff0ffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x240, .force 8 4 (.force 15 10 (.force 14 13 (.force 30 46 (.force 60 45 (.force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))))))))]
    [40, 41] (by decide +kernel)
    ⟨transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_214600000_1000000040888,
     transportedSparse sym86 (by decide +kernel) (by decide +kernel) win_214600000_1000000048808,
     True.intro⟩

public theorem win_1029_d0000000004 : Winning 29 0x1029 0xd0000000004 :=
  nodePacked 41 1 false
    [(0xbffff0ffffbfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x4000000000000240, .force 22 60 (.force 15 10 (.force 14 13 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))))]
    [22] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_208209_40000d00004,
     True.intro⟩

public theorem win_1029_e0000000004 : Winning 29 0x1029 0xe0000000004 :=
  nodePacked 40 1 false
    [(0x200000000020e642, .force 20 60 (.force 8 4 (.force 24 56 (.force 16 28 (.fork 48 32 36))))),
    (0x9ffff0ffff9f0990, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21409_4022200010,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_21409_80000022200010,
     True.intro⟩

public theorem win_1029_e0000008000 : Winning 29 0x1029 0xe0000008000 :=
  nodePacked 40 1 false
    [(0x2246, .force 8 4 (.force 24 56 (.force 36 48 (.force 60 20 (.fork 44 28 32))))),
    (0xfffff0ffffff4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800000200044 : Winning 29 0x1029 0x800000200044 :=
  nodePacked 48 1 false
    [(0xeeee6eeefeceaa82, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0x1110111001100110, .force 33 18 (.force 32 16 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.fork 15 10 14))))))),
    (0x4000, .force 10 15 (.force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.fork 32 16 44))))))),
    (0x10000, .force 4 8 (.force 24 36 (.force 15 10 (.force 14 13 (.force 26 37 (.force 25 27 (.fork 38 50 51))))))),
    (0x100000000, .force 33 18 (.force 15 10 (.force 14 13 (.force 7 11 (.force 37 26 (.force 22 52 (.fork 41 45 60)))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000080020002001,
     True.intro⟩

public theorem win_1029_800000200440 : Winning 29 0x1029 0x800000200440 :=
  nodePacked 48 1 false
    [(0x200e0206000e0002, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))),
    (0xdff07df8ffd0eb90, .force 2 1 (.force 18 33 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 33 18 (.force 40 60 (.force 32 44 (.force 34 35 (.force 17 51 (.fork 1 2 49))))))))),
    (0x100000000, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.force 16 19 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_2000080020002001,
     True.intro⟩

public theorem win_1029_800000208040 : Winning 29 0x1029 0x800000208040 :=
  nodePacked 48 1 false
    [(0x6eee6eee7ace6e86, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110111005100110, .force 18 33 (.force 2 1 (.force 34 50 (.force 17 51 (.fork 16 19 32))))),
    (0x10000, .force 4 8 (.force 36 24 (.force 20 52 (.force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.fork 40 44 60))))))))),
    (0x100000000, .force 36 24 (.force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 8 4 (.force 25 37 (.force 42 59 (.fork 51 38 50)))))))))]
    [31, 63] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_b0000002001,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_2002600002_e0000002001,
     True.intro⟩

public theorem win_1029_800004000012 : Winning 29 0x1029 0x800004000012 :=
  nodePacked 51 2 false
    [(0xedb76db7f0b7ed84, .force 6 9 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))),
    (0x1240120809480240, .force 17 34 (.force 15 10 (.force 11 7 (.force 25 38 (.force 21 29 (.force 37 53 (.fork 13 14 49))))))),
    (0x4002000000, .force 17 34 (.force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800004000042 : Winning 29 0x1029 0x800004000042 :=
  nodePacked 60 2 false
    [(0xeeee6ecfeaee6e84, .force 4 8 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x111013001110110, .force 41 22 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x100010008000, .force 20 40 (.force 4 8 (.force 36 52 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 38 39 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_800004000044 : Winning 29 0x1029 0x800004000044 :=
  nodePacked 42 1 false
    [(0x77f73bbb59deaa82, .force 8 4 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))),
    (0x800000000000110, .force 63 21 (.force 43 23 (.force 41 40 (.force 46 29 (.force 38 34 (.force 35 44 (.fork 51 19 25))))))),
    (0x8400420214000, .force 10 15 (.force 8 4 (.force 9 11 (.force 25 59 (.force 41 57 (.force 60 22 (.fork 40 20 43))))))),
    (0x4002000000, .force 8 4 (.force 15 10 (.force 14 13 (.force 7 11 (.force 21 63 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))))),
    (0x80000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.fork 21 29 63))))),
    (0x8000000000000000, .force 8 4 (.force 25 59 (.force 51 38 (.force 17 34 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_2080000070,
     True.intro⟩

public theorem win_1029_800004000440 : Winning 29 0x1029 0x800004000440 :=
  nodePacked 42 1 false
    [(0x70000b0000c00002, .force 8 4 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))),
    (0xfff70fffb1feb90, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x8000000000200000, .force 2 1 (.force 8 4 (.force 22 62 (.force 25 59 (.force 19 28 (.fork 51 35 38))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_201409_2080000070,
     True.intro⟩

public theorem win_1029_800080208000 : Winning 29 0x1029 0x800080208000 :=
  nodePacked 63 1 false
    [(0xcef0cef08ce0d90, .force 1 2 (.fork 9 6 13)),
    (0x7310731073106006, .force 4 8 (.fork 6 9 7))]
    [6, 9, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_21000000280020,
     transportedSparse sym89 (by decide +kernel) (by decide +kernel) win_2006410000_21000000280020,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_421000000200020,
     transportedSparse sym25 (by decide +kernel) (by decide +kernel) win_2006410000_8021000000200020,
     True.intro⟩

public theorem win_1029_840004000400 : Winning 29 0x1029 0x840004000400 :=
  nodePacked 58 1 false
    [(0x88ef08ce88ef8990, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7))]
    [9, 6, 32, 37] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182620000_1000020090401),
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym84 (by decide +kernel) (by decide +kernel) win_182620000_1000020090401),
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_1000000010421,
     transportedSparse sym20 (by decide +kernel) (by decide +kernel) win_182600000_1000000018401,
     True.intro⟩

public theorem win_1029_1000000000092 : Winning 29 0x1029 0x1000000000092 :=
  nodePacked 60 2 false
    [(0xcfb6edb7ed97ed04, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x2048104812080240, .force 15 10 (.force 45 30 (.force 40 20 (.force 41 22 (.force 42 43 (.force 21 63 (.fork 37 33 53))))))),
    (0x20000600000, .force 9 6 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_10000000000c2 : Winning 29 0x1029 0x10000000000c2 :=
  nodePacked 60 2 false
    [(0xa420f000f000e404, .force 41 22 (.force 8 4 (.force 40 20 (.force 42 43 (.force 25 59 (.force 57 9 (.fork 51 38 54))))))),
    (0x4bde0fff0fff0b10, .force 44 28 (.force 15 10 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000182 : Winning 29 0x1029 0x1000000000182 :=
  nodePacked 60 2 false
    [(0x24220424406e644, .force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 44 28 (.force 32 36 (.fork 37 47 53))))))),
    (0xedacdd9db9b90810, .force 41 22 (.force 9 6 (.force 25 57 (.force 15 10 (.force 45 30 (.force 37 33 (.fork 13 14 49))))))),
    (0x10022002400000, .force 9 6 (.force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000482 : Winning 29 0x1029 0x1000000000482 :=
  nodePacked 41 2 false
    [(0x200000000004244, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 44 28 (.force 32 36 (.fork 37 47 53))))))),
    (0xedb6fdb7edb7a910, .force 9 6 (.force 25 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))),
    (0x1048004810480000, .force 8 4 (.force 9 6 (.force 25 57 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))),
    (0x2000000, .force 4 8 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 38 55 (.fork 44 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000812 : Winning 29 0x1029 0x1000000000812 :=
  nodePacked 60 2 false
    [(0x2ffe0fff0fff0184, .force 28 44 (.force 9 6 (.force 15 10 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63))))))),
    (0xc000e0004000e640, .force 20 40 (.force 28 44 (.force 22 41 (.force 21 23 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))),
    (0x1000b0000000, .force 41 22 (.force 9 6 (.force 25 57 (.force 15 10 (.force 45 30 (.force 37 33 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000842 : Winning 29 0x1029 0x1000000000842 :=
  nodePacked 60 2 false
    [(0x4000f000f000e004, .force 20 40 (.force 4 8 (.force 36 52 (.force 22 41 (.force 21 23 (.force 37 53 (.fork 38 39 55))))))),
    (0x2fbe0dbf0fbf0090, .force 41 22 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x8000000000000700, .force 41 22 (.force 44 28 (.force 38 35 (.force 40 20 (.force 42 43 (.force 34 46 (.fork 51 17 25))))))),
    (0x40024000400000, .force 20 40 (.force 15 10 (.force 45 30 (.force 44 28 (.force 46 47 (.force 29 63 (.fork 13 14 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000882 : Winning 29 0x1029 0x1000000000882 :=
  nodePacked 38 2 false
    [(0xedb0edb7edbfe514, .force 9 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))),
    (0x1244120810400240, .force 51 25 (.force 34 17 (.force 42 46 (.force 21 63 (.fork 4 8 55))))),
    (0xa000002000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 46 34 (.fork 63 21 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000902 : Winning 29 0x1029 0x1000000000902 :=
  nodePacked 60 2 false
    [(0xedb6edb7edbfe494, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x240, .force 10 15 (.force 41 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 44 28 (.force 32 36 (.fork 37 47 53)))))))),
    (0x248024802400000, .force 9 6 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 15 10 (.force 45 30 (.force 37 33 (.fork 13 14 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000a02 : Winning 29 0x1029 0x1000000000a02 :=
  nodePacked 21 2 false
    [(0x73d6f3bbd5dde4c4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x20000000000110, .force 10 15 (.force 63 42 (.force 23 43 (.force 22 20 (.force 29 46 (.force 25 17 (.force 19 28 (.fork 51 35 38)))))))),
    (0x408004422020000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 4 6 8)))))),
    (0x88000c0008000000, .force 4 8 (.force 10 15 (.force 6 7 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000000c02 : Winning 29 0x1029 0x1000000000c02 :=
  nodePacked 21 2 false
    [(0x73d6f3bbd5dde2c4, .force 8 4 (.force 42 63 (.force 25 59 (.force 51 38 (.fork 17 29 34))))),
    (0x800000000000110, .force 9 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 41 57 (.force 22 60 (.fork 23 20 43))))))),
    (0x8004422020000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 4 6 8)))))),
    (0x4200c0008000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x8000000000000000, .force 4 8 (.force 9 6 (.force 38 55 (.force 51 25 (.force 34 17 (.force 35 19 (.force 33 32 (.force 41 44 (.fork 37 45 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000008082 : Winning 29 0x1029 0x1000000008082 :=
  nodePacked 22 2 false
    [(0xedb6ed97f9b76d14, .force 6 9 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))),
    (0x40004000000240, .force 8 4 (.force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 25 59 (.fork 28 19 44))))))),
    (0x1208120802080000, .force 6 9 (.force 4 8 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8000002001014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_208049_8004000001014,
     True.intro⟩

public theorem win_1029_1000000028040 : Winning 29 0x1029 0x1000000028040 :=
  nodePacked 37 1 false
    [(0x3000030000504406, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 63 42 (.force 43 23 (.force 35 47 (.fork 51 19 25)))))))),
    (0x4fdef0dfff0d2b90, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x80200c0000a00000, .force 1 2 (.force 13 9 (.force 4 8 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000028200 : Winning 29 0x1029 0x1000000028200 :=
  nodePacked 37 1 false
    [(0xb0000f0000000006, .force 4 8 (.force 7 6 (.force 52 22 (.force 36 20 (.force 38 39 (.fork 21 53 55)))))),
    (0x4fdef0dfff0d6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x500000, .force 4 8 (.force 7 6 (.force 2 1 (.force 21 53 (.force 63 42 (.force 23 43 (.fork 55 38 39))))))),
    (0x20000000a00000, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000048040 : Winning 29 0x1029 0x1000000048040 :=
  nodePacked 37 1 false
    [(0x7706bb9fddd96e86, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))),
    (0x8d8404022020110, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 1 2 (.force 13 9 (.force 25 49 (.force 4 8 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000048200 : Winning 29 0x1029 0x1000000048200 :=
  nodePacked 37 1 false
    [(0x30040b0400d00006, .force 4 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 38 55 (.fork 25 17 51)))))),
    (0x4fdaf0dbff0b6dd0, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61)))))),
    (0x8020040000200000, .force 1 2 (.force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.force 49 13 (.force 17 33 (.fork 51 34 38))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000000200012 : Winning 29 0x1029 0x1000000200012 :=
  nodePacked 38 2 false
    [(0xcdb6edb7dd95ed84, .force 51 25 (.force 6 9 (.force 35 19 (.force 22 54 (.fork 41 44 60))))),
    (0x2400000220a0240, .force 15 10 (.force 14 13 (.force 11 7 (.force 26 50 (.force 41 56 (.force 44 35 (.fork 60 22 28))))))),
    (0x1000100800400000, .force 6 9 (.force 10 15 (.force 14 2 (.force 26 50 (.force 42 58 (.force 34 46 (.fork 51 17 25))))))),
    (0x8000000000000, .force 6 9 (.force 10 15 (.force 2 14 (.force 22 54 (.force 42 62 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 60)))))))))]
    [41, 61] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_8020004000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208209_108020000000802,
     True.intro⟩

public theorem win_1029_1000000200042 : Winning 29 0x1029 0x1000000200042 :=
  nodePacked 60 2 false
    [(0x5d0056005d50084, .force 4 8 (.force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x110, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0xea2ef89f3a0a2200, .force 41 22 (.force 8 4 (.force 15 10 (.force 11 7 (.force 56 26 (.fork 40 20 24)))))),
    (0xc000cc00, .force 41 22 (.force 8 4 (.force 44 28 (.force 38 35 (.force 25 51 (.force 42 59 (.fork 40 20 43)))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_10000002008021,
     True.intro⟩

public theorem win_1029_1000000200044 : Winning 29 0x1029 0x1000000200044 :=
  nodePacked 60 1 false
    [(0x2ffe0fff0bde0b92, .force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 29 31 (.fork 46 62 63)))))),
    (0x80007000f0006000, .force 10 15 (.force 41 22 (.force 8 4 (.force 9 11 (.force 25 57 (.force 42 59 (.fork 40 20 43))))))),
    (0x4000000000008000, .force 20 40 (.force 28 44 (.force 16 24 (.force 22 41 (.force 19 25 (.force 17 18 (.fork 51 34 35))))))),
    (0x800004010000, .force 28 44 (.force 15 10 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_b0000002000001,
     True.intro⟩

public theorem win_1029_1000000208040 : Winning 29 0x1029 0x1000000208040 :=
  nodePacked 25 1 false
    [(0x6606, .force 8 4 (.force 42 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.force 41 40 (.force 44 35 (.fork 60 22 28))))))))),
    (0x86440600060010, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.fork 51 35 38)))))),
    (0xff30bb99f9990980, .force 1 2 (.force 13 9 (.force 51 38 (.force 17 34 (.fork 49 33 37))))),
    (0x48000000400000, .force 8 4 (.force 1 2 (.force 9 13 (.force 41 57 (.force 42 59 (.force 40 43 (.force 56 24 (.fork 11 10 26)))))))),
    (0x4000000000, .force 1 2 (.force 9 13 (.force 41 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 18 16 (.force 33 49 (.force 26 30 (.force 45 37 (.force 24 27 (.force 56 11 (.fork 8 4 40))))))))))))))]
    [26, 37] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8000002401400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208049_8004000401400,
     True.intro⟩

public theorem win_1029_1000004008080 : Winning 29 0x1029 0x1000004008080 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 63 42 (.force 29 46 (.fork 25 17 51)))))),
    (0xfffeffdffbff4d10, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000004008800 : Winning 29 0x1029 0x1000004008800 :=
  nodePacked 37 1 false
    [(0xfefefddffbff6006, .force 6 9 (.fork 4 7 8)),
    (0x7d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000040000400005,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8800040000000101,
     True.intro⟩

public theorem win_1029_1000004028000 : Winning 29 0x1029 0x1000004028000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 36 39 (.force 63 42 (.force 23 43 (.fork 20 22 52))))))),
    (0xfffeffdffbfd4d90, .force 9 6 (.fork 1 2 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1000004048000 : Winning 29 0x1029 0x1000004048000 :=
  nodePacked 37 1 false
    [(0x2246, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 63 42 (.force 29 46 (.fork 25 17 51))))))),
    (0xfffeffdfbbbb4d90, .force 9 6 (.fork 1 2 13))]
    [22, 30] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_80000e0000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_80000d0000000001,
     True.intro⟩

public theorem win_1029_1000004208000 : Winning 29 0x1029 0x1000004208000 :=
  nodePacked 37 1 false
    [(0x8cee8ccf08ce0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x40, .force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 35 19 (.force 34 17 (.force 32 33 (.force 42 47 (.fork 8 4 59))))))))),
    (0x200, .force 4 8 (.force 7 6 (.force 22 52 (.force 60 41 (.force 44 28 (.force 40 20 (.force 32 36 (.force 42 47 (.fork 2 1 62)))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000842000000001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000042100000001,
     True.intro⟩

public theorem win_1029_100000c008000 : Winning 29 0x1029 0x100000c008000 :=
  nodePacked 37 1 false
    [(0x2246, .force 21 53 (.force 63 42 (.force 43 23 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))))),
    (0xfff6ff5ff0ff4d90, .force 9 6 (.fork 1 2 13))]
    [24, 25, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_80000d0000000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000044400000001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8000040400020001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8008040400000001,
     True.intro⟩

public theorem win_1029_1002000028000 : Winning 29 0x1029 0x1002000028000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeffdffbfd4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.fork 63 21 29))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002000048000 : Winning 29 0x1029 0x1002000048000 :=
  nodePacked 26 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffeffdffbfb4d90, .force 9 6 (.fork 1 2 13)),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 63 21 (.fork 46 29 34))))))))),
    (0x200, .force 2 1 (.force 4 8 (.force 6 7 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1002000208000 : Winning 29 0x1029 0x1002000208000 :=
  nodePacked 26 1 false
    [(0x8cee8ccf88cf0d90, .force 9 6 (.fork 1 2 13)),
    (0x7310731073106006, .force 6 9 (.fork 4 8 7)),
    (0x200, .force 4 8 (.force 6 7 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 41 60 (.force 43 40 (.force 63 23 (.force 46 29 (.fork 38 34 54))))))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1004000200010 : Winning 29 0x1029 0x1004000200010 :=
  nodePacked 55 1 false
    [(0x46, .force 15 10 (.force 7 11 (.force 23 39 (.force 14 13 (.force 63 43 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))))),
    (0xff7effbfffdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 2 1 (.fork 10 14 15)))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_204680000_1004080040008,
     True.intro⟩

public theorem win_1029_1004004008000 : Winning 29 0x1029 0x1004004008000 :=
  nodePacked 37 1 false
    [(0xfffaff9ffbff2c06, .force 6 9 (.fork 4 7 8)),
    (0x3d0, .force 1 2 (.force 21 53 (.force 41 61 (.force 45 33 (.force 22 60 (.force 23 20 (.fork 63 42 43)))))))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_209028_8000040000400005,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_209028_8800040002000001,
     True.intro⟩

public theorem win_1029_1040000000042 : Winning 29 0x1029 0x1040000000042 :=
  nodePacked 60 2 false
    [(0x4770e0b7ed07ee84, .force 28 44 (.force 4 8 (.force 22 41 (.force 25 19 (.force 38 51 (.force 21 55 (.fork 20 23 40))))))),
    (0x110, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x208e0b4800f80000, .force 28 44 (.force 4 8 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x8800100012000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 15 10 (.force 45 30 (.force 11 7 (.fork 56 24 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1040000000280 : Winning 29 0x1029 0x1040000000280 :=
  nodePacked 60 1 false
    [(0x8400e000e400ed02, .force 41 22 (.force 44 28 (.force 40 20 (.force 32 36 (.force 35 38 (.force 34 33 (.fork 51 17 19))))))),
    (0x400044, .force 20 40 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x2bfe0bff0bbf0010, .force 1 2 (.force 28 44 (.force 15 10 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63))))))),
    (0x10000000, .force 1 2 (.force 15 10 (.force 30 45 (.force 14 13 (.force 41 22 (.force 62 46 (.fork 61 21 63))))))),
    (0x100000000000, .force 41 22 (.force 20 40 (.force 15 10 (.force 13 14 (.force 45 30 (.force 61 29 (.fork 1 2 21))))))),
    (0x4000000000000000, .force 20 40 (.force 44 28 (.force 15 10 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_1040000000440 : Winning 29 0x1029 0x1040000000440 :=
  nodePacked 14 1 false
    [(0xfbfefbdffbff0990, .force 13 15 (.fork 1 2 9)),
    (0x2000000000, .force 1 2 (.fork 13 9 15))]
    [1, 2, 9, 13, 15, 26, 58] (by decide +kernel)
    ⟨transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_1000000200160,
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_8000000004004442),
     moveForcesPacked 15 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_8000000004000642),
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_1000000200860,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_1000000208060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_1002000200060,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_1489_21000000200060,
     True.intro⟩

public theorem win_1029_1040000008040 : Winning 29 0x1029 0x1040000008040 :=
  nodePacked 37 1 false
    [(0x6, .force 4 8 (.force 21 53 (.force 38 55 (.force 39 36 (.force 25 51 (.force 29 17 (.force 63 46 (.force 23 43 (.force 22 20 (.force 28 19 (.fork 60 41 44))))))))))),
    (0x19d0fb9bdd9d0990, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 17 29 (.fork 51 34 38)))))),
    (0xc004422022200, .force 1 2 (.force 21 53 (.force 41 61 (.force 22 60 (.force 20 23 (.force 52 7 (.fork 4 8 36))))))),
    (0x4200000000404400, .force 21 53 (.force 4 8 (.force 38 55 (.force 25 51 (.force 49 13 (.force 17 29 (.fork 1 2 33))))))),
    (0xa420000000200000, .force 4 8 (.force 1 2 (.force 13 9 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.force 52 7 (.force 20 36 (.fork 60 40 41)))))))))),
    (0x2000000000000, .force 4 8 (.force 1 2 (.force 13 9 (.force 21 53 (.force 38 55 (.force 61 41 (.force 29 45 (.fork 25 17 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_1029_2000000200300 : Winning 29 0x1029 0x2000000200300 :=
  nodePacked 60 1 false
    [(0xffd8fdf0ddf0056, .force 28 44 (.force 15 10 (.force 11 7 (.force 14 13 (.force 30 45 (.force 46 62 (.fork 29 31 63))))))),
    (0x202040000880, .force 10 15 (.force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.fork 2 1 14))))))),
    (0xe0005000b2006000, .force 20 40 (.force 15 10 (.force 11 7 (.force 45 30 (.force 41 22 (.force 37 33 (.fork 26 48 56))))))),
    (0x8000, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.fork 48 33 36)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600010_80000000800281,
     True.intro⟩

public theorem win_1029_2000000200440 : Winning 29 0x1029 0x2000000200440 :=
  nodePacked 20 1 false
    [(0xefeceeeefecea082, .force 4 8 (.force 36 52 (.force 40 60 (.force 48 24 (.fork 32 16 44))))),
    (0x10001101010910, .force 60 40 (.force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.fork 1 2 13))))))),
    (0x1000000000200, .force 8 4 (.force 60 40 (.force 28 44 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))),
    (0x1000100000004000, .force 2 1 (.force 4 8 (.force 36 52 (.force 48 24 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))))),
    (0x10000000000, .force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 60 44 (.force 22 41 (.force 25 19 (.force 26 27 (.force 18 30 (.force 38 51 (.force 50 14 (.fork 2 1 34))))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_21029_10000000200700,
     True.intro⟩

end TicTacToe.Qubic
