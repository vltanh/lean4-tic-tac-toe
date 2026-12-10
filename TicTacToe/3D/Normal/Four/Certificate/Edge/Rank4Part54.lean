module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_218001_8020800080000000 : Winning 29 0x218001 0x8020800080000000 :=
  nodePacked 51 1 false
    [(0x604060006000e, .force 39 27 (.force 48 32 (.force 37 26 (.force 38 36 (.force 4 55 (.fork 12 8 25)))))),
    (0x7fd07bd87fd07ff0, .force 48 32 (.force 49 50 (.force 17 34 (.force 33 1 (.fork 18 3 19))))),
    (0x2100080000, .force 10 5 (.force 17 34 (.force 25 29 (.force 12 38 (.force 14 13 (.force 6 2 (.force 8 4 (.fork 9 3 11))))))))]
    [48] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2002400048_200024800000200,
     True.intro⟩

public theorem win_220401_800000008000900 : Winning 29 0x220401 0x800000008000900 :=
  nodePacked 43 1 false
    [(0x7076f3de73dc72de, .force 42 63 (.force 15 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x781002104018020, .force 25 29 (.force 63 42 (.force 3 23 (.force 2 1 (.force 6 14 (.force 51 34 (.fork 12 9 38))))))),
    (0x8000040080000000, .force 25 29 (.force 5 15 (.force 37 53 (.force 49 13 (.force 33 1 (.force 51 34 (.force 48 50 (.force 16 32 (.fork 18 3 19))))))))),
    (0x8000000000000, .force 25 29 (.force 63 42 (.force 3 23 (.force 1 2 (.force 41 61 (.force 9 57 (.fork 5 13 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220401_800000008000a00 : Winning 29 0x220401 0x800000008000a00 :=
  nodePacked 43 1 false
    [(0x705673de735471de, .force 42 63 (.force 26 58 (.force 16 31 (.force 48 32 (.fork 15 5 37))))),
    (0x7a0802104008020, .force 63 42 (.force 3 23 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))),
    (0x9000000090000, .force 15 5 (.force 63 42 (.force 31 47 (.force 23 3 (.force 20 22 (.force 60 40 (.force 30 45 (.fork 29 25 28)))))))),
    (0x8000040080800000, .force 5 15 (.force 25 29 (.force 37 53 (.force 51 34 (.force 49 13 (.force 33 1 (.force 48 50 (.force 16 32 (.fork 18 3 19)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220401_800080000000900 : Winning 29 0x220401 0x800080000000900 :=
  nodePacked 27 1 false
    [(0xf7f7f77bd5dd72de, .force 25 29 (.force 15 5 (.fork 51 34 39))),
    (0x8008400008020, .force 25 29 (.force 26 24 (.fork 42 58 63))),
    (0x22000000, .force 42 63 (.force 51 34 (.fork 15 5 39)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220401_800080000000a00 : Winning 29 0x220401 0x800080000000a00 :=
  nodePacked 27 1 false
    [(0xf7f7f77bf7dd71de, .force 51 34 (.fork 15 5 39)),
    (0x8008400008020, .force 25 29 (.force 26 24 (.fork 42 58 63)))]
    [] (by decide +kernel)
    True.intro

public theorem win_220401_800080008000100 : Winning 29 0x220401 0x800080008000100 :=
  nodePacked 11 1 false
    [(0x7076f3de735c72d6, .force 42 63 (.force 15 5 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8000000000008, .force 15 5 (.force 25 29 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 41 56 (.force 1 61 (.fork 33 45 49))))))))),
    (0x8020, .force 25 29 (.force 42 63 (.force 26 58 (.force 41 56 (.force 57 9 (.force 1 61 (.force 3 2 (.force 60 22 (.fork 51 34 54))))))))),
    (0x8781042184810000, .force 25 29 (.force 15 5 (.force 3 7 (.force 2 1 (.force 6 14 (.force 51 34 (.fork 12 9 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_2008088 : Winning 29 0x220801 0x2008088 :=
  nodePacked 41 1 false
    [(0x2006000300050006, .force 26 56 (.force 42 63 (.force 10 58 (.force 8 9 (.force 34 51 (.force 38 46 (.fork 4 12 55))))))),
    (0xdef0fdf079d87770, .force 1 61 (.force 49 33 (.force 51 34 (.force 48 50 (.force 26 56 (.fork 16 31 32)))))),
    (0x101000004000000, .force 1 61 (.force 42 63 (.force 43 40 (.force 34 51 (.force 38 46 (.force 35 44 (.fork 33 32 49))))))),
    (0x8000c80000000, .force 61 1 (.force 56 26 (.force 63 42 (.force 60 62 (.force 40 20 (.force 48 52 (.force 32 16 (.force 36 44 (.fork 24 8 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_20008088 : Winning 29 0x220801 0x20008088 :=
  nodePacked 41 1 false
    [(0x2007200f00052006, .force 26 56 (.force 42 63 (.force 43 40 (.force 59 27 (.force 8 25 (.fork 10 9 58)))))),
    (0xdef0ddf05bd85770, .force 1 61 (.force 49 33 (.force 51 34 (.force 48 50 (.force 26 56 (.fork 16 31 32)))))),
    (0x100000084000000, .force 1 61 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 44 (.fork 42 46 63)))))),
    (0x8000000000000, .force 61 1 (.force 26 56 (.force 42 63 (.force 43 40 (.force 10 58 (.force 8 9 (.fork 59 25 27)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_400000700 : Winning 29 0x220801 0x400000700 :=
  nodePacked 26 1 false
    [(0xfffffffb4000f0fe, .force 25 29 (.force 24 27 (.force 16 31 (.force 28 20 (.fork 19 18 22))))),
    (0x80010000, .force 42 63 (.force 25 29 (.force 27 24 (.force 43 59 (.fork 41 40 56))))),
    (0x3bdc0000, .force 16 31 (.force 48 32 (.force 37 15 (.force 53 5 (.fork 63 42 58)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_4000000700 : Winning 29 0x220801 0x4000000700 :=
  nodePacked 37 1 false
    [(0x2222220222002022, .force 51 34 (.force 42 63 (.force 32 47 (.force 48 16 (.force 15 26 (.force 7 3 (.force 22 52 (.force 23 20 (.fork 39 27 55))))))))),
    (0xdddddd9dddddd0dc, .force 53 5 (.force 25 29 (.force 49 13 (.force 1 33 (.fork 61 41 57)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_40000008088 : Winning 29 0x220801 0x40000008088 :=
  nodePacked 41 1 false
    [(0xf9f7b9bbd9dd6066, .force 25 29 (.force 9 57 (.force 8 10 (.force 51 34 (.fork 12 4 38))))),
    (0x408404404001510, .force 25 29 (.force 9 57 (.force 1 61 (.force 49 33 (.fork 13 5 37))))),
    (0x200000022000200, .force 26 56 (.force 16 31 (.force 48 32 (.force 1 61 (.force 49 33 (.fork 51 34 50))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_8000000000700 : Winning 29 0x220801 0x8000000000700 :=
  nodePacked 3 1 false
    [(0x3080000000504046, .force 15 7 (.force 63 42 (.force 31 47 (.force 23 43 (.force 19 27 (.fork 16 18 26)))))),
    (0x4777f0ffff8db0b0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x88000f0000000000, .force 1 2 (.force 15 7 (.force 25 29 (.force 33 49 (.force 48 18 (.force 16 32 (.fork 26 31 37)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_8000000008088 : Winning 29 0x220801 0x8000000008088 :=
  nodePacked 19 1 false
    [(0xfff6ff5d41007776, .force 16 18 (.force 25 29 (.force 22 28 (.force 31 26 (.fork 23 20 27))))),
    (0x1002204050000, .force 25 29 (.force 42 63 (.force 59 8 (.force 22 28 (.force 27 43 (.fork 23 20 31)))))),
    (0x32500000, .force 16 18 (.force 26 31 (.force 41 56 (.force 1 61 (.force 33 49 (.force 48 32 (.force 63 42 (.force 53 58 (.fork 37 5 45))))))))),
    (0x80800000, .force 16 18 (.force 25 29 (.force 28 22 (.force 20 24 (.force 60 40 (.force 12 44 (.force 8 4 (.fork 42 59 63))))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0801_8000008008088,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a0801_8008000008088,
     True.intro⟩

public theorem win_220801_80000000000700 : Winning 29 0x220801 0x80000000000700 :=
  nodePacked 48 1 false
    [(0xe000e000c000a, .force 16 32 (.force 26 31 (.force 37 15 (.force 63 42 (.fork 53 5 58))))),
    (0xff70fff0ffd0f0f4, .force 51 34 (.force 16 32 (.force 18 19 (.force 49 50 (.fork 33 1 3))))),
    (0x100010000, .force 51 34 (.force 49 50 (.force 25 29 (.force 37 13 (.force 63 42 (.fork 53 5 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_100060004000000 : Winning 29 0x220801 0x100060004000000 :=
  nodePacked 10 1 false
    [(0xfef7f0bbd9dde0ee, .force 8 9 (.force 25 29 (.force 12 4 (.fork 51 34 38)))),
    (0x8004400001010, .force 5 15 (.force 37 53 (.force 9 8 (.force 25 29 (.fork 13 1 49))))),
    (0x22000300, .force 15 5 (.force 3 7 (.force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220c01_100070004000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_220c01_1000e0004000000,
     True.intro⟩

public theorem win_220801_108020004000000 : Winning 29 0x220801 0x108020004000000 :=
  nodePacked 3 1 false
    [(0x400000000e0a6, .force 29 25 (.force 63 42 (.force 12 46 (.force 8 4 (.fork 9 6 10))))),
    (0xfef3fdbffbdd0010, .force 2 1 (.force 15 7 (.force 10 5 (.force 6 14 (.fork 9 8 12))))),
    (0x740, .force 1 2 (.force 7 15 (.force 25 29 (.force 49 33 (.force 37 13 (.force 22 52 (.force 23 20 (.fork 63 42 43)))))))),
    (0x4000001000, .force 15 7 (.force 10 5 (.force 8 9 (.force 25 29 (.fork 42 59 63)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220801_8000000000000700 : Winning 29 0x220801 0x8000000000000700 :=
  nodePacked 48 1 false
    [(0xe000c00000002, .force 16 32 (.force 18 19 (.force 26 31 (.force 15 37 (.fork 3 7 33))))),
    (0x7ff0fff0ffd0f0f4, .force 51 34 (.force 16 32 (.force 18 19 (.force 49 50 (.fork 33 1 3))))),
    (0x3000d0008, .force 51 34 (.force 25 29 (.force 12 38 (.force 24 36 (.force 26 27 (.force 37 15 (.fork 49 13 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_424000008 : Winning 29 0x221001 0x424000008 :=
  nodePacked 48 1 false
    [(0xeeeefce0cacce6e6, .force 16 32 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x110, .force 32 16 (.force 36 24 (.force 42 63 (.force 37 47 (.force 5 53 (.force 38 39 (.force 25 51 (.force 13 49 (.fork 15 10 14))))))))),
    (0x1010020b10110800, .force 4 8 (.force 38 55 (.force 36 24 (.force 37 39 (.force 53 5 (.fork 63 42 58)))))),
    (0x100011001000000, .force 32 16 (.force 8 4 (.force 42 63 (.force 37 47 (.force 25 59 (.force 49 13 (.fork 51 38 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_c00022000000 : Winning 29 0x221001 0xc00022000000 :=
  nodePacked 44 1 false
    [(0xeeee2eee0c85eeee, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111001101000110, .force 60 28 (.force 20 40 (.force 22 23 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))),
    (0x10000100d0580000, .force 4 8 (.force 38 55 (.force 41 35 (.force 1 61 (.force 33 49 (.force 3 2 (.force 6 9 (.force 5 7 (.fork 37 45 53)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_d00020000000 : Winning 29 0x221001 0xd00020000000 :=
  nodePacked 45 1 false
    [(0xff770fbbddddeeee, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x100, .force 51 34 (.force 38 25 (.force 55 4 (.fork 63 42 59)))),
    (0x80000000000000, .force 42 63 (.force 8 4 (.force 25 59 (.fork 51 34 38))))]
    [4, 25, 34, 38, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym147 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000)))),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_60200c_2000200020000003,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym147 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000)))),
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 25 59 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym147 (by decide +kernel) (by decide +kernel) win_100400700d002_e003208022000)))),
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_60200c_2000240020000002,
     True.intro⟩

public theorem win_221001_e00020000000 : Winning 29 0x221001 0xe00020000000 :=
  nodePacked 44 1 false
    [(0xdf770fbbddddceee, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x88004402000110, .force 60 28 (.force 20 40 (.force 22 23 (.force 41 3 (.force 61 1 (.fork 63 42 62))))))]
    [13, 61] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_225001_4000400070000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_225001_40004000e0000000,
     True.intro⟩

public theorem win_221001_8c00020000000 : Winning 29 0x221001 0x8c00020000000 :=
  nodePacked 44 1 false
    [(0xeee62eee0ecdeeee, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x110, .force 60 28 (.force 20 40 (.force 22 23 (.force 41 3 (.force 61 1 (.fork 63 42 62)))))),
    (0x1110111c1100000, .force 4 8 (.force 38 55 (.force 41 35 (.force 1 61 (.force 3 2 (.fork 60 22 28)))))),
    (0x1000000010000000, .force 4 8 (.force 38 55 (.force 41 35 (.force 1 61 (.force 33 49 (.force 3 2 (.force 48 18 (.force 36 24 (.fork 37 39 45)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000400002040000 : Winning 29 0x221001 0x8000400002040000 :=
  nodePacked 3 1 false
    [(0x400040000a026, .force 4 8 (.force 38 55 (.force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41)))))),
    (0xfd0, .force 1 2 (.force 33 49 (.force 34 51 (.force 35 32 (.force 41 61 (.force 44 38 (.fork 60 22 28))))))),
    (0x7ffbbffbfdd94000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221001_8000404000040000 : Winning 29 0x221001 0x8000404000040000 :=
  nodePacked 2 1 false
    [(0x8eea, .force 8 4 (.force 25 29 (.force 42 59 (.force 22 62 (.force 28 19 (.force 60 44 (.fork 20 23 40))))))),
    (0x40000004110, .force 34 51 (.force 1 3 (.force 25 29 (.force 41 61 (.force 9 57 (.force 13 5 (.fork 49 33 37))))))),
    (0x7fffbbbbffd92000, .force 3 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221005_8000404400040000,
     True.intro⟩

public theorem win_221001_8000c00000008000 : Winning 29 0x221001 0x8000c00000008000 :=
  nodePacked 31 1 false
    [(0x7ff70fbb5ddd6ffe, .force 25 29 (.fork 51 34 38)),
    (0x8004422000000, .force 8 4 (.force 16 26 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_60020c_2220020002000000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_60020c_2202020002000000,
     True.intro⟩

public theorem win_221001_8000c00002000000 : Winning 29 0x221001 0x8000c00002000000 :=
  nodePacked 15 1 false
    [(0x7fff07fffd5d0002, .force 8 4 (.force 10 5 (.force 9 11 (.force 6 3 (.fork 14 2 13))))),
    (0x80000800eec, .force 4 8 (.force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 48 32 37)))))),
    (0x6110, .force 51 34 (.force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 19 (.force 33 3 (.fork 49 1 50))))))))]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_8000d00002000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_8000e00002000000,
     True.intro⟩

public theorem win_221001_8000c00080000000 : Winning 29 0x221001 0x8000c00080000000 :=
  nodePacked 15 1 false
    [(0x7ff70bbb5ddd6ffe, .force 51 34 (.fork 25 29 38)),
    (0x8044422000000, .force 8 4 (.force 10 5 (.force 9 11 (.force 14 13 (.fork 6 2 3)))))]
    [44, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_8000d00080000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_229001_8000e00080000000,
     True.intro⟩

public theorem win_221001_8000d00000000000 : Winning 29 0x221001 0x8000d00000000000 :=
  nodePacked 45 1 false
    [(0x7ff70fbb5ddd6ffe, .force 25 29 (.fork 51 34 38)),
    (0x20000000, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x8004400000000, .force 29 25 (.force 13 61 (.force 15 14 (.force 5 10 (.force 9 1 (.force 6 3 (.fork 4 7 8)))))))]
    [15, 25, 31] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_60200c_2000222020000000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_60200c_2000220020000001,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_60200c_2000220220000000,
     True.intro⟩

public theorem win_221001_8000e00000000000 : Winning 29 0x221001 0x8000e00000000000 :=
  nodePacked 44 1 false
    [(0x7ff70bbb5ddd6ffe, .force 51 34 (.fork 25 29 38)),
    (0x8044422000000, .force 8 4 (.force 60 28 (.force 40 20 (.force 24 56 (.fork 36 32 48)))))]
    [15, 31] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_225001_d000400040000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_225001_e000400040000000,
     True.intro⟩

public theorem win_221001_8008400000040000 : Winning 29 0x221001 0x8008400000040000 :=
  nodePacked 48 1 false
    [(0x7776aeee50d8effe, .force 16 32 (.force 24 36 (.force 25 29 (.fork 26 27 31)))),
    (0x110100010000, .force 25 29 (.force 24 36 (.force 26 27 (.force 15 37 (.force 10 5 (.force 42 58 (.fork 8 4 59))))))),
    (0x1001000000, .force 16 32 (.force 4 8 (.force 25 29 (.force 26 31 (.force 15 37 (.force 14 13 (.fork 38 50 55))))))),
    (0xae000000, .force 32 16 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))]
    [55, 59] (by decide +kernel)
    ⟨transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_221009_8088400200000000,
     transportedSparse sym160 (by decide +kernel) (by decide +kernel) win_221009_8808400200000000,
     True.intro⟩

public theorem win_228001_102480000 : Winning 29 0x228001 0x102480000 :=
  nodePacked 28 1 false
    [(0x7bde7bde69947bde, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x800080010000, .force 10 5 (.force 34 51 (.force 42 63 (.force 26 58 (.force 38 46 (.force 14 50 (.force 12 13 (.fork 4 8 55)))))))),
    (0x21002004000000, .force 10 5 (.force 51 34 (.force 27 39 (.force 63 42 (.force 47 31 (.force 59 55 (.force 11 43 (.force 8 9 (.force 12 4 (.force 44 60 (.fork 46 29 45))))))))))),
    (0x40000000000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.force 51 34 (.force 39 27 (.force 38 36 (.force 55 4 (.fork 63 47 59))))))))),
    (0x8400000000000000, .force 5 10 (.force 37 53 (.force 51 34 (.force 39 27 (.force 38 36 (.force 4 55 (.force 12 8 (.force 14 13 (.fork 26 48 50)))))))))]
    [5, 10] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_388001_112400020,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_388001_112400400,
     True.intro⟩

public theorem win_228001_112400000 : Winning 29 0x228001 0x112400000 :=
  nodePacked 19 1 false
    [(0x37ff7bde29907efa, .force 16 18 (.force 63 42 (.fork 31 26 47))),
    (0x4800002044050104, .force 51 34 (.force 27 39 (.force 31 23 (.fork 63 42 47)))),
    (0x8000840080000000, .force 18 16 (.force 51 34 (.force 3 35 (.force 33 48 (.fork 1 2 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000080088 : Winning 29 0x228001 0x8000000080088 :=
  nodePacked 35 1 false
    [(0x7bd67bd6fbd47b56, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x421002104010420, .force 29 25 (.force 63 42 (.force 12 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x8000840000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000080808 : Winning 29 0x228001 0x8000000080808 :=
  nodePacked 35 1 false
    [(0x7376f3d67b5473d6, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x481082104810420, .force 29 25 (.force 63 42 (.force 12 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x8800040080000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 49 13 (.force 33 1 (.force 32 34 (.fork 48 16 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000800000088 : Winning 29 0x228001 0x8000800000088 :=
  nodePacked 19 1 false
    [(0x7ff67bf57bd07f76, .force 16 18 (.force 63 42 (.fork 31 26 47))),
    (0x1000004050000, .force 25 29 (.force 63 42 (.force 22 28 (.force 31 47 (.fork 23 20 27))))),
    (0x8000840280000000, .force 5 10 (.force 37 53 (.force 16 18 (.fork 48 26 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000800000808 : Winning 29 0x228001 0x8000800000808 :=
  nodePacked 19 1 false
    [(0x7ff67bf57bd077f6, .force 16 18 (.force 63 42 (.fork 31 26 47))),
    (0x1000004050000, .force 25 29 (.force 63 42 (.force 22 28 (.force 31 47 (.fork 23 20 27))))),
    (0x8000840280000000, .force 5 10 (.force 37 53 (.force 16 18 (.fork 48 26 32))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8008000800080 : Winning 29 0x228001 0x8008000800080 :=
  nodePacked 55 1 false
    [(0x7777bb3bdd5d6e6e, .force 29 25 (.force 63 42 (.force 12 46 (.fork 4 8 38)))),
    (0x800404422001110, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x8000040000000000, .force 25 29 (.force 5 10 (.force 4 38 (.force 37 53 (.force 12 8 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8080008000800 : Winning 29 0x228001 0x8080008000800 :=
  nodePacked 59 1 false
    [(0x77f7f3ffd5dd76fe, .force 25 29 (.fork 42 8 63)),
    (0x22000100, .force 10 5 (.force 42 63 (.force 26 58 (.force 48 37 (.fork 16 31 32))))),
    (0x8000040000000000, .force 25 29 (.force 5 10 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_88000000800080 : Winning 29 0x228001 0x88000000800080 :=
  nodePacked 39 1 false
    [(0x7f567b5e7b5c7b5e, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x21002104010420, .force 29 25 (.force 63 42 (.force 12 46 (.force 13 14 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))),
    (0x840080000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 14 12 (.force 38 36 (.fork 26 48 50)))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203001008_b000000020002,
     True.intro⟩

public theorem win_228001_88008000800000 : Winning 29 0x228001 0x88008000800000 :=
  nodePacked 7 1 false
    [(0x7f5673567b5c7b5e, .force 63 42 (.force 31 47 (.force 26 16 (.force 5 10 (.fork 37 48 53))))),
    (0x420, .force 3 11 (.force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63)))))),
    (0x218c2984010000, .force 3 11 (.force 1 2 (.force 5 10 (.force 9 13 (.fork 6 4 12)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228081_8088008000800000,
     True.intro⟩

public theorem win_228001_800000008000808 : Winning 29 0x228001 0x800000008000808 :=
  nodePacked 43 1 false
    [(0x73de73df71dc70d6, .force 63 42 (.force 5 10 (.force 31 47 (.force 37 53 (.fork 26 16 48))))),
    (0x400000002000720, .force 42 63 (.force 41 40 (.force 1 61 (.force 33 49 (.force 37 45 (.force 32 47 (.fork 34 35 51))))))),
    (0x21802084010000, .force 5 10 (.force 25 29 (.force 42 63 (.force 41 40 (.force 9 57 (.fork 1 13 61)))))),
    (0x8000040000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.fork 51 34 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_800080000000808 : Winning 29 0x228001 0x800080000000808 :=
  nodePacked 27 1 false
    [(0x77f7f77bf75d77f6, .fork 51 34 39),
    (0x8008400800000, .force 63 42 (.force 25 29 (.force 26 24 (.fork 31 16 47))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1441008_1100010000000101,
     True.intro⟩

public theorem win_228001_808000008000800 : Winning 29 0x228001 0x808000008000800 :=
  nodePacked 43 1 false
    [(0x735073df73dc70de, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x4a6002000000720, .force 63 42 (.force 25 29 (.force 23 3 (.force 22 20 (.force 19 28 (.force 16 18 (.fork 31 26 47))))))),
    (0x1800084010000, .force 5 10 (.force 37 53 (.force 25 29 (.force 49 13 (.force 1 33 (.force 3 2 (.fork 63 23 42))))))),
    (0x40000000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 13 49 (.force 9 1 (.force 12 14 (.force 6 3 (.fork 4 7 8))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_20c008001_b000000020002,
     True.intro⟩

public theorem win_228001_808080000000800 : Winning 29 0x228001 0x808080000000800 :=
  nodePacked 27 1 false
    [(0x77f770ff50dc77fe, .force 63 42 (.force 25 29 (.force 26 24 (.fork 31 16 47)))),
    (0x860004010000, .force 5 10 (.force 37 53 (.force 25 29 (.force 13 49 (.force 9 1 (.force 12 14 (.force 4 8 (.fork 6 3 7)))))))),
    (0x100a3000000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1441008_1101010000000100,
     True.intro⟩

public theorem win_228001_8000000000800808 : Winning 29 0x228001 0x8000000000800808 :=
  nodePacked 43 1 false
    [(0x7fd1b39bd95d03d6, .force 25 29 (.force 51 34 (.force 12 38 (.force 13 14 (.force 37 49 (.fork 5 10 53)))))),
    (0x26044000006420, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 16 31 (.fork 48 32 37)))))),
    (0x400022001000, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 34 51 (.force 35 33 (.fork 47 39 42))))))),
    (0x4000000, .force 5 10 (.force 25 29 (.force 37 53 (.force 51 34 (.force 12 38 (.fork 13 14 49)))))),
    (0x8000400000000, .force 5 10 (.force 29 25 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 40 (.force 1 61 (.fork 33 45 49))))))))),
    (0x2000000000, .force 10 5 (.force 25 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 42 59 (.force 26 58 (.fork 27 24 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000000200040008 : Winning 29 0x228001 0x8000000200040008 :=
  nodePacked 48 1 false
    [(0x7fdef7ddfb597bd6, .force 5 10 (.fork 37 26 53)),
    (0x20002000000420, .force 25 29 (.force 51 34 (.force 27 39 (.force 24 26 (.fork 12 36 38))))),
    (0x4000000, .force 25 29 (.force 5 10 (.force 51 34 (.force 37 53 (.fork 49 13 50)))))]
    [23, 43] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_2040002002100,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2004200003_802040002002000,
     True.intro⟩

public theorem win_228001_8000080000000808 : Winning 29 0x228001 0x8000080000000808 :=
  nodePacked 23 1 false
    [(0x77f77773505477f6, .force 51 34 (.force 27 39 (.force 31 19 (.force 26 16 (.fork 25 24 29))))),
    (0xa6090000, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x8808c01000000, .force 22 20 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27)))))]
    [27, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_541008_1000010001000101,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_541008_1100010000000101,
     True.intro⟩

public theorem win_228001_8000802100000000 : Winning 29 0x228001 0x8000802100000000 :=
  nodePacked 42 1 false
    [(0x77f77b00dddd6eee, .force 51 34 (.force 25 29 (.force 12 38 (.fork 8 4 59)))),
    (0x9222001110, .force 10 5 (.force 26 58 (.force 16 31 (.force 18 19 (.force 34 51 (.force 50 2 (.fork 38 14 46))))))),
    (0x808004c00000000, .force 10 5 (.force 26 58 (.force 25 29 (.force 24 27 (.force 16 31 (.force 19 18 (.fork 28 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8000840100000000 : Winning 29 0x228001 0x8000840100000000 :=
  nodePacked 37 1 false
    [(0x7fdf7bdeffdd7bde, .fork 5 10 53),
    (0x20000000000420, .force 25 29 (.force 13 49 (.force 12 14 (.fork 51 34 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8001000200040000 : Winning 29 0x228001 0x8001000200040000 :=
  nodePacked 3 1 false
    [(0x6662, .force 51 34 (.force 27 39 (.force 25 29 (.force 26 24 (.force 31 16 (.fork 19 23 35)))))),
    (0x4, .force 25 29 (.force 10 5 (.force 11 7 (.force 8 9 (.force 59 42 (.force 27 43 (.fork 51 34 39))))))),
    (0x7bdefffdffd90010, .force 2 1 (.force 10 5 (.force 6 14 (.force 11 7 (.fork 9 8 12))))),
    (0x1980, .force 29 25 (.force 1 2 (.force 61 41 (.force 5 10 (.fork 13 9 45)))))]
    [53, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8021000200040000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228009_8401000200040000,
     True.intro⟩

public theorem win_228001_8002000000800008 : Winning 29 0x228001 0x8002000000800008 :=
  nodePacked 43 1 false
    [(0x7775b30bd55d6666, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.force 27 39 (.fork 59 11 42)))))),
    (0x40502a001990, .force 5 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 34 51 (.force 35 33 (.fork 47 39 42))))))),
    (0x888008400000000, .force 5 10 (.force 29 25 (.force 37 53 (.force 48 26 (.force 32 16 (.force 42 47 (.force 41 40 (.force 45 33 (.fork 61 1 13))))))))),
    (0x42000000000, .force 10 5 (.force 51 34 (.force 27 39 (.force 11 59 (.force 8 9 (.force 12 4 (.fork 25 29 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_228001_8002080000000008 : Winning 29 0x228001 0x8002080000000008 :=
  nodePacked 23 1 false
    [(0x7ff5777350547ff6, .force 51 34 (.force 27 39 (.force 31 19 (.force 26 16 (.fork 25 24 29))))),
    (0xaf090000, .force 5 10 (.force 22 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39)))))),
    (0x8808c00000000, .force 22 20 (.force 25 29 (.force 19 28 (.force 31 27 (.fork 16 18 26)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248001_1000000240000400 : Winning 29 0x248001 0x1000000240000400 :=
  nodePacked 51 1 false
    [(0xeff6ffd003507bfe, .force 17 34 (.force 16 19 (.force 26 31 (.fork 48 32 37)))),
    (0x10029bc890000, .force 34 17 (.force 42 63 (.force 38 46 (.force 12 25 (.fork 4 8 55))))),
    (0x400020000, .force 27 39 (.force 63 42 (.force 31 47 (.force 23 19 (.force 59 55 (.fork 43 3 11))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248001_1000000240010000 : Winning 29 0x248001 0x1000000240010000 :=
  nodePacked 51 1 false
    [(0x27002404024466, .force 27 39 (.force 63 42 (.force 59 55 (.force 43 11 (.force 23 3 (.fork 31 19 47)))))),
    (0xefd0ffd9bbd83b98, .force 5 10 (.force 37 53 (.force 34 17 (.force 50 2 (.fork 48 26 49)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_248001_1000000244000000 : Winning 29 0x248001 0x1000000244000000 :=
  nodePacked 12 1 false
    [(0x6e6e, .force 42 63 (.force 4 8 (.force 38 55 (.force 51 25 (.fork 34 17 46))))),
    (0x110, .force 5 10 (.force 13 14 (.force 37 53 (.force 25 49 (.force 17 29 (.fork 51 34 38)))))),
    (0xeffffffdbbdb0080, .force 14 13 (.force 8 4 (.force 10 5 (.force 6 2 (.fork 9 3 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_120010000100 : Winning 29 0x281001 0x120010000100 :=
  nodePacked 51 1 false
    [(0xfff7edb3cdd5eefe, .force 17 34 (.fork 25 29 38)),
    (0xc20020000, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x4002000000, .force 35 3 (.force 17 34 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.fork 63 42 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_120810000000 : Winning 29 0x281001 0x120810000000 :=
  nodePacked 38 1 false
    [(0xff7fedb7efd7eeee, .fork 4 8 55),
    (0x80000000000110, .force 25 51 (.force 29 17 (.fork 63 42 46)))]
    [] (by decide +kernel)
    True.intro

public theorem win_281001_124010000000 : Winning 29 0x281001 0x124010000000 :=
  nodePacked 35 1 false
    [(0x6df7a9b3cd95edf6, .force 51 3 (.force 17 34 (.force 29 25 (.fork 63 42 46)))),
    (0x400208, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.force 16 18 (.force 32 48 (.force 33 34 (.force 49 1 (.fork 37 13 47))))))))),
    (0x9200440422020000, .force 8 4 (.force 3 51 (.force 1 2 (.force 9 6 (.force 5 13 (.fork 10 11 15))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_100418008_1842080000000,
     True.intro⟩

public theorem win_288001_8000020010020000 : Winning 29 0x288001 0x8000020010020000 :=
  nodePacked 26 1 false
    [(0x7fdefddfebd57bde, .force 5 10 (.fork 37 48 53)),
    (0x20000000000420, .force 16 31 (.fork 48 32 37)),
    (0x1002000000000, .force 31 16 (.force 27 23 (.force 10 5 (.force 51 39 (.force 3 35 (.force 2 1 (.force 6 14 (.force 9 12 (.fork 11 7 8)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_288001_8000020010040000 : Winning 29 0x288001 0x8000020010040000 :=
  nodePacked 26 1 false
    [(0x7fdefddfebd37bde, .force 5 10 (.fork 37 48 53)),
    (0x21002000000420, .force 31 16 (.force 27 23 (.force 51 39 (.force 17 34 (.fork 25 24 29)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_501008_10001800100 : Winning 29 0x501008 0x10001800100 :=
  nodePacked 56 0 false
    [(0xecf7fcb7ec27ecb7, .force 9 6 (.force 41 60 (.force 25 57 (.force 51 38 (.fork 19 28 35))))),
    (0x240, .force 60 41 (.force 28 44 (.force 25 19 (.force 52 48 (.force 36 4 (.force 38 51 (.fork 37 7 39))))))),
    (0x208000812080000, .force 60 41 (.force 52 48 (.force 4 36 (.force 7 37 (.fork 6 5 9))))),
    (0x4000000000, .force 6 9 (.force 60 41 (.force 52 48 (.force 4 36 (.fork 7 5 37))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 25 51 (.force 28 19 (.force 60 44 (.force 52 48 (.force 7 37 (.fork 4 5 36))))))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_20420a000_2002000024002,
     True.intro⟩

public theorem win_501008_10002a00000 : Winning 29 0x501008 0x10002a00000 :=
  nodePacked 38 0 false
    [(0xffbffebfdd0dedb7, .fork 6 9 54),
    (0x40000000000040, .force 60 41 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.fork 37 7 39)))))),
    (0x200, .force 54 6 (.force 60 41 (.force 57 51 (.force 28 44 (.force 24 16 (.force 36 48 (.force 52 4 (.fork 37 7 39))))))))]
    [17, 29] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200040800a_2001000000010005,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_200040800a_2001000100000005,
     True.intro⟩

public theorem win_501008_14004800000 : Winning 29 0x501008 0x14004800000 :=
  nodePacked 14 0 false
    [(0x6f5, .force 60 41 (.force 15 13 (.force 30 45 (.force 46 62 (.force 29 63 (.fork 28 31 44)))))),
    (0xfffffebffb2f0102, .force 6 9 (.force 10 2 (.force 15 13 (.force 5 0 (.fork 7 4 11))))),
    (0x800, .force 9 6 (.force 41 60 (.force 25 57 (.force 13 15 (.force 1 5 (.force 37 49 (.force 45 33 (.fork 61 21 29)))))))),
    (0x8000, .force 6 9 (.force 2 10 (.force 0 1 (.force 8 4 (.force 42 62 (.force 25 59 (.force 28 19 (.fork 60 41 44))))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_505008_14004802000,
     True.intro⟩

public theorem win_501008_18000800080 : Winning 29 0x501008 0x18000800080 :=
  nodePacked 55 0 false
    [(0xef37ec37fd27ed37, .force 41 60 (.force 6 9 (.force 38 54 (.force 51 25 (.fork 35 19 44))))),
    (0x40000000000240, .force 60 41 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 25 19 (.fork 38 21 51))))))),
    (0x8100802080000, .force 6 9 (.force 54 38 (.force 52 53 (.force 36 4 (.force 48 24 (.fork 60 41 56)))))),
    (0x4000000000, .force 9 6 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 63 59 (.force 29 46 (.force 21 17 (.force 1 61 (.fork 0 2 42)))))))))),
    (0x20000000000, .force 6 9 (.force 38 54 (.force 4 21 (.force 36 52 (.force 24 48 (.force 28 16 (.fork 25 19 51))))))),
    (0x1000000000000000, .force 6 9 (.force 38 54 (.force 21 4 (.force 51 25 (.force 63 59 (.force 42 0 (.fork 46 29 34)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
