module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_8000004440000 : Winning 29 0x21009 0x8000004440000 :=
  nodePacked 30 1 false
    [(0x2000000090, .force 6 9 (.force 2 1 (.force 14 10 (.force 46 62 (.force 29 63 (.force 28 31 (.force 60 44 (.fork 15 13 45)))))))),
    (0x900, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0xffe7ffdfbbb92000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15))))),
    (0x10000000004000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [1, 2, 5, 6, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000800,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000400,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000020,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e000200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1808009_800000000e001000,
     True.intro⟩

public theorem win_21009_8000044400000 : Winning 29 0x21009 0x8000044400000 :=
  nodePacked 18 1 false
    [(0xfff6fffcbbb0eff6, .force 48 33 (.fork 16 19 32)),
    (0x1000300090000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8022000000002 : Winning 29 0x21009 0x8022000000002 :=
  nodePacked 21 2 false
    [(0x7ff710dcddddeff4, .force 63 42 (.fork 29 25 46)),
    (0x490022000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 18 19 33)))))))),
    (0x840100000000, .force 4 8 (.force 6 9 (.force 25 29 (.force 38 55 (.force 22 54 (.force 20 23 (.force 28 19 (.fork 60 40 44))))))))]
    [33, 45, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_8022200000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_8222000000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_8008022000000002,
     True.intro⟩

public theorem win_21009_8022000000004 : Winning 29 0x21009 0x8022000000004 :=
  nodePacked 48 1 false
    [(0xefe6cc84eeeceee2, .force 36 24 (.force 32 16 (.force 40 44 (.force 4 8 (.fork 20 52 60))))),
    (0x1010315911110000, .force 33 18 (.force 1 49 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15))))))]
    [4, 8, 33] (by decide +kernel)
    ⟨moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600090_30004000028008),
     moveForcesPacked 33 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600090_30004020008008),
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_b020020000000,
     True.intro⟩

public theorem win_21009_8022000000010 : Winning 29 0x21009 0x8022000000010 :=
  nodePacked 33 1 false
    [(0xfff5fdddfffdefe0, .fork 1 2 49),
    (0x2000000000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 18 48 (.force 50 34 (.force 13 15 (.force 26 38 (.force 16 19 (.force 21 31 (.force 22 30 (.fork 42 62 63)))))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200021009_8022000000012,
     moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600090_30004000028008),
     True.intro⟩

public theorem win_21009_8022000000100 : Winning 29 0x21009 0x8022000000100 :=
  nodePacked 33 1 false
    [(0xfff5fdddfffdeef0, .fork 1 2 49),
    (0x2000000000000, .force 48 18 (.force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15))))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200021009_8022000000102,
     moveForcesPacked 48 18 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002600090_30004020008008),
     True.intro⟩

public theorem win_21009_8022200000000 : Winning 29 0x21009 0x8022200000000 :=
  nodePacked 45 1 false
    [(0x4, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 13 1 (.force 29 61 (.force 21 25 (.fork 63 42 46)))))))),
    (0xfff5ddddfdfd0080, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15))))),
    (0x8900, .force 9 6 (.force 1 2 (.force 13 5 (.force 29 61 (.force 63 46 (.fork 21 25 42)))))),
    (0x2000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x2000002004000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [1, 4, 5, 6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_220008009_1000002220040,
     True.intro⟩

public theorem win_21009_8222000000000 : Winning 29 0x21009 0x8222000000000 :=
  nodePacked 33 1 false
    [(0x2000000000006, .force 4 8 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))),
    (0xfff5ddddfffdeff0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400000400002 : Winning 29 0x21009 0x8400000400002 :=
  nodePacked 48 2 false
    [(0xfff6bffcffb0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 26 41 (.fork 15 7 37))))))),
    (0x80000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400000800002 : Winning 29 0x21009 0x8400000800002 :=
  nodePacked 48 2 false
    [(0xfff6bffcff70eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 18 33 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 16 19 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400002000002 : Winning 29 0x21009 0x8400002000002 :=
  nodePacked 48 2 false
    [(0xfff6bffcfdf0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400002000004 : Winning 29 0x21009 0x8400002000004 :=
  nodePacked 48 1 false
    [(0xfff6bffcfdf0eff2, .force 16 32 (.fork 18 19 33)),
    (0x100010000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 18 49)))))),
    (0x2000c0000, .force 24 36 (.force 16 32 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400002000100 : Winning 29 0x21009 0x8400002000100 :=
  nodePacked 42 1 false
    [(0x2, .force 6 9 (.force 63 21 (.force 43 23 (.force 41 40 (.force 22 60 (.force 54 38 (.force 62 2 (.force 58 50 (.force 48 53 (.force 18 33 (.fork 26 10 30))))))))))),
    (0x777b0fffd8deef0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xf880030000700000, .force 1 2 (.force 9 6 (.force 13 5 (.force 33 49 (.force 48 18 (.force 32 16 (.force 34 35 (.force 37 47 (.fork 15 14 26))))))))),
    (0x80000000000, .force 2 1 (.force 21 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200408009_1002040000084,
     True.intro⟩

public theorem win_21009_8400010000004 : Winning 29 0x21009 0x8400010000004 :=
  nodePacked 48 1 false
    [(0xfff6bffceff0eff2, .force 16 32 (.fork 18 19 33)),
    (0x100010000, .force 8 4 (.force 9 6 (.force 10 11 (.force 33 18 (.force 1 49 (.fork 5 13 15)))))),
    (0x2000c0000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8480000000002 : Winning 29 0x21009 0x8480000000002 :=
  nodePacked 48 2 false
    [(0xfff6b7fcfff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40022200000000 : Winning 29 0x21009 0x40022200000000 :=
  nodePacked 45 1 false
    [(0x220000000000e6a6, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x110, .force 2 1 (.force 51 34 (.force 25 38 (.force 21 29 (.force 42 63 (.force 22 62 (.fork 19 28 35))))))),
    (0x2000040, .force 2 1 (.force 8 4 (.force 34 51 (.force 18 50 (.force 16 19 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))),
    (0xddbfddddfddd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0x200000, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_40220200000000 : Winning 29 0x21009 0x40220200000000 :=
  nodePacked 37 1 false
    [(0x200000000000ee26, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.fork 21 29 63))))),
    (0x4020400150, .force 34 51 (.force 2 1 (.force 18 50 (.force 16 19 (.force 48 32 (.force 26 15 (.force 21 31 (.force 63 42 (.fork 53 5 58))))))))),
    (0xdfbfdd9ddfbd0080, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_100020204000000 : Winning 29 0x21009 0x100020204000000 :=
  nodePacked 11 1 false
    [(0xfeffddddfbfde0a6, .force 8 4 (.fork 9 6 10)),
    (0x750, .force 1 2 (.force 15 7 (.force 51 34 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21809_100022204000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21809_100220204000000,
     True.intro⟩

public theorem win_21009_4008000004000002 : Winning 29 0x21009 0x4008000004000002 :=
  nodePacked 21 2 false
    [(0x3ff7bbffd0ddeff4, .force 29 25 (.fork 63 42 46)),
    (0x44002b000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000000000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 25 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080012 : Winning 29 0x21009 0x8000000000080012 :=
  nodePacked 38 2 false
    [(0x7ff7ffbbfdf5efe4, .fork 51 25 34),
    (0x2000000, .force 6 9 (.force 34 51 (.force 42 46 (.force 22 54 (.force 2 62 (.force 50 18 (.fork 14 10 26))))))),
    (0x8000400000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080042 : Winning 29 0x21009 0x8000000000080042 :=
  nodePacked 48 2 false
    [(0x7ff6fff0fff0efb4, .force 33 18 (.force 32 16 (.fork 34 35 51))),
    (0x100010000, .force 24 36 (.force 4 8 (.force 51 34 (.force 25 38 (.force 26 27 (.force 37 15 (.fork 49 13 50))))))),
    (0x8000e00040000, .force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080044 : Winning 29 0x21009 0x8000000000080044 :=
  nodePacked 10 1 false
    [(0x7ffffffffff56002, .force 8 4 (.force 11 9 (.fork 15 5 7))),
    (0xb90, .force 5 15 (.force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 33 1 (.fork 48 18 50)))))))),
    (0x8000, .force 8 4 (.force 11 9 (.force 51 34 (.force 25 38 (.force 42 59 (.force 26 58 (.force 56 41 (.fork 24 27 40))))))))]
    [5] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21409_8000000000080064,
     True.intro⟩

public theorem win_21009_8000000000080102 : Winning 29 0x21009 0x8000000000080102 :=
  nodePacked 60 2 false
    [(0x6db7fdbbfdb5ecb4, .force 9 6 (.force 41 22 (.force 25 57 (.fork 51 34 38)))),
    (0x240004002000240, .force 44 28 (.force 22 41 (.force 40 20 (.force 32 36 (.force 34 51 (.force 33 35 (.fork 48 16 18))))))),
    (0x400000, .force 20 40 (.force 28 44 (.force 24 16 (.force 51 34 (.force 25 38 (.force 27 26 (.force 15 39 (.force 30 45 (.fork 29 21 31))))))))),
    (0x8000400000000, .force 20 40 (.force 28 44 (.force 22 41 (.force 21 23 (.force 29 25 (.force 31 30 (.fork 16 24 26))))))),
    (0x20000000000, .force 9 6 (.force 44 28 (.force 40 20 (.force 32 36 (.force 34 51 (.force 33 35 (.fork 48 16 18)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080202 : Winning 29 0x21009 0x8000000000080202 :=
  nodePacked 5 2 false
    [(0x7ffffffffff56004, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0xdd0, .force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 16 32 (.force 24 36 (.fork 26 15 27))))))))),
    (0x8000, .force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 49 13 (.force 48 50 (.force 16 32 (.force 24 36 (.fork 26 27 31)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080204 : Winning 29 0x21009 0x8000000000080204 :=
  nodePacked 48 1 false
    [(0xe000600042022, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x7ff0fff9fff1cdd0, .force 33 18 (.force 49 1 (.fork 51 34 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000000080404 : Winning 29 0x21009 0x8000000000080404 :=
  nodePacked 14 1 false
    [(0x7ff2ff0b60310bf2, .force 15 13 (.force 51 34 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 26 48 50)))))),
    (0x2000, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 26 50 (.force 18 30 (.force 48 33 (.force 36 24 (.fork 37 15 39))))))))),
    (0x8000, .force 4 8 (.force 9 6 (.force 51 34 (.force 25 38 (.force 21 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))))))),
    (0xc00d419c40000, .force 9 6 (.force 13 15 (.force 1 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x2006000000, .force 9 6 (.force 13 15 (.force 1 5 (.force 33 49 (.force 34 51 (.force 32 35 (.fork 48 16 18))))))),
    (0x1000080000000, .force 4 8 (.force 9 6 (.force 51 34 (.force 25 38 (.force 21 29 (.force 41 57 (.force 1 61 (.force 49 33 (.fork 13 5 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000002080004 : Winning 29 0x21009 0x8000000002080004 :=
  nodePacked 60 1 false
    [(0x67eeeaeeece4eee2, .force 28 44 (.force 20 40 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x10, .force 41 22 (.force 28 44 (.force 20 40 (.force 16 24 (.force 32 48 (.force 6 9 (.force 34 51 (.force 33 35 (.force 45 37 (.force 15 30 (.force 13 14 (.force 61 29 (.fork 1 21 49))))))))))))),
    (0x40000000100, .force 44 28 (.force 22 41 (.force 40 20 (.force 32 36 (.force 34 51 (.force 33 35 (.fork 48 16 18))))))),
    (0x11101110010000, .force 22 41 (.force 20 40 (.force 21 23 (.force 4 8 (.force 38 55 (.fork 6 9 54)))))),
    (0x800010001100000, .force 9 6 (.force 41 22 (.force 28 44 (.force 8 4 (.force 51 34 (.force 10 11 (.force 5 15 (.force 1 13 (.force 21 61 (.force 37 53 (.fork 33 45 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000400080002 : Winning 29 0x21009 0x8000000400080002 :=
  nodePacked 25 2 false
    [(0x7f77ffbbddd5eee4, .force 4 8 (.force 21 29 (.fork 38 51 55))),
    (0x80000020200110, .force 9 6 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 38 35 51))))),
    (0x8004000000000, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000400080004 : Winning 29 0x21009 0x8000000400080004 :=
  nodePacked 60 1 false
    [(0x6eeaeeebeee0eee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111111011110110, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 1 61 (.force 49 33 (.fork 13 5 37)))))))]
    [18, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022040200000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2220040200000000,
     True.intro⟩

public theorem win_21009_8000000800000042 : Winning 29 0x21009 0x8000000800000042 :=
  nodePacked 48 2 false
    [(0x7ffefff0fff0efb4, .force 16 32 (.fork 18 19 33)),
    (0x100010000, .force 33 18 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.force 37 15 (.fork 36 24 39))))))),
    (0x6000c0000, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000800000202 : Winning 29 0x21009 0x8000000800000202 :=
  nodePacked 5 2 false
    [(0x7ffffff7fffd6004, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x9d0, .force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))),
    (0x8400, .force 8 4 (.force 51 34 (.force 25 38 (.force 21 29 (.force 37 53 (.force 42 59 (.force 49 13 (.force 48 50 (.fork 32 16 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000800040004 : Winning 29 0x21009 0x8000000800040004 :=
  nodePacked 48 1 false
    [(0x6eeaeee2fee8eee2, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x1110110000110110, .force 36 24 (.force 51 34 (.force 50 49 (.force 38 25 (.force 26 14 (.fork 37 15 39)))))),
    (0x1001000000, .force 9 6 (.force 8 4 (.force 10 11 (.force 5 15 (.force 1 13 (.force 49 33 (.fork 51 34 50))))))),
    (0x4000100000000, .force 34 51 (.force 4 8 (.force 36 24 (.force 52 20 (.force 56 60 (.force 6 9 (.force 7 5 (.force 37 22 (.fork 15 11 26)))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_2022240000000000,
     True.intro⟩

public theorem win_21009_8000000900000002 : Winning 29 0x21009 0x8000000900000002 :=
  nodePacked 60 2 false
    [(0x6db7fdb0fdbdedb4, .force 9 6 (.force 41 22 (.force 25 57 (.fork 51 34 38)))),
    (0x248024002400240, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x200000000, .force 34 51 (.force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000240020000020,
     True.intro⟩

public theorem win_21009_8000000a00000002 : Winning 29 0x21009 0x8000000a00000002 :=
  nodePacked 60 2 false
    [(0x6db7fdb0fdbdedb4, .force 9 6 (.force 41 22 (.force 25 57 (.fork 51 34 38)))),
    (0x248024002400240, .force 8 4 (.force 40 20 (.force 24 56 (.force 44 28 (.fork 36 32 48))))),
    (0x100000000, .force 34 51 (.force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000240000002020,
     True.intro⟩

public theorem win_21009_8000000c00000002 : Winning 29 0x21009 0x8000000c00000002 :=
  nodePacked 60 2 false
    [(0x6eeeeee0eeedeee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111011001100110, .force 28 44 (.force 6 9 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 4 8 (.fork 38 51 55))))))]
    [32, 33] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000240020000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2000240000002020,
     True.intro⟩

public theorem win_21009_8000004000080002 : Winning 29 0x21009 0x8000004000080002 :=
  nodePacked 48 2 false
    [(0x7ff6ffb0fff0eff4, .force 33 18 (.force 32 16 (.fork 34 35 51))),
    (0x100010000, .force 4 8 (.force 18 33 (.force 6 9 (.force 5 7 (.force 10 15 (.force 2 14 (.fork 34 50 51))))))),
    (0x8000e00040000, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000004800000002 : Winning 29 0x21009 0x8000004800000002 :=
  nodePacked 60 2 false
    [(0x6e6eeea6eecdeee4, .force 44 28 (.force 8 4 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x90000000200010, .force 41 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 51 34 (.force 18 19 (.fork 48 32 33))))))),
    (0x100, .force 9 6 (.force 44 28 (.force 40 20 (.force 32 36 (.force 16 48 (.force 22 41 (.force 18 19 (.force 30 26 (.force 15 45 (.force 14 13 (.force 62 46 (.force 2 42 (.fork 34 50 51))))))))))))),
    (0x10001100000, .force 9 6 (.force 8 4 (.force 44 28 (.force 11 10 (.force 7 15 (.force 22 41 (.force 52 37 (.force 48 56 (.force 16 32 (.fork 18 19 33)))))))))),
    (0x1100110000000, .force 41 22 (.force 8 4 (.force 40 20 (.force 24 56 (.force 42 43 (.force 25 59 (.fork 9 6 57))))))),
    (0x1000000000, .force 9 6 (.force 8 4 (.force 44 28 (.force 11 10 (.force 51 34 (.force 41 22 (.force 54 57 (.force 56 26 (.fork 40 20 24))))))))),
    (0x100000000000000, .force 41 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 8 4 (.force 18 19 (.fork 48 32 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000022200000000 : Winning 29 0x21009 0x8000022200000000 :=
  nodePacked 45 1 false
    [(0x6, .force 9 6 (.force 8 4 (.force 10 11 (.force 51 34 (.force 25 38 (.force 42 59 (.force 26 58 (.force 27 24 (.fork 15 5 39))))))))),
    (0x10, .force 2 1 (.force 6 9 (.force 14 10 (.force 13 15 (.force 51 34 (.force 25 38 (.fork 29 21 61))))))),
    (0x10000000400aee0, .force 2 1 (.force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.force 22 62 (.fork 19 28 35))))))),
    (0x100, .force 9 6 (.force 51 34 (.force 35 19 (.force 1 2 (.force 13 5 (.force 29 61 (.fork 25 21 38))))))),
    (0x7effddddfbfd4000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220200000000 : Winning 29 0x21009 0x8000220200000000 :=
  nodePacked 37 1 false
    [(0x2000000020000f76, .force 51 34 (.force 25 38 (.force 13 49 (.force 15 14 (.force 27 39 (.fork 26 24 48)))))),
    (0x5fffdddddffd0080, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15))))),
    (0xe000, .force 4 8 (.force 51 34 (.force 25 38 (.force 6 9 (.force 5 7 (.fork 21 29 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000400400000002 : Winning 29 0x21009 0x8000400400000002 :=
  nodePacked 38 2 false
    [(0x7777bfbbddddeee4, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x880000020200110, .force 51 25 (.force 6 9 (.force 35 19 (.force 22 54 (.fork 41 44 60))))),
    (0x2000000, .force 6 9 (.force 4 8 (.force 21 55 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0x8000000000000, .force 6 9 (.force 22 54 (.force 60 41 (.force 44 28 (.force 20 40 (.force 21 23 (.fork 4 8 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000404000000002 : Winning 29 0x21009 0x8000404000000002 :=
  nodePacked 60 2 false
    [(0x6fffa0b3cd05eff4, .force 20 40 (.force 22 41 (.force 21 23 (.force 25 29 (.fork 28 19 44))))),
    (0xa0822e80000, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x10010100000, .force 9 6 (.force 22 41 (.force 8 4 (.force 11 10 (.force 7 15 (.force 52 37 (.force 48 56 (.force 16 32 (.fork 18 19 33))))))))),
    (0x140000000000, .force 34 51 (.force 9 6 (.force 8 4 (.force 11 10 (.force 40 20 (.force 56 24 (.fork 41 22 26)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_7000040000000020,
     True.intro⟩

public theorem win_21009_8000404400000000 : Winning 29 0x21009 0x8000404400000000 :=
  nodePacked 42 1 false
    [(0xc406, .force 9 6 (.force 8 4 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 60 20 22)))))),
    (0xbf0, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 25 29 (.fork 28 19 44))))))),
    (0x7fffbbbbfffd2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000440400000000 : Winning 29 0x21009 0x8000440400000000 :=
  nodePacked 38 1 false
    [(0x7777bbbbddddeee6, .force 4 8 (.force 25 51 (.fork 21 29 55))),
    (0x110, .force 6 9 (.force 25 51 (.force 22 54 (.force 28 19 (.fork 60 41 44))))),
    (0x888000022200000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8008000000080002 : Winning 29 0x21009 0x8008000000080002 :=
  nodePacked 60 2 false
    [(0x6766eeeeeee4eee4, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x110, .force 20 40 (.force 28 44 (.force 22 41 (.force 21 23 (.force 29 25 (.force 31 30 (.fork 16 24 26))))))),
    (0x11101111010000, .force 9 6 (.force 41 22 (.force 25 57 (.force 40 20 (.force 42 43 (.fork 8 4 59)))))),
    (0x10000100000, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 4 8 (.force 44 28 (.fork 38 35 55)))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_70200000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_e0200000020,
     True.intro⟩

public theorem win_21009_8008000800000002 : Winning 29 0x21009 0x8008000800000002 :=
  nodePacked 60 2 false
    [(0x6666eee6eeedeee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111001101000110, .force 20 40 (.force 22 41 (.force 21 23 (.force 25 29 (.fork 28 19 44))))),
    (0x110010100000, .force 9 6 (.force 8 4 (.force 11 10 (.force 7 15 (.force 41 22 (.force 26 56 (.force 25 57 (.force 27 24 (.fork 59 42 43)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_270000000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2e0000000020,
     True.intro⟩

public theorem win_21009_8008400000000002 : Winning 29 0x21009 0x8008400000000002 :=
  nodePacked 60 2 false
    [(0x6666aeeeeeedeee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111001101000110, .force 22 41 (.force 20 40 (.force 21 23 (.force 25 29 (.fork 28 19 44))))),
    (0x110010100000, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 8 4 (.force 11 10 (.force 59 42 (.force 27 43 (.fork 26 24 56)))))))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_4000070000000020,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_40000e0000000020,
     True.intro⟩

public theorem win_21009_8021000000080000 : Winning 29 0x21009 0x8021000000080000 :=
  nodePacked 58 1 false
    [(0xa4a6, .force 9 6 (.force 51 34 (.force 25 38 (.force 57 41 (.force 59 56 (.fork 8 4 42)))))),
    (0xb50, .force 2 1 (.force 34 51 (.force 50 18 (.force 62 54 (.force 42 22 (.force 38 46 (.fork 26 10 14))))))),
    (0x7bdefffffff54000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8021000800000000 : Winning 29 0x21009 0x8021000800000000 :=
  nodePacked 58 1 false
    [(0x246, .force 8 4 (.force 51 34 (.force 25 38 (.force 42 59 (.force 26 10 (.force 24 27 (.force 40 56 (.force 60 20 (.fork 41 22 43))))))))),
    (0xcdb0, .force 9 6 (.force 51 34 (.force 25 38 (.force 41 57 (.force 21 29 (.fork 1 2 61)))))),
    (0x7bdefff7fffd2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8021400000000000 : Winning 29 0x21009 0x8021400000000000 :=
  nodePacked 58 1 false
    [(0xed36, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60)))))),
    (0x240, .force 8 4 (.force 2 1 (.force 51 34 (.force 25 38 (.force 42 59 (.force 22 62 (.fork 19 28 35))))))),
    (0x7bdebffffffd0080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8088000000080000 : Winning 29 0x21009 0x8088000000080000 :=
  nodePacked 59 1 false
    [(0x2002, .force 8 4 (.force 25 42 (.force 9 6 (.force 11 10 (.force 27 43 (.force 26 24 (.fork 41 56 57))))))),
    (0x4, .force 8 4 (.force 25 42 (.force 21 29 (.force 9 6 (.force 10 11 (.force 5 15 (.force 13 1 (.fork 37 49 53)))))))),
    (0x10, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 42 (.force 21 29 (.fork 41 57 61)))))))),
    (0xc4a0, .force 8 4 (.force 25 42 (.force 21 29 (.force 1 2 (.force 41 61 (.fork 9 6 57)))))),
    (0x240, .force 1 2 (.force 49 33 (.force 8 4 (.force 25 42 (.force 21 29 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))))),
    (0x100, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x7777fffffff50800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8088000800000000 : Winning 29 0x21009 0x8088000800000000 :=
  nodePacked 59 1 false
    [(0x2002, .force 8 4 (.force 25 42 (.force 9 6 (.force 11 10 (.force 27 43 (.force 26 24 (.fork 41 56 57))))))),
    (0x4, .force 8 4 (.force 25 42 (.force 9 6 (.force 10 11 (.force 5 15 (.force 21 29 (.force 41 57 (.fork 1 13 61)))))))),
    (0x10, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 42 (.force 21 29 (.fork 41 57 61)))))))),
    (0xc4a0, .force 8 4 (.force 25 42 (.force 21 29 (.force 1 2 (.force 41 61 (.fork 9 6 57)))))),
    (0x240, .force 1 2 (.force 49 33 (.force 8 4 (.force 25 42 (.force 21 29 (.force 37 13 (.force 61 41 (.fork 53 5 57)))))))),
    (0x100, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x7777fff7fffd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8088400000000000 : Winning 29 0x21009 0x8088400000000000 :=
  nodePacked 59 1 false
    [(0x2, .force 9 6 (.force 8 4 (.force 25 42 (.force 41 57 (.force 11 10 (.force 26 56 (.fork 27 24 43))))))),
    (0x4, .force 8 4 (.force 25 42 (.force 21 29 (.force 9 6 (.force 10 11 (.force 5 15 (.force 13 1 (.fork 37 49 53)))))))),
    (0x10, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 8 11 (.force 25 42 (.force 21 29 (.fork 41 57 61)))))))),
    (0x44a0, .force 8 4 (.force 25 42 (.force 21 29 (.force 1 2 (.force 49 33 (.force 41 61 (.fork 9 6 57))))))),
    (0x240, .force 8 4 (.force 25 42 (.force 21 29 (.force 1 2 (.force 61 41 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))),
    (0x8000808900, .force 9 6 (.force 1 2 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x7777bf7fff7d2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401000000080000 : Winning 29 0x21009 0x8401000000080000 :=
  nodePacked 53 1 false
    [(0x6, .force 4 8 (.force 51 34 (.force 38 25 (.force 55 21 (.force 54 52 (.fork 6 9 22)))))),
    (0xef70, .force 1 2 (.force 49 33 (.force 61 57 (.force 21 41 (.force 25 29 (.fork 51 34 38)))))),
    (0x7bdefffffff50080, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401000800000000 : Winning 29 0x21009 0x8401000800000000 :=
  nodePacked 53 1 false
    [(0x6, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 37 (.force 25 29 (.fork 38 51 55)))))),
    (0xe7f0, .force 1 2 (.force 49 33 (.force 61 57 (.force 21 41 (.force 25 29 (.fork 51 34 38)))))),
    (0x7bdefff7fffd0800, .force 2 1 (.force 4 8 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8401400000000000 : Winning 29 0x21009 0x8401400000000000 :=
  nodePacked 53 1 false
    [(0xcdb6, .force 6 9 (.force 51 34 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60)))))),
    (0x240, .force 1 2 (.force 49 33 (.force 61 57 (.force 21 41 (.force 25 29 (.fork 37 5 13)))))),
    (0x7bdebffffffd2000, .force 4 8 (.force 6 9 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8808000000080000 : Winning 29 0x21009 0x8808000000080000 :=
  nodePacked 55 1 false
    [(0x6, .force 6 9 (.force 4 8 (.force 21 38 (.force 25 29 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0x10, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x6660, .force 8 4 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x7777fffffff50080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x8900, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8808000800000000 : Winning 29 0x21009 0x8808000800000000 :=
  nodePacked 55 1 false
    [(0x6, .force 6 9 (.force 4 8 (.force 21 38 (.force 25 29 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0x10, .force 9 6 (.force 1 2 (.force 5 13 (.force 10 15 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 11 56))))))))))),
    (0x6660, .force 8 4 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x7777fff7fffd0080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x8900, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8808400000000000 : Winning 29 0x21009 0x8808400000000000 :=
  nodePacked 55 1 false
    [(0x6, .force 6 9 (.force 4 8 (.force 21 38 (.force 25 29 (.force 5 7 (.force 37 53 (.force 13 49 (.fork 15 10 14)))))))),
    (0x10, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.force 8 11 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))),
    (0x6660, .force 8 4 (.force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x7777bffffffd0080, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x8900, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21101_40004000018 : Winning 29 0x21101 0x40004000018 :=
  nodePacked 60 1 false
    [(0xeafe6aceeaeceae6, .force 44 28 (.force 40 20 (.force 36 32 (.fork 24 48 56)))),
    (0x100000010000, .force 40 20 (.force 24 56 (.force 36 48 (.force 51 34 (.force 38 25 (.force 54 57 (.force 6 22 (.force 39 37 (.force 15 27 (.force 10 5 (.fork 14 2 13))))))))))),
    (0x10000000, .force 51 34 (.force 40 20 (.force 38 25 (.force 54 57 (.force 24 56 (.force 36 48 (.force 44 32 (.force 37 39 (.force 41 35 (.force 33 45 (.force 1 49 (.force 21 61 (.force 53 5 (.force 52 55 (.fork 22 6 7))))))))))))))),
    (0x100000000, .force 51 34 (.force 40 20 (.force 38 25 (.force 54 57 (.force 24 56 (.force 36 48 (.force 44 28 (.force 37 39 (.force 41 35 (.force 33 45 (.force 1 49 (.force 21 61 (.force 53 5 (.force 52 55 (.fork 22 6 7))))))))))))))),
    (0x1001000000000, .force 20 40 (.force 44 28 (.force 51 34 (.force 38 25 (.force 41 35 (.force 54 57 (.force 22 6 (.force 21 23 (.force 61 1 (.force 63 62 (.force 29 46 (.force 45 13 (.force 55 59 (.force 52 53 (.fork 37 7 33))))))))))))))),
    (0x100802000000000, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.force 51 34 (.fork 25 22 38))))))]
    [10, 20, 24, 40, 58] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29101_1070000000010,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29101_1060000000030,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29101_1060000000210,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29101_1060000000410,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_29101_10e0000000010,
     True.intro⟩

public theorem win_21108_22200001 : Winning 29 0x21108 0x22200001 :=
  nodePacked 15 1 false
    [(0x7ffffbffdddd6036, .force 9 6 (.fork 11 7 10)),
    (0x800, .force 9 6 (.force 13 14 (.force 1 5 (.force 33 49 (.force 48 18 (.force 24 36 (.force 37 26 (.force 41 45 (.force 56 40 (.fork 60 22 52))))))))))]
    [6, 7, 9, 10, 42, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200201,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_40022200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_8000000022200001,
     True.intro⟩

public theorem win_21108_22200002 : Winning 29 0x21108 0x22200002 :=
  nodePacked 41 0 false
    [(0xc8104c00080011, .force 9 6 (.force 11 10 (.force 26 56 (.force 22 60 (.force 18 30 (.force 48 33 (.fork 15 7 37))))))),
    (0xef37edb3dd95eca4, .force 22 60 (.force 0 4 (.force 51 34 (.force 35 19 (.force 38 44 (.fork 6 9 54)))))),
    (0x240, .force 60 22 (.force 0 4 (.force 20 40 (.force 28 44 (.force 51 34 (.force 19 35 (.fork 16 18 24))))))),
    (0x1000000000400000, .force 0 4 (.force 9 6 (.force 11 10 (.force 56 26 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 19 32))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21108_22200010 : Winning 29 0x21108 0x22200010 :=
  nodePacked 15 0 false
    [(0xff7fffbfdddd6007, .force 9 6 (.fork 11 7 10)),
    (0x80, .force 13 14 (.force 9 6 (.force 5 1 (.fork 10 0 11))))]
    [5, 6, 9, 10, 11, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200410,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_22200810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_4022200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_29108_80000022200010,
     True.intro⟩

public theorem win_21808_22200001 : Winning 29 0x21808 0x22200001 :=
  nodePacked 41 1 false
    [(0x6edcf8dd99894756, .force 15 7 (.force 26 56 (.force 22 60 (.force 48 37 (.fork 18 30 33))))),
    (0x8020, .force 9 6 (.force 60 22 (.force 56 26 (.force 48 52 (.force 24 36 (.fork 8 10 40)))))),
    (0x22002240042080, .force 9 6 (.force 8 10 (.force 56 26 (.force 24 40 (.force 48 36 (.fork 60 22 52)))))),
    (0x1000010000100000, .force 9 6 (.force 15 7 (.force 13 14 (.force 26 56 (.force 48 37 (.force 33 18 (.fork 1 5 49))))))),
    (0x400000, .force 9 6 (.force 15 7 (.force 13 14 (.force 26 56 (.force 37 48 (.force 33 45 (.fork 1 5 49))))))),
    (0x4000000, .force 7 15 (.force 6 9 (.force 22 60 (.force 37 52 (.force 38 54 (.force 35 44 (.force 39 36 (.force 43 47 (.fork 23 55 63))))))))),
    (0x1000000000000, .force 9 6 (.force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 56 (.force 38 50 (.fork 44 28 35))))))))),
    (0x100000000000000, .force 9 6 (.force 15 7 (.force 14 13 (.force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 38 50 (.fork 44 28 35)))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208011_222000400008,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208011_1000222000000008,
     True.intro⟩

public theorem win_21808_22200040 : Winning 29 0x21808 0x22200040 :=
  nodePacked 0 1 false
    [(0xfd7ffdbfdddd6006, .force 8 4 (.force 10 9 (.fork 15 5 7))),
    (0x2800240000087b0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
