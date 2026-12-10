module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_4040008000 : Winning 30 0x29 0x4040008000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.fork 41 45 60))))))))))),
    (0xfff50bf3f8f7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xc0008d0080500000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000020000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [45, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_204040008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000004040008000,
     True.intro⟩

public theorem win_29_4080008000 : Winning 30 0x29 0x4080008000 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.force 33 32 (.fork 41 45 60))))))))))),
    (0xfffb1bb7f0f7fd0, .force 63 42 (.force 1 2 (.force 23 43 (.force 41 61 (.fork 22 20 60))))),
    (0x50004c0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000020000000000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000004080008000,
     True.intro⟩

public theorem win_29_4100008000 : Winning 30 0x29 0x4100008000 :=
  nodePacked 41 1 false
    [(0x6, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.force 56 52 (.force 8 24 (.force 4 12 (.force 25 59 (.force 9 57 (.fork 11 10 26))))))))))))),
    (0x8080000000200010, .force 1 2 (.force 9 13 (.force 25 57 (.force 22 60 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0x2f7fd0bebf1f7fc0, .force 2 1 (.force 22 60 (.force 42 62 (.force 63 21 (.fork 43 23 40))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 25 57 (.force 21 61 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x5000290040800000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.fork 21 61 63))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 21 61 (.force 37 53 (.force 22 60 (.force 7 52 (.fork 6 4 12)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200000002 : Winning 30 0x29 0x4200000002 :=
  nodePacked 21 2 false
    [(0x7bdc7b9cfbdc7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 26 48 (.fork 31 16 47)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [17, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4200020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004200000002,
     True.intro⟩

public theorem win_29_4200000004 : Winning 30 0x29 0x4200000004 :=
  nodePacked 63 1 false
    [(0x3fde3b997b9e3b92, .force 21 42 (.force 37 53 (.force 15 10 (.force 26 48 (.fork 31 16 47))))),
    (0x800080004040, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x8400, .force 21 42 (.force 37 53 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 7 52 (.fork 6 4 12))))))))),
    (0x4021442404610000, .force 43 23 (.force 15 10 (.force 11 7 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200000010 : Winning 30 0x29 0x4200000010 :=
  nodePacked 21 1 false
    [(0x70000b0000500006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xffff0bdff8fffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200000200 : Winning 30 0x29 0x4200000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff1bdff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200000400 : Winning 30 0x29 0x4200000400 :=
  nodePacked 21 1 false
    [(0x2000000000004046, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 31 47 (.fork 26 16 48)))))))),
    (0xffff0bdff8fbb90, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000d0000500000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4200001000 : Winning 30 0x29 0x4200001000 :=
  nodePacked 21 1 false
    [(0x2222222020022206, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 47 31 (.fork 39 35 51))))))),
    (0xddd5dd9dddddcdd0, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4202001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004200001000,
     True.intro⟩

public theorem win_29_4200008000 : Winning 30 0x29 0x4200008000 :=
  nodePacked 21 1 false
    [(0x2, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))))),
    (0x4, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 61 (.force 9 13 (.fork 6 4 12))))))))),
    (0x4fffb0b9ff0f7fd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x90004d0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47))))))))),
    (0x2000000000000000, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 41 60 (.force 1 2 (.force 9 13 (.fork 6 4 12)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4400008000 : Winning 30 0x29 0x4400008000 :=
  nodePacked 12 1 false
    [(0xffffbbbbffff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9, 42, 46] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4400008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4400008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_44400008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b0000008000,
     True.intro⟩

public theorem win_29_4800008000 : Winning 30 0x29 0x4800008000 :=
  nodePacked 41 1 false
    [(0x2200000002002206, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 33 45 (.force 48 18 (.fork 32 16 47)))))))),
    (0xcddddd95bddd5dd0, .force 1 2 (.force 13 9 (.force 21 61 (.force 37 53 (.force 33 45 (.fork 49 17 25)))))),
    (0x1022202240020000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 25 57 (.force 42 59 (.fork 21 61 63))))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 57 25 (.force 60 22 (.force 54 51 (.force 20 40 (.force 36 52 (.force 24 48 (.fork 28 16 44)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_5000008000 : Winning 30 0x29 0x5000008000 :=
  nodePacked 37 1 false
    [(0x6, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.force 8 12 (.force 41 60 (.force 55 39 (.force 51 59 (.force 35 19 (.force 34 17 (.fork 33 32 45))))))))))))),
    (0xdddddd8fdddd5dd0, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2202200022022200, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40)))))),
    (0x20000000000, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 60 40 (.force 52 7 (.force 48 56 (.fork 32 16 47))))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_2022000001,
     True.intro⟩

public theorem win_29_6000000002 : Winning 30 0x29 0x6000000002 :=
  nodePacked 6 2 false
    [(0xffffff0fffff7304, .force 15 10 (.fork 7 4 11)),
    (0x8c00, .force 12 9 (.fork 4 7 8))]
    [4, 7, 36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_6000000012,
     moveForcesPacked 12 9 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1069_6000000282),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_7000000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_7000000004,
     True.intro⟩

public theorem win_29_6000000004 : Winning 30 0x29 0x6000000004 :=
  nodePacked 6 1 false
    [(0xffffff0fffffec02, .force 12 9 (.fork 4 7 8)),
    (0x1300, .force 15 10 (.fork 7 4 11))]
    [4, 7, 36, 39] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1069_6000000282),
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_6000000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_7000000004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_7000000002,
     True.intro⟩

public theorem win_29_6000000010 : Winning 30 0x29 0x6000000010 :=
  nodePacked 21 1 false
    [(0x7000030000100006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xffff00fff8fffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x80000400000, .force 10 15 (.force 42 63 (.force 26 58 (.force 1 2 (.force 9 13 (.force 11 8 (.fork 41 56 61))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.force 42 59 (.force 60 22 (.fork 40 20 43)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000010,
     True.intro⟩

public theorem win_29_6000000200 : Winning 30 0x29 0x6000000200 :=
  nodePacked 21 1 false
    [(0x7000030000100006, .force 15 10 (.force 11 7 (.force 63 42 (.force 47 31 (.force 43 23 (.force 27 59 (.fork 39 35 51))))))),
    (0xffff00fff8ffdd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x400000, .force 15 10 (.force 63 42 (.force 47 31 (.force 43 23 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x40000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 43 47))))))))),
    (0x80000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 22 60 (.force 23 20 (.force 26 56 (.force 31 16 (.fork 63 42 47))))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.force 16 31 (.force 48 32 (.force 18 33 (.fork 22 30 60)))))))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000200,
     True.intro⟩

public theorem win_29_6000000400 : Winning 30 0x29 0x6000000400 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x4bff300afb0ffbd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.fork 1 2 61))))),
    (0xc90504d00000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 42 63 (.force 8 59 (.fork 12 4 6))))))),
    (0x400040000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 22 60 (.force 25 57 (.force 19 28 (.force 51 35 (.fork 17 29 34)))))))),
    (0x1000000000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 29 17 (.force 63 42 (.fork 12 6 46))))))),
    (0x2000000000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 9 13 (.force 25 57 (.force 29 17 (.fork 12 6 46))))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 41 61 (.force 25 57 (.force 60 22 (.force 40 20 (.force 42 43 (.force 8 59 (.fork 12 4 6)))))))))]
    [1, 36, 39, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_6000000402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000000400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_26000000400,
     True.intro⟩

public theorem win_29_6000008000 : Winning 30 0x29 0x6000008000 :=
  nodePacked 12 1 false
    [(0xfffeff0ffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 36, 39, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_6000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_6000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_6004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_7000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1006000008000,
     True.intro⟩

public theorem win_29_7000000000 : Winning 30 0x29 0x7000000000 :=
  nodePacked 39 1 false
    [(0x3000006007356, .force 15 10 (.force 51 27 (.force 35 19 (.force 43 47 (.force 34 17 (.force 23 63 (.fork 7 11 55))))))),
    (0xfffcff0ff9ff0080, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.fork 12 4 6))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 51 27 (.force 35 19 (.force 43 47 (.fork 23 55 63))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 51 27 (.force 35 19 (.force 43 47 (.fork 23 55 63)))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_28028_22200001,
     True.intro⟩

public theorem win_29_c000008000 : Winning 30 0x29 0xc000008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfff7ff0ff7ff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 27, 36, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800c000008000,
     True.intro⟩

public theorem win_29_e000000000 : Winning 30 0x29 0xe000000000 :=
  nodePacked 36 1 false
    [(0x2000002002002, .force 15 10 (.force 7 11 (.force 4 6 (.force 20 52 (.force 40 60 (.force 32 44 (.force 48 16 (.fork 12 8 24)))))))),
    (0x8890, .force 1 2 (.force 9 13 (.force 12 6 (.force 48 24 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x40, .force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 48 24 (.force 32 16 (.force 44 40 (.force 33 18 (.force 34 35 (.fork 17 49 51))))))))))),
    (0xfffdff0ffdff0100, .force 15 10 (.force 1 2 (.force 9 13 (.force 7 11 (.fork 6 4 12))))),
    (0x200, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 48 24 (.force 32 16 (.force 40 44 (.fork 20 52 60))))))))),
    (0x5000, .force 2 1 (.force 15 10 (.force 7 11 (.force 4 6 (.force 20 52 (.force 60 40 (.force 22 41 (.force 21 23 (.fork 42 62 63)))))))))]
    [2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28208_22200080,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_28208_22200040,
     True.intro⟩

public theorem win_29_10000004002 : Winning 30 0x29 0x10000004002 :=
  nodePacked 21 2 false
    [(0x80008005c4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 60 22 (.force 56 52 (.fork 26 11 15))))))))),
    (0x70007000500210, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80000000008800, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xff0ffe0fff0f3000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000004004 : Winning 30 0x29 0x10000004004 :=
  nodePacked 6 1 false
    [(0xfffffeffffffac02, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_10000004014,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_69_10000004084,
     True.intro⟩

public theorem win_29_10000004010 : Winning 30 0x29 0x10000004010 :=
  nodePacked 21 1 false
    [(0x30000a0000d00046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4ffff0ffff0fbb80, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000000000, .force 37 53 (.force 1 2 (.force 41 61 (.force 13 9 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000004040 : Winning 30 0x29 0x10000004040 :=
  nodePacked 21 1 false
    [(0x7bde7ade7bde3b92, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4, .force 10 15 (.force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 13 9 (.force 29 25 (.fork 61 41 45))))))))))))),
    (0x8400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 32 16 47)))))))),
    (0x421802184010000, .force 1 2 (.force 10 15 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60)))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000004200 : Winning 30 0x29 0x10000004200 :=
  nodePacked 21 1 false
    [(0x30000a0000d00046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4ffff0ffff0fb990, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.fork 15 10 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000004400 : Winning 30 0x29 0x10000004400 :=
  nodePacked 6 1 false
    [(0x2006, .force 4 7 (.fork 12 8 9)),
    (0xfffffeffffff8990, .force 1 2 (.fork 9 12 13))]
    [9, 12] (by decide +kernel)
    ⟨moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_79_80000002680),
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 7 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_7d_8000000a282)),
     True.intro⟩

public theorem win_29_10000004800 : Winning 30 0x29 0x10000004800 :=
  nodePacked 21 1 false
    [(0x30000a0000d00046, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x4ffff0ffff0fb390, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000005000 : Winning 30 0x29 0x10000005000 :=
  nodePacked 21 1 false
    [(0x7bda7a9efbde2b92, .force 15 10 (.force 37 53 (.force 48 26 (.force 32 16 (.fork 42 47 63))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 41 45 (.fork 1 49 61))))))))),
    (0x440, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 41 45 (.fork 1 2 49))))))))),
    (0x425806104010000, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000d000,
     True.intro⟩

public theorem win_29_10000006000 : Winning 30 0x29 0x10000006000 :=
  nodePacked 21 1 false
    [(0x7bde7ade7bde0bd6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.fork 1 2 61))))))),
    (0x8000040000001000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.fork 1 2 61)))))),
    (0x421802184010000, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43)))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000e000,
     True.intro⟩

public theorem win_29_1000000c000 : Winning 30 0x29 0x1000000c000 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xffff0ffff0f0b90, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0x440, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 52 7 (.force 60 41 (.force 48 56 (.fork 32 16 47)))))))),
    (0xd0000c0000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 49 25 (.fork 33 17 45)))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39))))))))]
    [12, 13] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000d000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000e000,
     True.intro⟩

public theorem win_29_14000000002 : Winning 30 0x29 0x14000000002 :=
  nodePacked 21 2 false
    [(0x7bde7a9f7bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 11 26))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0x8400840080010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))))),
    (0x4000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))),
    (0x21002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000000004 : Winning 30 0x29 0x14000000004 :=
  nodePacked 21 1 false
    [(0xee0edc9dfb9b3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 41 60 (.force 33 45 (.fork 48 18 26))))))),
    (0x4404dc0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0x1171222200040200, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x80000000008000, .force 63 42 (.force 53 37 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.force 1 49 (.force 41 61 (.fork 9 13 57)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000000010 : Winning 30 0x29 0x14000000010 :=
  nodePacked 21 1 false
    [(0x7bde7a9f7bde7bc6, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x421802084018400, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x8000040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000000200 : Winning 30 0x29 0x14000000200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0xffff0bfff0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 37 53 (.force 41 61 (.fork 26 48 56))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000000400 : Winning 30 0x29 0x14000000400 :=
  nodePacked 21 1 false
    [(0x2000000000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 15 26 (.force 7 11 (.force 41 45 (.fork 22 52 60))))))))),
    (0xffff0bfff0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x20000004040, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 15 11 (.force 32 47 (.fork 48 16 26)))))))),
    (0xd0000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000001000 : Winning 30 0x29 0x14000001000 :=
  nodePacked 51 1 false
    [(0x7000704064006, .force 35 19 (.force 15 10 (.force 7 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))),
    (0xfff0feb0fbf1afd0, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000008000 : Winning 30 0x29 0x14000008000 :=
  nodePacked 21 1 false
    [(0x6, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 6 9 (.fork 4 7 8))))))))))),
    (0xfffb0bbff0f7fd0, .force 1 2 (.force 41 61 (.force 63 42 (.force 23 43 (.fork 22 20 60))))),
    (0xd0004c0400d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x2000020000000000, .force 1 2 (.force 53 37 (.force 63 42 (.force 43 23 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000010002 : Winning 30 0x29 0x20000010002 :=
  nodePacked 21 2 false
    [(0x7a0ff0dffb0e7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x880, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x1c0000004400300, .force 15 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0x30002000100000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x84000d0000800000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 38 55 (.force 36 39 (.fork 52 20 22)))))))]
    [10, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000010402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000018002,
     True.intro⟩

public theorem win_29_20000010004 : Winning 30 0x29 0x20000010004 :=
  nodePacked 21 1 false
    [(0x7a0ff0dffb0e3012, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 63 42 (.fork 23 20 43)))))),
    (0x880, .force 15 10 (.force 37 53 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 38 36 (.force 55 4 (.fork 51 27 59))))))))),
    (0x1f0012000100300, .force 15 10 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 13 1 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 51 34 (.fork 27 24 39))))))))))),
    (0x4000000, .force 15 10 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 47 31 (.force 11 7 (.force 27 59 (.fork 39 35 51))))))))),
    (0x84000c0000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38)))))))]
    [6, 10, 14, 15] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208029_20000010444),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000010404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000014004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000018004,
     True.intro⟩

public theorem win_29_20000010010 : Winning 30 0x29 0x20000010010 :=
  nodePacked 21 1 false
    [(0x7a0ff0cffb0e7046, .force 63 42 (.force 15 10 (.force 37 53 (.force 7 11 (.force 22 52 (.fork 23 20 43)))))),
    (0x8c80, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 47 32 (.force 51 34 (.force 35 19 (.force 39 43 (.fork 38 12 36))))))))))),
    (0x1f0013000500300, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0x84000c0004800000, .force 1 2 (.force 13 9 (.force 15 10 (.force 11 7 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000010040 : Winning 30 0x29 0x20000010040 :=
  nodePacked 21 1 false
    [(0x73777177715e3212, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8888888888800080, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))),
    (0x4004d00, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 32 47 (.force 52 7 (.force 36 4 (.fork 40 44 60))))))))),
    (0x400000000008000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x40002000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))]
    [2] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_208029_20000010444),
     True.intro⟩

public theorem win_29_20000010200 : Winning 30 0x29 0x20000010200 :=
  nodePacked 21 1 false
    [(0x7177613771567156, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x8000c000800080, .force 1 2 (.force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 26 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x80898088c088c00, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x40000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x400000000000000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 55 (.force 22 54 (.force 23 20 (.force 25 51 (.force 29 17 (.fork 63 42 43))))))))))),
    (0x8000000000000000, .force 1 2 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.force 17 49 (.force 34 51 (.force 32 35 (.force 42 47 (.force 38 46 (.force 39 36 (.force 55 4 (.fork 7 11 23)))))))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20002010200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_200020000010200,
     True.intro⟩

public theorem win_29_20000010400 : Winning 30 0x29 0x20000010400 :=
  nodePacked 21 1 false
    [(0x90000000d08090, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 42 63 (.force 47 32 (.force 51 34 (.force 35 19 (.force 39 43 (.fork 38 12 36))))))))))),
    (0x40084011007240, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 32 47 (.force 52 7 (.force 36 4 (.fork 40 44 60))))))))),
    (0x7f0ff13fee0e0900, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x8000008000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48))))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45)))))))))))]
    [1, 2, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000010402,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000010404,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20020000010400,
     True.intro⟩

public theorem win_29_20000011000 : Winning 30 0x29 0x20000011000 :=
  nodePacked 21 1 false
    [(0x73f7613771566356, .force 63 42 (.force 43 23 (.force 15 10 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))),
    (0xc000800080, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25))))))),
    (0x4008c00, .force 42 63 (.force 2 1 (.force 22 62 (.force 23 20 (.force 37 53 (.force 7 52 (.force 55 39 (.fork 4 6 38)))))))),
    (0x8c089c088a080000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20000018000 : Winning 30 0x29 0x20000018000 :=
  nodePacked 21 1 false
    [(0x10, .force 1 2 (.force 9 13 (.force 12 6 (.force 53 37 (.force 63 42 (.force 29 46 (.force 48 58 (.force 33 18 (.fork 17 25 49))))))))),
    (0x80800080000040, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x777739bb7ddc0880, .force 42 63 (.force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 38 55 (.force 34 46 (.fork 51 17 25)))))))),
    (0x808400402027700, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x4000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 53 37 (.force 63 42 (.force 46 29 (.force 48 58 (.force 36 24 (.force 20 52 (.fork 23 22 43))))))))))),
    (0x8000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 37 53 (.force 38 55 (.force 36 39 (.force 48 24 (.force 33 18 (.force 17 49 (.fork 25 29 51)))))))))))]
    [1, 2] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000018002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20000018004,
     True.intro⟩

public theorem win_29_20002000002 : Winning 30 0x29 0x20002000002 :=
  nodePacked 21 2 false
    [(0x79de79df79de79d4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 7 6 (.fork 15 11 26)))))))))),
    (0x21802080010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x4000000, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 7 6 (.fork 15 10 11)))))))))),
    (0x8400040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [9, 15, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20002000202,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20002008002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_200020002000002,
     True.intro⟩

public theorem win_29_20002000004 : Winning 30 0x29 0x20002000004 :=
  nodePacked 9 1 false
    [(0xfffffdfffdff6082, .force 10 15 (.force 12 6 (.fork 8 4 11))),
    (0x910, .force 15 10 (.force 13 1 (.fork 12 6 14)))]
    [6, 10, 12, 15] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000200404,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000200044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000208004,
     moveForcesPacked 12 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1069_4000408300),
     True.intro⟩

public theorem win_29_20002000010 : Winning 30 0x29 0x20002000010 :=
  nodePacked 9 1 false
    [(0x4, .force 15 10 (.force 13 1 (.fork 12 6 14))),
    (0xfffffdfffdffddc0, .fork 1 2 13),
    (0x2000, .force 2 1 (.force 10 15 (.fork 6 12 14)))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000200802,
     True.intro⟩

public theorem win_29_20002000040 : Winning 30 0x29 0x20002000040 :=
  nodePacked 21 1 false
    [(0x79de79de79de7996, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x8400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47))))))))),
    (0x800184010000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x21002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 47 31 (.force 39 35 (.fork 27 51 59))))))),
    (0x40000000000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.force 26 48 (.force 30 18 (.fork 60 40 45))))))))),
    (0x8400000000000000, .force 2 1 (.force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.force 60 40 (.force 30 45 (.fork 26 18 48)))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20002000240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_200020002000040,
     True.intro⟩

public theorem win_29_20002000200 : Winning 30 0x29 0x20002000200 :=
  nodePacked 57 1 false
    []
    [1, 2, 4, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000030001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000020010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000008010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000080010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000810001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_1000011810001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000010010001,
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym27 (by decide +kernel) (by decide +kernel) win_110e80000_1000002130001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000004010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000050001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000040010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000410001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_201000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_3000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_2001000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_21000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_801000000010001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_9000010810001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_8001000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_81000000010001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_101000010810001)),
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_1001000010810001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_11000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_401000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_5000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_4001000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_41000000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010201,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010003,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000012001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010021,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010801,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010009,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000018001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010081,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010101,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_1000010811001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010011,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010401,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010005,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000014001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000000010041,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1020000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000200010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1200000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1002000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1080000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000800010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1800000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1008000010001,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102780000_1010010810001)),
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1100000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1001000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1040000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1000400010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1400000010001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_102280000_1004000010001,
     True.intro⟩

public theorem win_29_20002000400 : Winning 30 0x29 0x20002000400 :=
  nodePacked 9 1 false
    [(0xfffffdfffdffd9d0, .fork 1 2 13)]
    [1, 2, 13] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000200042,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000200044,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_229_2000202040,
     True.intro⟩

public theorem win_29_20002001000 : Winning 30 0x29 0x20002001000 :=
  nodePacked 51 1 false
    [(0x3104700070006, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63)))))),
    (0xfdf4edb0fdf0edd0, .force 19 35 (.force 1 2 (.force 17 34 (.force 18 16 (.fork 33 48 49))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 7 11 (.force 4 6 (.force 39 27 (.force 23 55 (.fork 43 47 63))))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1022200000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1222000000000,
     True.intro⟩

public theorem win_29_20002002000 : Winning 30 0x29 0x20002002000 :=
  nodePacked 37 1 false
    [(0x79de79def9de59d6, .force 15 10 (.force 21 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x4008400, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x8401840100010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 22 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))),
    (0x20000000200000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 20 36 (.force 60 40 (.fork 48 26 56)))))))]
    [9, 57] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_4000400050,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_40004000400010,
     True.intro⟩

public theorem win_29_20002008000 : Winning 30 0x29 0x20002008000 :=
  nodePacked 48 1 false
    [(0xfdf4edb0fdf07dd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x8000e000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))))),
    (0x2104000000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51)))))]
    [1, 2, 9, 16, 32, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8022000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8022000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8022200000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8022000000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8022000000100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8222000000000,
     True.intro⟩

public theorem win_29_20040000002 : Winning 30 0x29 0x20040000002 :=
  nodePacked 21 2 false
    [(0x7bde79df3bde7bd4, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 7 6 (.fork 15 11 26)))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 8 4 (.force 9 6 (.force 24 36 (.force 23 43 (.force 40 56 (.fork 20 22 60))))))))))))))),
    (0x21802080010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 55 38 (.force 63 42 (.fork 23 39 43)))))),
    (0x4000000, .force 63 42 (.force 43 23 (.force 53 37 (.force 58 48 (.force 15 10 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x8400040000000000, .force 15 10 (.force 7 11 (.force 4 6 (.force 37 53 (.force 22 52 (.force 23 20 (.fork 55 38 39)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040000004 : Winning 30 0x29 0x20040000004 :=
  nodePacked 21 1 false
    [(0x7bde79de3bde7bd2, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 15 10 26))))),
    (0x400, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 29 25 (.force 12 46 (.force 9 6 (.fork 1 13 49))))))))))),
    (0x8401840180010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 23 20 (.force 55 39 (.fork 4 6 38))))))),
    (0x4000000, .force 63 42 (.force 43 23 (.force 53 37 (.force 15 10 (.force 58 48 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x20002000000000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040000010 : Winning 30 0x29 0x20040000010 :=
  nodePacked 48 1 false
    [(0xc200e000a0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xfff2ddd0bff0ffc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x100010000, .force 2 1 (.force 15 10 (.force 37 26 (.force 21 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))))),
    (0x2000040000, .force 1 2 (.force 16 32 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 6 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040000200 : Winning 30 0x29 0x20040000200 :=
  nodePacked 48 1 false
    [(0xc200e000a0006, .force 32 16 (.force 15 10 (.force 37 26 (.force 42 47 (.fork 21 53 63))))),
    (0xfdf2ddd0bdf0fdd0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x100010000, .force 2 1 (.force 15 10 (.force 37 26 (.force 21 53 (.force 42 63 (.force 22 62 (.fork 7 11 52))))))),
    (0x2000040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [25, 57] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_40022200000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_40220200000000,
     True.intro⟩

public theorem win_29_20040000400 : Winning 30 0x29 0x20040000400 :=
  nodePacked 21 1 false
    [(0x6, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0x500000009072d0, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.fork 1 2 49)))))))),
    (0x7f0ff13fbf0f0900, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 38 55 (.force 22 54 (.force 23 20 (.fork 63 42 43)))))))),
    (0x80000000408000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.fork 42 59 63))))))))),
    (0x8c000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 15 11 (.force 32 47 (.fork 48 16 26)))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 22 52 (.force 26 48 (.force 31 16 (.force 63 47 (.fork 23 20 43))))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 63 42 (.force 31 47 (.force 26 16 (.force 37 48 (.force 22 52 (.fork 23 20 43))))))))))),
    (0x8000000000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.force 8 4 (.force 35 19 (.force 42 59 (.force 32 47 (.force 48 16 (.fork 15 14 26)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040001000 : Winning 30 0x29 0x20040001000 :=
  nodePacked 37 1 false
    [(0x7bde70df3bde6bd6, .force 15 10 (.force 21 53 (.force 63 42 (.force 31 47 (.fork 26 16 48))))),
    (0x4008400, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x84018d0080010000, .force 15 10 (.force 7 11 (.force 4 6 (.force 22 52 (.force 21 53 (.force 23 20 (.fork 55 38 39))))))),
    (0x20000000200000, .force 15 10 (.force 7 11 (.force 4 6 (.force 52 22 (.force 20 36 (.force 60 40 (.fork 48 26 56)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20040008000 : Winning 30 0x29 0x20040008000 :=
  nodePacked 12 1 false
    [(0xefffddffbfff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_c008008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8004008008000,
     True.intro⟩

public theorem win_29_24000000010 : Winning 30 0x29 0x24000000010 :=
  nodePacked 21 1 false
    [(0x7eda6996fbde33c6, .force 15 10 (.force 37 53 (.force 42 63 (.force 48 26 (.fork 32 16 47))))),
    (0x400, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 20 23 (.force 32 47 (.force 48 16 (.fork 15 11 26))))))))),
    (0x800, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 20 23 (.force 32 47 (.force 48 16 (.fork 15 10 26))))))))),
    (0x125002100014000, .force 15 10 (.force 11 7 (.force 63 42 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))),
    (0x8000, .force 1 2 (.force 13 9 (.force 53 37 (.force 63 42 (.force 48 58 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51))))))))),
    (0x4000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 20 23 (.force 32 47 (.force 48 16 (.fork 15 10 11))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 25 49 (.force 17 29 (.force 26 48 (.force 27 24 (.fork 51 34 39))))))))),
    (0x8000800000000000, .force 1 2 (.force 13 9 (.force 15 10 (.force 37 53 (.force 48 26 (.force 33 18 (.fork 49 17 25)))))))]
    [35, 44] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_24800000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_124000000010,
     True.intro⟩

end TicTacToe.Qubic
