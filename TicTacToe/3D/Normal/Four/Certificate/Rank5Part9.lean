module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_201481_10042000400020 : Winning 28 0x201481 0x10042000400020 :=
  nodePacked 3 1 false
    [(0x6042, .force 11 15 (.fork 8 4 9)),
    (0xffef7bdeff9f8910, .force 2 1 (.fork 6 9 14)),
    (0x200, .force 4 8 (.force 15 11 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 61 45 (.fork 1 2 41))))))))]
    [2, 32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_10042000400024,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_10042100400020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_201489_10842000400020,
     True.intro⟩

public theorem win_201809_b000020000000002 : Winning 28 0x201809 0xb000020000000002 :=
  nodePacked 62 2 false
    [(0xffffdffffdfe0a4, .force 8 4 (.fork 9 6 10)),
    (0x310, .force 15 7 (.force 5 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 36 24 (.force 13 14 (.force 38 39 (.fork 25 49 51))))))))),
    (0x440, .force 4 8 (.force 15 7 (.force 14 13 (.force 46 30 (.force 38 55 (.force 34 42 (.fork 51 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201809_e000020000000002 : Winning 28 0x201809 0xe000020000000002 :=
  nodePacked 60 2 false
    [(0xffffdffffdfe0a4, .force 9 6 (.fork 8 4 10)),
    (0x750, .force 28 44 (.force 20 40 (.force 22 23 (.force 25 19 (.force 17 29 (.fork 51 34 38))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201821_200048088 : Winning 28 0x201821 0x200048088 :=
  nodePacked 48 1 false
    [(0x7bdefbddffdb6756, .force 63 42 (.fork 53 37 58)),
    (0x8420042000000000, .force 16 32 (.force 24 36 (.force 8 4 (.force 20 28 (.fork 40 56 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_201821_1000000048088 : Winning 28 0x201821 0x1000000048088 :=
  nodePacked 33 1 false
    [(0x2020220020002602, .force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.fork 42 46 63))))),
    (0xdfdedddddbdb4044, .force 8 4 (.force 9 10 (.force 1 13 (.force 41 61 (.fork 37 45 53))))),
    (0x4000110, .force 37 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201821_1002000048088,
     True.intro⟩

public theorem win_201821_100022004008000 : Winning 28 0x201821 0x100022004008000 :=
  nodePacked 48 1 false
    [(0x40004000000664e, .force 32 16 (.force 4 8 (.force 36 24 (.force 40 44 (.fork 20 52 60))))),
    (0x110, .force 32 16 (.force 36 24 (.force 40 44 (.force 20 60 (.force 63 42 (.force 23 22 (.force 3 43 (.force 9 6 (.fork 1 2 13))))))))),
    (0xfafed9ddfbdf0080, .force 8 4 (.force 9 10 (.force 3 6 (.fork 1 2 13))))]
    [33, 45] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_206203000_1002000048808,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_206203000_1002000048088,
     True.intro⟩

public theorem win_201821_100022204000000 : Winning 28 0x201821 0x100022204000000 :=
  nodePacked 45 1 false
    [(0xfefeddddfbdf60ce, .force 8 4 (.fork 10 9 15)),
    (0x1000000000310, .force 15 10 (.force 13 14 (.force 29 61 (.fork 63 42 46)))),
    (0x400, .force 4 8 (.force 42 63 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_202001281_10222000400008,
     True.intro⟩

public theorem win_201821_100222004000000 : Winning 28 0x201821 0x100222004000000 :=
  nodePacked 33 1 false
    [(0xfefeddddfbdf60ce, .force 8 4 (.fork 10 9 15)),
    (0x1000000000110, .force 15 10 (.force 3 7 (.force 1 2 (.fork 9 6 13)))),
    (0x600, .force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200201821_100222004008000,
     True.intro⟩

public theorem win_201a20_100020007000000 : Winning 28 0x201a20 0x100020007000000 :=
  nodePacked 27 0 false
    [(0xfefffcfff0df0415, .force 13 1 (.force 3 6 (.fork 15 7 14))),
    (0x1000000e002, .force 8 10 (.force 4 0 (.fork 6 3 7))),
    (0xc8, .force 13 1 (.force 15 14 (.fork 10 0 8)))]
    [8] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_1290108_1001000101011,
     True.intro⟩

public theorem win_201a20_10002000e000000 : Winning 28 0x201a20 0x10002000e000000 :=
  nodePacked 24 0 false
    [(0xfefffdfff0df0515, .force 13 1 (.force 3 6 (.fork 15 7 14))),
    (0xe0ca, .force 8 10 (.force 4 0 (.force 36 48 (.force 37 53 (.fork 38 39 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_202089_2002002020002 : Winning 28 0x202089 0x2002002020002 :=
  nodePacked 33 2 false
    [(0xfffdffddfddd0004, .force 15 11 (.force 5 10 (.force 6 4 (.fork 12 9 14)))),
    (0x5770, .force 15 11 (.force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47))))),
    (0x8800, .force 48 18 (.force 63 42 (.force 23 43 (.force 20 22 (.force 53 58 (.force 55 39 (.force 52 54 (.fork 4 36 38))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2020c8_2042002000100 : Winning 28 0x2020c8 0x2042002000100 :=
  nodePacked 59 0 false
    [(0x33, .force 15 11 (.fork 12 9 14)),
    (0xf7fd7bdefddfcc04, .force 5 4 (.fork 9 1 12)),
    (0x1200, .force 4 5 (.force 55 38 (.force 51 63 (.force 39 23 (.fork 15 11 27)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20201400a_84004084200000,
     transportedSparse sym133 (by decide +kernel) (by decide +kernel) win_20201400a_4004084200010,
     True.intro⟩

public theorem win_2020c8_2042102000000 : Winning 28 0x2020c8 0x2042102000000 :=
  nodePacked 47 0 false
    [(0xf7fd7bdefddf0437, .force 15 11 (.fork 12 9 14)),
    (0xda00, .force 4 5 (.force 38 55 (.force 22 54 (.force 23 20 (.force 43 63 (.force 35 39 (.fork 41 44 60)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400014c_800842002002000,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_10400014c_802842002000000,
     True.intro⟩

public theorem win_2020c8_2842002000000 : Winning 28 0x2020c8 0x2842002000000 :=
  nodePacked 32 0 false
    [(0xf7fd7bdefddf0437, .force 15 11 (.fork 12 9 14)),
    (0xda00, .force 4 5 (.force 38 55 (.force 22 54 (.force 20 23 (.force 41 60 (.force 44 35 (.fork 36 40 52)))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002020c8_2842002000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1002020c8_802842002000000,
     True.intro⟩

public theorem win_2020c8_802042002000000 : Winning 28 0x2020c8 0x802042002000000 :=
  nodePacked 8 0 false
    [(0xf7fd7bdefddfcc05, .force 5 4 (.fork 9 1 12)),
    (0x32, .force 12 9 (.fork 15 11 14)),
    (0x1200, .force 4 5 (.force 11 15 (.force 38 55 (.force 22 54 (.force 41 60 (.force 1 61 (.force 26 56 (.force 14 50 (.fork 2 0 10)))))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021c8_802042102000000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2021c8_802842002000000,
     True.intro⟩

public theorem win_20800b_1000002480004 : Winning 28 0x20800b 0x1000002480004 :=
  nodePacked 28 4 false
    [(0x3770, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))),
    (0x880, .force 42 63 (.force 41 61 (.force 40 43 (.force 60 20 (.force 45 30 (.force 37 33 (.fork 5 10 53))))))),
    (0xbffefbffed974000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))),
    (0x4000000000000000, .force 42 63 (.force 5 10 (.force 7 11 (.force 6 4 (.fork 9 12 13)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289011_1040012400100,
     True.intro⟩

public theorem win_20800b_1000012400004 : Winning 28 0x20800b 0x1000012400004 :=
  nodePacked 19 4 false
    [(0x3ff0, .force 51 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))),
    (0xbffefbffed974000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))),
    (0x4000000000000000, .force 42 63 (.force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28800b_1040012400004,
     True.intro⟩

public theorem win_20800b_1040002000104 : Winning 28 0x20800b 0x1040002000104 :=
  nodePacked 59 4 false
    [(0x402002004007ef0, .force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 51 55 (.force 27 39 (.fork 31 19 47))))))),
    (0xb3fcfbdff99f0000, .force 7 11 (.force 5 10 (.force 9 13 (.fork 6 4 12))))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20e208000_1040001041008,
     transportedSparse sym29 (by decide +kernel) (by decide +kernel) win_20e208000_1041001040008,
     True.intro⟩

public theorem win_20800b_1040002400004 : Winning 28 0x20800b 0x1040002400004 :=
  nodePacked 62 4 false
    [(0x1890, .force 5 10 (.force 61 41 (.force 60 63 (.force 45 30 (.fork 13 9 29))))),
    (0x400000004002460, .force 61 41 (.force 63 60 (.force 43 23 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))),
    (0x200, .force 41 61 (.force 11 7 (.force 26 56 (.force 31 16 (.force 63 47 (.force 43 23 (.force 59 27 (.force 55 51 (.force 4 38 (.force 12 8 (.force 46 29 (.fork 14 13 30)))))))))))),
    (0xb3fefbffe9974000, .force 7 11 (.force 5 10 (.force 6 4 (.fork 9 12 13))))]
    [8, 19, 28, 59] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244608000_1040001041008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244608000_1040000041048,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244608000_1040000041208,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_244608000_1041000041008,
     True.intro⟩

public theorem win_20800b_801040002000004 : Winning 28 0x20800b 0x801040002000004 :=
  nodePacked 8 4 false
    [(0x7670, .force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 63 43 (.force 31 47 (.fork 26 16 56))))))),
    (0xb7fefbfffd9f0880, .force 12 4 (.force 9 6 (.fork 5 10 13)))]
    [22, 62] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20810b_801040002400004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20810b_4801040002000004,
     True.intro⟩

public theorem win_20800b_4001040002000004 : Winning 28 0x20800b 0x4001040002000004 :=
  nodePacked 22 4 false
    [(0x87fef9fffd9f7ef0, .fork 41 60 61),
    (0x3000020000000000, .force 5 10 (.force 37 53 (.fork 7 11 52)))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100d_2008020004000802,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_60100d_2108020004000002,
     True.intro⟩

public theorem win_208019_7000100100 : Winning 28 0x208019 0x7000100100 :=
  nodePacked 39 1 false
    [(0xffffff0fffcf7006, .force 7 11 (.fork 5 6 10)),
    (0xee0, .force 63 42 (.force 47 31 (.fork 43 23 35)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_e000100100 : Winning 28 0x208019 0xe000100100 :=
  nodePacked 36 1 false
    [(0xffffff0fffcf7006, .force 5 10 (.fork 7 6 11)),
    (0xee0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.force 32 44 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000808880000 : Winning 28 0x208019 0x8000808880000 :=
  nodePacked 31 1 false
    [(0x7ff77bf777577fe6, .fork 63 42 47),
    (0x8000840000000000, .force 5 10 (.fork 7 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000880880000 : Winning 28 0x208019 0x8000880880000 :=
  nodePacked 27 1 false
    [(0xfff7fff777577306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 1 2 (.force 42 63 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000888080000 : Winning 28 0x208019 0x8000888080000 :=
  nodePacked 23 1 false
    [(0x7ff7f3f777577fe6, .fork 63 42 43),
    (0x80000c0000000000, .force 5 10 (.fork 7 6 11))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000000020101020 : Winning 28 0x208019 0x8000000020101020 :=
  nodePacked 46 1 false
    [(0x7111002104402886, .force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 35 19 (.force 44 41 (.fork 47 43 45))))))),
    (0xeee9dde5b8e4740, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 48 37 (.fork 16 31 32)))))),
    (0x220080010000, .force 2 1 (.force 38 55 (.force 34 42 (.force 18 50 (.force 33 48 (.force 51 17 (.fork 35 19 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000000020101400 : Winning 28 0x208019 0x8000000020101400 :=
  nodePacked 46 1 false
    [(0x40000000000028c6, .force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 35 19 (.force 44 41 (.fork 47 43 45))))))),
    (0x8c8044400400320, .force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x3737bbbbdf8f4000, .force 7 11 (.force 6 5 (.force 2 1 (.force 38 55 (.force 42 34 (.fork 22 54 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000400000101020 : Winning 28 0x208019 0x8000400000101020 :=
  nodePacked 29 1 false
    [(0x7f77bb3bd54d6746, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0x880, .force 38 55 (.force 1 2 (.force 17 25 (.force 41 61 (.force 51 34 (.fork 35 19 44)))))),
    (0x8804c40a820000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000400000101400 : Winning 28 0x208019 0x8000400000101400 :=
  nodePacked 29 1 false
    [(0x7f77bb3bd54d6066, .force 7 11 (.force 55 38 (.force 39 23 (.force 17 25 (.fork 51 27 34))))),
    (0xb80, .force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 16 18 (.fork 31 23 26)))))),
    (0x8804c40a820000, .force 1 2 (.force 7 11 (.force 61 41 (.force 13 45 (.fork 5 6 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000800080880000 : Winning 28 0x208019 0x8000800080880000 :=
  nodePacked 27 1 false
    [(0x7fff7fff77577306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 1 2 (.force 39 51 (.force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.fork 38 36 55)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000800088080000 : Winning 28 0x208019 0x8000800088080000 :=
  nodePacked 23 1 false
    [(0x7f7f7f3f77577766, .force 55 38 (.fork 7 11 39)),
    (0x8000c000000880, .force 1 2 (.force 22 20 (.fork 41 60 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208019_8000800088800000 : Winning 28 0x208019 0x8000800088800000 :=
  nodePacked 19 1 false
    [(0x7fff7fff77577306, .force 5 10 (.fork 7 6 11)),
    (0xce0, .force 12 8 (.force 51 35 (.fork 38 25 55)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208023_22000000418 : Winning 28 0x208023 0x22000000418 :=
  nodePacked 60 2 false
    [(0x4004, .force 40 20 (.force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.force 17 25 (.force 49 33 (.force 51 34 (.force 57 54 (.fork 61 13 53))))))))))),
    (0xbff10de9b9f19c0, .force 45 30 (.force 63 42 (.force 61 62 (.fork 13 9 29)))),
    (0x200, .force 45 30 (.force 40 20 (.force 63 42 (.force 61 62 (.force 29 13 (.force 47 31 (.fork 46 12 44))))))),
    (0x2000, .force 40 20 (.force 45 30 (.force 63 42 (.force 47 31 (.force 46 44 (.force 29 12 (.force 17 25 (.force 49 33 (.force 51 34 (.force 57 54 (.fork 61 53 62))))))))))),
    (0x4000d0104400000, .force 13 9 (.force 45 30 (.force 29 61 (.force 25 17 (.force 12 14 (.force 44 28 (.fork 46 47 63))))))),
    (0x60000000, .force 13 9 (.force 20 40 (.force 12 14 (.force 28 44 (.force 16 24 (.force 31 26 (.fork 63 42 47))))))),
    (0xe000c00000000000, .force 13 9 (.force 20 40 (.force 12 14 (.force 28 44 (.force 16 24 (.force 31 26 (.fork 30 29 45)))))))]
    [45] (by decide +kernel)
    ⟨transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_20024000c8_1000400080b000,
     True.intro⟩

public theorem win_208029_8000002001410 : Winning 28 0x208029 0x8000002001410 :=
  nodePacked 38 1 false
    [(0x7bd67b9ef0de6bc6, .force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63)))),
    (0x840184010d010000, .force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))),
    (0x20002000000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_8004000001410 : Winning 28 0x208029 0x8004000001410 :=
  nodePacked 25 1 false
    [(0x2200020000006246, .force 63 42 (.force 31 47 (.force 37 53 (.fork 26 16 48)))),
    (0xddf7fdbffddf0980, .force 1 2 (.force 9 13 (.fork 41 57 61)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_8004002000410 : Winning 28 0x208029 0x8004002000410 :=
  nodePacked 12 1 false
    [(0x6246, .force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26)))),
    (0xfff7ffbffddf0980, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_1000002010001400 : Winning 28 0x208029 0x1000002010001400 :=
  nodePacked 44 1 false
    [(0x2080024000004356, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 11 7 (.fork 27 51 59)))))),
    (0x800000880, .force 1 2 (.force 61 41 (.force 63 42 (.force 47 31 (.force 45 46 (.fork 13 9 29)))))),
    (0xcf7fed97efdf2000, .force 7 11 (.force 4 6 (.force 38 55 (.force 41 35 (.fork 1 2 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_1000102000001400 : Winning 28 0x208029 0x1000102000001400 :=
  nodePacked 28 1 false
    [(0x637f6006e35f6006, .force 63 42 (.force 7 11 (.force 23 43 (.force 55 39 (.fork 4 6 38))))),
    (0x35100000250, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xc8008880c800980, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 31 30 (.fork 63 42 47))))))),
    (0x8000840000000000, .force 2 1 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_1048000000000402 : Winning 28 0x208029 0x1048000000000402 :=
  nodePacked 57 2 false
    [(0x69967bde7bde7bd4, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))),
    (0x21002180010000, .force 7 11 (.force 63 42 (.force 23 43 (.force 55 39 (.fork 4 6 38))))),
    (0x8400840004000000, .force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 55 38 (.fork 23 20 39))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_1208000000000402 : Winning 28 0x208029 0x1208000000000402 :=
  nodePacked 54 2 false
    [(0x69967bde7bde7bd4, .force 63 42 (.force 31 47 (.force 26 16 (.fork 37 48 53)))),
    (0x8401840184010000, .force 7 11 (.force 6 4 (.force 37 53 (.fork 22 38 52)))),
    (0x20002000000000, .force 7 11 (.force 6 4 (.force 22 38 (.force 23 20 (.fork 63 42 43)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_2220000000000402 : Winning 28 0x208029 0x2220000000000402 :=
  nodePacked 49 2 false
    [(0x59dc70542a0a7bd4, .force 63 42 (.force 23 43 (.force 22 20 (.force 31 47 (.force 26 16 (.force 18 30 (.fork 48 33 37))))))),
    (0x8babd5d50000, .force 7 11 (.force 4 6 (.force 38 55 (.force 42 63 (.force 34 46 (.force 51 17 (.fork 12 8 25))))))),
    (0x8401040000000000, .force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 37 52 (.force 13 25 (.fork 12 8 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208029_8000002000100402 : Winning 28 0x208029 0x8000002000100402 :=
  nodePacked 51 2 false
    [(0x2005004, .force 7 11 (.force 39 27 (.force 55 23 (.fork 4 6 38)))),
    (0x80004000000bd0, .force 19 35 (.force 17 34 (.force 16 18 (.force 31 26 (.fork 27 23 39))))),
    (0x7f77ff9ffdcf2000, .force 7 11 (.force 4 6 (.force 38 55 (.fork 12 8 25))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_2481400 : Winning 28 0x208049 0x2481400 :=
  nodePacked 28 1 false
    [(0x3377f03fe1176002, .force 7 11 (.force 4 5 (.force 63 42 (.force 23 43 (.fork 55 38 39))))),
    (0x4000020008800004, .force 42 63 (.force 7 11 (.force 5 4 (.force 37 53 (.force 32 47 (.fork 48 16 26)))))),
    (0x8c80098000000330, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x880, .force 63 42 (.force 31 47 (.force 30 29 (.force 60 45 (.force 20 40 (.fork 16 24 26)))))),
    (0x4000000, .force 1 2 (.force 7 11 (.force 5 4 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))))),
    (0x40000000000, .force 7 11 (.force 5 4 (.force 37 53 (.force 26 48 (.force 31 16 (.force 30 29 (.force 45 60 (.force 41 33 (.fork 1 2 61)))))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289201_20012400408,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_289201_1000000012400408,
     True.intro⟩

public theorem win_208049_10481400 : Winning 28 0x208049 0x10481400 :=
  nodePacked 25 1 false
    [(0x2222000000002006, .force 7 11 (.force 4 5 (.force 55 38 (.force 23 39 (.fork 63 42 43))))),
    (0x2000000bb0, .force 1 2 (.force 17 29 (.force 33 49 (.force 34 51 (.force 48 18 (.fork 32 16 35)))))),
    (0xcdddefdfed974000, .force 7 11 (.force 5 4 (.force 37 53 (.force 13 49 (.fork 1 2 9)))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_812080408,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_609201_8000012080408,
     True.intro⟩

public theorem win_208049_12401400 : Winning 28 0x208049 0x12401400 :=
  nodePacked 19 1 false
    [(0x23f7639e61176ab2, .force 63 42 (.force 31 47 (.fork 23 27 43))),
    (0x4c00006104000104, .force 51 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))),
    (0x80008c0088800000, .force 51 35 (.force 17 34 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [44, 51, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288049_100012401400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288049_8000012401400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_288049_1000000012401400,
     True.intro⟩

public theorem win_208049_2002003020 : Winning 28 0x208049 0x2002003020 :=
  nodePacked 49 1 false
    [(0x77e5731775174414, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x88108c8088800b80, .force 1 2 (.force 17 33 (.force 51 34 (.force 41 61 (.force 35 19 (.force 38 44 (.fork 22 54 60))))))),
    (0x800480000, .force 1 2 (.force 33 17 (.force 48 18 (.force 16 32 (.force 26 31 (.force 41 61 (.fork 11 7 56)))))))]
    [1, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216200001_1000000470008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216200001_1001000000450008,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216200001_1020000450008,
     True.intro⟩

public theorem win_208049_4002001014 : Winning 28 0x208049 0x4002001014 :=
  nodePacked 51 1 false
    [(0x3777b33bf51f6722, .force 11 7 (.force 63 42 (.force 59 55 (.fork 27 39 43)))),
    (0x80088408800080, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xc800440000400800, .force 19 35 (.force 27 39 (.force 31 23 (.force 16 26 (.fork 17 18 34)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_4002401400 : Winning 28 0x208049 0x4002401400 :=
  nodePacked 51 1 false
    [(0x7ff7610775176bb6, .force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43)))),
    (0x80000c8008800000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x923880000000, .force 7 11 (.force 39 27 (.force 23 55 (.fork 63 42 43))))]
    [19] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_18004000021001,
     True.intro⟩

public theorem win_208049_4022021000 : Winning 28 0x208049 0x4022021000 :=
  nodePacked 51 1 false
    [(0x4426, .force 7 11 (.force 39 27 (.force 23 55 (.fork 63 42 43)))),
    (0x7ff7bfbfdddd2b90, .force 10 5 (.fork 2 1 14))]
    [46, 63] (by decide +kernel)
    ⟨moveForcesPacked 63 42 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym127 (by decide +kernel) (by decide +kernel) win_6002601002_1008120810000008),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_8024800081000,
     True.intro⟩

public theorem win_208049_6002001020 : Winning 28 0x208049 0x6002001020 :=
  nodePacked 51 1 false
    [(0x7775f31ff05f4716, .force 39 27 (.force 7 11 (.force 23 55 (.fork 63 42 43)))),
    (0x88800c0008800880, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x5000000, .force 11 7 (.force 63 42 (.force 59 55 (.fork 27 39 43))))]
    [13, 39, 49] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_800c000009080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_800400000b080,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_2002600018_8004008009080,
     True.intro⟩

public theorem win_208049_20200020012 : Winning 28 0x208049 0x20200020012 :=
  nodePacked 49 2 false
    [(0x7624, .force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 27 59 (.fork 39 35 51)))))),
    (0xfffdddddffdd0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [37, 45] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216200001_b000000120002,
     transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_216200001_e000000120002,
     True.intro⟩

public theorem win_208049_22200001400 : Winning 28 0x208049 0x22200001400 :=
  nodePacked 45 1 false
    [(0xc000040000400006, .force 7 11 (.force 4 5 (.force 60 30 (.force 55 38 (.force 39 23 (.force 51 27 (.force 54 57 (.force 52 53 (.fork 20 36 40))))))))),
    (0x2fff98dd9f0f6bb0, .force 42 63 (.force 60 30 (.force 20 40 (.force 22 23 (.fork 2 1 62))))),
    (0x1000410060900000, .force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 2 1 (.fork 42 62 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_24800000012 : Winning 28 0x208049 0x24800000012 :=
  nodePacked 44 2 false
    [(0x7624, .force 7 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))),
    (0xffffedb7ffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_40000d00004 : Winning 28 0x208049 0x40000d00004 :=
  nodePacked 62 1 false
    [(0xbffffbffff0f7302, .force 7 11 (.fork 5 4 10)),
    (0xc90, .force 12 9 (.force 14 13 (.force 46 30 (.force 29 63 (.force 25 17 (.force 38 51 (.force 26 50 (.force 24 27 (.fork 48 36 37))))))))),
    (0x20, .force 12 9 (.force 4 8 (.force 13 14 (.force 38 55 (.force 25 51 (.force 29 17 (.force 63 46 (.fork 61 45 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_124000000012 : Winning 28 0x208049 0x124000000012 :=
  nodePacked 35 2 false
    [(0x7624, .force 63 42 (.force 43 23 (.fork 47 31 39))),
    (0xffffedb7ffdf0980, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_222000001400 : Winning 28 0x208049 0x222000001400 :=
  nodePacked 33 1 false
    [(0xd001d010e0006, .force 7 11 (.force 4 5 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))),
    (0xfff2ddc0fed16bb0, .force 2 1 (.force 18 48 (.force 34 50 (.force 51 17 (.fork 35 19 32)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_1002000000222 : Winning 28 0x208049 0x1002000000222 :=
  nodePacked 13 2 false
    [(0x77e6735777175514, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0x10888888c80880, .force 42 63 (.force 12 14 (.force 8 4 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))),
    (0x8808040000000000, .force 12 14 (.force 4 8 (.force 38 55 (.force 22 54 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_1002001001020 : Winning 28 0x208049 0x1002001001020 :=
  nodePacked 36 1 false
    [(0x7000020100500006, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xffe71cefe0f6f90, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x8000000000800000, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 44 32 (.force 45 30 (.force 38 35 (.force 46 47 (.fork 42 34 43))))))))),
    (0x8c0000000000, .force 1 2 (.force 41 61 (.force 22 60 (.force 20 23 (.force 38 54 (.fork 4 52 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_1003000001020 : Winning 28 0x208049 0x1003000001020 :=
  nodePacked 24 1 false
    [(0x7000020100500006, .force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0xffe710efe0f6f90, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x80008c0000800000, .force 1 2 (.force 11 7 (.force 41 61 (.force 56 26 (.force 40 8 (.fork 60 20 22))))))]
    [38, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249201_1022200000028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_249201_1202200000028,
     True.intro⟩

public theorem win_208049_2002002001020 : Winning 28 0x208049 0x2002002001020 :=
  nodePacked 13 1 false
    [(0x7200620070000206, .force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))),
    (0xdf5999f0ddf4d90, .force 1 2 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62))))),
    (0x40080000000, .force 1 2 (.force 7 11 (.force 41 61 (.force 22 60 (.force 23 20 (.force 38 54 (.fork 55 4 39))))))),
    (0x8000000000000000, .force 1 2 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))))]
    [38, 51] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209281_10022000400028,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_209281_1010002000400028,
     True.intro⟩

public theorem win_208049_2020000020012 : Winning 28 0x208049 0x2020000020012 :=
  nodePacked 33 2 false
    [(0xfffcfddc7bd87fa4, .force 48 18 (.force 16 32 (.fork 26 31 37))),
    (0x1002184050000, .force 10 5 (.force 14 2 (.fork 12 9 13)))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_8000002001014 : Winning 28 0x208049 0x8000002001014 :=
  nodePacked 38 1 false
    [(0xedb7fcbffd0f6fa2, .force 22 54 (.force 20 23 (.fork 60 40 41))),
    (0x1240030000d00000, .force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_208049_8000002401400 : Winning 28 0x208049 0x8000002401400 :=
  nodePacked 38 1 false
    [(0x7777ffbfed976306, .force 4 55 (.fork 7 5 11)),
    (0x800000000008b0, .force 2 1 (.force 63 42 (.force 31 47 (.force 26 16 (.force 50 14 (.force 18 34 (.fork 48 33 37))))))),
    (0x8800000000000000, .force 7 11 (.fork 4 5 55))]
    [19, 28] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_1000004218200,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_2000401029_1000084208200,
     True.intro⟩

end TicTacToe.Qubic
