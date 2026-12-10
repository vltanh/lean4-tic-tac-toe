module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200003_4000400000000004 : Winning 30 0x200003 0x4000400000000004 :=
  nodePacked 22 3 false
    [(0x8fffbcffbf0fbff0, .force 20 23 (.force 60 40 (.fork 41 3 61))),
    (0x800000, .force 41 61 (.force 60 3 (.force 40 20 (.fork 42 43 63)))),
    (0x10000000000, .force 23 20 (.force 63 42 (.force 3 43 (.fork 41 60 61))))]
    [3, 14, 20, 30, 41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_c00022000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_e00020000000,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000)))),
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_d00020000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8c00020000000,
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000)))),
     moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 3 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000)))),
     True.intro⟩

public theorem win_200003_4000400000000008 : Winning 30 0x200003 0x4000400000000008 :=
  nodePacked 25 2 false
    [(0x8888044400001054, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3777bbbb9d9dada0, .force 17 29 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59))))),
    (0x400200, .force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 41 61 (.force 9 57 (.force 13 5 (.force 49 37 (.force 17 33 (.force 51 34 (.force 63 42 (.force 38 12 (.fork 55 4 59)))))))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4440002000000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_4404002000000000,
     True.intro⟩

public theorem win_200003_4000400000400000 : Winning 30 0x200003 0x4000400000400000 :=
  nodePacked 26 2 false
    [(0x2100010004, .force 42 63 (.force 10 58 (.force 5 15 (.force 9 13 (.force 11 8 (.fork 41 56 61)))))),
    (0x3bde3bde3b9e3fd8, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58))))),
    (0x420000000008020, .force 16 31 (.force 48 32 (.force 41 61 (.force 56 11 (.force 60 52 (.force 40 20 (.fork 42 43 63))))))),
    (0x800080000000, .force 3 2 (.force 42 63 (.force 10 58 (.force 15 5 (.force 11 7 (.fork 41 56 61)))))),
    (0x40000000000, .force 2 3 (.force 16 31 (.force 48 32 (.force 37 15 (.force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))))),
    (0x1000000000000, .force 31 16 (.force 2 3 (.force 63 42 (.force 15 47 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55))))))))),
    (0x8000000000000000, .force 16 31 (.force 2 3 (.force 48 32 (.force 15 37 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.fork 38 50 55)))))))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400040001000,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_228001_4000400000005000,
     True.intro⟩

public theorem win_200003_4000420000000000 : Winning 30 0x200003 0x4000420000000000 :=
  nodePacked 37 2 false
    [(0x3bde39df3bde3bdc, .force 5 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x20000004000420, .force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))))),
    (0x8401840080010000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_e00000000008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_d00000000008000,
     True.intro⟩

public theorem win_200003_4000440000000000 : Winning 30 0x200003 0x4000440000000000 :=
  nodePacked 22 2 false
    [(0x4, .force 20 23 (.force 60 40 (.fork 41 3 61))),
    (0x8fffb9bbbf9fbff0, .force 3 2 (.fork 41 60 61))]
    [3, 14, 30, 34, 38, 41, 60, 61] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8000c00002000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8000e00000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8000d00000000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8000c00080000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221001_8000c00000008000,
     moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_221011_8008c00000000100),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 61 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000)))),
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 23 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 63 43 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 41 60 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym49 (by decide +kernel) (by decide +kernel) win_100400700d000_c00b808002000)))),
     True.intro⟩

public theorem win_200003_4000800000000004 : Winning 30 0x200003 0x4000800000000004 :=
  nodePacked 37 3 false
    [(0x9fdd59dfdd9dddd8, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.force 3 18 (.force 63 42 (.force 22 60 (.fork 23 20 43)))))))))),
    (0x22022200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.force 20 40 (.fork 22 3 23))))))),
    (0x220000400000, .force 42 63 (.force 5 53 (.force 13 9 (.force 25 49 (.force 8 59 (.force 12 4 (.fork 15 10 14))))))),
    (0x2000000000000, .force 5 53 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.force 15 10 (.force 42 63 (.force 8 59 (.fork 12 4 14))))))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 48 26 (.force 32 16 (.force 35 34 (.force 44 38 (.force 36 40 (.fork 12 14 24)))))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50)))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420080000000000,
     True.intro⟩

public theorem win_200003_4000800000000008 : Winning 30 0x200003 0x4000800000000008 :=
  nodePacked 25 2 false
    [(0x37f73bbbddddeee4, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8808444400001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20000, .force 41 61 (.force 9 57 (.force 5 13 (.force 10 15 (.force 11 8 (.force 26 56 (.fork 42 58 63))))))),
    (0x20000000, .force 61 41 (.force 42 63 (.force 8 59 (.force 12 4 (.force 51 38 (.force 17 34 (.force 49 33 (.force 53 57 (.fork 37 5 13)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000800000100000 : Winning 30 0x200003 0x4000800000100000 :=
  nodePacked 37 2 false
    [(0x9fdd5ddfddcddddc, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 3 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 53 5 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000800000400000 : Winning 30 0x200003 0x4000800000400000 :=
  nodePacked 25 2 false
    [(0x400000000004, .force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))),
    (0x37773bbbdd9defe8, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8888044400001010, .force 2 3 (.force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57)))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000820000000000 : Winning 30 0x200003 0x4000820000000000 :=
  nodePacked 25 2 false
    [(0x377739bbddddefec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x8880444000001010, .force 17 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 51 34 (.fork 48 26 50))))))),
    (0x420020000, .force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))),
    (0x8000000000000, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.force 63 42 (.force 48 58 (.force 16 32 (.fork 26 15 31))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_4000840000000000 : Winning 30 0x200003 0x4000840000000000 :=
  nodePacked 37 2 false
    [(0x9ddd59dfdd9dddd8, .force 5 53 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))),
    (0x20, .force 41 61 (.force 33 45 (.force 17 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))))),
    (0x2200, .force 5 53 (.force 41 61 (.force 45 33 (.force 15 10 (.force 60 30 (.fork 3 2 22)))))),
    (0x2202220022020000, .force 5 53 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))),
    (0x400000, .force 2 3 (.force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x20000000000000, .force 41 61 (.force 33 45 (.force 49 17 (.force 13 25 (.force 5 9 (.force 15 10 (.force 26 48 (.force 11 56 (.fork 3 2 7)))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_8420080000000000,
     True.intro⟩

public theorem win_200003_4000880000000000 : Winning 30 0x200003 0x4000880000000000 :=
  nodePacked 35 2 false
    [(0x77701b3fdddeeec, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 51 25 (.force 34 17 (.fork 42 46 63))))))),
    (0x880504000001110, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 41 61 (.force 57 9 (.fork 60 22 54))))))),
    (0x8000402020000, .force 3 2 (.force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 6 9 (.fork 22 54 60))))))),
    (0x3000220000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))),
    (0x40000000000, .force 41 61 (.force 38 44 (.force 4 55 (.force 12 8 (.force 25 51 (.force 9 57 (.fork 3 2 6))))))),
    (0x8000000000000000, .force 3 2 (.force 51 19 (.force 17 34 (.force 25 29 (.force 12 38 (.force 9 6 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000000080 : Winning 30 0x200003 0x5000000000000080 :=
  nodePacked 37 2 false
    [(0x8fdddddfdd9ddd54, .force 61 41 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2002220022022208, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000400020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000000100 : Winning 30 0x200003 0x5000000000000100 :=
  nodePacked 37 2 false
    [(0x8d95fddddd9dded4, .force 61 41 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x220a020220022008, .force 63 42 (.force 53 5 (.force 48 58 (.force 16 32 (.fork 26 15 31))))),
    (0x60000002400020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000000200 : Winning 30 0x200003 0x5000000000000200 :=
  nodePacked 48 2 false
    [(0xbfe7bde7bde79dc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400802084008020, .force 61 41 (.force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))),
    (0x2000000000000400, .force 63 42 (.force 16 32 (.force 26 31 (.force 37 15 (.fork 53 5 58))))),
    (0x100010000, .force 41 61 (.force 63 42 (.force 53 58 (.force 37 5 (.force 33 45 (.fork 3 2 18)))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 25 13 (.fork 17 29 33))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000000800 : Winning 30 0x200003 0x5000000000000800 :=
  nodePacked 25 2 false
    [(0x8cddfdddd99dd7d4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2322022204002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20420000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000001000 : Winning 30 0x200003 0x5000000000001000 :=
  nodePacked 37 2 false
    [(0x8401840084018404, .force 61 41 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2bde6bdf6b9e6bd8, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x20000000400020, .force 61 41 (.force 3 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_400000007000000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200029_40000000e000000,
     True.intro⟩

public theorem win_200003_5000000000002000 : Winning 30 0x200003 0x5000000000002000 :=
  nodePacked 48 2 false
    [(0xbfc7bde79de5bdc, .force 16 32 (.force 26 31 (.force 15 37 (.force 10 5 (.fork 42 58 63))))),
    (0x8400000084008420, .force 61 41 (.force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))),
    (0x2100010000, .force 61 41 (.force 63 42 (.force 53 58 (.force 49 57 (.force 33 17 (.fork 3 2 18)))))),
    (0x2002800002000000, .force 63 42 (.force 53 58 (.force 37 5 (.force 16 32 (.fork 26 15 31))))),
    (0x40000000000, .force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.force 61 41 (.force 49 57 (.force 17 33 (.fork 51 34 50))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000008000 : Winning 30 0x200003 0x5000000000008000 :=
  nodePacked 12 2 false
    [(0x40000400004, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61)))))))),
    (0x2f779bbb9d9d2ee8, .force 63 42 (.force 29 46 (.force 25 17 (.force 4 8 (.fork 38 51 55))))),
    (0x80000000000110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0x400422024000, .force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 55 38 (.force 23 39 (.fork 63 42 43))))))),
    (0x4000000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.force 42 63 (.force 61 41 (.force 25 59 (.force 29 17 (.fork 13 5 45))))))))),
    (0x8000000000000, .force 4 8 (.force 3 2 (.force 6 9 (.force 5 7 (.force 38 55 (.force 53 37 (.force 61 41 (.force 22 54 (.force 57 49 (.force 23 20 (.fork 63 42 43))))))))))),
    (0x8000000000000000, .force 61 41 (.force 4 8 (.force 3 2 (.force 6 9 (.force 7 5 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 52 36 37)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_808000008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_808008000008000,
     True.intro⟩

public theorem win_200003_5000000000100000 : Winning 30 0x200003 0x5000000000100000 :=
  nodePacked 25 2 false
    [(0x8dddfddddd8ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20420000, .force 3 2 (.force 42 63 (.force 61 41 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000000800000 : Winning 30 0x200003 0x5000000000800000 :=
  nodePacked 25 2 false
    [(0x8dddfddddd1ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20420000, .force 3 2 (.force 42 63 (.force 61 41 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000001000000 : Winning 30 0x200003 0x5000000001000000 :=
  nodePacked 25 2 false
    [(0x8dddfddddc9ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x20420000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000002000000 : Winning 30 0x200003 0x5000000002000000 :=
  nodePacked 15 2 false
    [(0xbde7bdef0de7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x42180210d010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 14 12 (.force 37 53 (.force 26 48 (.force 38 50 (.force 4 55 (.force 7 6 (.fork 3 2 11))))))))),
    (0x2000000000000000, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8000000000000000, .force 61 41 (.force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000008000000 : Winning 30 0x200003 0x5000000008000000 :=
  nodePacked 25 2 false
    [(0x8dddfdddd59ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022200002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x20420000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000020000000 : Winning 30 0x200003 0x5000000020000000 :=
  nodePacked 37 2 false
    [(0xddddddddddddddc, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61))))),
    (0x20000000000020, .force 3 2 (.force 42 63 (.force 61 41 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))),
    (0x2202220202022200, .force 63 42 (.force 5 53 (.force 15 10 (.force 31 47 (.fork 26 16 48))))),
    (0x8000000000000000, .force 61 41 (.force 5 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000000080000000 : Winning 30 0x200003 0x5000000080000000 :=
  nodePacked 25 2 false
    [(0x8dddfddd0d9ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222022210002028, .force 63 42 (.force 29 17 (.force 12 46 (.force 4 8 (.fork 38 51 55))))),
    (0x60420000, .force 3 2 (.force 42 63 (.force 61 41 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000010000000000 : Winning 30 0x200003 0x5000010000000000 :=
  nodePacked 25 2 false
    [(0xdfddcdddddddddc, .force 17 29 (.force 49 33 (.force 13 37 (.force 9 5 (.fork 41 57 61))))),
    (0x202222200002220, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 61 41 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))),
    (0x2000000000000000, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x8000000000000000, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000080000000000 : Winning 30 0x200003 0x5000080000000000 :=
  nodePacked 25 2 false
    [(0x7f7b3bbddddeeec, .force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x808444400001110, .force 17 29 (.force 49 33 (.force 37 13 (.force 53 5 (.fork 61 41 57))))),
    (0x20020000, .force 3 2 (.force 42 63 (.force 61 41 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))))),
    (0x2000000000000000, .force 63 42 (.force 17 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x8000000000000000, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000100000000000 : Winning 30 0x200003 0x5000100000000000 :=
  nodePacked 12 2 false
    [(0x40000400004, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0x2537abbfdd9deee8, .force 63 42 (.force 4 8 (.force 38 55 (.force 25 51 (.fork 29 17 46))))),
    (0x110, .force 41 61 (.force 63 42 (.force 29 46 (.force 25 17 (.force 9 57 (.fork 3 2 6)))))),
    (0xac8404022020000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))),
    (0x8000000000000000, .force 61 41 (.force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000200000000000 : Winning 30 0x200003 0x5000200000000000 :=
  nodePacked 15 2 false
    [(0xbde5bdefbde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x421802104010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38))))))),
    (0x2000000000000000, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x8000000000000000, .force 61 41 (.force 3 2 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_5000400000000000 : Winning 30 0x200003 0x5000400000000000 :=
  nodePacked 15 2 false
    [(0xbde3bdebbde3bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x420, .force 41 61 (.force 63 42 (.force 31 47 (.force 26 16 (.force 11 56 (.fork 3 2 7)))))),
    (0x421802104010000, .force 3 2 (.force 5 10 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x8000040000000000, .force 61 41 (.force 5 10 (.force 13 9 (.force 29 45 (.force 14 12 (.force 25 17 (.fork 37 49 53))))))),
    (0x2000000000000000, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48)))))]
    [14, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400000004000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_5000400040000000,
     True.intro⟩

public theorem win_200003_5000800000000000 : Winning 30 0x200003 0x5000800000000000 :=
  nodePacked 25 2 false
    [(0x8ddd7ddddd9ddfd4, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2222020200002028, .force 63 42 (.force 17 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x2020420000, .force 61 41 (.force 3 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_6000000000000004 : Winning 30 0x200003 0x6000000000000004 :=
  nodePacked 12 3 false
    [(0x777bbbbfd9deee8, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0x400400000000, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14))))))))]
    [4, 8, 17, 22, 25, 38, 42, 51, 55, 59, 60, 63] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_2004408400_421000040000020),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000000000104,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000000100100,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004009080_111020000000800),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880000000400100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880020000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880040000000100,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_2004408400_421020000000020),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_2880000000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_4880000000000100,
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym179 (by decide +kernel) (by decide +kernel) win_2004408400_421000000200020),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880000000000100,
     True.intro⟩

public theorem win_200003_6000000000000008 : Winning 30 0x200003 0x6000000000000008 :=
  nodePacked 15 2 false
    [(0x840080410004, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1fde7bde7b9e7bd0, .force 63 42 (.force 31 47 (.force 5 10 (.force 26 16 (.fork 37 48 53))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 25 17 49)))))))))),
    (0x4000000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63))))))))),
    (0x1000100000000, .force 5 10 (.force 13 9 (.force 12 14 (.force 37 53 (.force 63 42 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 25 17 49))))))))),
    (0x20000000000000, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 10 (.force 13 9 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 25 17 49))))))))))]
    [5, 37, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000000000000028,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000002000000008,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_e000000000000008,
     True.intro⟩

public theorem win_200003_6000000000000040 : Winning 30 0x200003 0x6000000000000040 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x17779bbbdd9dcfa8, .force 63 42 (.force 25 29 (.force 51 34 (.force 55 59 (.fork 38 4 12))))),
    (0x880644022403010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 49 33 (.force 3 2 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 42 63 (.force 60 22 (.fork 40 20 43)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_410040000000400,
     True.intro⟩

public theorem win_200003_6000000000000080 : Winning 30 0x200003 0x6000000000000080 :=
  nodePacked 5 2 false
    [(0x40000400004, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1bde7bde7b9e7b58, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x421802184010000, .force 9 13 (.force 3 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040200000400,
     True.intro⟩

public theorem win_200003_6000000000000100 : Winning 30 0x200003 0x6000000000000100 :=
  nodePacked 17 2 false
    [(0x7779bbbddddceec, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880644022003010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 49 33 (.force 3 2 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 60 22 (.force 42 63 (.fork 40 20 43))))))))),
    (0x1000000000000000, .force 63 42 (.force 25 29 (.force 51 34 (.force 38 12 (.fork 55 4 59)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000800400,
     True.intro⟩

public theorem win_200003_6000000000000200 : Winning 30 0x200003 0x6000000000000200 :=
  nodePacked 17 2 false
    [(0x7f79bbbddddccec, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x800644022003110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x400000000, .force 25 29 (.force 33 49 (.force 3 2 (.force 18 48 (.force 19 16 (.force 63 42 (.force 22 28 (.fork 23 20 43)))))))),
    (0x8000000000000, .force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))),
    (0x1000000000000000, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000000480,
     True.intro⟩

public theorem win_200003_6000000000000800 : Winning 30 0x200003 0x6000000000000800 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x1777dbbbdd9dc7e8, .force 63 42 (.force 25 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x880244022403010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 49 33 (.force 3 2 (.force 25 29 (.force 13 37 (.force 9 5 (.force 41 57 (.force 60 22 (.force 42 63 (.fork 40 20 43)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400048000000400,
     True.intro⟩

public theorem win_200003_6000000000002000 : Winning 30 0x200003 0x6000000000002000 :=
  nodePacked 60 2 false
    [(0x8fffdcffdf0fdff0, .force 20 40 (.force 22 23 (.fork 3 2 41))),
    (0x800000, .force 40 20 (.force 42 63 (.force 41 43 (.fork 3 2 22)))),
    (0x10000000000, .force 3 2 (.force 22 41 (.force 23 20 (.fork 63 42 43))))]
    [2, 3, 20, 22, 29, 41, 45] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800180080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_1800080080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800080080020,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_802080080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800080880000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800084080000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_800088080000,
     True.intro⟩

public theorem win_200003_6000000000008000 : Winning 30 0x200003 0x6000000000008000 :=
  nodePacked 17 2 false
    [(0x7f79bbbdddd4eec, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x800644022003110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 9 5 (.force 41 57 (.force 3 2 (.force 60 22 (.force 42 63 (.fork 40 20 43))))))))),
    (0x1000000000000000, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400044000000400,
     True.intro⟩

public theorem win_200003_6000000000100000 : Winning 30 0x200003 0x6000000000100000 :=
  nodePacked 5 2 false
    [(0x4, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x1ddc7bdf7b8e7bd8, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x223842084410000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000010400,
     True.intro⟩

public theorem win_200003_6000000000400000 : Winning 30 0x200003 0x6000000000400000 :=
  nodePacked 5 2 false
    [(0x9dc7bdf7b9e7bd8, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x623802084010000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x40000000000, .force 2 3 (.force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.fork 15 10 26))))))))]
    [2, 60, 63] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_20040080a0_111020000000800),
     moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_200d008800_100d002001000)),
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_401040000000400,
     True.intro⟩

public theorem win_200003_6000000000800000 : Winning 30 0x200003 0x6000000000800000 :=
  nodePacked 15 2 false
    [(0x40000400004, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1fde7bde7b1e7bd8, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))),
    (0x400, .force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 5 53 (.force 13 9 (.force 12 14 (.force 29 46 (.force 30 28 (.fork 25 17 49)))))))))),
    (0x21802184010000, .force 3 2 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [5, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000000000800020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_e000000000800000,
     True.intro⟩

public theorem win_200003_6000000001000000 : Winning 30 0x200003 0x6000000001000000 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x1777bbbbdc9deee8, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880444022401110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040000080400,
     True.intro⟩

public theorem win_200003_6000000002000000 : Winning 30 0x200003 0x6000000002000000 :=
  nodePacked 5 2 false
    [(0x9dc7bdf79de7bdc, .force 37 53 (.force 15 10 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 9 13 (.force 3 2 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000, .force 37 53 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 36 39 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))))),
    (0x623802084010000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13))))),
    (0x40000000000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x1000000000000000, .force 63 42 (.force 15 10 (.force 31 47 (.force 26 16 (.fork 37 48 53)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000001400,
     True.intro⟩

public theorem win_200003_6000000004000000 : Winning 30 0x200003 0x6000000004000000 :=
  nodePacked 17 2 false
    [(0x7779bbbd9ddcfec, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x880644022003010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63)))))))),
    (0x1000000000000000, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_408040000000400,
     True.intro⟩

public theorem win_200003_6000000008000000 : Winning 30 0x200003 0x6000000008000000 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x1777dbbbd59dcfe8, .force 63 42 (.force 25 29 (.force 51 34 (.force 38 12 (.fork 55 4 59))))),
    (0x880244022403010, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8000400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040800000400,
     True.intro⟩

public theorem win_200003_6000000080000000 : Winning 30 0x200003 0x6000000080000000 :=
  nodePacked 15 2 false
    [(0x9dc7bde7bde7bdc, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x400840000010000, .force 5 10 (.force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1223002104000000, .force 63 42 (.force 2 3 (.force 10 5 (.force 14 6 (.force 12 13 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))))]
    [5, 10, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000000080000020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_6000000080000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208003_e000000080000000,
     True.intro⟩

public theorem win_200003_6000010000000000 : Winning 30 0x200003 0x6000010000000000 :=
  nodePacked 5 2 false
    [(0x9dc7adefbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x623842104010000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x1000000000000000, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040080000400,
     True.intro⟩

public theorem win_200003_6000020000000000 : Winning 30 0x200003 0x6000020000000000 :=
  nodePacked 25 2 false
    [(0x77799bbddddcfec, .force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x80440000001010, .force 17 29 (.force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18)))))),
    (0x1800200400002000, .force 63 42 (.force 29 17 (.force 12 46 (.force 38 51 (.fork 4 8 55))))),
    (0x8004000000000, .force 17 29 (.force 33 49 (.force 3 2 (.force 48 18 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))))))]
    [17, 29, 63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000000008402,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400000000008404,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200029_400040000008400,
     True.intro⟩

public theorem win_200003_6000040000000000 : Winning 30 0x200003 0x6000040000000000 :=
  nodePacked 60 2 false
    [(0x8ffff0ffff0ffff0, .force 20 40 (.force 22 23 (.fork 3 2 41)))]
    [2, 3, 20, 22, 23, 40, 41, 43] (by decide +kernel)
    ⟨transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_840180000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_1840080000000,
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_840080000020,
     moveForcesPacked 2 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100218001_1842080000000),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_20840080000000,
     moveForcesPacked 3 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 41 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004448008_1011200240000000)),
     moveForcesPacked 40 20 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 3 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_100218401_1840084000020)),
     transportedSparse sym128 (by decide +kernel) (by decide +kernel) win_218001_400840080000000,
     True.intro⟩

public theorem win_200003_6000080000000000 : Winning 30 0x200003 0x6000080000000000 :=
  nodePacked 5 2 false
    [(0x9dc73defbde7bdc, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8400, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x623842104010000, .force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.fork 3 2 6))))),
    (0x1000000000000000, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400840000000400,
     True.intro⟩

public theorem win_200003_6000100000000000 : Winning 30 0x200003 0x6000100000000000 :=
  nodePacked 17 2 false
    [(0x4, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x1777abbbdd9deee8, .force 63 42 (.force 51 34 (.force 55 59 (.force 38 4 (.fork 25 12 29))))),
    (0x880440022401110, .force 33 49 (.force 34 51 (.force 32 35 (.force 48 16 (.fork 3 2 18))))),
    (0x8004400000000, .force 25 29 (.force 49 33 (.force 13 37 (.force 5 9 (.force 15 10 (.force 12 14 (.force 8 4 (.fork 42 59 63))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_400040040000400,
     True.intro⟩

public theorem win_200003_6000200000000000 : Winning 30 0x200003 0x6000200000000000 :=
  nodePacked 5 2 false
    [(0x40020400004, .force 13 9 (.force 15 10 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.fork 48 26 50))))))),
    (0x1ddc5bdf5b9e5bd8, .force 63 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x8400, .force 13 9 (.force 37 53 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 32 16 (.fork 42 47 63)))))))),
    (0x223802084010000, .force 3 2 (.force 15 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [13, 63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400000000000e00,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_400040000000c00,
     True.intro⟩

public theorem win_200003_6000400000000000 : Winning 30 0x200003 0x6000400000000000 :=
  nodePacked 12 2 false
    [(0x4000040000c, .force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))),
    (0xaee0, .force 4 8 (.force 38 55 (.force 3 2 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0xfffbbffbf9f0000, .force 8 4 (.force 3 2 (.force 9 6 (.force 10 11 (.fork 5 13 15))))),
    (0x1000000000000000, .force 63 42 (.force 4 8 (.force 38 55 (.force 25 51 (.force 17 29 (.force 49 33 (.force 13 37 (.force 5 9 (.fork 15 10 14)))))))))]
    [4, 8, 14, 30, 63] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080000000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080000000004,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080000000800,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_880080008000000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200019_8880080000000000,
     True.intro⟩

public theorem win_200003_6000800000000000 : Winning 30 0x200003 0x6000800000000000 :=
  nodePacked 5 2 false
    [(0x400004050dc, .force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 15 10 (.fork 48 26 50))))))),
    (0x2b00, .force 37 53 (.force 3 2 (.force 15 10 (.force 48 26 (.force 33 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x1000000000000400, .force 63 42 (.force 37 53 (.force 13 9 (.force 49 25 (.force 17 33 (.force 51 34 (.force 48 50 (.force 26 15 (.fork 16 31 32))))))))),
    (0x8000, .force 53 37 (.force 9 13 (.force 3 2 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))),
    (0xfff7bffff9f0000, .force 15 10 (.force 3 2 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_200023_4000c0000000400,
     True.intro⟩

public theorem win_200003_8000000000000108 : Winning 30 0x200003 0x8000000000000108 :=
  nodePacked 17 2 false
    [(0xdfcb5dddd59ccd4, .force 25 29 (.force 49 33 (.force 13 37 (.force 41 61 (.fork 9 5 57))))),
    (0x3002200040020, .force 25 29 (.force 41 61 (.force 57 9 (.force 51 34 (.force 12 38 (.force 60 54 (.force 20 40 (.force 28 44 (.fork 22 19 23))))))))),
    (0x2000200, .force 33 49 (.force 41 61 (.force 37 45 (.force 53 5 (.force 34 51 (.force 35 32 (.force 38 44 (.force 55 4 (.force 52 54 (.force 7 22 (.fork 39 23 36))))))))))),
    (0x400020003000, .force 51 34 (.force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.force 48 50 (.force 26 15 (.fork 16 31 32)))))))),
    (0x5200020000000000, .force 25 29 (.force 49 33 (.force 37 13 (.force 5 53 (.force 15 10 (.force 48 26 (.fork 51 34 50))))))),
    (0x2000000000000000, .force 49 33 (.force 51 34 (.force 25 29 (.force 13 37 (.force 5 9 (.force 12 38 (.fork 15 10 14)))))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_42100800000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200023_842000800000,
     True.intro⟩

public theorem win_200003_8000000000000140 : Winning 30 0x200003 0x8000000000000140 :=
  nodePacked 51 2 false
    [(0x50008000d440c, .force 41 61 (.force 17 34 (.force 25 29 (.force 9 57 (.force 13 5 (.fork 49 33 37)))))),
    (0x7ff0fff1ffd0bab0, .force 3 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000600020000, .force 3 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 60 22 (.force 57 54 (.fork 25 9 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000180 : Winning 30 0x200003 0x8000000000000180 :=
  nodePacked 25 2 false
    [(0x5fdddddfdddddc5c, .force 29 17 (.force 61 41 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x2020222000002220, .force 3 2 (.force 17 29 (.force 51 34 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000020020000, .force 3 2 (.force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000000300 : Winning 30 0x200003 0x8000000000000300 :=
  nodePacked 48 2 false
    [(0x400060004000c, .force 16 32 (.force 41 61 (.force 26 31 (.force 15 37 (.force 56 11 (.force 10 5 (.force 42 58 (.force 60 52 (.fork 40 20 43))))))))),
    (0x7ff0fff0ffd8f0f0, .force 32 16 (.force 3 2 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0xa000900030000, .force 41 61 (.force 3 2 (.force 33 18 (.force 37 45 (.force 15 26 (.fork 5 10 53))))))]
    [10, 11] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000011100000000,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_200019_8000101100000000,
     True.intro⟩

public theorem win_200003_8000000000000900 : Winning 30 0x200003 0x8000000000000900 :=
  nodePacked 9 2 false
    [(0xdfdfdddddddd4dc, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2002220022020, .force 3 2 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x7200000002000000, .force 5 13 (.force 3 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))),
    (0x20000000000, .force 5 13 (.force 3 2 (.force 6 12 (.force 7 4 (.force 15 10 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200003_8000000000002008 : Winning 30 0x200003 0x8000000000002008 :=
  nodePacked 51 2 false
    [(0x5000904054004, .force 17 34 (.force 33 49 (.force 25 29 (.force 41 61 (.force 45 37 (.force 57 9 (.force 12 38 (.force 8 4 (.force 42 59 (.force 60 54 (.fork 40 20 43))))))))))),
    (0x5ff0930050588ff0, .force 17 34 (.force 49 33 (.force 48 50 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.fork 16 31 32)))))))),
    (0x1000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 53 57 (.force 37 5 (.force 15 26 (.force 39 27 (.force 38 36 (.force 55 4 (.force 52 54 (.fork 7 22 23))))))))))))),
    (0x44d029000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 61 41 (.force 53 57 (.force 37 5 (.force 26 15 (.fork 16 31 32)))))))),
    (0x2000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 61 41 (.force 57 53 (.force 60 54 (.force 40 20 (.force 36 44 (.force 24 12 (.fork 56 8 52))))))))))),
    (0x2080000000, .force 17 34 (.force 49 33 (.force 48 50 (.force 32 16 (.force 25 29 (.force 12 38 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))]
    [17, 23, 33, 34, 43, 45, 49, 61] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000000028,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000800008,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000000208,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000000408,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002080000000008,
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208023_8202000000000408),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_208003_8002000000002008,
     moveForcesPacked 17 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 33 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 48 50 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 32 16 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 29 25 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_104e70001_10406c2180000))))),
     True.intro⟩

public theorem win_200003_8000000000002040 : Winning 30 0x200003 0x8000000000002040 :=
  nodePacked 48 2 false
    [(0xc, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.force 40 20 (.force 15 37 (.force 10 5 (.fork 42 43 58))))))))),
    (0x7ff4fff0ffd09bb0, .force 32 16 (.force 3 2 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000e000e4400, .force 16 32 (.force 41 61 (.force 26 31 (.force 56 11 (.force 60 52 (.fork 3 2 22)))))),
    (0x100010000, .force 41 61 (.force 3 2 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
