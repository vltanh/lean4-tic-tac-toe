module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank6

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_28019_400022201000 : Winning 28 0x28019 0x400022201000 :=
  nodePacked 63 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 31 47 (.force 23 43 (.force 51 34 (.fork 27 19 39))))]
    [38, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym153 (by decide +kernel) (by decide +kernel) win_5006604000_700200000b000),
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_200c604000_200400200b000,
     True.intro⟩

public theorem win_28019_2002002200400 : Winning 28 0x28019 0x2002002200400 :=
  nodePacked 13 1 false
    [(0xffddffdffddd0ac6, .fork 12 8 14),
    (0x5100, .force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))]
    [5, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a019_2002002200420,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_2a019_22002002200400,
     True.intro⟩

public theorem win_28019_8000022201000 : Winning 28 0x28019 0x8000022201000 :=
  nodePacked 38 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 6 10)),
    (0xce0, .force 1 2 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.force 35 44 (.fork 32 16 34)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001809_1222040008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001809_1001222000008000,
     True.intro⟩

public theorem win_28019_20000002200420 : Winning 28 0x28019 0x20000002200420 :=
  nodePacked 37 1 false
    [(0x2202000200004046, .force 48 26 (.force 16 32 (.force 19 18 (.fork 51 34 35)))),
    (0xdddcffddf9d93b80, .force 1 2 (.force 33 49 (.fork 48 18 26))),
    (0x1000004040000, .force 1 2 (.force 33 49 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_20002002200400 : Winning 28 0x28019 0x20002002200400 :=
  nodePacked 5 1 false
    [(0xffddffdffddd5306, .fork 7 6 11),
    (0x8c0, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49)))))]
    [13, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28039_20002002202400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_28039_22002002200400,
     True.intro⟩

public theorem win_28019_800000022200100 : Winning 28 0x28019 0x800000022200100 :=
  nodePacked 42 1 false
    [(0xf7fffbffdddd7006, .force 5 10 (.fork 7 6 11)),
    (0xee0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28019_8000000020201400 : Winning 28 0x28019 0x8000000020201400 :=
  nodePacked 46 1 false
    [(0x2000020200010006, .force 7 11 (.force 6 5 (.force 34 51 (.force 38 42 (.force 22 54 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 14 50 62))))))))),
    (0x5772bdb8ddd06be0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x40000, .force 1 2 (.force 11 7 (.force 33 49 (.force 34 51 (.force 35 32 (.force 38 42 (.force 41 44 (.force 37 45 (.fork 26 48 56))))))))),
    (0x888004102080000, .force 1 2 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 22 52 60))))))),
    (0x5000000000000, .force 11 7 (.force 51 34 (.force 35 19 (.force 39 27 (.force 47 43 (.force 45 44 (.force 60 30 (.force 41 22 (.force 37 33 (.force 36 38 (.fork 20 40 52)))))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001809_1000220000048040,
     True.intro⟩

public theorem win_28019_8000000020201800 : Winning 28 0x28019 0x8000000020201800 :=
  nodePacked 46 1 false
    [(0x4, .force 5 10 (.force 6 7 (.force 34 51 (.force 38 42 (.force 22 54 (.force 60 41 (.force 30 45 (.force 14 62 (.fork 26 18 50))))))))),
    (0x7ff0bff1dfd067e0, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48))))),
    (0x7000a000d0000, .force 2 1 (.force 10 5 (.force 14 6 (.force 34 51 (.force 62 30 (.fork 42 22 38)))))),
    (0x8000400000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 30 62 (.force 60 45 (.force 20 40 (.force 52 36 (.force 48 56 (.force 18 33 (.fork 16 19 32))))))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001809_1000220000008012,
     True.intro⟩

public theorem win_28019_8000000022201000 : Winning 28 0x28019 0x8000000022201000 :=
  nodePacked 46 1 false
    [(0x7ff7bfbfdddd6306, .force 7 11 (.fork 5 6 10)),
    (0x4000000ce0, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001809_1001222000008000,
     True.intro⟩

public theorem win_28109_4401802 : Winning 28 0x28109 0x4401802 :=
  nodePacked 21 2 false
    [(0x76ffb9ff999966f4, .force 25 29 (.fork 42 59 63)),
    (0x800400022000000, .force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 63 42 43))))),
    (0x8000040000000000, .force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.force 29 25 (.force 30 28 (.force 16 18 (.force 10 5 (.force 60 45 (.force 40 20 (.force 56 24 (.fork 48 32 52))))))))))))]
    [18, 30, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228109_4441802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228109_44401802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228109_20004401802,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_228109_100000004401802,
     True.intro⟩

public theorem win_28109_4401804 : Winning 28 0x28109 0x4401804 :=
  nodePacked 42 1 false
    [(0x76ffb9ff999966f2, .force 21 63 (.fork 25 29 59)),
    (0x200000, .force 51 34 (.force 19 35 (.force 27 39 (.force 59 25 (.force 63 55 (.fork 23 31 43)))))),
    (0x800400022000000, .force 63 21 (.force 31 47 (.force 51 34 (.force 27 39 (.fork 19 23 35))))),
    (0x8000000000000000, .force 5 10 (.force 25 59 (.force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 49 1 (.force 37 13 (.fork 21 29 53)))))))))]
    [18, 30, 41, 56] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401089_44400008014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401089_444000008014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401089_44000208014,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200401089_80044000008014,
     True.intro⟩

public theorem win_28109_4441800 : Winning 28 0x28109 0x4441800 :=
  nodePacked 30 1 false
    [(0x6412202000006662, .force 51 34 (.force 19 35 (.force 27 39 (.force 31 23 (.force 29 28 (.force 21 25 (.fork 63 42 47))))))),
    (0x4, .force 60 45 (.force 40 20 (.force 56 24 (.force 48 52 (.force 51 34 (.force 50 49 (.force 27 39 (.force 57 54 (.force 59 58 (.force 42 25 (.fork 63 21 55))))))))))),
    (0x8ae9c9d98b990010, .force 1 2 (.force 5 10 (.force 13 9 (.force 33 49 (.force 45 60 (.force 41 37 (.fork 61 21 29))))))),
    (0x80, .force 1 2 (.force 5 10 (.force 13 9 (.force 33 49 (.force 45 60 (.force 61 29 (.fork 41 21 37))))))),
    (0x4040220200000, .force 2 1 (.force 10 5 (.force 14 6 (.force 46 62 (.force 45 60 (.force 51 34 (.force 35 19 (.force 39 27 (.fork 47 43 44))))))))),
    (0x1000100010000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 42 59 63))))))),
    (0x400000000, .force 2 1 (.force 10 5 (.force 14 6 (.force 62 46 (.force 60 45 (.force 40 20 (.force 63 61 (.force 23 43 (.force 56 24 (.force 48 52 (.force 58 53 (.force 54 50 (.fork 57 51 59)))))))))))))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1805009_40000708004,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1805009_4000000000708004,
     True.intro⟩

public theorem win_28109_44401800 : Winning 28 0x28109 0x44401800 :=
  nodePacked 18 1 false
    [(0xc000400000006, .force 48 33 (.fork 16 19 32)),
    (0xfef3fdfbbbb966f0, .force 2 1 (.fork 34 50 51))]
    [41, 56] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61809_40022208100,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_61809_800000022208100,
     True.intro⟩

public theorem win_28109_204401800 : Winning 28 0x28109 0x204401800 :=
  nodePacked 41 1 false
    [(0x7800400020000006, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 42 40 (.fork 63 21 23)))))),
    (0x7ffb9fd999966f0, .force 1 2 (.force 21 61 (.force 42 63 (.fork 25 29 59)))),
    (0x8000000000200000, .force 1 2 (.force 5 10 (.force 9 13 (.force 25 57 (.force 42 59 (.force 43 40 (.force 51 34 (.force 35 19 (.fork 39 27 47))))))))),
    (0x2000000, .force 1 2 (.force 5 10 (.force 21 61 (.force 42 63 (.force 43 40 (.force 37 53 (.force 47 32 (.force 35 39 (.fork 51 19 34))))))))),
    (0x40000000000, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 38 44 (.force 23 63 (.force 55 7 (.force 21 4 (.fork 1 2 61)))))))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201089_44400028010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201089_444000028010,
     True.intro⟩

public theorem win_28109_20004401800 : Winning 28 0x28109 0x20004401800 :=
  nodePacked 56 1 false
    [(0x400e144c00000006, .force 40 24 (.force 60 20 (.force 48 52 (.force 16 32 (.fork 18 19 33))))),
    (0xbef0e9b1bbb066f0, .force 1 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x90000, .force 10 5 (.force 2 1 (.force 40 24 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 60 20 52))))))),
    (0x200000000, .force 51 34 (.force 27 39 (.force 40 24 (.force 60 20 (.force 57 54 (.force 59 58 (.force 42 25 (.fork 63 21 55))))))))]
    [18, 30, 48] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206420100_1000000248808,
     transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206420100_1000000248088,
     moveForcesPacked 24 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_206420102_3020000248008),
     True.intro⟩

public theorem win_28109_44000200210 : Winning 28 0x28109 0x44000200210 :=
  nodePacked 55 1 false
    [(0xff77bb3bf70d7466, .force 7 11 (.force 39 23 (.fork 51 27 34))),
    (0x408008d00880, .force 34 51 (.force 2 1 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x8000000000000, .force 7 11 (.force 1 2 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.fork 22 52 60)))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_242600080_1011000080040008,
     True.intro⟩

public theorem win_28109_80040000200210 : Winning 28 0x28109 0x80040000200210 :=
  nodePacked 38 1 false
    [(0x440006, .force 11 7 (.force 51 34 (.force 19 35 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))),
    (0xbf74fbb1ff907ce0, .force 1 2 (.force 33 49 (.force 18 48 (.force 51 34 (.fork 19 16 35))))),
    (0x8000000010000, .force 1 2 (.force 11 7 (.force 5 10 (.force 33 49 (.force 48 18 (.force 26 37 (.force 56 41 (.force 40 24 (.fork 60 20 52))))))))),
    (0x4003000a00080000, .force 2 1 (.force 34 51 (.force 50 18 (.force 14 26 (.fork 10 5 6))))),
    (0x400000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 25 12 (.force 22 28 (.fork 26 24 30)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28109_100000004401800 : Winning 28 0x28109 0x100000004401800 :=
  nodePacked 41 1 false
    [(0x200004006, .force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.force 42 40 (.fork 63 21 23)))))),
    (0xfef2fdb8b9b026f0, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0xd004502090000, .force 1 2 (.force 5 10 (.force 33 49 (.force 37 45 (.fork 21 53 61)))))]
    [18, 30] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201089_80044400008010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200201089_80444000008010,
     True.intro⟩

public theorem win_28109_8000040000001082 : Winning 28 0x28109 0x8000040000001082 :=
  nodePacked 25 2 false
    [(0xdf7a9b3cdb56004, .force 10 5 (.force 9 11 (.force 41 57 (.force 22 60 (.force 51 34 (.fork 19 28 35)))))),
    (0x7200120010000e70, .force 51 34 (.force 27 39 (.force 26 24 (.force 48 37 (.force 19 35 (.fork 16 18 32)))))),
    (0x8404c00080000, .force 29 21 (.force 10 5 (.force 9 11 (.force 41 57 (.force 60 22 (.force 45 30 (.force 13 61 (.fork 37 33 49)))))))),
    (0x400000, .force 29 21 (.force 51 34 (.force 19 35 (.force 16 18 (.force 27 39 (.force 26 24 (.fork 48 32 37)))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_509005_8000040000802018,
     True.intro⟩

public theorem win_28109_8000040000001084 : Winning 28 0x28109 0x8000040000001084 :=
  nodePacked 22 1 false
    [(0x7ff2bb909bb06e72, .force 51 34 (.force 19 35 (.force 18 16 (.force 26 30 (.fork 48 33 37))))),
    (0xc004d00090000, .force 10 5 (.force 11 9 (.force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x40000, .force 10 5 (.force 11 9 (.force 41 60 (.force 26 56 (.force 48 37 (.force 51 34 (.force 50 49 (.force 35 19 (.fork 38 14 44))))))))),
    (0x1002244000000, .force 10 5 (.force 9 11 (.force 41 60 (.force 25 57 (.force 51 34 (.fork 19 28 35))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241809_1000020040008012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241809_1000220000008012,
     True.intro⟩

public theorem win_28109_8000040020001080 : Winning 28 0x28109 0x8000040020001080 :=
  nodePacked 46 1 false
    [(0x23000300010002, .force 10 5 (.force 51 34 (.force 35 19 (.force 39 27 (.force 47 43 (.force 45 44 (.force 60 30 (.force 41 22 (.force 40 20 (.force 57 54 (.fork 9 11 25))))))))))),
    (0x40004, .force 10 5 (.force 11 9 (.force 51 34 (.force 35 19 (.force 39 27 (.force 47 43 (.force 45 44 (.force 60 30 (.force 40 20 (.force 56 24 (.fork 41 22 26))))))))))),
    (0x7bd4bbe0def06e70, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x408001801080000, .force 1 2 (.force 10 5 (.force 11 9 (.force 33 49 (.force 48 18 (.force 26 37 (.force 41 56 (.force 21 61 (.fork 16 31 32)))))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001089_1000200000448100,
     True.intro⟩

public theorem win_28109_8000040200001080 : Winning 28 0x28109 0x8000040200001080 :=
  nodePacked 29 1 false
    [(0x400200004006006, .force 10 5 (.force 9 11 (.force 25 21 (.force 41 57 (.force 22 60 (.force 51 34 (.fork 19 28 35))))))),
    (0x1bffd9ddd99d0810, .force 1 2 (.force 5 10 (.force 13 9 (.force 61 45 (.fork 21 25 41))))),
    (0x660, .force 1 2 (.force 21 25 (.force 41 61 (.force 51 34 (.force 35 19 (.force 38 44 (.force 4 55 (.force 39 27 (.force 36 37 (.force 20 52 (.fork 22 23 60))))))))))),
    (0x20002200000, .force 1 2 (.force 5 10 (.force 13 9 (.force 45 61 (.force 60 30 (.force 40 20 (.force 56 24 (.force 48 52 (.force 16 32 (.force 19 18 (.fork 51 34 35))))))))))),
    (0x6000000000400000, .force 2 1 (.force 10 5 (.force 9 11 (.force 25 21 (.force 41 57 (.force 51 34 (.force 27 39 (.force 26 24 (.force 35 19 (.force 38 44 (.fork 14 6 50))))))))))),
    (0x2000000000, .force 1 2 (.force 5 10 (.force 13 9 (.force 21 25 (.fork 61 41 45)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28109_8000440000001080 : Winning 28 0x28109 0x8000440000001080 :=
  nodePacked 29 1 false
    [(0x6, .force 10 5 (.force 9 11 (.force 25 21 (.force 41 57 (.force 22 60 (.force 28 19 (.force 30 31 (.force 26 18 (.force 27 24 (.fork 51 34 39)))))))))),
    (0x7772bbb8ddf06e70, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x88d0003000d0000, .force 1 2 (.force 5 10 (.force 13 9 (.force 61 45 (.fork 21 25 41))))),
    (0x2000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))),
    (0x4000000000, .force 34 51 (.force 25 21 (.force 1 2 (.force 5 10 (.force 13 9 (.fork 49 33 37))))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_909005_80000d0000002008,
     True.intro⟩

public theorem win_28209_400022201000 : Winning 28 0x28209 0x400022201000 :=
  nodePacked 63 1 false
    [(0x7ff7bfbfdddd6056, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 51 34 (.force 43 23 (.force 35 19 (.fork 47 31 39))))]
    [38, 51] (by decide +kernel)
    ⟨moveForcesPacked 51 34 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_2006600082_1110020000008808),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004602010_400400200d000,
     True.intro⟩

public theorem win_28209_8000022201000 : Winning 28 0x28209 0x8000022201000 :=
  nodePacked 38 1 false
    [(0x7ff7bfbfdddd6056, .force 11 7 (.fork 10 5 8)),
    (0xda0, .force 1 2 (.force 33 49 (.force 48 18 (.force 37 26 (.force 41 45 (.force 35 44 (.fork 32 16 34)))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001029_1222040008000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204001029_1001222000008000,
     True.intro⟩

public theorem win_28209_8000000022201000 : Winning 28 0x28209 0x8000000022201000 :=
  nodePacked 46 1 false
    [(0x7ff7bfbfdddd6056, .force 11 7 (.fork 10 5 8)),
    (0x4000000da0, .force 51 34 (.force 1 2 (.force 33 49 (.force 19 35 (.fork 18 16 48)))))]
    [51] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_240001029_1001222000008000,
     True.intro⟩

public theorem win_28228_22200082 : Winning 28 0x28228 0x22200082 :=
  nodePacked 41 0 false
    [(0x401, .force 12 6 (.force 60 22 (.force 45 30 (.force 37 33 (.force 14 13 (.force 26 48 (.force 38 50 (.fork 44 28 35)))))))),
    (0xefb7edb3cd956914, .force 0 10 (.force 51 34 (.force 35 19 (.force 38 44 (.force 22 60 (.fork 6 12 54)))))),
    (0x48104c10080040, .force 22 60 (.force 10 0 (.force 11 8 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x1000, .force 60 22 (.force 45 30 (.force 37 33 (.force 26 48 (.force 11 56 (.fork 10 0 8)))))),
    (0x1000000000400000, .force 0 10 (.force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.force 43 63 (.force 11 59 (.force 16 18 (.force 42 40 (.force 26 56 (.fork 48 32 37)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28809_8000040000001082 : Winning 28 0x28809 0x8000040000001082 :=
  nodePacked 25 2 false
    [(0x6df7b9b0cdb56004, .force 51 34 (.force 10 5 (.force 9 8 (.force 19 35 (.force 41 57 (.fork 22 28 60)))))),
    (0x1200020010400770, .force 51 34 (.force 19 35 (.force 16 18 (.force 27 39 (.force 26 24 (.fork 21 29 31)))))),
    (0x8004d00080000, .force 10 5 (.force 9 8 (.force 41 57 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))),
    (0x400200000000, .force 29 21 (.force 10 5 (.force 9 8 (.force 41 57 (.force 22 60 (.force 28 19 (.force 26 56 (.fork 30 18 31))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_50d001_8000040000802018,
     True.intro⟩

public theorem win_28809_8000040000001084 : Winning 28 0x28809 0x8000040000001084 :=
  nodePacked 22 1 false
    [(0xeeea9dd8bb96772, .force 41 60 (.force 26 56 (.force 18 30 (.fork 48 33 37)))),
    (0x200040000, .force 41 60 (.force 26 56 (.force 48 37 (.force 51 34 (.force 50 49 (.force 35 19 (.fork 38 14 44))))))),
    (0x1002044000000, .force 10 5 (.force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.force 21 20 (.fork 25 28 29))))))),
    (0x7110120010000000, .force 51 34 (.force 19 35 (.force 18 16 (.force 26 30 (.fork 48 33 37)))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241109_1000020040008012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_241109_1000220000008012,
     True.intro⟩

public theorem win_28809_8000040020001080 : Winning 28 0x28809 0x8000040020001080 :=
  nodePacked 46 1 false
    [(0x23000200000006, .force 10 5 (.force 9 8 (.force 51 34 (.force 35 19 (.force 39 27 (.force 47 43 (.force 45 44 (.force 60 30 (.force 40 20 (.force 57 54 (.fork 41 22 25))))))))))),
    (0x7bd4bbe0def06770, .force 51 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x500050000, .force 1 2 (.force 5 10 (.force 13 9 (.force 49 33 (.force 37 25 (.force 21 53 (.force 41 61 (.fork 26 48 56)))))))),
    (0x408001801080000, .force 1 2 (.force 33 49 (.force 48 18 (.force 26 37 (.force 41 56 (.force 21 61 (.fork 16 31 32)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28809_8000040200001080 : Winning 28 0x28809 0x8000040200001080 :=
  nodePacked 29 1 false
    [(0x6000000000400006, .force 10 5 (.force 51 34 (.force 27 39 (.force 9 8 (.force 25 21 (.force 41 57 (.fork 26 24 56))))))),
    (0x1bffd9ddd99d0110, .force 5 10 (.force 1 2 (.force 13 9 (.force 61 45 (.fork 21 25 41))))),
    (0x400200000006660, .force 1 2 (.force 21 25 (.force 41 61 (.force 26 56 (.force 16 31 (.fork 48 32 37)))))),
    (0x200000, .force 5 10 (.force 1 2 (.force 13 9 (.force 45 61 (.force 60 30 (.force 40 20 (.force 51 34 (.force 27 39 (.force 57 54 (.force 59 43 (.force 56 58 (.force 26 41 (.fork 24 8 25))))))))))))),
    (0x2002000000, .force 1 2 (.force 51 34 (.force 5 10 (.force 13 9 (.force 61 45 (.force 41 21 (.force 26 56 (.force 22 60 (.force 18 30 (.fork 19 16 35)))))))))),
    (0x4000000, .force 10 5 (.force 9 8 (.force 25 21 (.force 41 57 (.force 22 60 (.force 51 34 (.fork 19 28 35))))))),
    (0x20000000000, .force 5 10 (.force 1 2 (.force 13 9 (.force 25 21 (.force 37 49 (.force 26 48 (.force 51 34 (.fork 27 24 39))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_28809_8000440000001080 : Winning 28 0x28809 0x8000440000001080 :=
  nodePacked 29 1 false
    [(0x4000000006, .force 34 51 (.force 25 21 (.force 10 5 (.force 9 8 (.force 41 57 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))))))),
    (0x7772bbb8ddf06770, .force 2 1 (.force 34 51 (.force 18 50 (.force 48 33 (.fork 16 19 32))))),
    (0x88d0003000d0000, .force 5 10 (.force 1 2 (.force 13 9 (.force 61 45 (.fork 21 25 41))))),
    (0x2000000, .force 1 2 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35)))))]
    [34] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_90b008_10000b0000004001,
     True.intro⟩

public theorem win_2900a_8000402002001 : Winning 28 0x2900a 0x8000402002001 :=
  nodePacked 37 2 false
    [(0xfff4ffd9f9f94ff4, .force 33 49 (.fork 48 18 26)),
    (0x3000204040000, .force 7 11 (.force 6 9 (.force 5 4 (.force 21 53 (.force 22 52 (.fork 41 60 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_2000200400022 : Winning 28 0x2900c 0x2000200400022 :=
  nodePacked 51 0 false
    [(0x4000c000d0001, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 29 (.force 11 7 (.force 41 56 (.fork 9 6 57))))))),
    (0xfff1fff0ffb00fd0, .force 13 14 (.force 19 35 (.force 18 16 (.fork 34 0 50)))),
    (0x100006000, .force 9 6 (.force 19 35 (.force 34 0 (.fork 18 16 50))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_2000200400042 : Winning 28 0x2900c 0x2000200400042 :=
  nodePacked 63 0 false
    [(0x7735773d77356731, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x888088008880880, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x800080000000, .force 23 43 (.force 29 46 (.force 25 21 (.force 7 11 (.force 39 55 (.fork 51 27 38))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002644000_4008400040080008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002644000_4000400840080008,
     True.intro⟩

public theorem win_2900c_2000200400402 : Winning 28 0x2900c 0x2000200400402 :=
  nodePacked 51 0 false
    [(0x4000400040001, .force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 31 35))))),
    (0xfff1fff1ffb06bf0, .force 19 35 (.force 34 0 (.fork 18 16 50))),
    (0x800090000, .force 14 13 (.force 34 0 (.force 50 18 (.fork 38 25 26))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_2000200404002 : Winning 28 0x2900c 0x2000200404002 :=
  nodePacked 51 0 false
    [(0x4000c000d0001, .force 27 39 (.force 25 38 (.force 26 24 (.force 21 29 (.force 11 7 (.force 41 56 (.fork 9 6 57))))))),
    (0xfff1fff1ffb02ff0, .force 19 35 (.force 34 0 (.fork 18 16 50)))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8000400400041 : Winning 28 0x2900c 0x8000400400041 :=
  nodePacked 63 1 false
    [(0xfb70fbb1fbd0fb2, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x7000000040006000, .force 31 47 (.force 23 43 (.force 19 27 (.force 29 46 (.force 21 25 (.fork 16 18 26)))))),
    (0x400020000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 16 18 (.force 26 21 (.force 11 7 (.force 13 14 (.force 41 56 (.force 37 48 (.force 49 25 (.fork 33 1 45))))))))))),
    (0x900080000000, .force 23 43 (.force 29 46 (.force 25 21 (.force 11 7 (.force 13 14 (.force 45 61 (.force 37 49 (.force 41 33 (.fork 26 48 56))))))))),
    (0x200000000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 13 14 (.force 48 33 (.force 37 26 (.force 25 49 (.fork 29 21 46)))))))))]
    [38, 54] (by decide +kernel)
    ⟨transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002644000_c004004080008,
     transportedSparse sym93 (by decide +kernel) (by decide +kernel) win_2002644000_4004804080008,
     True.intro⟩

public theorem win_2900c_8000400400201 : Winning 28 0x2900c 0x8000400400201 :=
  nodePacked 63 1 false
    [(0x7000000040006022, .force 31 47 (.force 23 43 (.force 19 27 (.force 29 46 (.force 21 25 (.fork 16 18 26)))))),
    (0xff70ffb1fbd0dd0, .force 14 13 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x700020000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 14 13 (.force 10 6 (.force 48 33 (.force 58 53 (.fork 26 37 42))))))))),
    (0x800080000000, .force 23 43 (.force 29 46 (.force 25 21 (.force 11 7 (.force 13 14 (.force 45 61 (.force 37 49 (.force 41 33 (.fork 26 48 56)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8000400402001 : Winning 28 0x2900c 0x8000400402001 :=
  nodePacked 63 1 false
    [(0x77f70333111047f2, .force 31 47 (.force 23 43 (.force 19 27 (.force 16 18 (.force 29 46 (.fork 21 25 26)))))),
    (0x800000000000800, .force 31 47 (.force 23 43 (.force 29 46 (.force 21 25 (.force 16 26 (.fork 19 18 27)))))),
    (0xcc80ead0000, .force 6 9 (.force 14 10 (.force 11 7 (.force 46 29 (.force 30 62 (.force 47 31 (.fork 45 44 60))))))),
    (0x400020000000, .force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 6 9 (.force 10 14 (.force 48 33 (.force 26 37 (.fork 58 42 53))))))))),
    (0xb00040000000, .force 29 46 (.force 11 7 (.force 9 6 (.force 8 10 (.force 43 23 (.force 59 27 (.fork 25 21 42))))))),
    (0x80000000, .force 23 43 (.force 29 46 (.force 21 25 (.force 6 9 (.force 7 11 (.force 55 39 (.fork 4 5 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8000400404001 : Winning 28 0x2900c 0x8000400404001 :=
  nodePacked 48 1 false
    [(0xeea6ec8afaad2002, .force 9 6 (.force 11 7 (.force 8 10 (.force 24 36 (.force 56 40 (.fork 26 37 41)))))),
    (0x1150110000100770, .force 18 33 (.force 16 19 (.force 24 36 (.force 26 37 (.force 7 11 (.force 21 31 (.fork 25 27 29))))))),
    (0x4000000880, .force 18 33 (.force 16 19 (.force 24 36 (.force 28 20 (.force 60 44 (.force 30 45 (.force 31 29 (.fork 26 21 37)))))))),
    (0x1001000000, .force 18 33 (.force 16 19 (.force 26 37 (.force 21 31 (.force 25 29 (.force 9 6 (.force 41 57 (.fork 11 7 56)))))))),
    (0x20004000000, .force 18 33 (.force 16 19 (.force 24 36 (.force 28 20 (.force 9 6 (.force 11 7 (.force 8 10 (.force 60 44 (.fork 56 40 52))))))))),
    (0x2100000000, .force 7 11 (.force 6 9 (.force 4 5 (.force 36 24 (.force 52 20 (.force 60 56 (.force 28 44 (.force 30 45 (.force 29 31 (.force 21 25 (.force 55 38 (.force 23 39 (.fork 63 43 46)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8004400000041 : Winning 28 0x2900c 0x8004400000041 :=
  nodePacked 22 1 false
    [(0xff799bb0f9d0fb2, .force 14 13 (.force 62 42 (.force 46 30 (.force 63 29 (.fork 60 41 61))))),
    (0x400000006000, .force 42 62 (.force 7 11 (.force 37 52 (.force 26 48 (.force 30 18 (.fork 60 41 45)))))),
    (0xf0002200f0200000, .force 7 11 (.force 13 14 (.force 37 52 (.force 49 25 (.force 33 1 (.fork 48 18 26))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249003_1022200000028,
     True.intro⟩

public theorem win_2900c_8004400000201 : Winning 28 0x2900c 0x8004400000201 :=
  nodePacked 46 1 false
    [(0x22, .force 13 14 (.force 11 7 (.force 29 63 (.force 45 61 (.force 44 47 (.fork 60 28 30)))))),
    (0xff70fbb1ffd0dd0, .force 63 29 (.force 14 13 (.force 30 62 (.force 47 31 (.fork 45 44 60))))),
    (0x4000000000006000, .force 11 7 (.force 63 29 (.force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))))))),
    (0x20000000, .force 7 11 (.force 14 13 (.force 10 6 (.force 62 30 (.force 22 42 (.force 37 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))))))),
    (0x40000000, .force 13 14 (.force 11 7 (.force 29 63 (.force 45 61 (.force 44 47 (.force 60 28 (.force 41 22 (.force 26 56 (.fork 37 33 48))))))))),
    (0x8000800080000000, .force 14 13 (.force 7 11 (.force 30 62 (.force 60 45 (.force 22 41 (.force 26 18 (.fork 37 48 52))))))),
    (0x3000300000000000, .force 14 13 (.force 7 11 (.force 29 63 (.force 21 25 (.force 62 30 (.force 22 42 (.force 37 52 (.force 5 53 (.fork 6 4 10)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8004400002001 : Winning 28 0x2900c 0x8004400002001 :=
  nodePacked 42 1 false
    [(0x404220044044662, .force 7 11 (.force 22 62 (.force 37 52 (.force 47 32 (.force 63 31 (.force 23 43 (.force 39 55 (.force 21 20 (.fork 29 25 46))))))))),
    (0xabb3d9bbbbb90990, .force 6 9 (.force 10 14 (.force 26 58 (.force 22 62 (.force 30 18 (.fork 60 41 45)))))),
    (0x5040000000400000, .force 6 9 (.force 10 14 (.force 26 58 (.force 48 37 (.force 18 33 (.force 16 19 (.force 21 31 (.force 25 29 (.fork 24 27 36)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_8004400004001 : Winning 28 0x2900c 0x8004400004001 :=
  nodePacked 26 1 false
    [(0xaab3b9bbbbbd2002, .force 11 7 (.force 9 6 (.force 10 8 (.force 42 58 (.force 22 62 (.fork 41 56 60)))))),
    (0x5544000000400ff0, .force 48 37 (.force 18 33 (.force 16 19 (.force 21 31 (.force 25 29 (.fork 24 27 36)))))),
    (0x40000000, .force 37 48 (.force 11 7 (.force 41 56 (.force 33 45 (.force 49 1 (.force 25 13 (.fork 9 6 57))))))),
    (0x20000000000, .force 11 7 (.force 9 6 (.force 10 8 (.force 42 58 (.force 22 62 (.force 48 37 (.fork 18 30 33)))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1408019_1007000001080,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1408019_100b000001080,
     True.intro⟩

public theorem win_2900c_8044400000001 : Winning 28 0x2900c 0x8044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd09b2, .force 14 13 (.fork 6 9 10)),
    (0x200640, .force 63 29 (.force 47 31 (.force 45 44 (.force 30 60 (.fork 14 13 62))))),
    (0x6000, .force 11 7 (.force 9 6 (.force 63 29 (.force 31 47 (.force 23 43 (.force 19 27 (.force 16 18 (.force 26 21 (.force 41 56 (.force 25 57 (.fork 22 28 60)))))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_240003009_1001222000008000,
     True.intro⟩

public theorem win_2900c_8404400000001 : Winning 28 0x2900c 0x8404400000001 :=
  nodePacked 42 1 false
    [(0xfff7bbbbfffd09b2, .force 6 9 (.fork 14 10 13)),
    (0x2640, .force 7 11 (.force 22 62 (.force 41 60 (.force 37 52 (.force 48 26 (.fork 33 18 45)))))),
    (0x4000, .force 11 7 (.force 9 6 (.force 8 10 (.force 25 59 (.force 41 57 (.fork 22 60 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_4008000400000041 : Winning 28 0x2900c 0x4008000400000041 :=
  nodePacked 60 1 false
    [(0xaee6dddbbbb96732, .force 7 11 (.force 30 45 (.force 22 41 (.force 37 52 (.fork 26 18 48))))),
    (0x111022004440880, .force 13 14 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0x200040000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 7 11 (.force 37 52 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_4008000400000201 : Winning 28 0x2900c 0x4008000400000201 :=
  nodePacked 60 1 false
    [(0xff70ffb0ffd0df2, .force 13 14 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0xa000d000b0006000, .force 7 11 (.force 30 45 (.force 22 41 (.force 26 18 (.fork 37 48 52))))),
    (0x200040000000, .force 28 44 (.force 22 41 (.force 25 19 (.force 7 11 (.force 37 52 (.fork 13 14 49))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_4008000400002001 : Winning 28 0x2900c 0x4008000400002001 :=
  nodePacked 41 1 false
    [(0xaee69dd9bbbd0772, .force 60 22 (.force 11 7 (.force 45 30 (.force 26 56 (.fork 37 33 48))))),
    (0x111402204004880, .force 9 6 (.force 25 57 (.force 29 21 (.force 60 22 (.force 28 44 (.fork 30 31 45)))))),
    (0x200040400000, .force 11 7 (.force 9 6 (.force 25 57 (.force 26 56 (.force 24 27 (.fork 48 36 37)))))),
    (0x1000000000000000, .force 11 7 (.force 9 6 (.force 26 56 (.force 48 37 (.force 24 36 (.fork 25 27 57))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_2900c_4008000400004001 : Winning 28 0x2900c 0x4008000400004001 :=
  nodePacked 60 1 false
    [(0xafe6ddd9bbb92772, .force 30 45 (.force 22 41 (.force 26 18 (.force 7 11 (.fork 37 48 52))))),
    (0x11002204040880, .force 22 41 (.force 28 44 (.force 25 19 (.force 29 21 (.fork 30 31 45))))),
    (0x20000400000, .force 9 6 (.force 44 28 (.force 45 30 (.force 46 47 (.force 29 63 (.force 13 61 (.force 1 5 (.force 49 33 (.fork 25 21 37))))))))),
    (0x200000000000, .force 28 44 (.force 22 41 (.force 19 25 (.force 18 16 (.force 7 11 (.force 48 33 (.fork 37 26 52)))))))]
    [30] (by decide +kernel)
    ⟨transportedSparse sym18 (by decide +kernel) (by decide +kernel) win_200c600100_800048002800080,
     True.intro⟩

public theorem win_29011_9020000000108 : Winning 28 0x29011 0x9020000000108 :=
  nodePacked 60 1 false
    [(0x4ff00df50ff10ee6, .force 44 28 (.force 13 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0x2000000000006000, .force 28 44 (.force 30 45 (.force 29 31 (.force 21 25 (.fork 63 42 46))))),
    (0x900090000000, .force 13 14 (.force 45 30 (.force 29 61 (.force 21 25 (.fork 63 42 46))))),
    (0x600040000000, .force 5 10 (.force 20 40 (.force 52 36 (.force 7 6 (.force 37 22 (.force 21 53 (.force 25 29 (.fork 13 14 49)))))))),
    (0x8000000000000000, .force 5 10 (.force 20 40 (.force 13 14 (.force 45 30 (.force 29 61 (.force 21 25 (.force 53 37 (.force 52 36 (.fork 55 38 54)))))))))]
    [18, 19, 29, 33, 35, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_1044004104000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002e00004_44404101000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002e00004_44004101002,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002e00004_44004105000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002e00004_444004101000,
     transportedSparse sym146 (by decide +kernel) (by decide +kernel) win_2002e00004_44004101400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2002e00004_1444004100000,
     True.intro⟩

public theorem win_29018_8000400400021 : Winning 28 0x29018 0x8000400400021 :=
  nodePacked 21 1 false
    [(0x7777b33bc5156746, .force 7 11 (.force 29 25 (.force 63 46 (.force 23 43 (.fork 55 38 39))))),
    (0x88804c8018880880, .force 9 6 (.force 13 14 (.force 25 29 (.force 41 57 (.force 1 61 (.fork 49 33 37)))))),
    (0x2000000, .force 7 11 (.force 14 13 (.force 55 38 (.force 23 39 (.force 63 43 (.force 46 29 (.force 30 62 (.force 45 60 (.fork 47 31 44))))))))),
    (0x20000000, .force 14 13 (.force 38 55 (.force 26 50 (.force 16 31 (.force 48 37 (.fork 18 19 33)))))),
    (0x4000000000, .force 6 9 (.force 13 14 (.force 29 25 (.force 45 61 (.force 46 63 (.force 44 47 (.fork 60 28 30)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29018_8000400400041 : Winning 28 0x29018 0x8000400400041 :=
  nodePacked 38 1 false
    [(0xff60ff8bd0990f22, .force 14 13 (.force 26 50 (.force 48 37 (.force 24 36 (.force 25 27 (.fork 21 29 55)))))),
    (0x17003000006084, .force 21 55 (.force 29 25 (.force 63 46 (.force 23 43 (.force 31 47 (.force 16 26 (.fork 19 18 27))))))),
    (0x7040000, .force 7 11 (.force 13 14 (.force 55 21 (.force 23 39 (.force 63 43 (.force 29 46 (.force 45 61 (.force 30 60 (.fork 31 28 47))))))))),
    (0x80000028200000, .force 11 7 (.force 14 13 (.force 26 50 (.force 56 41 (.force 48 37 (.force 52 60 (.fork 36 20 24)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29018_8000400400201 : Winning 28 0x29018 0x8000400400201 :=
  nodePacked 37 1 false
    [(0x2010202140c0002, .force 7 11 (.force 5 6 (.force 21 53 (.force 25 29 (.fork 13 14 49))))),
    (0xfdf4fdd9e9b10de4, .force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26)))),
    (0x2000002006000, .force 7 11 (.force 5 6 (.force 21 53 (.force 38 55 (.force 36 39 (.fork 48 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29018_8004400000021 : Winning 28 0x29018 0x8004400000021 :=
  nodePacked 37 1 false
    [(0x6000202046002, .force 7 11 (.force 52 22 (.force 36 20 (.fork 48 24 26)))),
    (0xfff0bb99f9f90fc4, .force 13 14 (.force 49 25 (.force 33 1 (.fork 48 18 26)))),
    (0x4000000, .force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 49 1 (.fork 13 14 25)))))),
    (0x1000000000000, .force 13 14 (.force 49 25 (.force 33 1 (.force 41 45 (.force 6 9 (.force 7 11 (.fork 22 52 60)))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009801_1000004440208,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202009801_1000044040208,
     True.intro⟩

public theorem win_29018_8004400000041 : Winning 28 0x29018 0x8004400000041 :=
  nodePacked 22 1 false
    [(0xeee68993bbb96726, .force 60 41 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48))))),
    (0x111002804040880, .force 60 41 (.force 44 28 (.force 45 30 (.force 46 47 (.force 29 63 (.fork 13 14 61)))))),
    (0x1000320040000000, .force 7 11 (.force 13 14 (.force 37 52 (.force 49 25 (.force 33 1 (.fork 48 18 26))))))]
    [42, 46] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249081_1022200000028,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_249081_1202200000028,
     True.intro⟩

public theorem win_29018_8004400000201 : Winning 28 0x29018 0x8004400000201 :=
  nodePacked 46 1 false
    [(0x47730bbb8bdd0de6, .force 13 14 (.force 29 63 (.force 45 61 (.force 60 30 (.fork 44 28 47))))),
    (0x4100044006000, .force 7 11 (.force 5 6 (.force 29 63 (.force 21 25 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 1 49 61))))))))),
    (0x8880840010200000, .force 14 13 (.force 7 11 (.force 30 62 (.force 60 45 (.force 22 41 (.force 26 18 (.fork 37 48 52))))))),
    (0x200000000000, .force 14 13 (.force 11 7 (.force 30 62 (.force 29 63 (.force 31 28 (.force 21 25 (.force 26 16 (.force 22 18 (.fork 41 56 60))))))))),
    (0x3000000000000000, .force 11 7 (.force 63 29 (.force 31 47 (.force 23 43 (.force 19 27 (.force 18 16 (.force 48 33 (.force 26 37 (.force 22 30 (.force 20 21 (.fork 36 24 52)))))))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_240001809_1000220000048040,
     True.intro⟩

public theorem win_29018_8044400000001 : Winning 28 0x29018 0x8044400000001 :=
  nodePacked 46 1 false
    [(0x7ff7bbbbffdd6506, .force 7 11 (.fork 6 5 9)),
    (0x200ae0, .force 63 29 (.force 14 13 (.force 30 62 (.force 47 31 (.fork 45 44 60)))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_240001809_1001222000008000,
     True.intro⟩

public theorem win_29018_8404400000001 : Winning 28 0x29018 0x8404400000001 :=
  nodePacked 42 1 false
    [(0xfff7bbbbfffd6506, .force 7 11 (.fork 6 5 9)),
    (0x20, .force 11 7 (.force 9 6 (.force 8 10 (.force 25 59 (.force 41 57 (.force 40 43 (.fork 56 24 26))))))),
    (0x880, .force 9 6 (.force 13 14 (.force 1 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61)))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409801_1000044040408,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409801_1000044040028,
     True.intro⟩

public theorem win_29028_22200201 : Winning 28 0x29028 0x22200201 :=
  nodePacked 41 1 false
    [(0x6eeed9dc999c6556, .force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30))))),
    (0x110000000000880, .force 60 22 (.force 14 13 (.force 45 30 (.force 37 33 (.force 26 48 (.force 38 50 (.fork 44 28 35))))))),
    (0x1002200010000, .force 7 11 (.force 6 4 (.force 22 60 (.force 38 54 (.force 35 44 (.force 51 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))))),
    (0x1000000140400000, .force 11 7 (.force 14 13 (.force 26 56 (.force 38 50 (.force 35 44 (.force 19 51 (.force 18 16 (.fork 48 33 37)))))))),
    (0x200004000000, .force 7 11 (.force 6 4 (.force 13 14 (.force 22 60 (.force 37 52 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 39 27 36)))))))))]
    [42, 63] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209201_222000400028,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209201_1000222000000028,
     True.intro⟩

public theorem win_29028_40022200001 : Winning 28 0x29028 0x40022200001 :=
  nodePacked 63 1 false
    [(0x6242, .force 7 11 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))),
    (0x77fffbffdddd0c94, .force 13 14 (.fork 9 1 6))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002600802_1000220000008088,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002600802_1000020040008088,
     True.intro⟩

public theorem win_29028_8000000022200001 : Winning 28 0x29028 0x8000000022200001 :=
  nodePacked 42 1 false
    [(0x7ffffbffdddd6506, .force 7 11 (.fork 6 4 9)),
    (0x8d0, .force 13 14 (.force 1 9 (.force 33 49 (.force 48 18 (.force 37 26 (.force 32 47 (.force 34 35 (.force 38 46 (.fork 36 24 39)))))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200409201_1000222000000028,
     True.intro⟩

public theorem win_29048_8000400000211 : Winning 28 0x29048 0x8000400000211 :=
  nodePacked 60 1 false
    [(0x4ff70ffb0ffd0da6, .force 13 14 (.force 44 28 (.force 45 30 (.force 46 47 (.fork 29 61 63))))),
    (0xa000f000f0006000, .force 7 11 (.force 22 41 (.force 38 54 (.force 37 52 (.force 36 39 (.fork 48 24 26))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
