module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank7

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200209081_1000222000000108 : Winning 27 0x200209081 0x1000222000000108 :=
  nodePacked 22 1 false
    [(0xef7fdd0dff0f6006, .force 5 10 (.force 23 20 (.force 55 39 (.fork 4 6 38)))),
    (0x8000d000900810, .force 10 5 (.force 14 13 (.force 2 6 (.fork 42 62 63)))),
    (0x660, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000000031 : Winning 27 0x200209108 0x222000000031 :=
  nodePacked 25 1 false
    [(0x8088400420022202, .force 48 18 (.force 24 36 (.force 27 26 (.force 59 42 (.fork 11 7 43))))),
    (0x77779999dddd4c84, .force 6 9 (.force 42 59 (.force 29 17 (.force 46 63 (.fork 38 34 51))))),
    (0x800040000000040, .force 7 11 (.force 48 18 (.force 17 29 (.force 49 1 (.fork 51 38 50))))),
    (0x4000000000, .force 6 9 (.force 11 7 (.force 13 14 (.force 29 17 (.force 59 42 (.force 43 27 (.fork 63 23 46)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000000032 : Winning 27 0x200209108 0x222000000032 :=
  nodePacked 63 0 false
    [(0xa00000022024041, .force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))),
    (0x75ff99dddddd0c84, .force 6 9 (.force 13 14 (.force 42 0 (.force 25 59 (.fork 29 17 46))))),
    (0x440000000200, .force 13 14 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))),
    (0x2000, .force 9 6 (.force 7 11 (.force 29 46 (.force 25 17 (.fork 42 0 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000000034 : Winning 27 0x200209108 0x222000000034 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x77ff99dddddd4c80, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000000230 : Winning 27 0x200209108 0x222000000230 :=
  nodePacked 25 0 false
    [(0x8800440020020003, .force 13 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77ff99dddddd4c04, .force 29 17 (.force 42 59 (.fork 63 0 46))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [7, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_2220000002b0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_222000002230,
     True.intro⟩

public theorem win_200209108_222000000430 : Winning 27 0x200209108 0x222000000430 :=
  nodePacked 25 0 false
    [(0x8800d00020020001, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x76ff09ddd9dd6246, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x100040004000880, .force 6 9 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000000830 : Winning 27 0x200209108 0x222000000830 :=
  nodePacked 26 0 false
    [(0xfdbadd9db99b0485, .force 6 9 (.force 18 48 (.force 22 30 (.force 38 54 (.fork 14 13 50))))),
    (0x244004042406202, .force 31 16 (.force 63 47 (.force 42 0 (.force 58 10 (.fork 48 18 53))))),
    (0x1000000040000, .force 6 9 (.force 31 16 (.force 63 47 (.force 23 43 (.force 22 20 (.force 38 54 (.fork 14 13 50)))))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_204209108_222000000870,
     True.intro⟩

public theorem win_200209108_222000002030 : Winning 27 0x200209108 0x222000002030 :=
  nodePacked 25 0 false
    [(0x8800440000020001, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x2, .force 9 6 (.force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))),
    (0x77ff99dddddd4c04, .force 29 17 (.force 42 59 (.fork 63 0 46))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [7, 9, 29] (by decide +kernel)
    ⟨moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209148_2220000022b0),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_222000002230,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_222020002030,
     True.intro⟩

public theorem win_200209108_222000004030 : Winning 27 0x200209108 0x222000004030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77ff99dddddd0c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000010030 : Winning 27 0x200209108 0x222000010030 :=
  nodePacked 25 0 false
    [(0x8800440120000081, .force 6 9 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77fe99dcdddc6e06, .force 42 59 (.force 63 0 (.fork 29 17 46))),
    (0x1000000020040, .force 7 11 (.force 59 42 (.force 51 38 (.force 55 63 (.fork 39 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000020030 : Winning 27 0x200209108 0x222000020030 :=
  nodePacked 63 0 false
    [(0x41, .force 7 11 (.force 31 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))),
    (0x7efe09dc3b986606, .force 31 47 (.force 48 18 (.force 16 26 (.fork 0 32 42)))),
    (0x1019001c4450880, .force 6 9 (.force 42 0 (.force 25 59 (.force 46 29 (.fork 38 34 51))))),
    (0x440000000000, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000040030 : Winning 27 0x200209108 0x222000040030 :=
  nodePacked 63 0 false
    [(0x200440022022203, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x75ff99ddddd94c84, .force 6 9 (.force 42 0 (.force 25 59 (.fork 29 17 46)))),
    (0x800000000000040, .force 7 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000080030 : Winning 27 0x200209108 0x222000080030 :=
  nodePacked 25 0 false
    [(0x8800440020000081, .force 6 9 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77ff99ddddd56e06, .force 42 59 (.force 63 0 (.fork 29 17 46))),
    (0x20040, .force 7 11 (.force 59 42 (.force 51 38 (.force 55 63 (.fork 39 23 27)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222000100030 : Winning 27 0x200209108 0x222000100030 :=
  nodePacked 36 0 false
    [(0xfefeddcdfacb6647, .force 7 11 (.fork 48 18 24)),
    (0x100000004000880, .force 6 9 (.fork 48 18 24)),
    (0x40000, .force 24 48 (.force 40 56 (.force 32 44 (.force 35 34 (.force 51 19 (.force 27 39 (.fork 25 26 38)))))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120020900c_e000060022,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_120020900c_100e000020022,
     True.intro⟩

public theorem win_200209108_222000800030 : Winning 27 0x200209108 0x222000800030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77ff99dddd5d4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222001000030 : Winning 27 0x200209108 0x222001000030 :=
  nodePacked 25 0 false
    [(0x2002000020026647, .force 7 11 (.force 18 48 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35))))))),
    (0xdffddddddcdd0880, .force 6 9 (.force 17 29 (.force 1 49 (.force 2 0 (.fork 14 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222004000030 : Winning 27 0x200209108 0x222004000030 :=
  nodePacked 63 0 false
    [(0x200440022022203, .force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x74ff99ddd9dd4484, .force 6 9 (.force 42 0 (.force 25 59 (.fork 29 17 46)))),
    (0x900000000000000, .force 11 7 (.force 6 9 (.force 43 23 (.force 29 46 (.force 0 42 (.force 1 2 (.fork 17 25 49)))))))]
    [6, 11] (by decide +kernel)
    ⟨moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5004e08002_108000800010008d),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_5004608002_100000800010008d,
     True.intro⟩

public theorem win_200209108_222008000030 : Winning 27 0x200209108 0x222008000030 :=
  nodePacked 25 0 false
    [(0x8900dc0004000801, .force 48 18 (.force 17 29 (.force 49 1 (.fork 51 38 50)))),
    (0x76ff01ddd1dd6646, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x20020080, .force 6 9 (.force 13 14 (.force 38 51 (.force 22 54 (.force 23 20 (.force 42 59 (.fork 63 0 43)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222010000030 : Winning 27 0x200209108 0x222010000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77ff99ddcddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222020000030 : Winning 27 0x200209108 0x222020000030 :=
  nodePacked 25 0 false
    [(0x8882040400020085, .force 6 9 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x42, .force 7 11 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 59 42 63))))),
    (0x5775d999dddd4e00, .force 42 59 (.force 0 63 (.force 1 2 (.force 17 49 (.fork 51 34 38))))),
    (0x2008004000000000, .force 13 14 (.force 42 59 (.force 63 0 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 26 16 24)))))))]
    [13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_222020002030,
     True.intro⟩

public theorem win_200209108_222040000030 : Winning 27 0x200209108 0x222040000030 :=
  nodePacked 25 0 false
    [(0x8800440020020001, .force 38 51 (.force 48 18 (.force 24 36 (.force 26 27 (.fork 14 13 50))))),
    (0x2242, .force 7 11 (.force 42 59 (.force 63 0 (.fork 29 17 46)))),
    (0x77ff99dd9ddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222080000030 : Winning 27 0x200209108 0x222080000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77ff99dd5ddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222100000030 : Winning 27 0x200209108 0x222100000030 :=
  nodePacked 42 0 false
    [(0x8000400020022203, .force 25 59 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x77ff99dcdddd4c84, .force 6 9 (.force 25 59 (.force 29 17 (.fork 63 0 46)))),
    (0x800000002000040, .force 7 11 (.force 48 18 (.force 36 24 (.force 63 0 (.force 58 53 (.force 26 10 (.fork 31 16 47)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222400000030 : Winning 27 0x200209108 0x222400000030 :=
  nodePacked 25 0 false
    [(0x88004c0020020001, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x76f791d9d1dd6646, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x10800000c000880, .force 6 9 (.force 13 14 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 42 59 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_222800000030 : Winning 27 0x200209108 0x222800000030 :=
  nodePacked 38 0 false
    [(0x8808440420020081, .force 6 9 (.force 22 54 (.force 18 48 (.force 26 30 (.fork 14 13 50))))),
    (0x77f79991dddd6e06, .force 25 51 (.force 42 59 (.force 63 0 (.fork 46 29 34)))),
    (0x40, .force 7 11 (.force 25 51 (.force 42 59 (.force 63 0 (.fork 46 29 34)))))]
    [25] (by decide +kernel)
    ⟨moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200280504b_4000782224)),
     True.intro⟩

public theorem win_200209108_22a000000030 : Winning 27 0x200209108 0x22a000000030 :=
  nodePacked 38 0 false
    [(0x8808440420020081, .force 6 9 (.force 22 54 (.force 18 48 (.force 26 30 (.fork 14 13 50))))),
    (0x77f79919dddd6e06, .force 25 51 (.force 42 59 (.force 63 0 (.fork 46 29 34)))),
    (0x40, .force 7 11 (.force 25 51 (.force 42 59 (.force 63 0 (.fork 46 29 34)))))]
    [25] (by decide +kernel)
    ⟨moveForcesPacked 13 14 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2002805019_4000722120),
     True.intro⟩

public theorem win_200209108_232000000030 : Winning 27 0x200209108 0x232000000030 :=
  nodePacked 42 0 false
    [(0x8000400000000241, .force 7 11 (.force 18 48 (.force 25 59 (.force 51 38 (.force 13 14 (.force 17 29 (.fork 19 16 35))))))),
    (0x800000022022002, .force 63 0 (.force 31 47 (.force 26 16 (.force 10 58 (.fork 11 7 9))))),
    (0x77ff98dddddd4c84, .force 6 9 (.force 25 59 (.force 29 17 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_262000000030 : Winning 27 0x200209108 0x262000000030 :=
  nodePacked 47 0 false
    [(0x77f7401577576607, .force 63 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))),
    (0x40, .force 7 11 (.force 63 31 (.force 43 23 (.force 39 35 (.force 29 46 (.force 25 17 (.fork 51 27 38))))))),
    (0x808108808880880, .force 6 9 (.force 31 63 (.force 26 16 (.force 18 48 (.force 22 30 (.force 38 54 (.fork 14 13 50))))))),
    (0x4000000000, .force 11 7 (.force 6 9 (.force 13 14 (.force 63 31 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))))]
    [31, 40, 43, 63] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000815009_104702020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000815009_44702020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000815009_4742020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2000815009_1000004702020,
     True.intro⟩

public theorem win_200209108_2a2000000030 : Winning 27 0x200209108 0x2a2000000030 :=
  nodePacked 42 0 false
    [(0x8000400000000041, .force 7 11 (.force 48 18 (.force 24 36 (.force 25 59 (.force 27 26 (.force 56 40 (.fork 51 38 39))))))),
    (0x80000002a022a02, .force 48 18 (.force 63 0 (.force 31 47 (.force 58 53 (.fork 26 10 16))))),
    (0x77ff91ddd5dd4484, .force 6 9 (.force 25 59 (.force 29 17 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_322000000030 : Winning 27 0x200209108 0x322000000030 :=
  nodePacked 38 0 false
    [(0x8808040420020081, .force 6 9 (.force 22 54 (.force 18 48 (.force 26 30 (.fork 14 13 50))))),
    (0x77f70999dddd6e06, .force 25 51 (.force 42 59 (.force 63 0 (.fork 46 29 34)))),
    (0x40, .force 7 11 (.force 25 51 (.force 42 59 (.force 46 34 (.fork 29 17 63)))))]
    [25, 46, 47] (by decide +kernel)
    ⟨moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_200280504b_4010702224)),
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2002805009_11702020,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2002805009_10712020,
     True.intro⟩

public theorem win_200209108_622000000030 : Winning 27 0x200209108 0x622000000030 :=
  nodePacked 25 0 false
    [(0x2002000020026647, .force 7 11 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 59 42 63))))),
    (0xdffd0ddddddd0880, .force 6 9 (.force 17 29 (.force 1 49 (.force 2 0 (.fork 14 10 13)))))]
    [44, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_722000000030,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_202209108_e22000000030,
     True.intro⟩

public theorem win_200209108_1222000000030 : Winning 27 0x200209108 0x1222000000030 :=
  nodePacked 25 0 false
    [(0x20020041, .force 7 11 (.force 51 38 (.force 39 27 (.force 55 23 (.fork 59 42 63))))),
    (0x77fe99dddddd6e06, .force 29 17 (.force 42 59 (.fork 63 0 46))),
    (0x8800440000000080, .force 6 9 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_2222000000030 : Winning 27 0x200209108 0x2222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77fd99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_4222000000030 : Winning 27 0x200209108 0x4222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77fb99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_8222000000030 : Winning 27 0x200209108 0x8222000000030 :=
  nodePacked 63 0 false
    [(0x40000000001, .force 29 46 (.force 17 25 (.force 18 48 (.force 16 19 (.fork 31 26 47))))),
    (0xa00000422022202, .force 31 47 (.force 48 18 (.force 16 26 (.fork 0 32 42)))),
    (0x75f799d9dddd4c84, .force 6 9 (.force 42 0 (.force 25 59 (.fork 29 17 46)))),
    (0x40, .force 7 11 (.force 29 46 (.force 25 17 (.fork 42 0 59)))),
    (0x400000000000, .force 43 23 (.force 42 0 (.force 59 25 (.fork 11 7 27))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_10222000000030 : Winning 27 0x200209108 0x10222000000030 :=
  nodePacked 22 0 false
    [(0xec0add8db98b0c85, .force 6 9 (.force 18 48 (.force 26 30 (.force 38 54 (.fork 14 13 50))))),
    (0x2e4004002006242, .force 7 11 (.force 18 48 (.force 26 30 (.force 31 16 (.force 63 47 (.fork 23 20 43)))))),
    (0x101001044040000, .force 20 23 (.force 6 9 (.force 38 54 (.force 25 51 (.force 29 17 (.force 42 59 (.fork 46 34 63))))))),
    (0x1000000000000000, .force 6 9 (.force 20 23 (.force 38 54 (.force 48 18 (.force 24 36 (.force 28 16 (.fork 25 19 51)))))))]
    [20] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609108_10222000100030,
     True.intro⟩

public theorem win_200209108_20222000000030 : Winning 27 0x200209108 0x20222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77df99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_40222000000030 : Winning 27 0x200209108 0x40222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x77bf99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_80222000000030 : Winning 27 0x200209108 0x80222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x777f99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_100222000000030 : Winning 27 0x200209108 0x100222000000030 :=
  nodePacked 26 0 false
    [(0xecaadd9db99b0c85, .force 6 9 (.force 18 48 (.force 22 30 (.force 38 54 (.fork 14 13 50))))),
    (0x1255004042446242, .force 7 11 (.force 31 16 (.force 63 47 (.force 23 43 (.force 39 55 (.fork 27 19 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_200222000000030 : Winning 27 0x200209108 0x200222000000030 :=
  nodePacked 25 0 false
    [(0x8800d40020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x75ff09dddddd4c84, .force 6 9 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_400222000000030 : Winning 27 0x200209108 0x400222000000030 :=
  nodePacked 25 0 false
    [(0x8800d00020020001, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x72ff09ddd9dd6646, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x100040004000880, .force 6 9 (.force 17 29 (.force 1 49 (.force 0 2 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_800222000000030 : Winning 27 0x200209108 0x800222000000030 :=
  nodePacked 0 1 false
    [(0x76fe59dc3b9a6606, .force 48 18 (.force 16 32 (.force 31 26 (.fork 63 42 47)))),
    (0x40, .force 7 11 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38))))),
    (0x81018401c4450880, .force 6 9 (.force 1 2 (.force 17 49 (.force 25 29 (.fork 51 34 38)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_1000222000000030 : Winning 27 0x200209108 0x1000222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020022203, .force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39)))),
    (0x67ff99dddddd4c84, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46)))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_2000222000000030 : Winning 27 0x200209108 0x2000222000000030 :=
  nodePacked 25 0 false
    [(0x8800440020020001, .force 13 14 (.force 48 18 (.force 24 36 (.force 27 26 (.fork 51 38 39))))),
    (0x57ff99dddddd6e06, .force 29 17 (.force 42 59 (.fork 63 0 46))),
    (0x40, .force 7 11 (.force 29 17 (.force 63 46 (.fork 42 0 59)))),
    (0x80, .force 6 9 (.force 29 17 (.force 42 59 (.fork 63 0 46))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_4000222000000030 : Winning 27 0x200209108 0x4000222000000030 :=
  nodePacked 25 0 false
    [(0x2002000020026647, .force 7 11 (.force 18 48 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35))))))),
    (0x9ffddddddddd0880, .force 6 9 (.force 17 29 (.force 1 49 (.force 2 0 (.fork 14 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209108_8000222000000030 : Winning 27 0x200209108 0x8000222000000030 :=
  nodePacked 25 0 false
    [(0x2002000020026647, .force 7 11 (.force 18 48 (.force 51 38 (.force 39 27 (.force 23 55 (.force 22 20 (.fork 19 28 35))))))),
    (0x5ffddddddddd0880, .force 6 9 (.force 17 29 (.force 1 49 (.force 2 0 (.fork 14 10 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209201_222000400018 : Winning 27 0x200209201 0x222000400018 :=
  nodePacked 60 1 false
    [(0x6422, .force 28 44 (.force 20 40 (.force 16 24 (.force 31 26 (.fork 63 42 47))))),
    (0xefefddddff9f0944, .force 13 14 (.fork 5 1 10))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601802_1000220020008088,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601802_1000020060008088,
     True.intro⟩

public theorem win_200209201_222000400028 : Winning 27 0x200209201 0x222000400028 :=
  nodePacked 60 1 false
    [(0xeeeeccccea8f6406, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x50, .force 28 44 (.force 20 40 (.force 16 24 (.force 31 26 (.fork 63 42 47))))),
    (0x100, .force 13 14 (.force 40 20 (.force 44 28 (.force 63 42 (.force 31 47 (.force 32 36 (.fork 16 26 48))))))),
    (0x101111115100800, .force 8 4 (.force 42 63 (.force 25 59 (.force 17 29 (.fork 51 34 38)))))]
    [7, 52] (by decide +kernel)
    ⟨transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601802_100022000000a088,
     transportedSparse sym178 (by decide +kernel) (by decide +kernel) win_2002601802_100002004000a088,
     True.intro⟩

public theorem win_200209201_1000222000000018 : Winning 27 0x200209201 0x1000222000000018 :=
  nodePacked 22 1 false
    [(0x6422, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0xefffddddff9f09c4, .force 5 10 (.fork 13 1 14))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209201_1000222000000028 : Winning 27 0x200209201 0x1000222000000028 :=
  nodePacked 22 1 false
    [(0xefdd1ddd91f0002, .force 8 4 (.force 10 11 (.force 14 13 (.force 42 63 (.fork 2 6 62))))),
    (0x6102000004806dd4, .force 63 42 (.force 29 46 (.force 25 17 (.force 28 19 (.fork 31 30 47))))),
    (0x80022000000, .force 4 8 (.force 13 14 (.force 23 20 (.force 55 38 (.force 39 7 (.force 51 27 (.fork 63 42 59))))))),
    (0x40000000000, .force 4 8 (.force 14 13 (.force 20 23 (.force 36 52 (.force 38 55 (.force 26 50 (.force 16 31 (.fork 24 28 48)))))))),
    (0x8000000000000000, .force 4 8 (.force 14 13 (.force 38 55 (.force 50 26 (.force 51 25 (.force 49 48 (.fork 17 1 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209801_1000004440028 : Winning 27 0x200209801 0x1000004440028 :=
  nodePacked 30 1 false
    [(0x6ffe0bfd0b9b67d6, .force 60 45 (.force 28 44 (.force 29 31 (.fork 63 42 46)))),
    (0x8000d40090000000, .force 45 60 (.force 41 37 (.force 61 1 (.fork 13 14 29)))),
    (0x200020000000, .force 4 8 (.force 38 55 (.force 42 63 (.force 34 46 (.fork 51 17 25)))))]
    [60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_240209801_1001000004440028,
     True.intro⟩

public theorem win_200209801_1000044040028 : Winning 27 0x200209801 0x1000044040028 :=
  nodePacked 22 1 false
    [(0x3376bbbd999922c6, .force 63 42 (.force 4 8 (.force 29 46 (.force 38 55 (.fork 25 17 51))))),
    (0x4400040000004510, .force 20 23 (.force 60 40 (.force 28 44 (.force 25 19 (.force 17 29 (.fork 51 34 38)))))),
    (0x888404022020000, .force 8 4 (.force 10 9 (.force 42 63 (.force 2 62 (.fork 14 6 13))))),
    (0x8000000000000000, .force 4 8 (.force 13 14 (.force 38 55 (.force 51 25 (.force 54 6 (.force 60 57 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200209808_2220000000a1 : Winning 27 0x200209808 0x2220000000a1 :=
  nodePacked 22 1 false
    [(0x6777d45577076706, .force 23 20 (.force 43 63 (.force 27 59 (.force 19 31 (.fork 51 35 39))))),
    (0x9888098888980010, .force 6 9 (.force 18 48 (.force 26 30 (.force 38 54 (.fork 14 13 50)))))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200609808_2220000000e1,
     True.intro⟩

public theorem win_20020b001_222000004120 : Winning 27 0x20020b001 0x222000004120 :=
  nodePacked 51 1 false
    [(0xfff7dd99dddd0ede, .force 17 34 (.fork 25 29 38)),
    (0x420020000, .force 38 25 (.force 55 4 (.fork 63 42 59))),
    (0x4002000000, .force 17 34 (.force 1 49 (.force 3 2 (.force 18 48 (.fork 19 16 35)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200228009_1022004000804 : Winning 27 0x200228009 0x1022004000804 :=
  nodePacked 56 1 false
    [(0x7672b989d8d967e2, .force 25 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))),
    (0x884401023041010, .force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 51 27 34))))),
    (0x4400000000, .force 25 29 (.force 1 49 (.force 5 10 (.force 9 13 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x8000040000000000, .force 25 29 (.force 1 49 (.force 51 34 (.force 27 39 (.force 19 35 (.force 23 31 (.fork 22 20 28)))))))]
    [51] (by decide +kernel)
    ⟨moveForcesPacked 25 29 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 49 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_24022080d8_28004000421821)),
     True.intro⟩

public theorem win_200228009_1222004000800 : Winning 27 0x200228009 0x1222004000800 :=
  nodePacked 56 1 false
    [(0x2000000000006, .force 25 29 (.force 42 63 (.force 8 59 (.force 51 34 (.fork 12 4 38))))),
    (0xfefcddddfbdd77f0, .fork 1 2 49)]
    [] (by decide +kernel)
    True.intro

public theorem win_200281021_b000800040008 : Winning 27 0x200281021 0xb000800040008 :=
  nodePacked 50 1 false
    [(0x7770ffb5fbd300c6, .force 4 8 (.force 38 55 (.force 15 10 (.fork 14 13 26)))),
    (0x880004004000910, .force 37 53 (.force 15 10 (.force 13 14 (.force 41 45 (.fork 1 9 61))))),
    (0x800000000000e600, .force 4 8 (.force 7 6 (.force 55 38 (.force 23 39 (.force 27 31 (.force 22 20 (.fork 37 52 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200281021_d000800040008 : Winning 27 0x200281021 0xd000800040008 :=
  nodePacked 49 1 false
    [(0x20002, .force 37 53 (.force 13 25 (.fork 15 10 14))),
    (0x7ff0bbf1ddd1efd0, .force 17 1 (.force 29 25 (.fork 63 42 46))),
    (0x8000440022000000, .force 1 17 (.force 13 9 (.fork 15 10 14)))]
    [2, 34] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200602211_222222002000000,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_200602211_2202222002000000,
     True.intro⟩

public theorem win_20040100b_22400040084 : Winning 27 0x20040100b 0x22400040084 :=
  nodePacked 50 4 false
    [(0xfff0ed91e9b06f70, .force 49 17 (.force 51 48 (.force 19 35 (.fork 25 28 38)))),
    (0x20000000b8000, .force 4 8 (.force 6 9 (.force 38 54 (.force 21 55 (.force 23 20 (.fork 63 42 43)))))),
    (0x9104816000000, .force 49 17 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20040100b_62100000014 : Winning 27 0x20040100b 0x62100000014 :=
  nodePacked 47 5 false
    [(0xfdb57098fdbdcda0, .force 6 9 (.force 38 54 (.force 17 49 (.fork 51 25 34)))),
    (0x240004000000240, .force 18 48 (.force 17 49 (.force 19 16 (.fork 51 34 35)))),
    (0x2000400022000, .force 6 9 (.force 38 54 (.force 18 48 (.force 26 30 (.force 25 51 (.force 50 14 (.force 28 19 (.force 24 27 (.force 20 16 (.fork 60 40 44)))))))))),
    (0x8000000000000, .force 6 9 (.force 38 54 (.force 18 48 (.force 26 30 (.force 14 50 (.force 49 17 (.force 15 13 (.force 11 7 (.force 63 31 (.force 43 23 (.force 27 59 (.force 25 24 (.force 46 29 (.force 28 19 (.fork 44 45 60)))))))))))))))]
    [25, 40, 43] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2018008809_40006480082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2018008809_64c0082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2018008809_46480082,
     True.intro⟩

public theorem win_20040100b_72000000014 : Winning 27 0x20040100b 0x72000000014 :=
  nodePacked 43 5 false
    [(0xfdb57098fdbdcda0, .force 6 9 (.force 38 54 (.force 17 49 (.fork 51 25 34)))),
    (0x24a000002022240, .force 23 63 (.force 20 21 (.force 48 18 (.force 24 36 (.fork 16 28 32))))),
    (0x400000000, .force 18 48 (.force 17 49 (.force 19 16 (.force 25 28 (.fork 51 35 38))))),
    (0x4000000000, .force 18 48 (.force 17 49 (.force 19 16 (.force 25 28 (.fork 51 34 35)))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2048008809_64c0082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_2048008809_16440082,
     True.intro⟩

public theorem win_20040100b_e2000000014 : Winning 27 0x20040100b 0xe2000000014 :=
  nodePacked 40 5 false
    [(0xfffa60c8febaefe0, .force 48 18 (.force 36 24 (.fork 32 16 44))),
    (0x5101001050000, .force 9 6 (.force 20 60 (.force 17 49 (.force 21 23 (.force 25 29 (.force 19 28 (.fork 51 34 35))))))),
    (0x400000000, .force 9 6 (.force 20 60 (.force 17 49 (.force 21 23 (.force 25 29 (.force 19 28 (.fork 51 35 38)))))))]
    [32, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402001019_446100000102,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1402001019_c46000000102,
     True.intro⟩

public theorem win_20040100b_862000000014 : Winning 27 0x20040100b 0x862000000014 :=
  nodePacked 32 5 false
    [(0xfffe70dcffbaefe0, .fork 48 16 18),
    (0x1000000050000, .force 17 49 (.fork 34 35 51))]
    [40, 43] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30040100b_872000000014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_30040100b_8e2000000014,
     True.intro⟩

end TicTacToe.Qubic
