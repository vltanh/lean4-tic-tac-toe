module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_1004000200 : Winning 30 0x29 0x1004000200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0ffe1fbf0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_1004000400 : Winning 30 0x29 0x1004000400 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xffff8effb0ffbd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000010000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_41004000400,
     True.intro⟩

public theorem win_29_1004001000 : Winning 30 0x29 0x1004001000 :=
  nodePacked 37 1 false
    [(0x2202200022022006, .force 15 10 (.force 7 11 (.force 21 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xdddcddcfd8ddcdd0, .force 1 2 (.force 13 9 (.force 25 49 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000200, .force 2 1 (.force 21 53 (.force 15 10 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x20000000200000, .force 15 10 (.force 7 11 (.force 1 2 (.force 22 52 (.force 41 60 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))))]
    [24, 48] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_440020001000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_8000040020001000,
     True.intro⟩

public theorem win_29_1004008000 : Winning 30 0x29 0x1004008000 :=
  nodePacked 37 1 false
    [(0x2202200022022206, .force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0xddddddcfd9dd5dd0, .force 1 2 (.force 13 9 (.force 21 53 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))),
    (0x20000000000, .force 2 1 (.force 21 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x20000000000000, .force 1 2 (.force 13 9 (.force 49 25 (.force 33 17 (.force 41 45 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_208028_42020000001,
     True.intro⟩

public theorem win_29_2000200002 : Winning 30 0x29 0x2000200002 :=
  nodePacked 4 2 false
    [(0xdffffddfffdf7304, .force 7 6 (.fork 15 10 11)),
    (0x8c00, .force 12 8 (.fork 6 7 9))]
    [6, 7, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_2000200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_2000200082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_22000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_2000002000200002,
     True.intro⟩

public theorem win_29_2000200004 : Winning 30 0x29 0x2000200004 :=
  nodePacked 12 1 false
    [(0xffffffdfffdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14)))]
    [6, 9] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1429_2000208044),
     moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_2000208140),
     True.intro⟩

public theorem win_29_2000200010 : Winning 30 0x29 0x2000200010 :=
  nodePacked 38 1 false
    [(0x40, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 50 (.force 41 56 (.force 35 44 (.force 51 19 (.force 34 17 (.force 46 42 (.force 30 62 (.fork 22 18 60))))))))))))),
    (0xedb5ed97ed9f8980, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28))))))),
    (0x124a100812003200, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 62 22 (.fork 46 30 34))))))),
    (0x404000, .force 10 15 (.force 1 2 (.force 9 13 (.force 12 6 (.force 8 11 (.force 25 51 (.force 42 59 (.force 46 34 (.force 41 57 (.force 43 40 (.fork 63 23 29)))))))))))]
    [1, 2, 10, 41] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20002000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20002000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20002000042,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208a08_20006000082),
     True.intro⟩

public theorem win_29_2000200040 : Winning 30 0x29 0x2000200040 :=
  nodePacked 51 1 false
    [(0x2007020722060002, .force 19 35 (.force 15 10 (.force 27 39 (.force 23 31 (.force 43 63 (.fork 11 7 59)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xdff0fdd0ddd1ff90, .force 2 1 (.force 34 17 (.force 18 50 (.force 35 19 (.fork 33 32 48))))),
    (0x80000, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.fork 43 47 63)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000200200 : Winning 30 0x29 0x2000200200 :=
  nodePacked 51 1 false
    [(0x7000602072006, .force 15 10 (.force 39 27 (.force 35 19 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0xfff0ffd1fdd0ddd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_2000200400 : Winning 30 0x29 0x2000200400 :=
  nodePacked 12 1 false
    [(0x8cef8ccf8ccfe006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000200440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2000200440,
     True.intro⟩

public theorem win_29_2000208000 : Winning 30 0x29 0x2000208000 :=
  nodePacked 12 1 false
    [(0x8cee8ccf88cf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 48] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_2000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_2004208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000208000,
     True.intro⟩

public theorem win_29_2004000010 : Winning 30 0x29 0x2004000010 :=
  nodePacked 21 1 false
    [(0x4, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 61 (.force 9 13 (.force 12 6 (.force 25 57 (.fork 29 17 46))))))))),
    (0xffef8dffb0f7fc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000050000100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34))))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 29 17 (.fork 63 42 46))))))),
    (0x1000000800000, .force 15 10 (.force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22)))))),
    (0x2000000000000000, .force 63 42 (.force 23 43 (.force 22 20 (.force 41 60 (.force 1 2 (.force 9 13 (.force 12 6 (.force 25 57 (.fork 29 17 46)))))))))]
    [1, 15, 41] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_22004000010,
     True.intro⟩

public theorem win_29_4000020002 : Winning 30 0x29 0x4000020002 :=
  nodePacked 21 2 false
    [(0x7bdc7b9cfbdc7bd4, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0x400, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 26 48 (.fork 31 16 47)))))))),
    (0x8000, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))))),
    (0x8401840104010000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x20002000000000, .force 15 10 (.force 7 11 (.force 63 42 (.force 23 43 (.force 39 55 (.force 27 51 (.fork 31 19 47)))))))]
    [33, 49] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4200020002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_2004000020002,
     True.intro⟩

public theorem win_29_4000020004 : Winning 30 0x29 0x4000020004 :=
  nodePacked 12 1 false
    [(0xffffffbffffdec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 9 11 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 1 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_147d_40200c382)))),
     True.intro⟩

public theorem win_29_4000020200 : Winning 30 0x29 0x4000020200 :=
  nodePacked 21 1 false
    [(0x70000a0000d00006, .force 15 10 (.force 37 53 (.force 42 63 (.force 32 47 (.fork 48 16 26))))),
    (0xffff1bfff0dfdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 41 61 (.force 26 56 (.fork 37 48 53))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000020400 : Winning 30 0x29 0x4000020400 :=
  nodePacked 21 1 false
    [(0x3000000000004046, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 15 11 (.force 31 47 (.fork 26 16 48)))))))),
    (0xffff1bfff0dbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xc0000c0000900000, .force 37 53 (.force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 41 61 (.fork 22 52 60))))))),
    (0x20000400000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000021000 : Winning 30 0x29 0x4000021000 :=
  nodePacked 21 1 false
    [(0x70004b0020500006, .force 15 10 (.force 37 53 (.force 26 48 (.force 31 16 (.fork 63 42 47))))),
    (0xff7b0bfdd8defd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x8000040000000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 37 53 (.force 41 61 (.fork 22 52 60))))))]
    [25, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_4002021000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8004000021000,
     True.intro⟩

public theorem win_29_4000028000 : Winning 30 0x29 0x4000028000 :=
  nodePacked 21 1 false
    [(0x2, .force 53 37 (.force 63 42 (.force 23 43 (.force 20 22 (.force 40 60 (.force 48 58 (.force 32 16 (.force 36 44 (.force 12 24 (.fork 4 8 52)))))))))),
    (0x2000000000000004, .force 53 37 (.force 63 42 (.force 23 43 (.force 22 20 (.force 48 58 (.force 18 33 (.force 26 30 (.fork 16 31 32)))))))),
    (0xfff70bf7f8d7fd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x5000890080100000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x400000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 48 18 (.force 42 63 (.fork 32 16 47))))))),
    (0x20000000000, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 20 23 (.force 52 7 (.force 60 40 (.force 48 56 (.fork 32 16 47))))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 6 4 12))))))),
    (0x8000000000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 41 61 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 60 20 22)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_4000200002 : Winning 30 0x29 0x4000200002 :=
  nodePacked 4 2 false
    [(0xdffffdbfffdfec04, .force 6 7 (.fork 12 8 9)),
    (0x1300, .force 15 10 (.fork 7 6 11))]
    [6, 7, 41, 61] (by decide +kernel)
    ⟨moveForcesPacked 12 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102b_20000200214),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_4000200082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_24000200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_39_2000004000200002,
     True.intro⟩

public theorem win_29_4000200004 : Winning 30 0x29 0x4000200004 :=
  nodePacked 48 1 false
    [(0xee6efd0dbb9b3302, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0x1110001040400080, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 8 11 (.fork 12 4 6))))))))),
    (0x8000008800, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0x4000, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))))))),
    (0x200000000, .force 16 32 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.force 22 60 (.force 18 30 (.force 19 17 (.force 25 28 (.force 27 24 (.fork 51 35 39)))))))))))]
    [4, 6, 10, 18, 26, 37, 41, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4210004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_4200044,
     moveForcesPacked 16 32 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21019_4004200104),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_6200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_20004200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_84200004,
     True.intro⟩

public theorem win_29_4000200010 : Winning 30 0x29 0x4000200010 :=
  nodePacked 55 1 false
    [(0x4c0000010040, .force 2 1 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 59 63 (.force 34 17 (.force 18 50 (.force 33 48 (.fork 35 19 32)))))))))),
    (0x4000000004100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))),
    (0xf770b33177003000, .force 1 2 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))))))),
    (0x80000000, .force 1 2 (.force 15 10 (.force 7 11 (.force 39 23 (.force 51 27 (.force 19 35 (.force 17 34 (.force 33 49 (.fork 18 16 48)))))))))]
    [1, 2, 7, 9, 10, 11, 15, 17, 18, 19, 20, 22, 23, 27, 33, 34, 35, 39, 48, 49, 51, 59] (by decide +kernel)
    ⟨transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_801048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_101048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_1068,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_80000000001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_10000000001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_20000000001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_2000001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_81048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_11048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_21048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_104c,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_1049,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_104a,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_2000000001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_80001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_10001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_20001048,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_202680000_3000010040008),
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_4001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_8001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_2001048,
     transportedSparse sym63 (by decide +kernel) (by decide +kernel) win_600280_200000000001048,
     True.intro⟩

public theorem win_29_4000200040 : Winning 30 0x29 0x4000200040 :=
  nodePacked 51 1 false
    [(0x5000722070002, .force 35 19 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xff32ffb0dd90ff80, .force 35 19 (.force 34 17 (.force 33 32 (.force 18 48 (.fork 2 1 50))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.force 14 12 (.fork 48 26 50)))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [4, 22, 54, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4250000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_4640000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_44240000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_84240000,
     True.intro⟩

public theorem win_29_4000200200 : Winning 30 0x29 0x4000200200 :=
  nodePacked 48 1 false
    [(0xc000d020b1006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 22 30 (.fork 41 56 60)))))),
    (0xff72ffb0fdd0edc0, .force 16 32 (.force 18 33 (.force 17 19 (.force 34 51 (.fork 2 1 50))))),
    (0x200040000, .force 2 1 (.force 32 16 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 36 24 (.force 40 44 (.fork 20 52 60)))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_204210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_284200000,
     True.intro⟩

public theorem win_29_4000200400 : Winning 30 0x29 0x4000200400 :=
  nodePacked 48 1 false
    [(0xdf72fdb0ffd0fbc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x2000020000080000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35))))),
    (0x800000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x4000000000000, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))]
    [1, 2, 4, 16, 17, 18, 32, 33, 34, 51, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200020,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200040,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200100,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200200,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404200400,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_404208000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_484200000,
     True.intro⟩

public theorem win_29_4000201000 : Winning 30 0x29 0x4000201000 :=
  nodePacked 51 1 false
    [(0x7441601070006, .force 15 10 (.force 7 11 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))),
    (0xff70bba1fed0efc0, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [4, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1000084200000,
     True.intro⟩

public theorem win_29_4000208000 : Winning 30 0x29 0x4000208000 :=
  nodePacked 48 1 false
    [(0x4, .force 32 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 1 49 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.fork 40 44 60))))))))))),
    (0xdf72fdb0ffd07fc0, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0x10000, .force 1 2 (.force 33 18 (.force 17 49 (.force 34 51 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 35 44))))))))))),
    (0x200c020e000e0000, .force 1 2 (.force 9 13 (.force 12 6 (.force 4 8 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))]
    [1, 4, 32, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004200002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000004210000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_2100b_8000004200104),
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8000084200000,
     True.intro⟩

public theorem win_29_4004000010 : Winning 30 0x29 0x4004000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7bffbffbdf8d80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 14, 21, 50, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004000210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4004004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80004004000010,
     True.intro⟩

public theorem win_29_4004002000 : Winning 30 0x29 0x4004002000 :=
  nodePacked 6 1 false
    [(0x8406, .force 4 7 (.fork 12 8 9)),
    (0xfffbffbffbff1b90, .force 2 1 (.fork 10 14 15))]
    [14, 50] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002006000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_2002002004000,
     True.intro⟩

public theorem win_29_4004004000 : Winning 30 0x29 0x4004004000 :=
  nodePacked 50 1 false
    [(0x3250, .force 2 1 (.force 34 18 (.force 51 17 (.force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 23 31 (.fork 43 59 63))))))))),
    (0xffbaff9ffbbf0080, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.fork 8 4 11))))),
    (0x41002000400100, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1, 2, 10, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_4004004000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_4004004000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_4004404000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_4004804000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_24009_c004004000000,
     True.intro⟩

public theorem win_29_8000200010 : Winning 30 0x29 0x8000200010 :=
  nodePacked 38 1 false
    [(0x8000000000040, .force 1 2 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 26 50 (.force 41 56 (.force 22 60 (.force 18 30 (.fork 48 33 37)))))))))),
    (0x9bb3b93bb39f3b80, .force 10 15 (.force 2 1 (.force 14 6 (.force 26 50 (.force 42 58 (.force 46 34 (.fork 62 22 30))))))),
    (0x4000, .force 1 2 (.force 9 13 (.force 12 6 (.force 10 15 (.force 51 25 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))),
    (0x40020008408000, .force 1 2 (.force 9 13 (.force 12 6 (.force 51 25 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))),
    (0x6404440444000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 25 51 (.force 41 57 (.force 44 35 (.fork 60 22 28)))))))]
    [1, 2, 10] (by decide +kernel)
    ⟨transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000802,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000082,
     transportedSparse sym74 (by decide +kernel) (by decide +kernel) win_208208_20020000042,
     True.intro⟩

public theorem win_29_8000200400 : Winning 30 0x29 0x8000200400 :=
  nodePacked 12 1 false
    [(0xffffff7fffdfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000200600,
     True.intro⟩

public theorem win_29_8000201000 : Winning 30 0x29 0x8000201000 :=
  nodePacked 48 1 false
    [(0xe000500030006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xdff0fd78ffd0efd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x2000020000080000, .force 1 2 (.force 32 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8000208000 : Winning 30 0x29 0x8000208000 :=
  nodePacked 12 1 false
    [(0xfff7ff7ff7df6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 27, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8008208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8008000208000,
     True.intro⟩

public theorem win_29_8004000002 : Winning 30 0x29 0x8004000002 :=
  nodePacked 12 2 false
    [(0xffffff7ffbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000042,
     True.intro⟩

public theorem win_29_8004000004 : Winning 30 0x29 0x8004000004 :=
  nodePacked 12 1 false
    [(0xffffff7ffbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8004000044,
     True.intro⟩

public theorem win_29_8004000010 : Winning 30 0x29 0x8004000010 :=
  nodePacked 21 1 false
    [(0xa000080040040006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4ffff07fbb8bffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0x30000100000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x1000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8004000040 : Winning 30 0x29 0x8004000040 :=
  nodePacked 21 1 false
    [(0x5100000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0x2efff87ffb0ff790, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0x8000050000d00800, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8004000200 : Winning 30 0x29 0x8004000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff17ffb0ffdd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xa0000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8004000400 : Winning 30 0x29 0x8004000400 :=
  nodePacked 21 1 false
    [(0x802, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 35 34 (.force 41 45 (.force 40 43 (.fork 44 36 38))))))))),
    (0x4, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 1 61 (.force 13 9 (.fork 49 17 25))))))))),
    (0x2efff87ffb0ff3d0, .force 42 63 (.force 2 1 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd100010000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))),
    (0x20000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 17 49 (.fork 34 35 51)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_48004000400,
     True.intro⟩

public theorem win_29_8004001000 : Winning 30 0x29 0x8004001000 :=
  nodePacked 21 1 false
    [(0xe000180010000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffe17feb0fefd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000040000d00000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000200002 : Winning 30 0x29 0x10000200002 :=
  nodePacked 12 2 false
    [(0xdffffcffffdfec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 9 6 (.force 10 15 (.fork 8 4 11))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4400200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000400200010,
     True.intro⟩

public theorem win_29_10000200004 : Winning 30 0x29 0x10000200004 :=
  nodePacked 12 1 false
    [(0xfffffeffffdfec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400200300,
     True.intro⟩

public theorem win_29_10000200010 : Winning 30 0x29 0x10000200010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff70feb1ffd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 15 10 (.force 1 2 (.force 17 34 (.force 33 49 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.force 19 31 (.fork 18 16 48))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_10004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_10080210000,
     True.intro⟩

public theorem win_29_10000200040 : Winning 30 0x29 0x10000200040 :=
  nodePacked 51 1 false
    [(0x3000704070002, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xfff4fef07bd0ff90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80080000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000200200 : Winning 30 0x29 0x10000200200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0fef1ffd0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 22 54 (.force 42 62 (.fork 34 17 46)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000200400 : Winning 30 0x29 0x10000200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 6 9 (.fork 4 7 8)),
    (0xfffffeffffdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400200440,
     True.intro⟩

public theorem win_29_10000201000 : Winning 30 0x29 0x10000201000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fef1ffd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10000208000 : Winning 30 0x29 0x10000208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 6 9 (.fork 4 7 8)),
    (0xfffffeffffdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400208040,
     True.intro⟩

public theorem win_29_10004000002 : Winning 30 0x29 0x10004000002 :=
  nodePacked 12 2 false
    [(0xfffffefffbffec04, .force 6 9 (.fork 4 7 8)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_404000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_404000210,
     True.intro⟩

public theorem win_29_10004000004 : Winning 30 0x29 0x10004000004 :=
  nodePacked 12 1 false
    [(0xfffffefffbffec02, .force 6 9 (.fork 4 7 8)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_404008300),
     True.intro⟩

public theorem win_29_10004000010 : Winning 30 0x29 0x10004000010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fef1fbf0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 21 29 (.fork 41 57 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10004000040 : Winning 30 0x29 0x10004000040 :=
  nodePacked 21 1 false
    [(0x2000020000004406, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0x4bfff0fffb0fbb90, .force 1 2 (.force 41 61 (.force 22 60 (.force 63 42 (.fork 23 20 43))))),
    (0x94000c0000d00000, .force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10004000200 : Winning 30 0x29 0x10004000200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0fef1fbf0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_10004000400 : Winning 30 0x29 0x10004000400 :=
  nodePacked 42 1 false
    [(0x2000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 6 7 (.fork 12 8 9)))))))))),
    (0x59dcd8dfd9dd9090, .force 21 63 (.force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x202200022026b40, .force 21 63 (.force 2 1 (.force 37 53 (.force 32 47 (.force 22 62 (.force 48 16 (.force 52 7 (.fork 60 41 56)))))))),
    (0x421002000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 4 7 (.force 21 63 (.force 41 61 (.force 38 55 (.fork 22 54 60))))))))]
    [21, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_42000100020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8000002000100020,
     True.intro⟩

public theorem win_29_10004001000 : Winning 30 0x29 0x10004001000 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 11 7 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0xfffe0ffeb0fefd0, .force 1 2 (.force 41 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0xd0001c0010d00000, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_20004000002 : Winning 30 0x29 0x20004000002 :=
  nodePacked 12 2 false
    [(0xdefffdfffbdfe404, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 11, 21, 56, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004000210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004000010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80004004000010,
     True.intro⟩

public theorem win_29_20004000004 : Winning 30 0x29 0x20004000004 :=
  nodePacked 12 1 false
    [(0xfefffdfffbffe402, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 11, 56] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_912d_40000400e12))),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004000100,
     True.intro⟩

public theorem win_29_20004000010 : Winning 30 0x29 0x20004000010 :=
  nodePacked 21 1 false
    [(0x206000442072206, .force 53 37 (.force 63 42 (.force 43 23 (.force 58 48 (.force 15 10 (.force 47 31 (.force 39 35 (.force 11 7 (.fork 27 51 59))))))))),
    (0x78d879d8399055c0, .force 42 63 (.force 1 2 (.force 13 9 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))),
    (0x8000, .force 1 2 (.force 9 13 (.force 12 6 (.force 37 53 (.force 63 42 (.force 29 46 (.force 17 25 (.force 33 49 (.force 18 48 (.force 19 16 (.fork 51 34 35))))))))))),
    (0x8001800380480000, .force 1 2 (.force 13 9 (.force 15 10 (.force 11 7 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.fork 12 14 38))))))))),
    (0x400040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 11 8 (.force 12 6 (.force 63 42 (.force 29 46 (.force 25 17 (.force 43 23 (.force 59 27 (.fork 51 38 55)))))))))))]
    [11, 37, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004000810,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_22004000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100020004000010,
     True.intro⟩

public theorem win_29_20004000040 : Winning 30 0x29 0x20004000040 :=
  nodePacked 21 1 false
    [(0x2, .force 53 37 (.force 15 10 (.force 11 7 (.force 63 42 (.force 58 48 (.force 47 31 (.force 43 23 (.force 39 35 (.fork 27 51 59))))))))),
    (0x2000000000000404, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 49 1 (.fork 25 13 29))))))))),
    (0xacef9dffb9f7310, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0xd411000000000080, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 12 38 (.fork 15 10 14)))))))),
    (0x408000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 55 4 (.fork 63 42 59))))))))),
    (0x40000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x20000000000000, .force 1 2 (.force 9 13 (.force 10 15 (.force 11 8 (.force 63 42 (.force 43 23 (.force 59 27 (.force 51 55 (.force 17 34 (.force 19 35 (.force 18 16 (.fork 33 48 49))))))))))))]
    [11, 37, 56] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004000840,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 42 63 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 2 1 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 22 62 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 20 23 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 60 40 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym2 (by decide +kernel) (by decide +kernel) win_100400700d208_c023008402440)))))),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100020004000040,
     True.intro⟩

public theorem win_29_20004000400 : Winning 30 0x29 0x20004000400 :=
  nodePacked 42 1 false
    [(0x2000000000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xace78de7b0e7350, .force 21 63 (.force 2 1 (.force 37 53 (.force 32 47 (.force 48 16 (.force 22 62 (.force 20 23 (.force 60 40 (.fork 52 7 56))))))))),
    (0x5010810180d18080, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 8 59 (.force 12 4 (.force 17 29 (.fork 51 34 38))))))))),
    (0x2000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 33 32 (.force 38 46 (.force 54 22 (.force 53 52 (.fork 48 18 58))))))))))))))),
    (0x421000000000000, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 63 21 (.force 23 43 (.force 55 39 (.force 51 59 (.force 34 17 (.force 35 19 (.force 32 33 (.force 38 46 (.force 37 47 (.fork 22 52 54))))))))))))))]
    [11, 21, 56, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_20004000a0,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_20040d_42000400022),
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_10002000400020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_8000002000400020,
     True.intro⟩

public theorem win_29_20004000800 : Winning 30 0x29 0x20004000800 :=
  nodePacked 56 1 false
    [(0x2204002002008080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 40 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))))),
    (0xdcfafd9ff9df2000, .force 2 1 (.force 10 15 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0x4000204000, .force 1 2 (.force 9 13 (.force 10 15 (.force 12 6 (.force 8 4 (.force 24 40 (.force 48 36 (.force 33 18 (.force 17 49 (.force 34 51 (.fork 32 16 35)))))))))))]
    [1, 2, 4, 6, 8, 9, 10, 12, 48] (by decide +kernel)
    ⟨transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_842000000080,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_842000000800,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_842000080000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_842008000000,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808088_842800000800),
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_84a000000000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_8c2000000000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_8842000000000,
     transportedSparse sym97 (by decide +kernel) (by decide +kernel) win_100808008_842000000001,
     True.intro⟩

public theorem win_29_20004001000 : Winning 30 0x29 0x20004001000 :=
  nodePacked 21 1 false
    [(0x400020400006, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59))))))))),
    (0x70d000c0009000d0, .force 1 2 (.force 13 9 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))),
    (0xa0eb91fdb0fe700, .force 2 1 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.force 4 6 (.force 23 20 (.fork 55 38 39)))))))),
    (0x401040000000000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 19 35 (.force 18 16 (.force 22 28 (.force 7 52 (.fork 15 10 11)))))))))))]
    [11, 37, 53, 56, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20004001800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_22004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_20020004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100020004001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000020004001000,
     True.intro⟩

public theorem win_29_20004008000 : Winning 30 0x29 0x20004008000 :=
  nodePacked 12 1 false
    [(0xfefefddffbff6406, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 11, 37, 48, 56] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_400400c000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_6004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004004008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4004004008000,
     True.intro⟩

public theorem win_29_40000000082 : Winning 30 0x29 0x40000000082 :=
  nodePacked 12 2 false
    [(0xfffffbffffff6004, .force 8 4 (.force 9 6 (.fork 10 11 15)))]
    [4, 6, 8, 9, 10, 11, 15] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000092,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_400000000c2,
     moveForcesPacked 9 6 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1069_40000002214),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000282,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000482,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000000882,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_40000008082,
     True.intro⟩

end TicTacToe.Qubic
