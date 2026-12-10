module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_200029_8000000000018002 : Winning 29 0x200029 0x8000000000018002 :=
  nodePacked 22 2 false
    [(0x6fff7cff7f0e7fd4, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))),
    (0x1000030000000000, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_44400120000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_444000120000,
     True.intro⟩

public theorem win_200029_8000000000018004 : Winning 29 0x200029 0x8000000000018004 :=
  nodePacked 22 1 false
    [(0x6fff7cff7f0e7fd2, .force 20 23 (.fork 60 40 41)),
    (0x900000, .force 37 53 (.force 7 52 (.force 4 6 (.force 12 8 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 55)))))))),
    (0x1000030000000000, .force 37 53 (.force 7 52 (.force 4 6 (.force 55 38 (.fork 23 20 39)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_44400820000,
     transportedSparse sym48 (by decide +kernel) (by decide +kernel) win_600019_444000820000,
     True.intro⟩

public theorem win_200029_800000000001a000 : Winning 29 0x200029 0x800000000001a000 :=
  nodePacked 12 1 false
    [(0x7fff7fff7fde4c06, .force 4 8 (.fork 6 7 9)),
    (0x3d0, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 40 20 (.force 42 43 (.force 47 32 (.fork 44 28 46)))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_8000000080018080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_201029_8000800000018080,
     True.intro⟩

public theorem win_200029_8000000008880000 : Winning 29 0x200029 0x8000000008880000 :=
  nodePacked 31 1 false
    [(0x7bdeffdf73567bd6, .force 15 10 (.force 37 53 (.fork 26 16 48))),
    (0x8400, .force 16 26 (.force 1 2 (.force 48 32 (.force 37 53 (.force 41 61 (.fork 33 18 45)))))),
    (0x421002004010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000020001040 : Winning 29 0x200029 0x8000000020001040 :=
  nodePacked 46 1 false
    [(0x7202220002002202, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 42 38 47))))))),
    (0x9dc9ddddddd8990, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x200024000, .force 37 53 (.force 2 1 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))),
    (0x421002000000000, .force 1 2 (.force 10 15 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.force 35 44 (.force 51 19 (.force 57 54 (.fork 9 13 25)))))))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_842000040004,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_10e008800_100842001000100),
     True.intro⟩

public theorem win_200029_8000000020001200 : Winning 29 0x200029 0x8000000020001200 :=
  nodePacked 46 1 false
    [(0x71002200000060c6, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 42 38 47))))))),
    (0xede9ddfdbdf0110, .force 15 10 (.force 11 7 (.force 1 2 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x8400, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 37 53 (.force 45 33 (.force 47 44 (.fork 42 32 43)))))))),
    (0x21002004000800, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000020011000 : Winning 29 0x200029 0x8000000020011000 :=
  nodePacked 46 1 false
    [(0x7202220202022006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x9dc9ddddddccdd0, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x421002000000200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000020801000 : Winning 29 0x200029 0x8000000020801000 :=
  nodePacked 46 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 48 26 (.force 33 18 (.fork 41 45 60))))))),
    (0x59d49d9ddd5dcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x222b022202022200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 42 22 (.force 38 34 (.fork 26 50 58))))))),
    (0x400204000000000, .force 15 10 (.force 11 7 (.force 1 2 (.force 13 9 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000080008100 : Winning 29 0x200029 0x8000000080008100 :=
  nodePacked 47 1 false
    [(0x2, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 35 34 (.force 39 43 (.force 38 36 (.fork 41 44 45)))))))),
    (0x2000020000000004, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29)))))))),
    (0xfdf70de7f8f7ed0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 37 32 53)))))),
    (0x50000d0100500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20002000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000080018000 : Winning 29 0x200029 0x8000000080018000 :=
  nodePacked 47 1 false
    [(0x2bde78de7f0e7fd0, .force 2 1 (.force 37 53 (.force 42 32 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x421052100d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x5000020000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 32 (.force 8 59 (.force 12 4 (.fork 51 34 38)))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_1000080010801,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_1000080010081,
     True.intro⟩

public theorem win_200029_8000000080808000 : Winning 29 0x200029 0x8000000080808000 :=
  nodePacked 47 1 false
    [(0x2000000022002202, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 35 34 (.force 39 43 (.force 38 36 (.fork 41 44 45)))))))),
    (0x220000000004, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29)))))))),
    (0x5bdc5ddf55555dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x423002000020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [19, 27] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_10000000d0001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_1000000070001,
     True.intro⟩

public theorem win_200029_8000000080880000 : Winning 29 0x200029 0x8000000080880000 :=
  nodePacked 27 1 false
    [(0x2b56, .force 37 53 (.force 15 10 (.force 51 39 (.force 17 34 (.force 25 29 (.fork 26 24 48)))))),
    (0x1480, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7fffffff77574000, .force 15 10 (.force 7 11 (.force 6 4 (.force 1 2 (.fork 9 12 13)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_614001_40004000444,
     True.intro⟩

public theorem win_200029_8000000088800000 : Winning 29 0x200029 0x8000000088800000 :=
  nodePacked 19 1 false
    [(0x800000007b56, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 17 33))))),
    (0x7fff7fff77570080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x400, .force 1 2 (.force 51 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_220089_8088008000800000,
     True.intro⟩

public theorem win_200029_8000000700000000 : Winning 29 0x200029 0x8000000700000000 :=
  nodePacked 35 1 false
    [(0x4000000047056, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x8e80, .force 1 2 (.force 51 19 (.force 41 61 (.force 38 44 (.force 12 25 (.fork 4 8 55)))))),
    (0x7ffbfff0ffdb0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000b00000000 : Winning 29 0x200029 0x8000000b00000000 :=
  nodePacked 34 1 false
    [(0x2a08600022023006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x55779df0ddddcdd0, .force 1 2 (.force 17 51 (.force 9 13 (.force 25 29 (.fork 41 57 61))))),
    (0x80020000000200, .force 37 53 (.force 15 10 (.force 48 26 (.force 11 7 (.force 2 1 (.force 50 18 (.fork 51 17 49)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000d00000000 : Winning 29 0x200029 0x8000000d00000000 :=
  nodePacked 33 1 false
    [(0x7fdeffd0fbdb7bd6, .force 15 10 (.force 37 53 (.fork 48 18 26))),
    (0x4048400, .force 37 53 (.force 41 45 (.fork 1 2 61))),
    (0x21002000000000, .force 1 2 (.force 17 49 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000000e00000000 : Winning 29 0x200029 0x8000000e00000000 :=
  nodePacked 32 1 false
    [(0x7fdeffd0fbde7bd6, .force 48 16 (.force 37 53 (.fork 15 10 26))),
    (0x8400, .force 1 2 (.force 16 48 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 37 47 53))))))),
    (0x21002004010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000002000000102 : Winning 29 0x200029 0x8000002000000102 :=
  nodePacked 51 2 false
    [(0x7ff7bb0bdddd6004, .force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 7 4 (.fork 15 10 11)))))),
    (0x445022001ad0, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.fork 15 10 39)))))),
    (0x8000008400, .force 17 34 (.force 25 29 (.force 19 35 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x400020000, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.force 22 20 (.force 41 60 (.force 26 56 (.fork 25 24 28)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000002000000104 : Winning 29 0x200029 0x8000002000000104 :=
  nodePacked 41 1 false
    [(0x6002200022003202, .force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))),
    (0x400000008890, .force 1 61 (.force 9 13 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34)))))),
    (0x40, .force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.force 60 22 (.force 40 20 (.force 10 15 (.force 42 43 (.force 26 58 (.force 24 27 (.force 31 16 (.force 28 30 (.force 12 44 (.force 48 36 (.fork 56 11 52))))))))))))))),
    (0x400, .force 1 61 (.force 9 13 (.force 25 57 (.force 6 12 (.force 4 7 (.force 38 55 (.fork 22 54 60))))))),
    (0xffd9ddfdddf4000, .force 1 61 (.force 9 13 (.force 15 10 (.force 6 12 (.fork 7 4 11))))),
    (0x1000000000000000, .force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 9 57 (.fork 1 13 61))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000002000800002 : Winning 29 0x200029 0x8000002000800002 :=
  nodePacked 51 2 false
    [(0x7ff7bb0bdd5dec04, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 7 9))))),
    (0x4d0000003d0, .force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22))))))),
    (0x400420021000, .force 35 19 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 41 44 (.force 60 22 (.force 54 57 (.force 40 20 (.force 43 42 (.fork 39 27 47))))))))))),
    (0x2000000, .force 34 17 (.force 35 19 (.force 33 32 (.force 18 48 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 50 2 (.force 14 26 (.fork 12 8 13)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000002020001000 : Winning 29 0x200029 0x8000002020001000 :=
  nodePacked 46 1 false
    [(0x5001000050500002, .force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 42 (.force 51 17 (.force 39 27 (.force 35 19 (.force 44 41 (.fork 47 43 45)))))))))),
    (0x2ffe18de0b0f2b90, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41))))))),
    (0x80018480c440, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.force 55 4 (.force 35 44 (.force 51 19 (.force 57 54 (.fork 9 13 25))))))))))),
    (0x270000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_842000041000,
     True.intro⟩

public theorem win_200029_8000004080008000 : Winning 29 0x200029 0x8000004080008000 :=
  nodePacked 47 1 false
    [(0x2, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.force 34 35 (.force 60 22 (.force 56 52 (.force 40 20 (.force 24 8 (.fork 36 12 44))))))))))),
    (0x4, .force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.force 41 45 (.force 34 35 (.force 17 51 (.fork 1 49 61)))))))),
    (0x2bde68967f0f7fd0, .force 2 1 (.force 37 53 (.force 42 32 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x4401050100d00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x1000120800000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 32 42 (.force 48 16 (.force 33 18 (.fork 49 17 25))))))),
    (0x2000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 60 20 22))))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 37 32 (.force 33 45 (.fork 49 17 25)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000008000800080 : Winning 29 0x200029 0x8000008000800080 :=
  nodePacked 55 1 false
    [(0x406, .force 38 4 (.force 53 37 (.force 54 52 (.force 22 6 (.force 60 41 (.force 51 57 (.force 19 35 (.fork 25 12 28)))))))),
    (0x4000007350, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x7f7fff3fff5f8800, .force 1 2 (.force 9 13 (.force 12 6 (.fork 4 8 38))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000010020001000 : Winning 29 0x200029 0x8000010020001000 :=
  nodePacked 46 1 false
    [(0x7202220202022006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x9dc9cddddddcdd0, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x421002000000200, .force 1 2 (.force 41 61 (.force 60 22 (.force 15 10 (.force 45 30 (.force 44 47 (.force 38 35 (.force 4 55 (.fork 7 6 11)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000040002000100 : Winning 29 0x200029 0x8000040002000100 :=
  nodePacked 59 1 false
    [(0x4002000000002006, .force 37 53 (.force 15 10 (.force 11 7 (.force 27 43 (.force 51 39 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 48 18 26))))))))),
    (0xded0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x33fdfbdff99f0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12))))),
    (0x2000400000, .force 2 1 (.force 15 10 (.force 11 7 (.force 27 43 (.force 51 39 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))))))),
    (0x400000004000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000080020001000 : Winning 29 0x200029 0x8000080020001000 :=
  nodePacked 46 1 false
    [(0x7202220202022006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x9dc95ddddddcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x421002000000200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000088800000000 : Winning 29 0x200029 0x8000088800000000 :=
  nodePacked 47 1 false
    [(0x7bde7356fbde7bd6, .force 15 10 (.force 37 53 (.force 48 26 (.fork 32 16 42)))),
    (0x8400, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x421042104010000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000b0000000000 : Winning 29 0x200029 0x80000b0000000000 :=
  nodePacked 42 1 false
    [(0x7ede70defbde73d6, .force 15 10 (.force 37 53 (.force 48 26 (.fork 32 16 47)))),
    (0x8c00, .force 2 1 (.force 22 62 (.force 23 20 (.force 37 53 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x121802104010000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_80000d0000000000 : Winning 29 0x200029 0x80000d0000000000 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 37 53 (.force 33 45 (.force 48 18 (.fork 15 10 26)))),
    (0x5ffff0ffffdfffd0, .fork 1 2 61)]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400000001040 : Winning 29 0x200029 0x8000400000001040 :=
  nodePacked 29 1 false
    [(0x2000200000002002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x5fff9dffdfdf8990, .force 1 2 (.force 13 9 (.fork 61 41 45))),
    (0x200, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 41))))),
    (0x20000004400, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400000001100 : Winning 29 0x200029 0x8000400000001100 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 17 25 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 19 33))))))),
    (0x5fff9dffdfdfccd0, .force 1 2 (.force 61 41 (.fork 13 9 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400000001200 : Winning 29 0x200029 0x8000400000001200 :=
  nodePacked 29 1 false
    [(0x2002b20000002006, .force 15 10 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25)))))),
    (0x5fdd0ddfddddcdd0, .force 1 2 (.force 25 17 (.force 61 41 (.force 13 45 (.fork 37 49 53))))),
    (0x20002002020000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 30 28 (.fork 22 18 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400000011000 : Winning 29 0x200029 0x8000400000011000 :=
  nodePacked 29 1 false
    [(0x2000200000002002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 9 41))))),
    (0x5fff9dffdfdecdd0, .force 1 2 (.force 13 9 (.fork 61 41 45))),
    (0x200, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 41))))),
    (0x20000000000, .force 25 17 (.force 37 53 (.force 13 49 (.force 61 45 (.fork 1 2 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400000801000 : Winning 29 0x200029 0x8000400000801000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25))))))),
    (0x5fff9dffdf5fcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400020000100 : Winning 29 0x200029 0x8000400020000100 :=
  nodePacked 12 1 false
    [(0x2246, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 24 36 (.force 20 28 (.force 22 23 (.fork 60 40 41))))))))),
    (0x7fffbfffdfdfcc90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400020000200 : Winning 29 0x200029 0x8000400020000200 :=
  nodePacked 12 1 false
    [(0x7fffbfffdfdf6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x8dd0, .force 1 2 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 40 20 (.force 44 28 (.force 36 32 (.fork 38 35 39)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000400020800000 : Winning 29 0x200029 0x8000400020800000 :=
  nodePacked 12 1 false
    [(0x2246, .force 4 8 (.force 15 10 (.force 11 7 (.force 37 53 (.force 38 55 (.force 39 36 (.fork 51 25 27))))))),
    (0x7fffbfffdf5fcd90, .force 1 2 (.fork 9 6 13))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000410000001000 : Winning 29 0x200029 0x8000410000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 17 25 (.force 37 53 (.force 48 26 (.force 18 33 (.fork 16 19 32))))))),
    (0x5fff9cffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000480000001000 : Winning 29 0x200029 0x8000480000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 17 25 (.force 37 53 (.force 48 26 (.force 16 32 (.fork 18 19 33))))))),
    (0x5fff95ffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000800000008100 : Winning 29 0x200029 0x8000800000008100 :=
  nodePacked 31 1 false
    [(0x6, .force 16 26 (.force 48 32 (.force 37 53 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))),
    (0x7ff27bd07bd07ed0, .force 16 26 (.force 2 1 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0x1002304050000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0xc040c000a0000, .force 16 26 (.force 1 2 (.force 48 32 (.force 37 53 (.force 41 61 (.fork 33 18 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000800000018000 : Winning 29 0x200029 0x8000800000018000 :=
  nodePacked 31 1 false
    [(0x5bdc5ddf5ddc5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000200, .force 1 2 (.force 37 53 (.force 41 61 (.force 60 22 (.force 20 40 (.force 33 45 (.force 48 18 (.force 52 56 (.force 4 36 (.force 7 6 (.force 38 55 (.force 44 35 (.fork 12 8 28))))))))))))),
    (0x423002000020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000220020000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 19 35 (.force 23 27 (.force 20 22 (.force 36 52 (.fork 37 39 53)))))))))))]
    [1, 2, 13] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_400040004100020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_400040004800020,
     transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_400040005000020,
     True.intro⟩

public theorem win_200029_8000800000808000 : Winning 29 0x200029 0x8000800000808000 :=
  nodePacked 31 1 false
    [(0x6, .force 37 53 (.force 16 26 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))),
    (0x5bdc5ddf5d5d5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2422220022002200, .force 2 1 (.force 16 26 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0x1002000020000, .force 26 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8000808800000000 : Winning 29 0x200029 0x8000808800000000 :=
  nodePacked 43 1 false
    [(0x6, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfff70777f8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.fork 40 20 42)))),
    (0x7000070080500000, .force 15 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_204008408_1000d00000001,
     True.intro⟩

public theorem win_200029_8000880800000000 : Winning 29 0x200029 0x8000880800000000 :=
  nodePacked 39 1 false
    [(0x777f7737f75f7006, .force 15 10 (.force 7 11 (.force 55 23 (.fork 4 6 38)))),
    (0x880004008800fd0, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_602088_2000222020000000,
     True.intro⟩

public theorem win_200029_8001000000000102 : Winning 29 0x200029 0x8001000000000102 :=
  nodePacked 51 2 false
    [(0x6bd6bcf00d05eed4, .force 17 34 (.force 19 35 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x1000430032101000, .force 17 34 (.force 19 35 (.force 16 18 (.force 31 26 (.force 27 23 (.fork 15 10 39)))))),
    (0x400020000, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.force 22 20 (.force 25 28 (.force 41 60 (.fork 26 24 56))))))))),
    (0x400000bc0c80000, .force 53 37 (.force 17 34 (.force 25 29 (.force 12 38 (.force 6 9 (.force 7 4 (.fork 15 10 11)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000120001002,
     True.intro⟩

public theorem win_200029_8001000000000104 : Winning 29 0x200029 0x8001000000000104 :=
  nodePacked 41 1 false
    [(0x2bced9ddbb9b3212, .force 60 22 (.force 15 10 (.force 11 7 (.force 45 30 (.fork 37 33 53))))),
    (0x5000000000400040, .force 53 37 (.force 61 1 (.force 57 49 (.force 25 9 (.force 17 29 (.force 51 34 (.force 35 19 (.fork 38 12 44)))))))),
    (0x10042244048880, .force 1 61 (.force 9 13 (.force 25 57 (.force 12 6 (.force 51 38 (.fork 17 29 34)))))),
    (0x400200000004400, .force 53 37 (.force 61 1 (.force 57 49 (.force 60 22 (.force 51 54 (.force 17 34 (.fork 25 9 29)))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2000208003_20040020400004,
     True.intro⟩

public theorem win_200029_8001000000000600 : Winning 29 0x200029 0x8001000000000600 :=
  nodePacked 51 1 false
    [(0x6002000044046, .force 19 35 (.force 17 34 (.force 25 29 (.force 22 28 (.force 20 23 (.fork 60 40 41)))))),
    (0x5dd0ddd9f9d93090, .force 53 37 (.force 1 2 (.force 17 34 (.force 61 41 (.fork 49 33 57))))),
    (0x2200220004008000, .force 1 2 (.force 17 34 (.force 49 33 (.force 25 29 (.fork 37 13 53))))),
    (0x602020000, .force 1 2 (.force 35 19 (.force 41 61 (.force 38 44 (.force 4 55 (.force 6 7 (.fork 22 54 60)))))))]
    [8, 11, 53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000700001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000e00001000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000620001000,
     True.intro⟩

public theorem win_200029_8001000000800002 : Winning 29 0x200029 0x8001000000800002 :=
  nodePacked 51 2 false
    [(0x7bd6bbbbdd5dec04, .force 17 34 (.force 25 29 (.force 12 38 (.force 4 8 (.fork 6 7 9))))),
    (0x4000040000003d0, .force 53 37 (.force 17 34 (.force 19 35 (.force 16 18 (.force 25 29 (.force 26 31 (.force 24 27 (.fork 28 20 22)))))))),
    (0x440422021000, .force 15 10 (.force 39 27 (.force 7 11 (.force 4 6 (.force 38 55 (.fork 37 36 53))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_228009_8000000020801002,
     True.intro⟩

public theorem win_200029_8010000020001000 : Winning 29 0x200029 0x8010000020001000 :=
  nodePacked 46 1 false
    [(0x220000000006, .force 37 53 (.force 15 10 (.force 48 26 (.force 32 16 (.force 42 47 (.force 34 38 (.fork 33 18 35))))))),
    (0x59049d9dddddcdd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.fork 41 45 61)))))),
    (0x26eb006202022200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 30 (.force 22 42 (.force 20 23 (.fork 60 40 41)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8010400000001000 : Winning 29 0x200029 0x8010400000001000 :=
  nodePacked 29 1 false
    [(0x2000220000002206, .force 15 10 (.force 11 7 (.force 37 53 (.force 48 26 (.force 16 32 (.force 18 33 (.fork 17 19 25))))))),
    (0x5fef9dffdfdfcdd0, .force 1 2 (.force 13 9 (.fork 61 41 45)))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8088000000000100 : Winning 29 0x200029 0x8088000000000100 :=
  nodePacked 59 1 false
    [(0x6, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0xdcd0, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25)))))),
    (0x2200, .force 37 53 (.force 1 2 (.force 41 61 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))),
    (0x7777ffffffdf0000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8400000000000802 : Winning 29 0x200029 0x8400000000000802 :=
  nodePacked 48 2 false
    [(0x7bdeffdffbdf73d4, .force 37 53 (.fork 15 10 26)),
    (0x20002000000400, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))),
    (0x4008000, .force 16 32 (.force 18 33 (.force 17 19 (.force 37 53 (.force 25 29 (.force 49 13 (.fork 51 34 50)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8400000000000804 : Winning 29 0x200029 0x8400000000000804 :=
  nodePacked 48 1 false
    [(0x7bdeffdffbdf73d2, .force 37 53 (.fork 15 10 26)),
    (0x20002004008400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8400000000001004 : Winning 29 0x200029 0x8400000000001004 :=
  nodePacked 48 1 false
    [(0x7bdebfdfdbdf6bd2, .force 37 53 (.fork 15 10 26)),
    (0x20002004008400, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 61 41 (.fork 29 25 45))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8021400000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8401400000000004,
     True.intro⟩

public theorem win_200029_8400000000008200 : Winning 29 0x200029 0x8400000000008200 :=
  nodePacked 48 1 false
    [(0x4000400000006, .force 37 53 (.force 33 18 (.force 41 45 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 32 16 47))))))),
    (0x5bda5dd97fdb7dd0, .force 1 2 (.force 33 18 (.force 37 53 (.fork 41 45 61)))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 37 53 (.force 41 61 (.force 60 22 (.force 56 52 (.fork 26 11 31))))))),
    (0x2020222000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8088400200000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_221009_8808400200000000,
     True.intro⟩

public theorem win_200029_8400000000800002 : Winning 29 0x200029 0x8400000000800002 :=
  nodePacked 48 2 false
    [(0x7bdeffdffb5f7bd4, .force 37 53 (.fork 15 10 26)),
    (0x4008400, .force 16 32 (.force 18 33 (.force 17 19 (.force 37 53 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))),
    (0x20002000000000, .force 16 32 (.force 18 33 (.force 26 31 (.force 22 30 (.force 41 60 (.force 11 56 (.fork 15 7 10)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8400000020001000 : Winning 29 0x200029 0x8400000020001000 :=
  nodePacked 46 1 false
    [(0x7b00220000002002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.fork 37 52 53))))))),
    (0xde99dfdbdf0310, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2004008cc0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.force 38 34 (.force 55 4 (.force 35 44 (.force 51 19 (.force 57 54 (.fork 9 13 25))))))))))),
    (0x1000000004000, .force 53 37 (.force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 42 34 (.force 22 62 (.force 20 23 (.fork 60 40 41))))))))))]
    [2, 42, 53] (by decide +kernel)
    ⟨transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_2842000040000,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_3842000000000,
     transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_10440c000_2842000002000,
     True.intro⟩

public theorem win_200029_8400000080008000 : Winning 29 0x200029 0x8400000080008000 :=
  nodePacked 47 1 false
    [(0xbde70de7f8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 37 32 53)))))),
    (0xd2100500000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x7000020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 34 17 (.force 42 46 (.fork 37 32 53)))))))))]
    [1, 2, 48, 53] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_21000000010801,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_21000000010081,
     moveForcesPacked 53 37 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym62 (by decide +kernel) (by decide +kernel) win_206008880_10222000400008),
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_104008408_421000000010001,
     True.intro⟩

public theorem win_200029_8400400000001000 : Winning 29 0x200029 0x8400400000001000 :=
  nodePacked 29 1 false
    [(0x2000222000002206, .force 15 10 (.force 17 25 (.force 51 34 (.force 27 39 (.force 19 35 (.force 31 23 (.fork 16 18 26))))))),
    (0x5bdf9ddfdfdfcdd0, .force 53 37 (.force 1 2 (.force 13 9 (.fork 61 41 45))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_508048_1240010000000001,
     True.intro⟩

public theorem win_200029_8400800000008000 : Winning 29 0x200029 0x8400800000008000 :=
  nodePacked 31 1 false
    [(0x6, .force 16 26 (.force 48 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 37 53 (.force 49 13 (.fork 51 34 50)))))))),
    (0x7bd27bd07bd07bd0, .force 2 1 (.force 16 26 (.force 48 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))),
    (0xc040d040d0400, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x2200020000, .force 26 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))),
    (0x1000000000000, .force 53 37 (.force 26 16 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.fork 11 10 56))))))))]
    [53] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_610401_400840104000000,
     True.intro⟩

public theorem win_200029_8420000000000800 : Winning 29 0x200029 0x8420000000000800 :=
  nodePacked 48 1 false
    [(0x7bdeffde7bde73d6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000000080000 : Winning 29 0x200029 0x8420000000080000 :=
  nodePacked 48 1 false
    [(0x7bdeffde7bd67bd6, .force 16 32 (.force 15 10 (.fork 26 31 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 25 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000002000000 : Winning 29 0x200029 0x8420000002000000 :=
  nodePacked 48 1 false
    [(0x7bdeffde79de7bd6, .force 16 32 (.force 26 31 (.fork 15 10 37))),
    (0x2084008400, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x100010000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.fork 12 8 9)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200029_8420000008000000 : Winning 29 0x200029 0x8420000008000000 :=
  nodePacked 48 1 false
    [(0x7bdeffde73de7bd6, .force 16 32 (.force 15 10 (.fork 26 31 37))),
    (0x2184018400, .force 1 2 (.force 33 18 (.force 17 49 (.force 9 13 (.force 25 29 (.fork 41 57 61))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
