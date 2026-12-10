module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_220209_b022 : Winning 28 0x220209 0xb022 :=
  nodePacked 14 2 false
    [(0x4dffd1ffdd0d0dd4, .force 63 42 (.force 25 29 (.force 23 43 (.force 41 57 (.fork 22 20 60))))),
    (0x3200280022d00000, .force 51 34 (.force 19 35 (.force 16 18 (.force 26 31 (.force 50 38 (.fork 48 32 49)))))),
    (0x8000060000000000, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 23 27 (.force 22 20 (.fork 25 28 29)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_24802010000 : Winning 28 0x220209 0x24802010000 :=
  nodePacked 44 1 false
    [(0x8000000000006, .force 12 6 (.force 8 4 (.force 10 11 (.force 63 42 (.force 46 29 (.force 47 45 (.fork 15 5 31))))))),
    (0x2fb7e8b7ed0cedb0, .force 2 1 (.force 12 6 (.force 42 63 (.force 22 62 (.force 60 28 (.fork 20 23 40)))))),
    (0xd040050010d00040, .force 1 2 (.force 5 13 (.force 37 53 (.force 33 49 (.force 48 18 (.fork 15 10 26)))))),
    (0x1000, .force 51 34 (.force 1 2 (.force 5 13 (.force 15 10 (.force 37 53 (.force 33 49 (.fork 48 18 26)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_e0000000012 : Winning 28 0x220209 0xe0000000012 :=
  nodePacked 40 2 false
    [(0xfff7b0bbddddeda4, .force 25 29 (.force 51 34 (.fork 12 6 38))),
    (0x22001040, .force 51 34 (.force 20 60 (.force 23 22 (.force 19 35 (.force 16 18 (.fork 31 26 27)))))),
    (0x8404400000000, .force 12 6 (.force 20 60 (.force 25 29 (.force 22 23 (.force 28 19 (.force 24 16 (.force 48 36 (.force 18 33 (.fork 26 27 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_124002010000 : Winning 28 0x220209 0x124002010000 :=
  nodePacked 35 1 false
    [(0xfff7edb3fdd4fdf6, .fork 51 19 34),
    (0x8000400080000, .force 12 6 (.force 1 2 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_1024802000000 : Winning 28 0x220209 0x1024802000000 :=
  nodePacked 44 1 false
    [(0x6, .force 12 6 (.force 8 4 (.force 10 11 (.force 63 42 (.force 46 29 (.force 47 45 (.fork 15 5 31))))))),
    (0x10000000400adb0, .force 2 1 (.force 12 6 (.force 42 63 (.force 22 62 (.force 60 28 (.fork 20 23 40)))))),
    (0x40, .force 1 2 (.force 5 13 (.force 10 15 (.force 37 53 (.force 63 42 (.force 43 23 (.force 11 8 (.force 59 27 (.fork 51 34 55))))))))),
    (0x40000000401000, .force 51 34 (.force 1 2 (.force 5 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 63 23 42)))))))),
    (0xfebeedb7f99d4000, .force 12 6 (.force 8 4 (.force 1 2 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_1124002000000 : Winning 28 0x220209 0x1124002000000 :=
  nodePacked 35 1 false
    [(0xfff6edb3fdd5fdf6, .fork 51 19 34),
    (0x8000400080000, .force 12 6 (.force 1 2 (.force 5 13 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220209_8020002010002 : Winning 28 0x220209 0x8020002010002 :=
  nodePacked 38 2 false
    [(0xff77fdbffddceca4, .force 12 6 (.fork 4 8 55)),
    (0x80000000000110, .force 6 12 (.force 22 54 (.force 23 20 (.fork 63 42 43)))),
    (0x40, .force 4 55 (.force 8 12 (.force 11 10 (.force 15 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 37 36 (.force 53 5 (.fork 48 26 58)))))))))))]
    [12] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200029_1022000008012,
     True.intro⟩

public theorem win_220209_8020002011000 : Winning 28 0x220209 0x8020002011000 :=
  nodePacked 38 1 false
    [(0x18000000000c8d0, .force 1 2 (.force 33 49 (.force 48 18 (.force 63 42 (.force 53 58 (.fork 5 13 37)))))),
    (0x2002000002020, .force 2 1 (.force 42 63 (.force 22 62 (.force 6 54 (.force 14 10 (.force 50 26 (.fork 34 18 46))))))),
    (0xfe75fd9ff9dc0100, .force 1 2 (.force 5 13 (.force 15 10 (.force 7 11 (.fork 4 6 55))))),
    (0x4000400, .force 1 2 (.force 55 4 (.force 5 13 (.force 37 53 (.force 39 36 (.force 23 7 (.fork 63 42 43)))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200029_1022000008012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_204200029_1022000008014,
     True.intro⟩

public theorem win_220409_4074 : Winning 28 0x220409 0x4074 :=
  nodePacked 7 1 false
    [(0x2200bb02, .force 63 42 (.force 23 43 (.force 55 39 (.fork 51 34 59)))),
    (0x77fffbffdddd0000, .force 11 15 (.force 8 9 (.force 25 29 (.fork 42 59 63)))),
    (0x8800040000000000, .force 15 11 (.force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.fork 16 18 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220409_d044 : Winning 28 0x220409 0xd044 :=
  nodePacked 13 1 false
    [(0x2203002022000222, .force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.force 31 27 (.fork 16 18 26)))))),
    (0x5dfcbdddd9dd0990, .force 25 29 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57))))),
    (0x20204000000, .force 25 29 (.force 34 51 (.force 37 49 (.force 5 53 (.force 9 1 (.force 8 11 (.fork 42 59 63))))))),
    (0x8000400000000000, .force 29 25 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220409_e044 : Winning 28 0x220409 0xe044 :=
  nodePacked 12 1 false
    [(0xdff7dfbbdddd0bb2, .force 25 29 (.fork 51 34 38)),
    (0x2008204422000000, .force 8 4 (.force 11 9 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_220409_2002202000002 : Winning 28 0x220409 0x2002202000002 :=
  nodePacked 13 2 false
    [(0xfffdddddfddd0004, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11)))),
    (0x5bf0, .force 42 63 (.force 26 58 (.force 16 31 (.force 19 18 (.fork 51 34 35))))),
    (0x8000, .force 34 51 (.force 42 63 (.force 26 58 (.force 38 46 (.force 50 14 (.force 18 2 (.fork 16 19 31)))))))]
    [41, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2022202000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2202202000002,
     True.intro⟩

public theorem win_220409_2022200000002 : Winning 28 0x220409 0x2022200000002 :=
  nodePacked 45 2 false
    [(0x77759999ddddeae4, .force 25 29 (.force 42 63 (.force 8 59 (.force 12 4 (.fork 51 34 38))))),
    (0x888404420001110, .force 15 5 (.force 60 30 (.force 20 40 (.force 23 22 (.fork 63 42 43))))),
    (0x8000040000000000, .force 29 25 (.force 13 61 (.force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_222009040_2000222000202000,
     True.intro⟩

public theorem win_220409_2042002000002 : Winning 28 0x220409 0x2042002000002 :=
  nodePacked 13 2 false
    [(0xf7fd7bdefddd0004, .force 15 5 (.force 12 14 (.force 8 4 (.fork 9 6 11)))),
    (0x5ad0, .force 15 5 (.force 51 34 (.force 19 35 (.force 16 18 (.force 27 39 (.fork 31 23 26)))))),
    (0x20, .force 51 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.force 15 39 (.force 12 14 (.force 8 4 (.fork 9 6 11)))))))))]
    [8, 15, 32, 47, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2042002000102,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2042002008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2042102000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_2842002000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_222409_802042002000002,
     True.intro⟩

public theorem win_220409_2042100000002 : Winning 28 0x220409 0x2042100000002 :=
  nodePacked 47 2 false
    [(0xfff53312f5d559d4, .force 15 5 (.force 51 34 (.force 35 19 (.fork 39 27 43)))),
    (0xa220, .force 25 29 (.force 51 34 (.force 35 19 (.force 43 39 (.force 38 12 (.force 55 4 (.fork 63 23 59))))))),
    (0x8000c00080000, .force 15 5 (.force 11 7 (.force 9 8 (.force 31 63 (.force 26 16 (.force 25 29 (.fork 41 56 57))))))),
    (0x48c008000000, .force 15 5 (.force 31 63 (.force 16 26 (.force 19 18 (.fork 51 34 35)))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10c008028_800842002000800,
     True.intro⟩

public theorem win_220409_2202200000002 : Winning 28 0x220409 0x2202200000002 :=
  nodePacked 41 2 false
    [(0x6ffdd0ddfd8ddbf4, .force 42 63 (.force 40 43 (.fork 60 20 22))),
    (0x90000d0000500000, .force 15 5 (.force 25 29 (.force 9 57 (.fork 11 7 8))))]
    [13, 25] (by decide +kernel)
    ⟨moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000e08208_8000d000100090),
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_2000c08208_8000d000200080,
     True.intro⟩

public theorem win_220409_2842000000002 : Winning 28 0x220409 0x2842000000002 :=
  nodePacked 32 2 false
    [(0xfff47bd0fdd8dbf4, .force 34 51 (.force 48 16 (.fork 33 18 35))),
    (0x2000, .force 25 29 (.force 34 51 (.force 48 16 (.fork 33 18 35)))),
    (0x1000a00050000, .force 15 5 (.force 11 7 (.force 9 8 (.force 25 29 (.force 51 34 (.fork 12 6 38)))))),
    (0x8000400000000, .force 15 5 (.force 11 7 (.force 9 8 (.force 25 29 (.force 41 57 (.force 26 56 (.fork 16 31 48)))))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_100220409_2842002000002,
     True.intro⟩

public theorem win_220821_80000000808088 : Winning 28 0x220821 0x80000000808088 :=
  nodePacked 39 1 false
    [(0x7f07f70bdd5d6756, .force 51 34 (.force 37 53 (.force 38 36 (.fork 25 12 29)))),
    (0x8004400001000, .force 37 53 (.force 25 29 (.force 13 49 (.force 9 1 (.force 8 10 (.fork 42 59 63)))))),
    (0x80022000000, .force 63 42 (.force 51 34 (.force 53 37 (.force 48 58 (.force 49 50 (.force 1 33 (.fork 61 41 57))))))),
    (0x70003000000000, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym47 (by decide +kernel) (by decide +kernel) win_101440048_1001000010110001,
     True.intro⟩

public theorem win_220821_80008000008088 : Winning 28 0x220821 0x80008000008088 :=
  nodePacked 23 1 false
    [(0x7777bb0bdd5d6646, .force 51 34 (.force 25 29 (.force 12 38 (.force 8 4 (.fork 42 59 63))))),
    (0x8800447400001110, .force 22 20 (.force 25 29 (.force 19 28 (.force 16 18 (.fork 31 26 27))))),
    (0x22000000, .force 51 34 (.force 63 42 (.force 53 37 (.force 48 58 (.force 49 50 (.force 61 57 (.fork 1 33 41)))))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_540148_11001000001011,
     True.intro⟩

public theorem win_221003_70020010000 : Winning 28 0x221003 0x70020010000 :=
  nodePacked 43 2 false
    [(0xf677f0bbdcdceeec, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x110, .force 33 49 (.force 51 34 (.force 3 2 (.force 19 35 (.force 23 63 (.force 22 20 (.fork 25 28 38))))))),
    (0x988004403000000, .force 8 4 (.force 3 2 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221003_e0020010000 : Winning 28 0x221003 0xe0020010000 :=
  nodePacked 40 2 false
    [(0xf777f0bbdddceeec, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0x110, .force 33 49 (.force 34 51 (.force 32 35 (.force 44 36 (.fork 60 20 28))))),
    (0x888004402000000, .force 8 4 (.force 24 56 (.force 36 48 (.force 60 20 (.fork 44 28 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_e044 : Winning 28 0x221009 0xe044 :=
  nodePacked 10 1 false
    [(0xdff7dfbbdddd0bb2, .force 25 29 (.fork 51 34 38)),
    (0x2008204422000000, .force 8 4 (.force 11 9 (.force 42 63 (.force 26 58 (.force 41 56 (.force 40 43 (.fork 60 20 22)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_e202 : Winning 28 0x221009 0xe202 :=
  nodePacked 5 2 false
    [(0xfff7ffbbdddd0dd4, .force 51 34 (.fork 25 29 38)),
    (0x8004422000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 4 6 8))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_4b0000002 : Winning 28 0x221009 0x4b0000002 :=
  nodePacked 30 2 false
    [(0x773ff0bb0c0ceca4, .force 4 8 (.force 38 55 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 6 9 54)))))),
    (0x8c0000002000350, .force 63 42 (.force 23 43 (.force 22 20 (.force 18 26 (.force 16 19 (.fork 48 32 33)))))),
    (0x80000c0001010000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 60 41 (.fork 20 23 40)))))),
    (0x4000d00000, .force 8 4 (.force 9 6 (.force 11 10 (.force 42 63 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 56 24 26)))))))),
    (0x30000000000, .force 4 8 (.force 6 9 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_4e0000002 : Winning 28 0x221009 0x4e0000002 :=
  nodePacked 28 2 false
    [(0xefffecb30f0deff4, .force 60 44 (.force 22 41 (.fork 20 23 40))),
    (0x1000130800900000, .force 4 8 (.force 6 9 (.force 38 55 (.force 25 51 (.fork 22 19 54))))),
    (0x4000400000, .force 4 8 (.force 60 44 (.force 20 40 (.force 36 52 (.fork 24 16 48)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_1440420000000 : Winning 28 0x221009 0x1440420000000 :=
  nodePacked 38 1 false
    [(0xff7ebbbbdfddeee6, .fork 4 8 55),
    (0x80000000000110, .force 6 9 (.force 22 54 (.force 20 23 (.fork 60 40 41))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000002004012 : Winning 28 0x221009 0x8000002004012 :=
  nodePacked 60 2 false
    [(0xeff7fcfffd0dafe4, .force 20 40 (.fork 22 23 41)),
    (0x30000d00000, .force 9 6 (.force 28 44 (.force 63 42 (.force 29 46 (.force 30 31 (.force 45 15 (.fork 61 13 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000002004102 : Winning 28 0x221009 0x8000002004102 :=
  nodePacked 22 2 false
    [(0x77f7f3fffd0daef4, .force 23 20 (.fork 63 42 43)),
    (0x900000, .force 42 63 (.force 6 9 (.force 41 60 (.force 62 2 (.force 54 38 (.force 58 50 (.force 26 10 (.force 11 56 (.force 18 30 (.fork 16 19 31)))))))))),
    (0x8000080000000000, .force 20 23 (.fork 60 40 41))]
    [42, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_621009_8040002004102,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_200c409008_b000002002810),
     True.intro⟩

public theorem win_221009_800000800e000 : Winning 28 0x221009 0x800000800e000 :=
  nodePacked 39 1 false
    [(0x7ff7bb7fd5dd0ff6, .force 63 42 (.fork 29 25 46)),
    (0x8000440022000000, .force 4 8 (.force 55 38 (.force 7 23 (.fork 6 5 9))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8004002000012 : Winning 28 0x221009 0x8004002000012 :=
  nodePacked 60 2 false
    [(0xeff7fcbffd0defe4, .force 20 40 (.fork 22 23 41)),
    (0x30000d00000, .force 63 42 (.force 62 61 (.force 46 29 (.force 30 14 (.force 45 15 (.fork 44 28 47))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8004006004000 : Winning 28 0x221009 0x8004006004000 :=
  nodePacked 50 1 false
    [(0x6, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 63 42 (.force 53 37 (.force 48 58 (.force 18 33 (.fork 16 19 32))))))))),
    (0xfff2bbb0f0d0aff0, .force 2 1 (.force 18 34 (.force 48 33 (.fork 16 19 32)))),
    (0x1440f000d0000, .force 8 4 (.force 1 2 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206203000_1002000048808,
     transportedSparse sym95 (by decide +kernel) (by decide +kernel) win_206203000_1002000048088,
     True.intro⟩

public theorem win_221009_8004008008010 : Winning 28 0x221009 0x8004008008010 :=
  nodePacked 39 1 false
    [(0x7ff7bb3bd5dd6fe6, .force 63 42 (.fork 29 25 46)),
    (0x8000440422000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 33 49 (.force 37 53 (.fork 41 45 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8007000000010 : Winning 28 0x221009 0x8007000000010 :=
  nodePacked 39 1 false
    [(0x7fe5bb0fddcdcfe6, .force 29 25 (.fork 63 42 46)),
    (0x8002440000002000, .force 1 2 (.force 9 6 (.force 25 29 (.fork 41 57 61)))),
    (0x22000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [20, 52] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203009001_1222020002000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203009001_2001222000002000,
     True.intro⟩

public theorem win_221009_8007002000000 : Winning 28 0x221009 0x8007002000000 :=
  nodePacked 39 1 false
    [(0x500006, .force 6 9 (.force 63 42 (.force 23 43 (.force 7 55 (.fork 4 5 8))))),
    (0x775f80ffd0dcff0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xf880070000800000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203009001_1222004000800,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_203009001_101222004000000,
     True.intro⟩

public theorem win_221009_800800000e000 : Winning 28 0x221009 0x800800000e000 :=
  nodePacked 27 1 false
    [(0x7ff7bb7fd5dd0ff6, .force 63 42 (.fork 29 25 46)),
    (0x8000440022000000, .force 1 2 (.force 6 9 (.force 4 8 (.force 5 7 (.force 33 49 (.force 37 53 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_800c000008010 : Winning 28 0x221009 0x800c000008010 :=
  nodePacked 27 1 false
    [(0x7ff7bb0fd5dd6fe6, .force 29 25 (.fork 63 42 46)),
    (0x8000440022000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 33 49 (.force 37 53 (.fork 41 45 61))))))]
    [36, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1448009_100b000001080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1448009_1007000001080,
     True.intro⟩

public theorem win_221009_800d002000000 : Winning 28 0x221009 0x800d002000000 :=
  nodePacked 37 1 false
    [(0x2002220200000006, .force 4 8 (.force 5 53 (.fork 6 7 9))),
    (0xdff5dd0df5dd6ff0, .force 1 2 (.force 41 61 (.fork 33 45 49)))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000221009_800d002008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2000221009_800d00a000000,
     True.intro⟩

public theorem win_221009_800e000000010 : Winning 28 0x221009 0x800e000000010 :=
  nodePacked 36 1 false
    [(0x7ff5bb0fd5dd4fe6, .force 29 25 (.fork 63 42 46)),
    (0x8002440022002000, .force 48 24 (.force 18 33 (.fork 16 19 32)))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200301009_1000222000008002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200301009_1000222040000002,
     True.intro⟩

public theorem win_221009_8020028008000 : Winning 28 0x221009 0x8020028008000 :=
  nodePacked 39 1 false
    [(0x7f77e137d75d6e66, .force 4 8 (.force 55 38 (.force 23 7 (.fork 63 42 43)))),
    (0x80800c0000800190, .force 1 2 (.force 9 6 (.force 5 13 (.force 33 49 (.force 37 53 (.force 36 38 (.fork 48 18 24))))))),
    (0x104800000000, .force 6 9 (.force 4 8 (.force 7 5 (.force 23 55 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8028020008000 : Winning 28 0x221009 0x8028020008000 :=
  nodePacked 27 1 false
    [(0x7777f17fd75d6026, .force 9 6 (.force 63 42 (.force 43 23 (.force 11 59 (.fork 8 4 10))))),
    (0x88800c0000800fd0, .force 1 2 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 25 31))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_b001001000000 : Winning 28 0x221009 0xb001001000000 :=
  nodePacked 50 1 false
    [(0x7ff0bbefdcddeff6, .force 63 42 (.fork 29 25 46)),
    (0x8000440022000000, .force 4 8 (.force 6 9 (.force 2 1 (.force 5 7 (.fork 10 14 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_c004002004000 : Winning 28 0x221009 0xc004002004000 :=
  nodePacked 26 1 false
    [(0xfff0ffbc79d0aff6, .force 16 31 (.force 48 32 (.fork 18 19 33))),
    (0x3800d0000, .force 8 4 (.force 9 6 (.force 10 11 (.fork 42 58 63))))]
    [48, 49] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2448009_b002004002000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2448009_7002004002000,
     True.intro⟩

public theorem win_221009_d001001000000 : Winning 28 0x221009 0xd001001000000 :=
  nodePacked 49 1 false
    [(0x200000006, .force 63 42 (.fork 29 25 46)),
    (0xfff0ffedfeddeff0, .fork 1 2 33)]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_1048004002000000 : Winning 28 0x221009 0x1048004002000000 :=
  nodePacked 57 1 false
    [(0x6, .force 6 9 (.force 4 8 (.force 5 7 (.force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0xcd95fdbdfd9defb0, .force 1 2 (.force 49 33 (.fork 61 41 53))),
    (0x2022020200400000, .force 6 9 (.force 4 8 (.force 5 7 (.force 2 1 (.fork 10 14 15)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_10460000c_8000842080000001,
     True.intro⟩

public theorem win_221009_1208004002000000 : Winning 28 0x221009 0x1208004002000000 :=
  nodePacked 54 1 false
    [(0x6, .force 9 6 (.force 8 4 (.force 10 11 (.force 42 63 (.force 26 58 (.force 16 31 (.force 18 19 (.fork 48 32 33)))))))),
    (0xadf0, .force 2 1 (.force 42 63 (.force 62 22 (.force 50 58 (.force 18 34 (.force 48 33 (.fork 16 19 32))))))),
    (0xedb7ffbffddd4000, .force 9 6 (.force 8 4 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_104600088_1842080008000,
     True.intro⟩

public theorem win_221009_2000200420000002 : Winning 28 0x221009 0x2000200420000002 :=
  nodePacked 13 2 false
    [(0xdfffdffbdfdd0004, .force 4 8 (.force 6 9 (.force 5 7 (.fork 15 10 14)))),
    (0x7f0, .force 63 42 (.force 23 43 (.force 15 14 (.force 31 47 (.force 19 27 (.fork 16 18 26)))))),
    (0xc800, .force 4 8 (.force 9 6 (.force 38 55 (.force 25 51 (.force 41 57 (.force 60 22 (.fork 44 28 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8000400060004000 : Winning 28 0x221009 0x8000400060004000 :=
  nodePacked 62 1 false
    [(0x3f77bfbb0dddaee6, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x88000002000110, .force 2 1 (.force 22 42 (.force 20 23 (.fork 60 40 41)))),
    (0x4400000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [28, 31] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20640c000_2002000022202,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_20640c000_2002000022022,
     True.intro⟩

public theorem win_221009_8021001001000000 : Winning 28 0x221009 0x8021001001000000 :=
  nodePacked 58 1 false
    [(0x7bd6ffabdcddeff6, .force 25 29 (.fork 51 34 38)),
    (0x8004422000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8021400020000000 : Winning 28 0x221009 0x8021400020000000 :=
  nodePacked 58 1 false
    [(0x7b56bfbbddddeee6, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x110, .force 51 34 (.force 35 19 (.force 38 25 (.force 41 44 (.fork 1 2 61))))),
    (0x88004402000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 1 2 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8401001001000000 : Winning 28 0x221009 0x8401001001000000 :=
  nodePacked 53 1 false
    [(0x7bd6ffabdcddeff6, .force 25 29 (.fork 51 34 38)),
    (0x8004422000000, .force 1 2 (.force 49 33 (.fork 61 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_8401400020000000 : Winning 28 0x221009 0x8401400020000000 :=
  nodePacked 53 1 false
    [(0x7b56bfbbddddeee6, .force 4 8 (.force 51 34 (.fork 38 25 55))),
    (0x88004402000110, .force 1 2 (.force 49 33 (.fork 61 41 57)))]
    [] (by decide +kernel)
    True.intro

public theorem win_221009_c000400020004000 : Winning 28 0x221009 0xc000400020004000 :=
  nodePacked 30 1 false
    [(0x80008000aff6, .force 51 34 (.force 19 35 (.force 18 16 (.force 22 26 (.fork 25 28 38))))),
    (0xfff3fff1fdd0000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.fork 1 2 13)))))]
    [60, 61] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1c08009_1101010000100100,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_1c08009_1110010000100100,
     True.intro⟩

public theorem win_221021_222000200000002 : Winning 28 0x221021 0x222000200000002 :=
  nodePacked 61 2 false
    [(0xdd05ffb9fdddeecc, .force 4 8 (.force 38 55 (.fork 51 25 34))),
    (0xd8004400000110, .force 15 10 (.force 13 14 (.force 63 42 (.fork 29 25 45)))),
    (0x2000000, .force 15 10 (.force 13 14 (.force 63 42 (.fork 29 45 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221021_2022000200000002 : Winning 28 0x221021 0x2022000200000002 :=
  nodePacked 57 2 false
    [(0x5dddbbfdddddefdc, .force 63 42 (.fork 29 25 46)),
    (0x2000000, .force 4 8 (.force 6 7 (.force 38 55 (.force 54 22 (.fork 51 34 60))))),
    (0x8000440020000000, .force 4 8 (.force 6 7 (.force 38 55 (.force 54 22 (.fork 51 25 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221021_8088000020040000 : Winning 28 0x221021 0x8088000020040000 :=
  nodePacked 59 1 false
    [(0x2ce, .force 37 53 (.force 8 4 (.force 25 42 (.force 15 10 (.fork 13 14 49))))),
    (0x110, .force 37 53 (.force 15 10 (.force 13 14 (.force 49 25 (.fork 1 9 33))))),
    (0x400, .force 37 53 (.force 4 8 (.force 6 7 (.force 9 3 (.force 1 13 (.force 33 49 (.fork 41 45 61))))))),
    (0x7777ffffdfd90800, .force 15 10 (.force 13 14 (.force 9 1 (.force 4 8 (.fork 6 3 7))))),
    (0xe000, .force 37 53 (.force 4 8 (.force 6 7 (.force 3 9 (.force 1 2 (.force 33 49 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_221021_8808000020040000 : Winning 28 0x221021 0x8808000020040000 :=
  nodePacked 55 1 false
    [(0x7777ffbfdfd9eece, .fork 4 8 38),
    (0x4000000010, .force 37 53 (.force 15 10 (.force 13 14 (.force 49 25 (.fork 1 9 33))))),
    (0x100, .force 37 53 (.force 15 10 (.force 48 26 (.force 38 4 (.fork 36 24 39)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_272 : Winning 28 0x222009 0x272 :=
  nodePacked 7 2 false
    [(0xfff7ffbbdddd0004, .force 15 11 (.force 25 29 (.force 51 34 (.fork 12 14 38)))),
    (0x402200dd00, .force 63 42 (.force 23 43 (.force 55 39 (.fork 51 34 59)))),
    (0x8000400000000, .force 15 11 (.force 12 14 (.force 63 42 (.fork 29 25 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2b2 : Winning 28 0x222009 0x2b2 :=
  nodePacked 6 2 false
    [(0xffb7ffb00d95cd04, .force 25 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 38 12 54))))),
    (0x48004fd0081000, .force 29 25 (.force 61 45 (.force 63 42 (.force 23 43 (.force 60 62 (.fork 22 20 41)))))),
    (0x22400000, .force 51 34 (.force 63 42 (.force 23 43 (.force 19 35 (.force 16 18 (.fork 31 26 27))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_d044 : Winning 28 0x222009 0xd044 :=
  nodePacked 10 1 false
    [(0x2203002022000222, .force 51 34 (.force 19 35 (.force 63 42 (.force 23 43 (.force 31 27 (.fork 16 18 26)))))),
    (0x5dfcbdddd9dd0990, .force 25 29 (.force 49 37 (.force 1 33 (.force 41 61 (.fork 9 5 57))))),
    (0x20204000000, .force 25 29 (.force 34 51 (.force 37 49 (.force 5 53 (.force 9 1 (.force 8 11 (.fork 42 59 63))))))),
    (0x8000400000000000, .force 29 25 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_d404 : Winning 28 0x222009 0xd404 :=
  nodePacked 6 1 false
    [(0x3003b23090002, .force 63 42 (.force 23 43 (.force 22 20 (.force 38 54 (.force 51 34 (.fork 55 4 59)))))),
    (0xfff0ffc0d8d00bb0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.fork 25 29 37)))))),
    (0xc000404040000, .force 25 29 (.force 37 49 (.force 5 53 (.force 1 9 (.force 7 4 (.force 22 52 (.fork 41 60 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_2007002000000 : Winning 28 0x222009 0x2007002000000 :=
  nodePacked 39 1 false
    [(0x7ff53302ed15dff6, .force 51 34 (.force 35 19 (.force 43 47 (.fork 63 23 42)))),
    (0x8000cc0910c80000, .force 1 2 (.force 5 9 (.force 15 10 (.fork 51 27 34)))),
    (0x400000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202210801_1000004048088,
     True.intro⟩

public theorem win_222009_200b002000000 : Winning 28 0x222009 0x200b002000000 :=
  nodePacked 38 1 false
    [(0x7ff5bb0bfddddff6, .force 42 63 (.fork 34 46 51)),
    (0x8008440400000000, .force 1 2 (.force 9 5 (.force 4 55 (.fork 12 6 8))))]
    [] (by decide +kernel)
    True.intro

public theorem win_222009_800000200d000 : Winning 28 0x222009 0x800000200d000 :=
  nodePacked 38 1 false
    [(0x6, .force 4 55 (.force 63 42 (.force 23 43 (.force 22 20 (.force 6 54 (.force 5 7 (.force 53 37 (.force 48 58 (.force 18 33 (.fork 16 19 32)))))))))),
    (0xddd5dd1df5dd0990, .force 1 2 (.force 5 9 (.force 37 53 (.force 41 61 (.fork 33 45 49))))),
    (0x222202200000660, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x2000020000000000, .force 4 55 (.force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 42 46 63)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202218001_101222004000000,
     transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202218001_1222004000800,
     True.intro⟩

public theorem win_222009_800000800d000 : Winning 28 0x222009 0x800000800d000 :=
  nodePacked 39 1 false
    [(0x4000000446, .force 25 29 (.force 37 49 (.force 63 42 (.force 23 43 (.force 7 55 (.fork 22 20 52)))))),
    (0xdff7dd3fd5dd0bb0, .force 1 2 (.force 61 41 (.fork 29 25 45))),
    (0x2000220020000000, .force 1 2 (.force 5 9 (.force 37 53 (.fork 49 25 33))))]
    [25] (by decide +kernel)
    ⟨transportedSparse sym112 (by decide +kernel) (by decide +kernel) win_202210801_101222004000000,
     True.intro⟩

end TicTacToe.Qubic
