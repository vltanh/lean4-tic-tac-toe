module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_20000a_2000108000 : Winning 30 0x20000a 0x2000108000 :=
  nodePacked 48 0 false
    [(0x100010005, .force 33 18 (.force 17 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))))),
    (0xfff4ffd0eec07ff0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa000e110e0000, .force 41 61 (.force 0 2 (.force 16 32 (.force 60 22 (.force 26 31 (.fork 56 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_2000408000 : Winning 30 0x20000a 0x2000408000 :=
  nodePacked 25 0 false
    [(0x1, .force 41 61 (.force 9 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 43 23 (.force 42 40 (.force 59 8 (.fork 51 38 55))))))))),
    (0x8000000000004, .force 41 61 (.force 9 57 (.force 29 17 (.force 12 6 (.force 63 46 (.force 43 23 (.fork 42 0 40))))))),
    (0xbfe0fbd1d9907f70, .force 17 29 (.force 33 49 (.force 0 2 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x4004040e200f0000, .force 41 61 (.force 9 57 (.force 12 6 (.force 38 51 (.force 4 55 (.fork 0 2 8)))))),
    (0x2000000000000, .force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))))]
    [7, 26, 48, 52] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8000000022001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8008000002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8000004002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8000400002001000,
     True.intro⟩

public theorem win_20000a_2004008000 : Winning 30 0x20000a 0x2004008000 :=
  nodePacked 48 0 false
    [(0x5, .force 33 18 (.force 17 49 (.force 25 29 (.force 41 61 (.force 22 60 (.force 19 28 (.force 51 35 (.force 12 38 (.fork 9 6 57))))))))),
    (0xffed1dfbb0f7ff0, .force 41 61 (.force 0 2 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xf0002e0000900000, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x40400000, .force 0 2 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 41 61 (.force 9 57 (.force 12 6 (.fork 51 34 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_20000008080 : Winning 30 0x20000a 0x20000008080 :=
  nodePacked 25 0 false
    [(0x4, .force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 38 12 (.force 55 4 (.force 63 59 (.fork 0 34 42))))))))),
    (0xfff0fdf0ddd87f70, .force 17 29 (.force 33 49 (.force 0 2 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x7000f00050000, .force 29 17 (.force 0 2 (.force 63 42 (.force 12 46 (.force 38 51 (.fork 4 8 55)))))),
    (0x20020000, .force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.force 53 37 (.force 51 38 (.force 10 11 (.force 26 58 (.force 27 24 (.force 31 16 (.fork 19 23 35))))))))))))),
    (0x8000000000000, .force 29 17 (.force 0 2 (.force 63 42 (.force 12 46 (.force 4 8 (.force 38 55 (.force 6 9 (.force 22 54 (.fork 23 20 43)))))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_2022000001,
     True.intro⟩

public theorem win_20000a_40000008080 : Winning 30 0x20000a 0x40000008080 :=
  nodePacked 25 0 false
    [(0xddfdd9dddddd5d55, .force 17 29 (.force 41 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 0 2 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x2000220020000, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_40000008800 : Winning 30 0x20000a 0x40000008800 :=
  nodePacked 25 0 false
    [(0xddfdd9dddddd55d5, .force 17 29 (.force 41 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2200222000002220, .force 17 29 (.force 33 49 (.force 48 18 (.force 0 2 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000220020000, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_40002020000 : Winning 30 0x20000a 0x40002020000 :=
  nodePacked 15 0 false
    [(0x4400000000003675, .force 11 7 (.force 41 61 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 5 53 (.fork 0 2 10)))))),
    (0xb3fffbfff99d4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x400000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 37 48 (.force 5 53 (.fork 0 2 10))))))),
    (0x4000000, .force 41 61 (.force 22 60 (.force 0 2 (.force 7 11 (.force 37 52 (.fork 5 10 53))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_40002020100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_800040002020000,
     True.intro⟩

public theorem win_20000a_40022000000 : Winning 30 0x20000a 0x40022000000 :=
  nodePacked 15 0 false
    [(0x4400000000001675, .force 41 61 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x2880, .force 0 2 (.force 5 10 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30)))))),
    (0xb3fffbffd99f4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13))))),
    (0x400000, .force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 37 48 (.force 5 53 (.fork 0 2 10))))))),
    (0x4000000, .force 41 61 (.force 22 60 (.force 0 2 (.force 7 11 (.force 37 52 (.fork 5 10 53))))))]
    [8, 59] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_40022000100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20800a_800040022000000,
     True.intro⟩

public theorem win_20000a_42000008000 : Winning 30 0x20000a 0x42000008000 :=
  nodePacked 25 0 false
    [(0x6000620070001, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x8000800000004, .force 17 29 (.force 33 49 (.force 41 61 (.force 22 60 (.force 19 28 (.fork 18 16 48)))))),
    (0xbff07bd0d9987ff0, .force 17 29 (.force 0 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x4000000000400000, .force 41 61 (.force 9 57 (.force 17 29 (.force 12 6 (.force 38 51 (.force 4 55 (.fork 0 2 8)))))))]
    [26, 32, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_9000002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_1001002001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_1000003001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_1004002001000,
     True.intro⟩

public theorem win_20000a_80000008080 : Winning 30 0x20000a 0x80000008080 :=
  nodePacked 25 0 false
    [(0xddfdd5dddddd5d55, .force 17 29 (.force 41 61 (.force 9 57 (.force 49 33 (.fork 13 5 37))))),
    (0x2202222200002220, .force 17 29 (.force 0 2 (.force 51 34 (.force 12 38 (.force 42 63 (.fork 8 4 59)))))),
    (0x20020000, .force 41 61 (.force 9 57 (.force 0 2 (.force 12 6 (.force 4 8 (.fork 38 51 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_80002020000 : Winning 30 0x20000a 0x80002020000 :=
  nodePacked 15 0 false
    [(0x800000008003775, .force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.force 26 56 (.fork 37 33 48)))))),
    (0x880, .force 0 2 (.force 42 63 (.force 10 5 (.force 26 58 (.force 16 31 (.fork 48 32 37)))))),
    (0xf7fff7fff5dd4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_80022000000 : Winning 30 0x20000a 0x80022000000 :=
  nodePacked 48 0 false
    [(0xa808d000b0005, .force 41 61 (.force 22 60 (.force 18 33 (.force 26 30 (.force 11 56 (.fork 15 7 37)))))),
    (0xfff47770ddd0fff0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 0 2 (.force 16 32 (.force 26 31 (.force 37 15 (.force 53 5 (.fork 63 42 58))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_82000008000 : Winning 30 0x20000a 0x82000008000 :=
  nodePacked 48 0 false
    [(0x800100010005, .force 33 18 (.force 17 49 (.force 25 29 (.force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))))),
    (0xfff47750ffd07ff0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa008e000e0000, .force 41 61 (.force 0 2 (.force 16 32 (.force 60 22 (.force 26 31 (.fork 56 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_400000800001 : Winning 30 0x20000a 0x400000800001 :=
  nodePacked 37 2 false
    [(0xdfdd9ddfdd5dddd4, .force 5 53 (.force 13 9 (.force 61 41 (.force 25 49 (.fork 29 17 45))))),
    (0x22000022022220, .force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56)))))),
    (0x200000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 60 61))))))))),
    (0x2000000000000000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 45 60)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208028_4002080000001,
     True.intro⟩

public theorem win_20000a_400000800004 : Winning 30 0x20000a 0x400000800004 :=
  nodePacked 37 0 false
    [(0xddddbddddd5ddfd1, .force 61 41 (.force 53 5 (.force 49 57 (.force 25 13 (.fork 17 29 33))))),
    (0x222000022022020, .force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 26 48 (.fork 11 7 56)))))),
    (0x2000020200000000, .force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 0 10 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_400000900000 : Winning 30 0x20000a 0x400000900000 :=
  nodePacked 37 0 false
    [(0xdfdd9ddfdd4dddd5, .force 61 41 (.force 5 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 0 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220022022200, .force 0 2 (.force 63 42 (.force 53 5 (.force 48 58 (.force 26 15 (.fork 16 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_410000800000 : Winning 30 0x20000a 0x410000800000 :=
  nodePacked 37 0 false
    [(0xdfdd9cddfd5dddd5, .force 5 53 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 0 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 0 2 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_420000800000 : Winning 30 0x20000a 0x420000800000 :=
  nodePacked 37 0 false
    [(0x4, .force 5 53 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 0 10 42))))))))),
    (0x20000000002f70, .force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))),
    (0xffdfbddfff5f4080, .force 0 2 (.force 5 53 (.force 10 15 (.force 9 13 (.force 12 6 (.fork 8 4 11)))))),
    (0x9000, .force 53 5 (.force 0 2 (.force 63 42 (.force 48 58 (.force 33 18 (.force 17 49 (.force 32 16 (.fork 34 35 51))))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_208028_4002080000001,
     True.intro⟩

public theorem win_20000a_440000800000 : Winning 30 0x20000a 0x440000800000 :=
  nodePacked 38 0 false
    [(0x4880008000400195, .force 41 61 (.force 35 44 (.force 51 19 (.force 25 12 (.force 9 57 (.force 13 5 (.force 49 37 (.fork 17 29 33)))))))),
    (0x877fa937ed1fee60, .force 41 61 (.force 4 55 (.force 0 2 (.force 44 35 (.force 12 8 (.fork 60 22 28)))))),
    (0x2001000, .force 4 55 (.force 2 0 (.force 41 61 (.force 22 60 (.force 6 54 (.force 14 10 (.force 26 50 (.force 11 56 (.fork 7 5 15))))))))),
    (0x3000120810000000, .force 4 55 (.force 0 2 (.force 12 8 (.force 25 51 (.force 17 29 (.force 49 33 (.force 9 6 (.fork 13 5 37))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_480000800000 : Winning 30 0x20000a 0x480000800000 :=
  nodePacked 37 0 false
    [(0xdfdd95ddfd5dddd5, .force 5 53 (.force 13 9 (.force 41 61 (.force 49 25 (.fork 33 17 45))))),
    (0x20000000000020, .force 41 61 (.force 33 45 (.force 0 2 (.force 48 18 (.force 16 32 (.fork 26 15 31)))))),
    (0x2002220202022200, .force 5 53 (.force 0 2 (.force 15 10 (.force 48 26 (.force 32 16 (.fork 42 47 63))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_1002000008000 : Winning 30 0x20000a 0x1002000008000 :=
  nodePacked 26 0 false
    [(0xc0100000005, .force 16 31 (.force 41 61 (.force 22 60 (.force 20 23 (.force 28 24 (.force 19 25 (.fork 18 17 30))))))),
    (0x4eee51debb0f7ff0, .force 0 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x800040d00000, .force 41 61 (.force 56 11 (.force 31 16 (.force 0 2 (.force 42 63 (.force 58 10 (.force 59 57 (.force 40 43 (.fork 8 24 25))))))))),
    (0x3110200000000000, .force 0 2 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.force 31 16 (.force 19 27 (.fork 28 25 29)))))))),
    (0x8000000000000000, .force 0 2 (.force 41 61 (.force 60 22 (.force 56 11 (.force 40 20 (.force 8 24 (.force 42 43 (.force 59 25 (.fork 58 10 57)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym16 (by decide +kernel) (by decide +kernel) win_508001_1001002004000000,
     True.intro⟩

public theorem win_20000a_1000000000008080 : Winning 30 0x20000a 0x1000000000008080 :=
  nodePacked 25 0 false
    [(0xcddddddd9ddd0f55, .force 61 41 (.force 17 29 (.force 49 33 (.force 37 13 (.fork 53 5 57))))),
    (0x2220022000007020, .force 17 29 (.force 0 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48)))))),
    (0x2000220020000, .force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.force 5 13 (.fork 41 57 61)))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_800040022000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_40022000100,
     True.intro⟩

public theorem win_20000a_1000000000008800 : Winning 30 0x20000a 0x1000000000008800 :=
  nodePacked 25 0 false
    [(0xdfcdddd99dd55d5, .force 17 29 (.force 41 61 (.force 49 33 (.force 13 37 (.fork 9 5 57))))),
    (0xe200022004002220, .force 17 29 (.force 33 49 (.force 0 2 (.force 51 34 (.force 19 35 (.fork 18 16 48)))))),
    (0x3000220020000, .force 0 2 (.force 42 63 (.force 8 59 (.force 12 4 (.force 9 6 (.fork 41 57 61))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_800040002020000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_40002020100,
     True.intro⟩

public theorem win_20000a_1000000002020000 : Winning 30 0x20000a 0x1000000002020000 :=
  nodePacked 15 0 false
    [(0x525, .force 11 7 (.force 41 61 (.force 26 56 (.force 48 37 (.force 18 33 (.force 22 30 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))))),
    (0x3ad0, .force 41 61 (.force 0 2 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.fork 5 10 53))))))),
    (0xeffffffffddd4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_1000000022000000 : Winning 30 0x20000a 0x1000000022000000 :=
  nodePacked 15 0 false
    [(0x465, .force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.force 48 37 (.force 18 33 (.force 22 30 (.force 63 47 (.fork 23 20 43))))))))),
    (0x3b90, .force 0 2 (.force 5 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))),
    (0xefffffffdddf4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_1000400000800000 : Winning 30 0x20000a 0x1000400000800000 :=
  nodePacked 48 0 false
    [(0x8000d00090005, .force 41 61 (.force 33 18 (.force 37 45 (.force 5 53 (.force 13 9 (.fork 49 17 25)))))),
    (0xeff4bff0ff50fff0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x2000200060000, .force 41 61 (.force 0 2 (.force 16 32 (.force 26 31 (.force 11 56 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_2000000000008080 : Winning 30 0x20000a 0x2000000000008080 :=
  nodePacked 5 0 false
    [(0x4, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 60 22 (.force 56 52 (.force 26 11 (.force 16 31 (.force 0 32 (.force 40 20 (.fork 42 43 63))))))))))))),
    (0x1bc47bd0fb907b50, .force 53 37 (.force 0 2 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x8000000000400, .force 0 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 49 25 (.force 33 17 (.force 48 18 (.fork 32 16 47)))))))),
    (0x4433802f044d0000, .force 0 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46)))))))),
    (0x40000020000, .force 0 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))))),
    (0x8000000000000000, .force 0 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49)))))))))))]
    [0] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_2000000000008081,
     True.intro⟩

public theorem win_20000a_2000400000800000 : Winning 30 0x20000a 0x2000400000800000 :=
  nodePacked 37 0 false
    [(0x5, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 48 18 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))),
    (0x202200020003f50, .force 53 5 (.force 0 2 (.force 63 42 (.force 48 58 (.force 26 15 (.fork 16 31 32)))))),
    (0x20000000000020, .force 0 2 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))),
    (0xdddd9fdfdf5f4080, .force 5 53 (.force 9 13 (.force 0 2 (.force 12 6 (.force 10 15 (.fork 8 4 11)))))),
    (0x8000, .force 5 53 (.force 13 9 (.force 49 25 (.force 33 17 (.force 0 2 (.force 48 18 (.force 42 63 (.fork 32 16 47))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000008080 : Winning 30 0x20000a 0x8000000000008080 :=
  nodePacked 25 0 false
    [(0x4fdd5ddf1ddd5d55, .force 61 41 (.force 29 17 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3020222040002220, .force 17 29 (.force 33 49 (.force 48 18 (.force 0 2 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_2e000000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_27000000,
     True.intro⟩

public theorem win_20000a_8000000000008800 : Winning 30 0x20000a 0x8000000000008800 :=
  nodePacked 25 0 false
    [(0x4edd5ddf19dd55d5, .force 61 41 (.force 29 17 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x3120222044002220, .force 17 29 (.force 33 49 (.force 48 18 (.force 0 2 (.force 32 16 (.fork 34 35 51)))))),
    (0x2000020020000, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_e020000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_7020000,
     True.intro⟩

public theorem win_20000a_8000000000800001 : Winning 30 0x20000a 0x8000000000800001 :=
  nodePacked 5 2 false
    [(0x5bdcdddfdd5dddd4, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22002200, .force 37 53 (.force 41 61 (.force 60 22 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x423002000020000, .force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 60 61))))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 45 60)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8000020000800001,
     True.intro⟩

public theorem win_20000a_8000000000800004 : Winning 30 0x20000a 0x8000000000800004 :=
  nodePacked 25 0 false
    [(0x5fdddddfdd5dddd1, .force 61 41 (.force 29 17 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22002020022020, .force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x200000000200, .force 17 29 (.force 49 33 (.force 61 41 (.force 37 13 (.fork 53 5 57))))),
    (0x2000000000000000, .force 17 29 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 12 38 (.force 9 6 (.force 22 28 (.fork 41 57 60)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_20000084000001,
     True.intro⟩

public theorem win_20000a_8000000000800010 : Winning 30 0x20000a 0x8000000000800010 :=
  nodePacked 33 0 false
    [(0xd000d00050005, .force 49 17 (.force 41 61 (.force 37 45 (.force 13 25 (.fork 5 9 53))))),
    (0x7ff0fff0ff58ffe0, .force 48 18 (.force 0 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x2000000020000, .force 41 61 (.force 37 45 (.force 60 22 (.force 48 18 (.force 26 15 (.fork 56 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000800020 : Winning 30 0x20000a 0x8000000000800020 :=
  nodePacked 51 0 false
    [(0x7000600070005, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 35 19 (.fork 38 12 44)))))),
    (0x7ff0fff1ff50ffd0, .force 0 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 0 2 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000800100 : Winning 30 0x20000a 0x8000000000800100 :=
  nodePacked 48 0 false
    [(0xe000d00030005, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x7ff0fff0ff58fef0, .force 0 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x200040000, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 0 2 (.fork 16 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000800400 : Winning 30 0x20000a 0x8000000000800400 :=
  nodePacked 48 0 false
    [(0xa000d000b4045, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x7ff4fff0ff50bbb0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 0 2 (.force 16 32 (.force 26 31 (.force 41 61 (.force 11 56 (.fork 15 7 37))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000801000 : Winning 30 0x20000a 0x8000000000801000 :=
  nodePacked 17 0 false
    [(0x5ddd9ddddd5dcdd5, .force 49 33 (.force 61 41 (.force 53 57 (.force 37 5 (.fork 25 13 29))))),
    (0x2220222002002220, .force 0 2 (.force 51 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x2000200000000, .force 0 2 (.force 51 34 (.force 41 61 (.force 60 22 (.force 57 54 (.fork 25 9 29)))))),
    (0x400000000000, .force 29 25 (.force 0 2 (.force 51 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))]
    [29] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_20002a_8021000000800000,
     True.intro⟩

public theorem win_20000a_8000000000802000 : Winning 30 0x20000a 0x8000000000802000 :=
  nodePacked 48 0 false
    [(0xa000d000b0005, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x7ff4fff0ff50dff0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 0 2 (.fork 16 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000804000 : Winning 30 0x20000a 0x8000000000804000 :=
  nodePacked 48 0 false
    [(0xa000d000b0445, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x7ff4fff0ff50bbb0, .force 0 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 16 31 (.fork 0 2 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000900000 : Winning 30 0x20000a 0x8000000000900000 :=
  nodePacked 12 0 false
    [(0x80008000ad35, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x240, .force 0 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x7fff7fff7f4f4080, .force 9 6 (.force 5 13 (.force 0 2 (.force 10 15 (.fork 8 4 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000000c00000 : Winning 30 0x20000a 0x8000000000c00000 :=
  nodePacked 5 0 false
    [(0x5bdcdddfdd1dddd5, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53)))))),
    (0x2423222022020000, .force 0 2 (.force 15 10 (.force 7 11 (.force 9 13 (.fork 6 4 12)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000001800000 : Winning 30 0x20000a 0x8000000001800000 :=
  nodePacked 9 0 false
    [(0xdd55, .force 13 5 (.force 41 61 (.force 25 57 (.force 49 37 (.fork 17 29 33))))),
    (0x2020, .force 41 61 (.force 25 57 (.force 60 22 (.force 12 6 (.force 38 51 (.fork 44 28 35)))))),
    (0x7ffffffffe5f0080, .force 12 6 (.force 0 2 (.force 5 13 (.force 8 4 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000002020000 : Winning 30 0x20000a 0x8000000002020000 :=
  nodePacked 15 0 false
    [(0x3775, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 0 2 (.fork 5 10 53)))))),
    (0x7ffffffffddd4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000004800000 : Winning 30 0x20000a 0x8000000004800000 :=
  nodePacked 12 0 false
    [(0xed35, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x240, .force 0 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x7ffffffffb5f0080, .force 0 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000010800000 : Winning 30 0x20000a 0x8000000010800000 :=
  nodePacked 48 0 false
    [(0x88a000d00030005, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 33 18 (.fork 37 15 45)))))),
    (0x7774fff0ef58fff0, .force 33 18 (.force 17 49 (.force 0 2 (.force 34 51 (.fork 32 16 35))))),
    (0x200040000, .force 41 61 (.force 60 22 (.force 56 52 (.force 26 11 (.force 0 2 (.fork 16 31 32))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000020800000 : Winning 30 0x20000a 0x8000000020800000 :=
  nodePacked 12 0 false
    [(0x8db5, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x2240, .force 0 2 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61)))))),
    (0x7fffffffdf5f4000, .force 0 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000022000000 : Winning 30 0x20000a 0x8000000022000000 :=
  nodePacked 12 0 false
    [(0x115, .force 9 6 (.force 5 13 (.force 37 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))))),
    (0x8ee0, .force 0 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 44 35 (.fork 60 22 28)))))),
    (0x2000, .force 6 9 (.force 0 2 (.force 4 8 (.force 38 55 (.force 22 54 (.fork 41 60 61)))))),
    (0x7fffffffdddf4000, .force 0 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000000040800000 : Winning 30 0x20000a 0x8000000040800000 :=
  nodePacked 51 0 false
    [(0x3000700070005, .force 35 19 (.force 41 61 (.force 38 44 (.force 12 25 (.force 6 9 (.fork 22 54 60)))))),
    (0x7ff4fff0bf50fff0, .force 19 35 (.force 0 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x800080000, .force 41 61 (.force 60 22 (.force 57 54 (.force 25 9 (.force 0 2 (.fork 17 29 34))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000002000008000 : Winning 30 0x20000a 0x8000002000008000 :=
  nodePacked 25 0 false
    [(0x6400720070005, .force 41 61 (.force 57 9 (.force 60 22 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x7ff03fd059d86ff0, .force 0 2 (.force 17 29 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 34 35 51)))))),
    (0x800001000, .force 41 61 (.force 57 9 (.force 0 2 (.force 60 22 (.force 51 54 (.fork 17 29 34)))))),
    (0x8000000000000, .force 41 61 (.force 9 57 (.force 17 29 (.force 0 2 (.force 12 6 (.force 8 4 (.force 60 22 (.force 40 20 (.fork 42 43 59)))))))))]
    [26, 31, 47, 48] (by decide +kernel)
    ⟨transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_8000006001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_e001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_7001000,
     transportedSparse sym187 (by decide +kernel) (by decide +kernel) win_208028_4006001000,
     True.intro⟩

public theorem win_20000a_8000010000800000 : Winning 30 0x20000a 0x8000010000800000 :=
  nodePacked 12 0 false
    [(0xadb5, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x240, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 0 2 (.fork 4 8 55)))))),
    (0x7ffffeffff5f4000, .force 0 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000040000800000 : Winning 30 0x20000a 0x8000040000800000 :=
  nodePacked 25 0 false
    [(0x5fddd0dfdd5dddd5, .force 61 41 (.force 29 17 (.force 13 45 (.force 37 49 (.fork 5 9 53))))),
    (0x22292020022020, .force 41 61 (.force 60 22 (.force 57 9 (.force 51 54 (.force 35 19 (.fork 38 12 44)))))),
    (0x2000020000000200, .force 17 29 (.force 33 49 (.force 0 2 (.force 48 18 (.force 32 16 (.fork 34 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000080000800000 : Winning 30 0x20000a 0x8000080000800000 :=
  nodePacked 12 0 false
    [(0xed35, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x240, .force 0 2 (.force 4 8 (.force 38 55 (.force 41 61 (.force 35 44 (.fork 51 19 25)))))),
    (0x7ffff7ffff5f0080, .force 0 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000100000800000 : Winning 30 0x20000a 0x8000100000800000 :=
  nodePacked 33 0 false
    [(0xd000d00050005, .force 49 17 (.force 41 61 (.force 37 45 (.force 13 25 (.fork 5 9 53))))),
    (0x7ff0eff0ff58fff0, .force 48 18 (.force 0 2 (.force 17 49 (.force 32 16 (.fork 34 35 51))))),
    (0x2000000020000, .force 41 61 (.force 37 45 (.force 60 22 (.force 48 18 (.force 26 15 (.fork 56 11 52))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000400000800000 : Winning 30 0x20000a 0x8000400000800000 :=
  nodePacked 12 0 false
    [(0xadb5, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 9 6 (.fork 25 51 57)))))),
    (0x240, .force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.force 0 2 (.fork 4 8 55)))))),
    (0x7fffbfffff5f4000, .force 0 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_8000800000800000 : Winning 30 0x20000a 0x8000800000800000 :=
  nodePacked 15 0 false
    [(0x3775, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 11 7 (.fork 26 48 56)))))),
    (0x880, .force 41 61 (.force 60 22 (.force 45 30 (.force 37 33 (.force 0 2 (.fork 5 10 53)))))),
    (0x7fff7fffff5f4000, .force 7 11 (.force 0 2 (.force 5 10 (.force 6 4 (.fork 9 12 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_20000a_9000000000800000 : Winning 30 0x20000a 0x9000000000800000 :=
  nodePacked 5 0 false
    [(0x4bdcdddfdd5dddd5, .force 61 41 (.force 37 53 (.force 13 9 (.force 25 49 (.fork 29 17 45))))),
    (0x2200, .force 0 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))),
    (0x423222022020000, .force 9 13 (.force 0 2 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_b000000000800000,
     True.intro⟩

public theorem win_200028_8000000000800001 : Winning 30 0x200028 0x8000000000800001 :=
  nodePacked 1 2 false
    [(0x5bdcdddfdd5dddd4, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22002200, .force 41 61 (.force 60 22 (.force 37 53 (.force 45 33 (.force 15 30 (.force 11 7 (.fork 26 48 56))))))),
    (0x423002000020000, .force 9 13 (.force 12 6 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57))))))),
    (0x200000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 60 61))))))))),
    (0x2000000000000000, .force 13 9 (.force 37 53 (.force 49 25 (.force 33 17 (.force 48 18 (.force 15 26 (.force 7 11 (.force 22 52 (.fork 41 45 60)))))))))]
    [41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20002a_8000020000800001,
     True.intro⟩

public theorem win_200028_8000000000800002 : Winning 30 0x200028 0x8000000000800002 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x880, .force 0 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.force 42 47 (.force 40 43 (.fork 60 20 22))))))))),
    (0x7fffffffff5f0100, .force 7 11 (.force 6 4 (.force 10 0 (.force 12 9 (.fork 14 2 13)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800004 : Winning 30 0x200028 0x8000000000800004 :=
  nodePacked 15 0 false
    [(0x80008000007743, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7f7fff7fff5f0010, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800010 : Winning 30 0x200028 0x8000000000800010 :=
  nodePacked 15 0 false
    [(0x80008000007743, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 7 11 (.fork 22 52 60)))))),
    (0x7f7fff7fff5f0004, .force 10 0 (.force 11 7 (.force 9 8 (.force 12 6 (.fork 13 1 14))))),
    (0x880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 0 10 (.fork 1 2 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800040 : Winning 30 0x200028 0x8000000000800040 :=
  nodePacked 1 0 false
    [(0x5bdcdddfdd5ddd95, .force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45))))),
    (0x22022200, .force 0 2 (.force 37 53 (.force 41 61 (.force 60 22 (.force 45 33 (.fork 15 10 30)))))),
    (0x423002000000000, .force 0 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 25 57 59))))))))),
    (0x2000220000000000, .force 0 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800080 : Winning 30 0x200028 0x8000000000800080 :=
  nodePacked 0 1 false
    [(0x2206, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.force 33 18 (.force 41 45 (.force 42 47 (.force 40 43 (.fork 60 20 22))))))))),
    (0xdd50, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x7f7fff7fff5f0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [39, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000008000800080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8080000000800080,
     True.intro⟩

public theorem win_200028_8000000000800100 : Winning 30 0x200028 0x8000000000800100 :=
  nodePacked 15 0 false
    [(0x7655, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52)))))),
    (0x7fffffffff5f0002, .force 10 0 (.force 7 11 (.force 6 4 (.force 12 9 (.fork 14 2 13))))),
    (0x880, .force 37 53 (.force 48 26 (.force 33 18 (.force 41 45 (.force 1 61 (.fork 0 2 10))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_200028_8000000000800200 : Winning 30 0x200028 0x8000000000800200 :=
  nodePacked 41 0 false
    [(0x6ace5ddd7b1b75d7, .force 60 22 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.fork 56 11 52)))))),
    (0x4008800, .force 37 53 (.force 33 45 (.force 1 61 (.force 0 2 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x20200200440000, .force 1 61 (.force 0 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.fork 48 32 37))))))),
    (0x511800080000000, .force 60 22 (.force 1 61 (.force 0 2 (.force 15 10 (.force 45 30 (.fork 37 33 53)))))),
    (0x2000000000, .force 1 61 (.force 0 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60))))))))),
    (0x1000000000000000, .force 37 53 (.force 33 45 (.force 48 18 (.force 15 26 (.force 11 7 (.force 0 10 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
