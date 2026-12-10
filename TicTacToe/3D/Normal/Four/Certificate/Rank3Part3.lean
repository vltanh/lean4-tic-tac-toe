module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_4002400 : Winning 30 0x29 0x4002400 :=
  nodePacked 42 1 false
    [(0x7000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xffff0fffb1fdbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x90000c00000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000004020,
     True.intro⟩

public theorem win_29_4004002 : Winning 30 0x29 0x4004002 :=
  nodePacked 12 2 false
    [(0xfffbffbffbffac04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 38, 50] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4000812,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_4008a10),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4000004004002,
     True.intro⟩

public theorem win_29_4004004 : Winning 30 0x29 0x4004004 :=
  nodePacked 6 1 false
    [(0xfffbffbffbff3302, .force 7 4 (.fork 15 10 11)),
    (0x8c00, .force 4 7 (.fork 12 8 9))]
    [4, 7, 38, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002082,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002012,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002002002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2000002002002,
     True.intro⟩

public theorem win_29_4004010 : Winning 30 0x29 0x4004010 :=
  nodePacked 21 1 false
    [(0xa000080000000002, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20000000404, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0x1400040000d00040, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x4bfbf1bffb0fbb80, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000004004010,
     True.intro⟩

public theorem win_29_4004040 : Winning 30 0x29 0x4004040 :=
  nodePacked 22 1 false
    [(0xc000000000000002, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x4, .force 10 15 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 42 63 (.force 52 7 (.force 4 36 (.force 12 8 (.force 47 32 (.force 44 28 (.force 46 45 (.fork 38 34 55))))))))))))),
    (0xffbb8bfbb0fbf90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x3000410040900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.fork 42 62 63)))))),
    (0x200000, .force 41 60 (.force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 33 45 (.force 48 18 (.force 42 62 (.fork 32 16 47))))))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 42 62 (.force 21 63 (.force 23 20 (.force 37 53 (.fork 7 11 52))))))),
    (0x40000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 41 60 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45))))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2002002020,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_2000002002020,
     True.intro⟩

public theorem win_29_4004200 : Winning 30 0x29 0x4004200 :=
  nodePacked 21 1 false
    [(0x3000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 6 7 (.force 12 8 (.fork 36 24 39))))))))))),
    (0xffbb8bfbb0fbdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x410040d00000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 1 2 (.force 41 61 (.fork 33 18 45))))))),
    (0xc000040000000000, .force 1 2 (.force 10 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4004004200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4000004004200,
     True.intro⟩

public theorem win_29_4004400 : Winning 30 0x29 0x4004400 :=
  nodePacked 42 1 false
    [(0x6000000000800002, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffbb0bfbb1fbbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x1000030000400000, .force 2 1 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 18 33 (.force 34 50 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 6 7 9))))))))))),
    (0x400040000000, .force 2 1 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62))))),
    (0x80000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.fork 21 23 63))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [2, 21, 38, 50] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2000002022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002002020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_2002000002020,
     True.intro⟩

public theorem win_29_4004800 : Winning 30 0x29 0x4004800 :=
  nodePacked 41 1 false
    [(0x6, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xffbb0bfbb1fb7d0, .force 2 1 (.force 22 60 (.force 42 62 (.force 43 40 (.fork 63 21 23))))),
    (0xe0004d0040a00000, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.fork 12 6 38))))))),
    (0x1000000000400000, .force 10 15 (.force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 49 25 (.fork 33 17 45)))))))]
    [38, 50] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4004004010,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_4004000004010,
     True.intro⟩

public theorem win_29_4006000 : Winning 30 0x29 0x4006000 :=
  nodePacked 6 1 false
    [(0xfffbffbffbff8c06, .force 12 9 (.fork 4 7 8)),
    (0x1300, .force 15 10 (.fork 7 4 11))]
    [4, 7, 38, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2006080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2006010,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002006000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2000002006000,
     True.intro⟩

public theorem win_29_4008010 : Winning 30 0x29 0x4008010 :=
  nodePacked 21 1 false
    [(0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0xffe78df7b0f7fc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd001850080d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 37 53 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))),
    (0x2000000000000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 13 9 (.force 49 25 (.fork 33 17 45)))))))))]
    [1, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4008012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004008010,
     True.intro⟩

public theorem win_29_4008080 : Winning 30 0x29 0x4008080 :=
  nodePacked 12 1 false
    [(0xfffeffdffbff4d10, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40080c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400a080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2004008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008080,
     True.intro⟩

public theorem win_29_4008100 : Winning 30 0x29 0x4008100 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xffe70df7b8f7ed0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0018d0080500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 37 53 (.force 42 63 (.force 47 32 (.force 2 1 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004008100,
     True.intro⟩

public theorem win_29_400a000 : Winning 30 0x29 0x400a000 :=
  nodePacked 12 1 false
    [(0xfffeffdffbff4c06, .force 4 8 (.fork 6 7 9))]
    [4, 6, 7, 8, 9, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008082,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400a080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008084,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_40080c0,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2004008080,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004008080,
     True.intro⟩

public theorem win_29_400c000 : Winning 30 0x29 0x400c000 :=
  nodePacked 12 1 false
    [(0xfffaff9ffbff2c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 37, 38, 48, 50] (by decide +kernel)
    ⟨moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102d_400c042),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008840,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2004008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400400c000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000004008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000400c000,
     True.intro⟩

public theorem win_29_4010002 : Winning 30 0x29 0x4010002 :=
  nodePacked 21 2 false
    [(0xea0ff8dffb0e7054, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1100000000008b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x470012000d00000, .force 15 10 (.force 42 63 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x80020000000000, .force 53 37 (.force 15 10 (.force 11 7 (.force 63 42 (.force 58 48 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59)))))))))]
    [7, 10, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4010082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4010402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004010002,
     True.intro⟩

public theorem win_29_4010004 : Winning 30 0x29 0x4010004 :=
  nodePacked 21 1 false
    [(0xea0ff8dffb0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x1100000000004340, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xd0000000008880, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 13 9 (.force 49 25 (.fork 33 17 45))))))))),
    (0x30000100000, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x400000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.fork 60 20 30))))))))))),
    (0x420002000800000, .force 42 63 (.force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))))))]
    [10, 42] (by decide +kernel)
    ⟨moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_1840000000c00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004010004,
     True.intro⟩

public theorem win_29_4010010 : Winning 30 0x29 0x4010010 :=
  nodePacked 21 1 false
    [(0x2000000000400006, .force 15 10 (.force 7 11 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))),
    (0xffff8fffb0effc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4010040 : Winning 30 0x29 0x4010040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fffb0eff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x70000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4010200 : Winning 30 0x29 0x4010200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fffb0efdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.force 42 63 (.force 40 43 (.force 45 33 (.fork 60 20 30))))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 37 53 (.force 15 10 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 45 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4010400 : Winning 30 0x29 0x4010400 :=
  nodePacked 21 1 false
    [(0xffff8fffb0efbd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000010000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x2000020000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43))))))))]
    [1, 2, 42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4010402,
     moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_2004008028_1840000000c00),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004010400,
     True.intro⟩

public theorem win_29_4011000 : Winning 30 0x29 0x4011000 :=
  nodePacked 21 1 false
    [(0xe000400020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffb8ffdb0eefd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x1000050000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4018000 : Winning 30 0x29 0x4018000 :=
  nodePacked 21 1 false
    [(0x2102200022022a06, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdedddddfd9dc55d0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 61 41 (.fork 29 17 45)))))),
    (0x20020000000000, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25))))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004018000,
     True.intro⟩

public theorem win_29_4020002 : Winning 30 0x29 0x4020002 :=
  nodePacked 12 2 false
    [(0xfffdfffdfbfdec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_204020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000004020002,
     True.intro⟩

public theorem win_29_4020004 : Winning 30 0x29 0x4020004 :=
  nodePacked 12 1 false
    [(0xfffffffffbfdec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020044,
     True.intro⟩

public theorem win_29_4020010 : Winning 30 0x29 0x4020010 :=
  nodePacked 41 1 false
    [(0x200000002007606, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18)))))))),
    (0x1048104810400040, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 25 57 (.force 21 61 (.fork 42 59 63))))))),
    (0xedb7edb7e9bd8980, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.force 38 51 (.force 44 35 (.fork 60 22 28)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4020040 : Winning 30 0x29 0x4020040 :=
  nodePacked 21 1 false
    [(0x7002000200000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffdf8fdfb0dff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4020200 : Winning 30 0x29 0x4020200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff1fffb0dfdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x40000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))),
    (0x8000000000000000, .force 37 53 (.force 15 10 (.force 1 2 (.force 41 61 (.force 60 22 (.fork 45 30 33))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4020400 : Winning 30 0x29 0x4020400 :=
  nodePacked 12 1 false
    [(0xfbfffbfffbfde006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020600,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40004020400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000004020400,
     True.intro⟩

public theorem win_29_4021000 : Winning 30 0x29 0x4021000 :=
  nodePacked 21 1 false
    [(0xf000180010000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0xfffe1ffeb0defd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 10 11 15))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4028000 : Winning 30 0x29 0x4028000 :=
  nodePacked 21 1 false
    [(0x2001000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x4bfef0dffb0d7bd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x20000000400, .force 37 53 (.force 42 63 (.force 47 32 (.force 2 1 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))),
    (0x94000d0000d00000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 41 61 (.fork 25 51 57)))))))]
    [37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004028000,
     True.intro⟩

public theorem win_29_4040010 : Winning 30 0x29 0x4040010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffffffffbbbbcd80, .force 9 6 (.fork 1 2 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 22, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4040012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4040210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4440010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_d000002,
     True.intro⟩

public theorem win_29_4080010 : Winning 30 0x29 0x4080010 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 63 42 (.force 43 23 (.force 53 37 (.force 58 48 (.force 15 10 (.force 11 7 (.force 47 31 (.force 27 59 (.fork 39 35 51))))))))),
    (0xffff0fffb87ffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4100002 : Winning 30 0x29 0x4100002 :=
  nodePacked 12 2 false
    [(0xfffffffffbefec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020210,
     True.intro⟩

public theorem win_29_4100004 : Winning 30 0x29 0x4100004 :=
  nodePacked 12 1 false
    [(0xfffffffffbefec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020300,
     True.intro⟩

public theorem win_29_4100010 : Winning 30 0x29 0x4100010 :=
  nodePacked 21 1 false
    [(0x2200220002022206, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))))),
    (0xddcdddcdf9cdddc0, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25)))))),
    (0x22002200000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 63 42 (.force 29 46 (.fork 25 17 57)))))))]
    [36, 52] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1004100010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_10000004100010,
     True.intro⟩

public theorem win_29_4100040 : Winning 30 0x29 0x4100040 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0xdddddddfd9cd9990, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2200220022006600, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))))),
    (0x22000000020000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 42 63 (.fork 25 57 59))))))),
    (0x2000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 10 11 15)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4100200 : Winning 30 0x29 0x4100200 :=
  nodePacked 21 1 false
    [(0x2200220240040006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x8dddd9ddbb8b79d0, .force 1 2 (.force 41 61 (.force 37 53 (.force 45 33 (.force 60 22 (.fork 15 10 30)))))),
    (0x5000040000008400, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))),
    (0x22002000400000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 42 63 (.force 43 40 (.force 27 59 (.force 51 39 (.force 34 17 (.force 35 19 (.fork 38 44 46)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4100400 : Winning 30 0x29 0x4100400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xfbfffbfffbef8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4020440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_40004020400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400000004020400,
     True.intro⟩

public theorem win_29_4101000 : Winning 30 0x29 0x4101000 :=
  nodePacked 21 1 false
    [(0x2200220002002206, .force 53 37 (.force 15 10 (.force 11 7 (.force 63 42 (.force 58 48 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))),
    (0xddddddddf9cdcdd0, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x22002200020000, .force 1 2 (.force 13 9 (.force 15 10 (.force 61 41 (.force 45 29 (.force 60 30 (.fork 63 42 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200002 : Winning 30 0x29 0x4200002 :=
  nodePacked 12 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 16, 31, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200012,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_912d_42000000692))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000004200010,
     True.intro⟩

public theorem win_29_4200004 : Winning 30 0x29 0x4200004 :=
  nodePacked 12 1 false
    [(0xffffffff7bdeec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 16, 31] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_42000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200004,
     True.intro⟩

public theorem win_29_4200010 : Winning 30 0x29 0x4200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 16, 31, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200012,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_912d_42000000692))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4210002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_84200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000004200010,
     True.intro⟩

public theorem win_29_4200040 : Winning 30 0x29 0x4200040 :=
  nodePacked 12 1 false
    [(0xffffffff7bde0990, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0x4000, .force 10 15 (.force 1 2 (.force 9 13 (.fork 8 4 11))))]
    [1, 2, 9, 10, 13, 15, 16, 31] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_912d_42000000692))),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_42000004442)),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_42000000642)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4200280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200040,
     True.intro⟩

public theorem win_29_4200200 : Winning 30 0x29 0x4200200 :=
  nodePacked 12 1 false
    [(0xffffffff7bde6006, .force 4 8 (.force 7 6 (.fork 15 10 11))),
    (0x800, .force 10 15 (.force 4 8 (.force 6 7 (.fork 2 1 14))))]
    [4, 6, 7, 8, 10, 15, 16, 31] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_912d_42000000692))),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_902d_42000000642)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200280,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_902d_42000004442)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4210040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_84200040,
     True.intro⟩

public theorem win_29_4200400 : Winning 30 0x29 0x4200400 :=
  nodePacked 12 1 false
    [(0x88ef88ef08cee006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 16, 31, 42, 58] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4210400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40004200400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000004200400,
     True.intro⟩

public theorem win_29_4201000 : Winning 30 0x29 0x4201000 :=
  nodePacked 51 1 false
    [(0x7000600060006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fff17bd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 15 10 (.force 7 11 (.force 6 4 (.force 39 27 (.force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 43 47 (.fork 23 55 63))))))))))),
    (0x800000000, .force 15 10 (.force 17 34 (.force 1 2 (.force 33 49 (.force 18 48 (.force 27 39 (.force 11 7 (.force 43 59 (.force 23 63 (.fork 19 16 31))))))))))]
    [16, 31] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1004000200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_81004000200000,
     True.intro⟩

public theorem win_29_4208000 : Winning 30 0x29 0x4208000 :=
  nodePacked 12 1 false
    [(0x8cee8ccf08ce2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 16, 31, 37, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4218000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2004208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004208000,
     True.intro⟩

public theorem win_29_4210000 : Winning 30 0x29 0x4210000 :=
  nodePacked 31 1 false
    [(0x1002000003356, .force 15 10 (.force 63 47 (.force 23 43 (.force 27 19 (.force 39 51 (.fork 7 11 55)))))),
    (0xfffeffdf7bde4080, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.fork 8 4 11))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 63 47 (.force 23 43 (.force 27 19 (.fork 39 51 55)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_18408_84200001,
     True.intro⟩

public theorem win_29_4400010 : Winning 30 0x29 0x4400010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xbffffbffbbbbcd80, .force 1 2 (.fork 9 6 13)),
    (0x4000040000002000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 18, 30] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4400012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4400210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4440010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e000002,
     True.intro⟩

public theorem win_29_4800002 : Winning 30 0x29 0x4800002 :=
  nodePacked 12 2 false
    [(0xfffffffffb7fec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4800012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4800042,
     True.intro⟩

public theorem win_29_4800004 : Winning 30 0x29 0x4800004 :=
  nodePacked 12 1 false
    [(0xfffffffffb7fec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1429_4808044),
     True.intro⟩

public theorem win_29_4800010 : Winning 30 0x29 0x4800010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xfffffffffb7fcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4800012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4800210,
     True.intro⟩

public theorem win_29_4800040 : Winning 30 0x29 0x4800040 :=
  nodePacked 21 1 false
    [(0x2000020000004406, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0xffff0fffb0fbb90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800200 : Winning 30 0x29 0x4800200 :=
  nodePacked 21 1 false
    [(0x4000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffff0fffb0ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x30000b0000100000, .force 10 15 (.force 37 53 (.force 2 1 (.force 6 14 (.force 7 4 (.force 42 63 (.fork 22 52 62))))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4800400 : Winning 30 0x29 0x4800400 :=
  nodePacked 21 1 false
    [(0x2000020000004046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0xffff0fffb0fbb90, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0xd000090000500000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40004800400,
     True.intro⟩

public theorem win_29_4801000 : Winning 30 0x29 0x4801000 :=
  nodePacked 21 1 false
    [(0x2000000020000006, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 41 60 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))))),
    (0xfffb0ffdb0fefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0004d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_5000002 : Winning 30 0x29 0x5000002 :=
  nodePacked 12 2 false
    [(0xfffffffff0ffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 25, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4040012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4040210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4440010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000002,
     True.intro⟩

public theorem win_29_5000004 : Winning 30 0x29 0x5000004 :=
  nodePacked 12 1 false
    [(0xfffffffff0ffec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 25, 27] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_4048300),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4440100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000004,
     True.intro⟩

public theorem win_29_5000010 : Winning 30 0x29 0x5000010 :=
  nodePacked 21 1 false
    [(0x2000000000400006, .force 15 10 (.force 7 11 (.force 53 37 (.force 63 42 (.force 58 48 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47))))))))),
    (0xffff8fff00fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000010,
     True.intro⟩

public theorem win_29_5000040 : Winning 30 0x29 0x5000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8fff00fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x10000d00000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x8000060000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.force 7 52 (.fork 15 10 11))))))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000040,
     True.intro⟩

public theorem win_29_5000200 : Winning 30 0x29 0x5000200 :=
  nodePacked 41 1 false
    [(0x6000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xffff0fff08ffdd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x90000500000, .force 1 2 (.force 21 61 (.force 42 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18))))))),
    (0x8000040000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))))]
    [25, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_e000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_d000000020,
     True.intro⟩

public theorem win_29_5000400 : Winning 30 0x29 0x5000400 :=
  nodePacked 42 1 false
    [(0x7000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))))),
    (0xffff8fff00ffbd0, .force 21 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x10000d00000, .force 1 2 (.force 9 13 (.force 21 63 (.force 41 61 (.force 25 57 (.force 8 59 (.fork 12 4 6))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21, 25, 27] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_43000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_7000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_b000000020,
     True.intro⟩

public theorem win_29_5008000 : Winning 30 0x29 0x5008000 :=
  nodePacked 21 1 false
    [(0x2202200020022206, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xdddddddfd0dd5dd0, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20020000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 25 51 (.force 29 17 (.fork 63 42 46))))))))]
    [25, 27, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2005008000,
     True.intro⟩

public theorem win_29_6000002 : Winning 30 0x29 0x6000002 :=
  nodePacked 12 2 false
    [(0xf7fffbfff0ffec04, .force 4 8 (.fork 6 7 9)),
    (0x800040000000080, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4400012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4400210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4440010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000002,
     True.intro⟩

end TicTacToe.Qubic
