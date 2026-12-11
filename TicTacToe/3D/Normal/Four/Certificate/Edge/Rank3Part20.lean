module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_801000000000200 : Winning 30 0x29 0x801000000000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 15 10 (.force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x7fef0ffff8ffdd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xb0000100000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 55 (.force 22 54 (.fork 42 62 63))))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 45 33 (.fork 60 22 30))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 60 22 (.force 45 30 (.fork 37 33 53)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_801000000000400 : Winning 30 0x29 0x801000000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.fork 4 6 38))))))),
    (0x42eef0fff10ff2d0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x20002000900, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x95100d000cd00000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_801000000001000 : Winning 30 0x29 0x801000000001000 :=
  nodePacked 21 1 false
    [(0x7000030000100002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0x4, .force 63 42 (.force 15 10 (.force 37 53 (.force 23 43 (.force 22 20 (.fork 7 11 52)))))),
    (0x7fef0effe8fefd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0x80000c0000400000, .force 10 15 (.force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_801000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_801001000001000,
     True.intro⟩

public theorem win_29_801000000008000 : Winning 30 0x29 0x801000000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xf7feffdffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801002000008000,
     True.intro⟩

public theorem win_29_c00000000008000 : Winning 30 0x29 0xc00000000008000 :=
  nodePacked 21 1 false
    [(0x3000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xfff0ffff8f7fd0, .force 1 2 (.force 41 61 (.force 60 22 (.force 40 20 (.fork 42 43 63))))),
    (0xc0000d0000500000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 63 42 (.fork 29 17 46))))))))]
    [56, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d00000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e00000000008000,
     True.intro⟩

public theorem win_29_1000004000008000 : Winning 30 0x29 0x1000004000008000 :=
  nodePacked 21 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xcddddd9f9ddd5dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2002200, .force 63 42 (.force 1 2 (.force 53 37 (.force 48 58 (.force 33 18 (.force 49 17 (.fork 61 41 57))))))),
    (0x22002020020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 42 63 (.force 25 59 (.fork 41 57 61))))))),
    (0x2200020000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000004040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000204000008000,
     True.intro⟩

public theorem win_29_1001000000000004 : Winning 30 0x29 0x1001000000000004 :=
  nodePacked 12 1 false
    [(0xeeeeffffffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 52, 56] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_8008000000004442)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b000000000100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_d000000000100,
     True.intro⟩

public theorem win_29_1001000000000400 : Winning 30 0x29 0x1001000000000400 :=
  nodePacked 63 1 false
    [(0x2ccd9ddf99d9090, .force 1 2 (.force 13 9 (.force 21 42 (.force 41 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))),
    (0x800002200000900, .force 1 2 (.force 9 13 (.force 21 42 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))),
    (0x6422260006620000, .force 1 2 (.force 9 13 (.force 23 43 (.force 6 12 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55)))))))))]
    [1, 2, 6, 9, 13, 14, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10060000000020,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_30060000000000,
     moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym126 (by decide +kernel) (by decide +kernel) win_2004444000_4020042000004),
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10060000000010,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10060000000040,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_50060000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_100e0000000000,
     transportedSparse sym155 (by decide +kernel) (by decide +kernel) win_2004200080_10070000000000,
     True.intro⟩

public theorem win_29_1001000000001000 : Winning 30 0x29 0x1001000000001000 :=
  nodePacked 21 1 false
    [(0x2022222022022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x4ac0cdcfccddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x840c000000000000, .force 1 2 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))]
    [24, 28, 36, 44, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001000010001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001001000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1001100000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1011000000001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1101000000001000,
     True.intro⟩

public theorem win_29_1001000000008000 : Winning 30 0x29 0x1001000000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xeeeedfdfbbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 30, 37, 45, 52, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9002000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9008000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b000000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_d000000008000,
     True.intro⟩

public theorem win_29_1011000000000000 : Winning 30 0x29 0x1011000000000000 :=
  nodePacked 56 1 false
    [(0x1010, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 26 (.force 21 61 (.force 37 53 (.force 33 45 (.force 13 9 (.fork 49 17 25))))))))),
    (0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 41 26 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))))))),
    (0x4080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0xeeeeffffffff0100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [1, 2, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_1000000010081,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_1000000010801,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_1008000010001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_1080000010001,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_8001000000010001,
     True.intro⟩

public theorem win_29_1101000000000000 : Winning 30 0x29 0x1101000000000000 :=
  nodePacked 52 1 false
    [(0x5052, .force 15 10 (.force 7 11 (.force 37 22 (.force 21 53 (.force 63 42 (.force 23 43 (.force 39 55 (.force 31 47 (.fork 27 19 51))))))))),
    (0x4, .force 15 10 (.force 7 11 (.force 37 22 (.force 21 53 (.force 6 4 (.force 9 12 (.force 13 1 (.force 25 49 (.force 17 29 (.force 51 34 (.force 39 27 (.force 23 55 (.fork 63 42 43))))))))))))),
    (0xeeeeffffffff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x100, .force 15 10 (.force 1 2 (.force 7 11 (.force 9 13 (.fork 6 4 12))))),
    (0x2800, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))]
    [9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_181001_8001800000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_181001_8010800000008,
     transportedSparse sym96 (by decide +kernel) (by decide +kernel) win_181001_1008000800000008,
     True.intro⟩

public theorem win_29_1400000000008000 : Winning 30 0x29 0x1400000000008000 :=
  nodePacked 21 1 false
    [(0x2002000022022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4bdcdddf9ddd5dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x21022000000000, .force 63 42 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 35 19 (.fork 41 44 61))))))))]
    [30, 45] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1400000040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1400200000008000,
     True.intro⟩

public theorem win_29_2400000000008000 : Winning 30 0x29 0x2400000000008000 :=
  nodePacked 60 1 false
    [(0x4008304832087646, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 32 16 (.fork 42 47 63)))))))),
    (0x89f7c9b7cdb70990, .force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 41 22 (.force 38 35 (.fork 25 51 57))))))),
    (0x200060000400000, .force 40 20 (.force 1 2 (.force 9 13 (.force 12 6 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010002 : Winning 30 0x29 0x4000000000010002 :=
  nodePacked 21 2 false
    [(0xaf0ffcdfff0e7054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xc0000000000080, .force 15 10 (.force 37 53 (.force 26 48 (.force 63 42 (.force 23 43 (.force 22 20 (.force 30 18 (.fork 60 41 45)))))))),
    (0x8f00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x1030032000100000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0xc00000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 26 48 (.force 38 55 (.force 14 50 (.fork 12 8 13))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010004 : Winning 30 0x29 0x4000000000010004 :=
  nodePacked 22 1 false
    [(0x3b0ff3dffb0e3012, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43)))))),
    (0x4440, .force 60 41 (.force 20 40 (.force 21 23 (.force 42 63 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))))),
    (0x84d0000000000b80, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x8000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x200c2004b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010010 : Winning 30 0x29 0x4000000000010010 :=
  nodePacked 51 1 false
    [(0x447000700060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xbbb0fff0fff0ffc0, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010040 : Winning 30 0x29 0x4000000000010040 :=
  nodePacked 63 1 false
    [(0x3000070011700002, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0x4, .force 23 43 (.force 21 42 (.force 22 20 (.force 41 60 (.force 37 53 (.force 7 52 (.fork 15 10 11))))))),
    (0xffff0ffee0eff90, .force 21 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.force 11 7 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010200 : Winning 30 0x29 0x4000000000010200 :=
  nodePacked 63 1 false
    [(0x3000070011700006, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))),
    (0xffff0ffee0efdd0, .force 1 2 (.force 23 43 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 21 42 (.force 37 53 (.force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000010400 : Winning 30 0x29 0x4000000000010400 :=
  nodePacked 22 1 false
    [(0x2040004000007246, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))))),
    (0xdb7edb7eca68990, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x8208100813180000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 54 (.force 21 55 (.fork 41 60 61))))))),
    (0x1000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 52 (.force 21 53 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000000000011000 : Winning 30 0x29 0x4000000000011000 :=
  nodePacked 21 1 false
    [(0xaf0ffcdfff0e6056, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x10d0010000d08d80, .force 1 2 (.force 42 63 (.force 61 41 (.force 13 9 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x20022000000200, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000004000008000 : Winning 30 0x29 0x4000004000008000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xbff2ffb0fff07fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0xc0006000e0000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4008000004000002,
     True.intro⟩

public theorem win_29_4001000000000200 : Winning 30 0x29 0x4001000000000200 :=
  nodePacked 63 1 false
    [(0x3000070000700006, .force 15 10 (.force 47 31 (.force 11 7 (.force 43 23 (.force 27 59 (.fork 39 35 51)))))),
    (0xffef0ffff0ffdd0, .force 1 2 (.force 23 43 (.force 21 42 (.force 22 20 (.fork 41 60 61))))),
    (0x80000800000, .force 15 10 (.force 11 7 (.force 31 47 (.force 21 42 (.force 26 16 (.force 41 56 (.fork 1 2 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4001000000001000 : Winning 30 0x29 0x4001000000001000 :=
  nodePacked 21 1 false
    [(0x3000030000100002, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.fork 63 42 43)))))),
    (0xc0000000004, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffef0effe0fefd0, .force 63 42 (.force 23 43 (.force 1 2 (.force 22 20 (.fork 41 60 61))))),
    (0xc00000, .force 1 2 (.force 42 63 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53))))))),
    (0x8000000000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 61 41 (.force 29 45 (.force 25 17 (.fork 37 49 53)))))))]
    [24, 36] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4001000001001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4001001000001000,
     True.intro⟩

public theorem win_29_4400000000008000 : Winning 30 0x29 0x4400000000008000 :=
  nodePacked 51 1 false
    [(0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))))),
    (0xbbb2fff0fff07fd0, .force 2 1 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 18 48 50))))),
    (0x1000700070000, .force 1 2 (.force 19 35 (.force 9 13 (.force 12 6 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [1, 50, 54] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4008400000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4008400000004000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4008400040000000,
     True.intro⟩

public theorem win_29_8000000000000082 : Winning 30 0x29 0x8000000000000082 :=
  nodePacked 48 2 false
    [(0x6ffe00543b807b54, .force 32 16 (.force 15 10 (.force 33 18 (.force 37 26 (.force 42 47 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x8000a0000, .force 16 32 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 45 (.force 22 60 (.force 20 23 (.force 24 28 (.force 12 36 (.force 6 9 (.force 38 54 (.fork 4 8 55))))))))))))),
    (0x10009b80c0500000, .force 16 32 (.force 18 33 (.force 17 19 (.force 15 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x642000200000, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.force 2 50 (.force 10 15 (.force 6 14 (.force 12 9 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))))))]
    [10, 15, 16, 18, 26, 32, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000400080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000000080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080012,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080042,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004000080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080102,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080202,
     True.intro⟩

public theorem win_29_8000000000000084 : Winning 30 0x29 0x8000000000000084 :=
  nodePacked 48 1 false
    [(0x6626000002022b02, .force 18 33 (.force 16 32 (.force 15 10 (.force 26 37 (.force 22 30 (.force 21 31 (.force 20 23 (.fork 60 40 41)))))))),
    (0x9d8d9d9b9991010, .force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25)))))))),
    (0x40, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x1000260044604000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))))))),
    (0x8000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))))))]
    [10, 18, 33, 34, 37] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000400080004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080044,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080204,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000000080404,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000002080004,
     True.intro⟩

public theorem win_29_8000000000000090 : Winning 30 0x29 0x8000000000000090 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff4fff0fff0ff40, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 15 10 (.force 37 26 (.force 21 53 (.force 1 2 (.force 33 18 (.fork 41 45 61)))))),
    (0x600040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_80000000000000c0 : Winning 30 0x29 0x80000000000000c0 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x7ff2fff0fff0ff10, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 15 10 (.force 37 26 (.force 21 53 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))),
    (0x200040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000000180 : Winning 30 0x29 0x8000000000000180 :=
  nodePacked 22 1 false
    [(0x6248104812083046, .force 60 41 (.force 15 10 (.force 30 45 (.force 26 18 (.force 37 48 (.force 20 40 (.fork 21 23 53))))))),
    (0xdb7edb7edb7cc10, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1000020000000200, .force 2 1 (.force 10 15 (.force 14 6 (.force 62 42 (.force 30 46 (.force 18 26 (.force 34 50 (.force 17 51 (.force 16 19 (.fork 48 32 33))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000000280 : Winning 30 0x29 0x8000000000000280 :=
  nodePacked 48 1 false
    [(0x4000000000006, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff2fff0fff0fd50, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 1 2 (.force 15 10 (.force 37 26 (.force 33 18 (.force 21 53 (.fork 41 45 61)))))),
    (0x600040000, .force 1 2 (.force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 61 (.force 42 47 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000000802 : Winning 30 0x29 0x8000000000000802 :=
  nodePacked 48 2 false
    [(0x6ffc58d0030070d4, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x800d880b0000, .force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 45 (.force 22 60 (.force 23 20 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))))),
    (0x1002272070f00000, .force 16 32 (.force 18 33 (.force 17 19 (.force 10 15 (.force 34 51 (.force 2 50 (.force 6 14 (.force 12 9 (.fork 4 7 8)))))))))]
    [8, 9, 10, 15, 18, 26, 33] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000900000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000a00000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000c00000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000800000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000800000042,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004800000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000800000202,
     True.intro⟩

public theorem win_29_8000000000000804 : Winning 30 0x29 0x8000000000000804 :=
  nodePacked 12 1 false
    [(0x7fffffffffffe002, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [6, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000000844,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000000000000a04,
     moveForcesPacked 6 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1169_8000000000000e14)),
     True.intro⟩

public theorem win_29_8000000000000810 : Winning 30 0x29 0x8000000000000810 :=
  nodePacked 48 1 false
    [(0x4000000000006, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff0fff8fff0f7c0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xa0001000b0000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))),
    (0x600040000, .force 1 2 (.force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 61 (.force 42 47 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000000840 : Winning 30 0x29 0x8000000000000840 :=
  nodePacked 48 1 false
    [(0x2, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff2fff0fff0f790, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000d000b0000, .force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 45 (.fork 1 2 61)))))),
    (0x200040000, .force 32 16 (.force 2 1 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.force 52 7 (.fork 60 41 56))))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000000800040004,
     True.intro⟩

public theorem win_29_8000000000000880 : Winning 30 0x29 0x8000000000000880 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff2fff0fff0f750, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 15 10 (.force 37 26 (.force 21 53 (.force 1 2 (.force 33 18 (.fork 41 45 61)))))),
    (0x4000600040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000000900 : Winning 30 0x29 0x8000000000000900 :=
  nodePacked 60 1 false
    [(0x6, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 9 12 (.force 15 10 (.force 30 45 (.fork 26 18 48)))))))))),
    (0x9dcd9ddbf9f70d0, .force 41 22 (.force 1 2 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))),
    (0x200, .force 10 15 (.force 20 40 (.force 22 41 (.force 21 23 (.force 53 37 (.force 2 1 (.force 6 14 (.force 4 7 (.fork 38 54 55))))))))),
    (0x2423202240208000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 12 6 (.force 44 28 (.fork 38 35 51))))))),
    (0x4200060000400000, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 9 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2000240020000000,
     True.intro⟩

public theorem win_29_8000000000000a00 : Winning 30 0x29 0x8000000000000a00 :=
  nodePacked 60 1 false
    [(0x6002200240000006, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 16 31 32)))))))),
    (0x9dcd9ddbf9f70d0, .force 1 2 (.force 41 22 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 15 10 30)))))),
    (0x100, .force 10 15 (.force 20 40 (.force 22 41 (.force 21 23 (.force 53 37 (.force 2 1 (.force 6 14 (.force 4 7 (.fork 38 54 55))))))))),
    (0x8000, .force 1 2 (.force 41 22 (.force 21 61 (.force 40 20 (.force 42 43 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47))))))))),
    (0x200060000600000, .force 20 40 (.force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 28 44 (.force 24 16 (.fork 36 48 52))))))))),
    (0x421002000000000, .force 22 41 (.force 2 1 (.force 20 40 (.force 10 15 (.force 6 14 (.force 4 7 (.force 38 54 (.fork 21 23 55))))))))]
    [10] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_2000240000002000,
     True.intro⟩

public theorem win_29_8000000000000c00 : Winning 30 0x29 0x8000000000000c00 :=
  nodePacked 9 1 false
    [(0x7fffffffffffd1d0, .fork 1 2 13)]
    [1, 2, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_1000000000000052,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_1000000000000054,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_1000000000002050,
     True.intro⟩

public theorem win_29_8000000000001080 : Winning 30 0x29 0x8000000000001080 :=
  nodePacked 48 1 false
    [(0x6, .force 18 33 (.force 15 10 (.force 26 37 (.force 22 30 (.force 16 32 (.force 21 31 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff2bff0dff0ef50, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x80009000b0000, .force 15 10 (.force 37 26 (.force 21 53 (.force 1 2 (.force 33 18 (.fork 41 45 61)))))),
    (0x4000600040000, .force 1 2 (.force 16 32 (.force 15 10 (.force 26 37 (.force 21 31 (.force 41 61 (.force 56 11 (.fork 60 22 52))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021000000080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401000000080000,
     True.intro⟩

public theorem win_29_8000000000001800 : Winning 30 0x29 0x8000000000001800 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 15 10 (.force 26 37 (.force 21 31 (.force 22 30 (.force 20 23 (.fork 60 40 41)))))))),
    (0x7ff4bff0dff0e7d0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0xa0009000b0000, .force 1 2 (.force 33 18 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))),
    (0x600040000, .force 1 2 (.force 32 16 (.force 15 10 (.force 37 26 (.force 21 53 (.force 41 61 (.force 42 47 (.force 40 43 (.fork 60 20 22)))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8021000800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8401000800000000,
     True.intro⟩

public theorem win_29_8000000000004800 : Winning 30 0x29 0x8000000000004800 :=
  nodePacked 48 1 false
    [(0x100010002, .force 33 18 (.force 15 10 (.force 37 26 (.force 41 45 (.force 21 53 (.force 22 60 (.force 7 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))))),
    (0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 6 12 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61))))))))))),
    (0x7ff2fff0fff0b7d0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc000e000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000008080 : Winning 30 0x29 0x8000000000008080 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7ff07ff07ff87f50, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x6000600060000, .force 16 32 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x8000900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000000080002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088000000080000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808000000080000,
     True.intro⟩

public theorem win_29_8000000000008800 : Winning 30 0x29 0x8000000000008800 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x7ff07ff07ff877d0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x10000, .force 33 18 (.force 1 2 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x6000600060000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x8000900000000, .force 1 2 (.force 33 18 (.force 49 17 (.force 13 9 (.force 37 25 (.force 21 53 (.fork 41 45 61)))))))]
    [1, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8008000800000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088000800000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8808000800000000,
     True.intro⟩

public theorem win_29_8000000000010002 : Winning 30 0x29 0x8000000000010002 :=
  nodePacked 22 2 false
    [(0x4bded0dfbb0a7bd4, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 12 9 (.force 28 44 (.force 25 19 (.fork 38 51 54)))))))))),
    (0x30002f0044040000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))),
    (0x421002000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000010004 : Winning 30 0x29 0x8000000000010004 :=
  nodePacked 22 1 false
    [(0x6bded0dfbb0a3b92, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x4440, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 48 56 (.force 18 33 (.fork 26 15 30))))))))),
    (0x8000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x10002f0044040000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x421002000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000010010 : Winning 30 0x29 0x8000000000010010 :=
  nodePacked 22 1 false
    [(0xefefdddbbba7346, .force 15 10 (.force 11 7 (.force 41 60 (.force 26 56 (.force 48 37 (.fork 18 30 33)))))),
    (0x101002244048c80, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 14 6 (.force 42 62 (.force 26 58 (.force 50 38 (.fork 18 30 34))))))),
    (0x1000000000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))),
    (0x6000000000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 48 26 (.force 33 18 (.fork 41 45 60))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000010040 : Winning 30 0x29 0x8000000000010040 :=
  nodePacked 22 1 false
    [(0x6eeedddfbbba3012, .force 60 41 (.force 15 10 (.force 7 11 (.force 30 45 (.force 37 52 (.fork 26 18 48)))))),
    (0x100200044044304, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x11002000008880, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 12 38 (.force 17 34 (.fork 21 29 61))))))))),
    (0x400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30)))))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x1000000000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000010200 : Winning 30 0x29 0x8000000000010200 :=
  nodePacked 41 1 false
    [(0x6aceddddbbbe7156, .force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.force 45 33 (.fork 60 22 30)))))),
    (0x480, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 26 15 (.force 60 22 (.fork 56 11 52)))))))),
    (0x531002004000800, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x8000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 52 (.force 24 8 (.force 36 12 (.fork 32 44 47)))))))))))),
    (0x200240400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 37 48 (.fork 21 53 61)))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 22 30 (.force 50 34 (.force 38 14 (.force 35 44 (.fork 51 19 49)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000010400 : Winning 30 0x29 0x8000000000010400 :=
  nodePacked 22 1 false
    [(0x6248104010007246, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 18 33 (.fork 26 15 30)))))))),
    (0xdb7edb7eca68990, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x803180000, .force 41 60 (.force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 54 (.fork 21 55 61))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000000011000 : Winning 30 0x29 0x8000000000011000 :=
  nodePacked 21 1 false
    [(0x2000002002206, .force 37 53 (.force 15 10 (.force 48 26 (.force 33 18 (.force 41 45 (.force 22 60 (.fork 7 11 52))))))),
    (0x5bdc9ddfdddccdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x421200000020000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 23 39 (.force 22 20 (.force 41 60 (.fork 1 2 61)))))))),
    (0x2000022000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 39 23 (.force 51 27 (.force 34 17 (.force 2 1 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000020011000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000400000011000,
     True.intro⟩

public theorem win_29_8000000000018000 : Winning 30 0x29 0x8000000000018000 :=
  nodePacked 21 1 false
    [(0x5bdc5ddf5ddc5dd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x200, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 6 7 (.force 38 55 (.force 44 35 (.fork 12 8 28))))))))))))),
    (0x423002000020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57))))))),
    (0x2000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 60 22 (.force 20 40 (.force 52 56 (.force 4 36 (.force 6 7 (.force 38 55 (.force 44 35 (.fork 12 8 9))))))))))))),
    (0x2000220020000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 51 25 (.force 17 34 (.force 37 53 (.force 36 39 (.force 48 24 (.fork 49 33 50)))))))))))]
    [1, 2, 13, 31, 47] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000018002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000000018004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_800000000001a000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000080018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000800000018000,
     True.intro⟩

public theorem win_29_8000000080000800 : Winning 30 0x29 0x8000000080000800 :=
  nodePacked 48 1 false
    [(0x800000000006, .force 15 10 (.force 37 26 (.force 21 53 (.force 16 32 (.force 18 33 (.force 17 19 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x7ff07ff87ff077d0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0xa0001000b0000, .force 33 18 (.force 1 2 (.force 15 10 (.force 37 26 (.force 21 53 (.fork 41 45 61)))))),
    (0x4000600040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 20 28 (.fork 40 56 60))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8088000800000000,
     True.intro⟩

public theorem win_29_8000000100000002 : Winning 30 0x29 0x8000000100000002 :=
  nodePacked 22 2 false
    [(0x4fdec0ccbb0b7bd4, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 26 18 (.fork 37 48 53))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 54 38 (.force 51 57 (.force 17 34 (.force 25 29 (.fork 19 28 35))))))))))),
    (0x30003f1244040000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))),
    (0x21002000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100000004 : Winning 30 0x29 0x8000000100000004 :=
  nodePacked 22 1 false
    [(0xeeefddcbbbb3312, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x6100000244044040, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x10000000000880, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 30 45 (.force 37 53 (.fork 26 18 48))))))),
    (0x8400, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 54 38 (.force 51 57 (.force 17 34 (.force 25 29 (.fork 19 28 35))))))))))),
    (0x1002000000000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x1000020000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100000010 : Winning 30 0x29 0x8000000100000010 :=
  nodePacked 37 1 false
    [(0x2002000022222206, .force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))),
    (0x5bdcdddeddddddc0, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 61 41 (.fork 29 17 45)))))),
    (0x20220000000000, .force 15 10 (.force 1 2 (.force 13 9 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))),
    (0x401000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100000040 : Winning 30 0x29 0x8000000100000040 :=
  nodePacked 22 1 false
    [(0xeeefddcbbbb3312, .force 41 60 (.force 15 10 (.force 11 7 (.force 26 56 (.force 18 30 (.fork 48 33 37)))))),
    (0x4c04, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))))),
    (0x110002004008080, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0x6001000240040000, .force 60 41 (.force 15 10 (.force 7 11 (.force 20 40 (.force 21 23 (.fork 37 52 53)))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))),
    (0x1000000000000000, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.force 48 26 (.force 33 18 (.force 41 45 (.fork 1 2 61)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100000200 : Winning 30 0x29 0x8000000100000200 :=
  nodePacked 41 1 false
    [(0x6eeedddcbbbb7056, .force 60 22 (.force 15 10 (.force 45 30 (.force 11 7 (.force 26 56 (.fork 37 33 48)))))),
    (0x8480, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 49 17 (.force 48 18 (.force 50 51 (.force 60 22 (.force 40 20 (.force 42 43 (.force 56 52 (.force 8 24 (.fork 25 13 59))))))))))))),
    (0x10200240440100, .force 1 2 (.force 15 10 (.force 11 7 (.force 26 56 (.force 21 61 (.fork 37 48 53)))))),
    (0x101002004000800, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 11 7 (.force 26 56 (.force 48 37 (.force 18 33 (.force 34 50 (.force 17 51 (.force 19 16 (.force 22 30 (.force 25 28 (.force 24 27 (.force 12 36 (.force 8 4 (.fork 42 59 62)))))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100000400 : Winning 30 0x29 0x8000000100000400 :=
  nodePacked 22 1 false
    [(0x6248004c120a7246, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 48 56 (.force 26 15 (.fork 18 30 33)))))))),
    (0xdb7edb2edb58990, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 34 17 (.fork 12 6 38)))))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x100000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 48 26 (.force 33 18 (.fork 41 45 60))))))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 52 (.force 21 53 (.force 20 23 (.force 48 26 (.force 33 18 (.fork 41 45 61)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000000100001000 : Winning 30 0x29 0x8000000100001000 :=
  nodePacked 37 1 false
    [(0x2002000002222206, .force 15 10 (.force 11 7 (.force 26 48 (.force 41 56 (.force 60 22 (.fork 45 30 33)))))),
    (0x5bdc9ddeddddcdd0, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 61 41 (.fork 29 17 45)))))),
    (0x20220000000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))),
    (0x401000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.fork 21 53 61))))))]
    [29, 46] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_1001080001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_1000081001000,
     True.intro⟩

public theorem win_29_8000000100008000 : Winning 30 0x29 0x8000000100008000 :=
  nodePacked 60 1 false
    [(0x206, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 52 7 (.force 36 4 (.force 48 56 (.force 24 12 (.force 16 28 (.force 18 33 (.fork 26 30 31))))))))))),
    (0x9dc59dc7d9d5dd0, .force 1 2 (.force 13 9 (.force 41 22 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25))))))),
    (0x2000, .force 20 40 (.force 22 41 (.force 21 23 (.force 37 53 (.force 7 52 (.force 6 4 (.force 54 38 (.force 51 57 (.force 17 34 (.force 25 29 (.fork 19 28 35))))))))))),
    (0x2423202200220000, .force 1 2 (.force 9 13 (.force 41 22 (.force 25 57 (.force 12 6 (.force 44 28 (.fork 38 35 51))))))),
    (0x4200060002400000, .force 1 2 (.force 9 13 (.force 20 40 (.force 12 6 (.force 4 8 (.force 36 52 (.force 28 44 (.fork 24 16 48))))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_70000800000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2004200002_e0000800000,
     True.intro⟩

public theorem win_29_8000020000000002 : Winning 30 0x29 0x8000020000000002 :=
  nodePacked 12 2 false
    [(0x5ffffdffffdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 21, 61] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_9029_1000000402480),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000004000000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000004000200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8080004000000010,
     True.intro⟩

public theorem win_29_8000020000000004 : Winning 30 0x29 0x8000020000000004 :=
  nodePacked 12 1 false
    [(0x7ffffdffffffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000004000000300,
     True.intro⟩

public theorem win_29_8000020000000010 : Winning 30 0x29 0x8000020000000010 :=
  nodePacked 48 1 false
    [(0x6, .force 16 32 (.force 18 33 (.force 17 19 (.force 15 10 (.force 37 26 (.force 21 53 (.force 25 29 (.force 49 13 (.fork 51 34 50))))))))),
    (0x7ff0fdf0fff8ffc0, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))),
    (0x8000900010000, .force 1 2 (.force 33 18 (.force 13 9 (.force 15 10 (.force 37 26 (.fork 49 17 25)))))),
    (0x6000600060000, .force 2 1 (.force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.force 22 62 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
