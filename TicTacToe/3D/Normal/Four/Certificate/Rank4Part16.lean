module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank5

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_21009_4000400200020 : Winning 29 0x21009 0x4000400200020 :=
  nodePacked 16 1 false
    [(0xffdaffd8ffd0efd6, .force 18 19 (.fork 48 32 33)),
    (0xc0000, .force 2 1 (.force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))),
    (0x100000000, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x1000000000000, .force 2 1 (.force 9 6 (.force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60)))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_4002400200020,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_31009_24000400200020,
     True.intro⟩

public theorem win_21009_4000400200040 : Winning 29 0x21009 0x4000400200040 :=
  nodePacked 16 1 false
    [(0xfffafff8ffd0efb6, .force 18 19 (.fork 48 32 33)),
    (0xc0000, .force 2 1 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))),
    (0x100000000, .force 18 19 (.force 33 48 (.fork 1 2 49))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x1000000000000, .force 2 1 (.force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000400200100 : Winning 29 0x21009 0x4000400200100 :=
  nodePacked 19 1 false
    [(0x6, .force 18 16 (.force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0xfff8fff97bd0eef0, .force 1 2 (.force 18 16 (.fork 33 48 49))),
    (0x3000080050000, .force 2 1 (.force 9 6 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))),
    (0x204000000, .force 2 1 (.force 6 9 (.force 16 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 28 20 (.force 22 25 (.fork 60 41 44)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000400200200 : Winning 29 0x21009 0x4000400200200 :=
  nodePacked 16 1 false
    [(0xfffafff8ffd0edf6, .force 18 19 (.fork 48 32 33)),
    (0xc0000, .force 2 1 (.force 48 32 (.force 24 36 (.force 20 28 (.force 40 60 (.fork 8 4 56)))))),
    (0x100000000, .force 1 2 (.force 18 19 (.fork 33 48 49))),
    (0x200000000, .force 2 1 (.force 8 4 (.force 19 18 (.force 35 51 (.force 48 32 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))),
    (0x1000000000000, .force 2 1 (.force 19 18 (.force 51 35 (.force 25 38 (.force 22 28 (.force 42 62 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000400200400 : Winning 29 0x21009 0x4000400200400 :=
  nodePacked 16 1 false
    [(0xfffafff8ffd0ebf6, .force 18 19 (.fork 48 32 33)),
    (0xc0000, .force 2 1 (.force 8 4 (.force 48 32 (.force 24 36 (.force 40 56 (.fork 20 28 60)))))),
    (0x100000000, .force 18 19 (.force 33 48 (.fork 1 2 49))),
    (0x200000000, .force 2 1 (.force 4 8 (.force 9 6 (.force 19 18 (.force 32 48 (.force 51 35 (.force 25 38 (.force 22 28 (.fork 41 57 60))))))))),
    (0x1000000000000, .force 9 6 (.force 19 18 (.force 2 1 (.force 51 35 (.force 25 38 (.force 41 57 (.fork 22 28 60)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_4000400208000 : Winning 29 0x21009 0x4000400208000 :=
  nodePacked 48 1 false
    [(0xfffafff0ffd06ff6, .force 18 33 (.fork 16 19 32)),
    (0x10000, .force 24 36 (.force 18 33 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 26 41 (.force 25 27 (.force 22 30 (.force 28 19 (.fork 60 44 52))))))))))),
    (0xa000c0000, .force 2 1 (.force 24 36 (.force 9 6 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32))))))),
    (0x100000000, .force 24 36 (.force 9 6 (.force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000240002 : Winning 29 0x21009 0x8000000240002 :=
  nodePacked 41 2 false
    [(0xefe6ecee2a08eee4, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0x110, .force 9 6 (.force 25 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0x111011d5810000, .force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.force 40 43 (.fork 60 20 22)))))),
    (0x10000500000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 27 24 (.fork 59 42 43))))))),
    (0x1000000000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 40 24 (.force 42 43 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000240004 : Winning 29 0x21009 0x8000000240004 :=
  nodePacked 60 1 false
    [(0xeee2eeebeec8eee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 9 6 (.force 41 22 (.force 25 57 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0x11101011010000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))),
    (0x100010000100000, .force 28 44 (.force 4 8 (.force 22 41 (.force 25 19 (.force 6 9 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))))]
    [34, 50] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2022020000000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_222020000000001,
     True.intro⟩

public theorem win_21009_8000000240010 : Winning 29 0x21009 0x8000000240010 :=
  nodePacked 10 1 false
    [(0x4006, .force 9 6 (.force 11 8 (.fork 15 5 7))),
    (0xff77ffbfffd9a9a0, .force 6 9 (.fork 2 1 14)),
    (0x40, .force 1 2 (.force 15 5 (.force 7 11 (.force 13 14 (.force 49 33 (.force 37 25 (.force 22 52 (.force 26 48 (.force 42 58 (.force 32 47 (.force 60 41 (.force 44 28 (.fork 40 20 36))))))))))))),
    (0x200, .force 2 1 (.force 14 6 (.fork 15 5 13)))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21409_8004000240010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_21409_88000000240010,
     True.intro⟩

public theorem win_21009_8000000240020 : Winning 29 0x21009 0x8000000240020 :=
  nodePacked 60 1 false
    [(0xeec6eecfeec8eec6, .force 28 44 (.force 4 8 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 44 28 (.force 6 9 (.force 38 35 (.force 36 39 (.fork 40 20 32))))))))),
    (0x111011001110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 6 9 (.force 42 59 (.fork 2 1 62))))))),
    (0x10000000, .force 1 2 (.force 49 33 (.force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 37 7 (.force 13 25 (.force 15 14 (.fork 48 26 56)))))))))),
    (0x100000000000, .force 1 2 (.force 49 33 (.force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.force 28 16 (.force 22 41 (.force 25 19 (.force 37 13 (.force 26 27 (.force 6 9 (.fork 38 39 54)))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020000001011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2020000000111,
     True.intro⟩

public theorem win_21009_8000000240040 : Winning 29 0x21009 0x8000000240040 :=
  nodePacked 60 1 false
    [(0xeee6eeefeec8eea6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0x111011001110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x10000000, .force 1 2 (.force 49 33 (.force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 37 7 (.force 13 25 (.force 15 14 (.force 10 5 (.fork 48 26 56))))))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 5 10 (.force 45 30 (.force 13 14 (.force 2 1 (.force 61 29 (.fork 62 42 63)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000240100 : Winning 29 0x21009 0x8000000240100 :=
  nodePacked 41 1 false
    [(0x6002600000006, .force 9 6 (.force 25 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0x2200000000066f0, .force 1 2 (.force 33 49 (.force 37 45 (.force 60 22 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0xfdd1fdd9fdd98800, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.fork 25 37 57))))),
    (0x2000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 33 49 (.force 37 45 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000240200 : Winning 29 0x21009 0x8000000240200 :=
  nodePacked 60 1 false
    [(0xeee6eeefeec8e0e6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0x111011001110c00, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))),
    (0x10000000, .force 20 40 (.force 4 8 (.force 52 36 (.force 22 41 (.force 7 37 (.force 5 6 (.fork 15 10 11))))))),
    (0x100000000000, .force 8 4 (.force 40 20 (.force 56 24 (.force 52 48 (.force 22 41 (.force 7 37 (.force 15 11 (.force 5 10 (.force 13 14 (.force 45 30 (.force 61 29 (.force 2 1 (.fork 62 42 63)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000240400 : Winning 29 0x21009 0x8000000240400 :=
  nodePacked 60 1 false
    [(0xeee6eeeeeec8e0e6, .force 20 40 (.force 28 44 (.force 4 8 (.force 36 52 (.fork 24 16 48))))),
    (0x310, .force 1 2 (.force 33 49 (.force 41 22 (.force 37 45 (.force 44 28 (.force 38 35 (.force 36 39 (.fork 40 20 32)))))))),
    (0x11101111010800, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))),
    (0x100010000100000, .force 9 6 (.force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000000248000 : Winning 29 0x21009 0x8000000248000 :=
  nodePacked 60 1 false
    [(0xeee6ee6fe6c86ee6, .force 28 44 (.force 4 8 (.force 20 40 (.force 36 52 (.fork 24 16 48))))),
    (0x111111011010110, .force 1 2 (.force 9 6 (.force 49 33 (.force 41 22 (.force 25 57 (.fork 13 5 37)))))),
    (0x100000, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 28 44 (.force 22 41 (.fork 25 19 37)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2024800000001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_2124000000001,
     True.intro⟩

public theorem win_21009_8000004200002 : Winning 29 0x21009 0x8000004200002 :=
  nodePacked 60 2 false
    [(0xcee6ecef6acceee4, .force 20 40 (.force 4 8 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x11000000000010, .force 20 40 (.force 28 44 (.force 16 24 (.force 19 18 (.fork 22 25 41))))),
    (0x2000101011000000, .force 41 22 (.force 9 6 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))),
    (0x10000000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 44 28 (.force 11 10 (.force 38 35 (.force 42 59 (.force 46 34 (.force 45 47 (.fork 15 7 30))))))))))),
    (0x100000000000000, .force 9 6 (.force 20 40 (.force 28 44 (.force 16 24 (.force 8 4 (.force 19 18 (.fork 22 25 41)))))))]
    [8, 16, 20, 31, 41] (by decide +kernel)
    ⟨moveForcesPacked 41 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004608002_9020000800021),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_8020000020021,
     moveForcesPacked 41 22 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004608002_9020000010021),
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_8020400000021,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_8020000008021,
     True.intro⟩

public theorem win_21009_8000004210000 : Winning 29 0x21009 0x8000004210000 :=
  nodePacked 31 1 false
    [(0x2000020000000080, .force 1 2 (.force 9 6 (.force 5 13 (.force 8 4 (.fork 10 11 15))))),
    (0x800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0xdff7fdff7bdc2000, .force 4 8 (.force 2 1 (.force 6 9 (.force 5 7 (.fork 10 14 15))))),
    (0x4000, .force 1 2 (.force 8 4 (.force 9 6 (.force 10 11 (.fork 5 13 15)))))]
    [1, 2, 4, 5, 6, 8, 9, 10, 15] (by decide +kernel)
    ⟨transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400100,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400010,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012402000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400200,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400020,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012404000,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400400,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400040,
     transportedSparse sym79 (by decide +kernel) (by decide +kernel) win_1089001_1000012400008,
     True.intro⟩

public theorem win_21009_8000042000002 : Winning 29 0x21009 0x8000042000002 :=
  nodePacked 48 2 false
    [(0xfff6fffcbdf0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 26 41 (.fork 15 7 37))))))),
    (0x80000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 8 4 (.force 40 56 (.force 20 60 (.fork 16 19 28))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000042000004 : Winning 29 0x21009 0x8000042000004 :=
  nodePacked 48 1 false
    [(0xfff6fffcbdf0eff2, .force 16 32 (.fork 18 19 33)),
    (0x100010000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 18 49)))))),
    (0x2000c0000, .force 24 36 (.force 16 32 (.force 8 4 (.force 40 56 (.fork 20 28 60)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000042000100 : Winning 29 0x21009 0x8000042000100 :=
  nodePacked 42 1 false
    [(0x6880000000100006, .force 6 9 (.force 63 21 (.force 46 29 (.force 38 34 (.force 43 23 (.force 22 54 (.fork 41 40 60))))))),
    (0x777f0ffbd8deef0, .force 1 2 (.force 21 63 (.force 41 61 (.force 40 43 (.fork 60 20 22))))),
    (0x8000020000200000, .force 1 2 (.force 9 6 (.force 13 5 (.force 33 49 (.force 48 18 (.force 32 16 (.force 34 35 (.force 37 47 (.fork 15 14 26))))))))),
    (0x1000090000400000, .force 1 2 (.force 9 6 (.force 5 13 (.force 21 63 (.force 33 49 (.force 37 53 (.fork 41 45 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000084200000 : Winning 29 0x21009 0x8000084200000 :=
  nodePacked 16 1 false
    [(0xfff6fffc7bd0eff6, .force 48 32 (.fork 18 19 33)),
    (0x10003000c0000, .force 1 2 (.force 8 4 (.force 9 6 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000200200002 : Winning 29 0x21009 0x8000200200002 :=
  nodePacked 41 2 false
    [(0xefe6ecec6a0ceee4, .force 4 8 (.force 60 22 (.force 28 44 (.force 20 40 (.force 24 16 (.fork 36 48 52)))))),
    (0x110, .force 9 6 (.force 25 57 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0x11101195010000, .force 60 22 (.force 9 6 (.force 8 4 (.force 25 57 (.force 42 59 (.fork 40 20 43)))))),
    (0x10000d00000, .force 9 6 (.force 8 4 (.force 11 10 (.force 25 57 (.force 26 56 (.force 27 24 (.fork 59 42 43))))))),
    (0x1000000000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 56 26 (.force 40 24 (.force 42 43 (.fork 25 57 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000200200004 : Winning 29 0x21009 0x8000200200004 :=
  nodePacked 60 1 false
    [(0xeee6eeedeecceee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111001000000110, .force 22 41 (.force 28 44 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x100011010000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))),
    (0x10000100000, .force 28 44 (.force 4 8 (.force 22 41 (.force 25 19 (.force 6 9 (.force 7 5 (.force 37 52 (.force 13 49 (.fork 15 11 14)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000200200010 : Winning 29 0x21009 0x8000200200010 :=
  nodePacked 38 1 false
    [(0x40000040004, .force 6 9 (.force 22 54 (.force 60 41 (.force 40 20 (.force 44 28 (.force 36 32 (.force 37 39 (.force 52 7 (.fork 48 24 56))))))))),
    (0x6404400444006420, .force 1 2 (.force 6 9 (.force 22 54 (.force 60 41 (.force 20 40 (.force 28 44 (.force 16 24 (.fork 19 18 25)))))))),
    (0x89b3b9b9bb998980, .force 2 1 (.force 6 9 (.force 22 54 (.force 42 62 (.force 34 46 (.force 50 18 (.fork 14 10 26))))))),
    (0x1200000000000000, .force 2 1 (.force 6 9 (.force 14 10 (.force 50 26 (.force 34 18 (.force 42 46 (.fork 22 54 62)))))))]
    [1, 6, 9, 22, 41, 54] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_1020000020802,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_1020000020c00,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_1020000020820,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_1060000020800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_1020000220800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_204008009_401020000020800,
     True.intro⟩

public theorem win_21009_8000200200020 : Winning 29 0x21009 0x8000200200020 :=
  nodePacked 60 1 false
    [(0xeec6eecdeecceec6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111000000000110, .force 20 40 (.force 28 44 (.force 22 41 (.force 19 25 (.fork 16 18 24))))),
    (0x11001110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 6 9 (.force 42 59 (.fork 2 1 62))))))),
    (0x10000000, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.force 32 44 (.force 22 41 (.force 6 9 (.force 38 54 (.force 37 39 (.force 42 47 (.fork 2 1 62))))))))))),
    (0x100000000000, .force 22 41 (.force 20 40 (.force 4 8 (.force 6 9 (.force 36 52 (.force 24 48 (.force 16 28 (.force 18 19 (.force 26 30 (.force 38 54 (.force 50 14 (.fork 2 1 34))))))))))))]
    [37, 53] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20000003011,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20000002111,
     True.intro⟩

public theorem win_21009_8000200200040 : Winning 29 0x21009 0x8000200200040 :=
  nodePacked 60 1 false
    [(0xeee6eeedeecceea6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111001000000110, .force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x10001110000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_10020000042001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_10020040002001,
     True.intro⟩

public theorem win_21009_8000200200100 : Winning 29 0x21009 0x8000200200100 :=
  nodePacked 60 1 false
    [(0x2, .force 9 6 (.force 41 22 (.force 25 57 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0xc5f7c895ec80ecf4, .force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x200, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 30 18 (.force 15 45 (.force 37 48 (.fork 13 14 49))))))))))),
    (0x2000010001110000, .force 1 2 (.force 9 6 (.force 13 5 (.force 28 44 (.force 22 41 (.force 25 19 (.force 37 49 (.force 7 52 (.fork 15 11 14))))))))),
    (0xa002468024c0000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15))))))))),
    (0x20000000000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 5 7 (.force 10 15 (.fork 2 1 14)))))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20000842001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20040802001,
     True.intro⟩

public theorem win_21009_8000200200200 : Winning 29 0x21009 0x8000200200200 :=
  nodePacked 60 1 false
    [(0xeee6eeedeecce0e6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110, .force 1 2 (.force 20 40 (.force 28 44 (.force 24 16 (.force 22 41 (.force 25 19 (.force 26 27 (.force 30 18 (.force 15 45 (.force 37 48 (.fork 13 14 49))))))))))),
    (0x111011001110c00, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [28, 44] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20000042081,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_20040002081,
     True.intro⟩

public theorem win_21009_8000200200400 : Winning 29 0x21009 0x8000200200400 :=
  nodePacked 60 1 false
    [(0xefe0eeec6acceae6, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.fork 4 8 52))))),
    (0x17001184000110, .force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x100011010000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.fork 40 20 43)))))),
    (0x10000100000, .force 9 6 (.force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000200208000 : Winning 29 0x21009 0x8000200208000 :=
  nodePacked 48 1 false
    [(0xeee6ee6c72cc6ee6, .force 4 8 (.force 36 24 (.force 20 52 (.force 32 16 (.fork 40 44 60))))),
    (0x100000000000100, .force 16 32 (.force 19 18 (.force 24 36 (.force 28 20 (.force 22 25 (.fork 60 41 44)))))),
    (0x10000084000000, .force 16 32 (.force 24 36 (.force 20 28 (.force 8 4 (.fork 40 56 60))))),
    (0x100000000000, .force 8 4 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))),
    (0x1000000000000000, .force 16 32 (.force 24 36 (.force 28 20 (.force 19 18 (.force 22 25 (.force 4 8 (.force 6 9 (.force 2 1 (.force 10 14 (.force 42 62 (.force 58 26 (.force 63 53 (.force 46 29 (.fork 38 34 54))))))))))))))]
    [4, 16, 20, 24, 27, 32, 36, 39, 40] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24000102001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24000022001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24000012001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24000082001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24800002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24020002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24010002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_124000002001,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_24080002001,
     True.intro⟩

public theorem win_21009_8000220000002 : Winning 29 0x21009 0x8000220000002 :=
  nodePacked 60 2 false
    [(0xefe6eeecceeceee4, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x10000000110, .force 9 6 (.force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.force 24 20 (.fork 48 32 36))))))),
    (0x11101111110000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000004 : Winning 29 0x21009 0x8000220000004 :=
  nodePacked 60 1 false
    [(0xeee6eeedceeceee2, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x110010000000110, .force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.force 24 20 (.fork 48 32 36)))))),
    (0x1101011110000, .force 9 6 (.force 41 22 (.force 25 57 (.force 8 4 (.force 42 59 (.force 43 40 (.fork 63 21 23)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000010 : Winning 29 0x21009 0x8000220000010 :=
  nodePacked 22 1 false
    [(0xe000040000a00006, .force 60 41 (.force 28 44 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0xff7d8dddf0defe0, .force 60 41 (.force 2 1 (.force 20 40 (.force 42 62 (.fork 21 23 63))))),
    (0x1000232000100000, .force 2 1 (.force 6 9 (.force 14 10 (.force 62 42 (.force 30 46 (.force 26 18 (.fork 38 50 54)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000020 : Winning 29 0x21009 0x8000220000020 :=
  nodePacked 60 1 false
    [(0xefe6eeecceeceec6, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11101111010110, .force 1 2 (.force 41 22 (.force 40 20 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 1 2 (.force 9 6 (.force 41 22 (.force 21 61 (.force 25 57 (.force 42 63 (.fork 8 4 59)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000040 : Winning 29 0x21009 0x8000220000040 :=
  nodePacked 60 1 false
    [(0xeee6eeedceeceea6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111101011010110, .force 20 40 (.force 2 1 (.force 22 41 (.force 21 23 (.fork 42 62 63))))),
    (0x10000100000, .force 22 41 (.force 2 1 (.force 42 62 (.force 28 44 (.force 25 19 (.fork 8 4 59))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000100 : Winning 29 0x21009 0x8000220000100 :=
  nodePacked 60 1 false
    [(0xa000080000a00006, .force 28 44 (.force 22 41 (.force 19 25 (.force 16 18 (.fork 20 24 40))))),
    (0x4ff7f0fddf0deef0, .force 40 20 (.force 1 2 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 1 2 (.force 9 6 (.force 5 13 (.force 28 44 (.force 22 41 (.force 19 25 (.force 18 16 (.force 30 26 (.fork 15 10 45))))))))),
    (0x60000400000, .force 20 40 (.force 28 44 (.force 24 16 (.force 36 48 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000200 : Winning 29 0x21009 0x8000220000200 :=
  nodePacked 60 1 false
    [(0xa0000e0000e00006, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x4ff7f0fddf0dedf0, .force 1 2 (.force 40 20 (.force 41 22 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 28 44 (.force 8 4 (.force 22 41 (.force 25 19 (.force 42 59 (.fork 2 1 62))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220000400 : Winning 29 0x21009 0x8000220000400 :=
  nodePacked 60 1 false
    [(0xe000262000e00006, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0xff7d8dddf0debf0, .force 22 41 (.force 2 1 (.force 42 62 (.force 20 40 (.fork 21 23 63))))),
    (0x10000100000, .force 1 2 (.force 41 22 (.force 21 61 (.force 4 8 (.force 44 28 (.fork 38 35 55))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8000220008000 : Winning 29 0x21009 0x8000220008000 :=
  nodePacked 60 1 false
    [(0xeee6ee6dc6ec6ee6, .force 4 8 (.force 20 40 (.force 28 44 (.force 36 52 (.fork 24 16 48))))),
    (0x111101011010110, .force 1 2 (.force 41 22 (.force 40 20 (.force 42 43 (.fork 21 61 63))))),
    (0x10000100000, .force 1 2 (.force 9 6 (.force 41 22 (.force 21 61 (.force 25 57 (.force 8 4 (.fork 42 59 63)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_24800002004,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_124000002004,
     True.intro⟩

public theorem win_21009_8004000002002 : Winning 29 0x21009 0x8004000002002 :=
  nodePacked 60 2 false
    [(0xeee0eeafeeecccc4, .force 20 40 (.force 4 8 (.force 36 52 (.force 24 48 (.fork 28 16 44))))),
    (0x117001001010130, .force 9 6 (.force 22 41 (.force 20 40 (.force 21 23 (.force 25 29 (.fork 28 19 44)))))),
    (0x10010100000, .force 9 6 (.force 22 41 (.force 8 4 (.force 11 10 (.force 7 15 (.force 52 37 (.force 48 56 (.force 16 32 (.fork 18 19 33))))))))),
    (0x100000000000, .force 9 6 (.force 8 4 (.force 11 10 (.force 7 15 (.force 40 20 (.force 56 24 (.fork 41 22 26)))))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2004600002_10000200000000e0,
     True.intro⟩

public theorem win_21009_8004000002004 : Winning 29 0x21009 0x8004000002004 :=
  nodePacked 21 1 false
    [(0x3ff7bbbbdd9dcff2, .force 63 42 (.fork 29 25 46)),
    (0x4000400422400000, .force 4 8 (.force 6 9 (.force 5 7 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 15 10 26)))))))),
    (0x8000040000000000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 25 29 (.force 37 53 (.force 41 57 (.force 33 45 (.force 61 1 (.force 48 18 (.force 16 32 (.force 24 36 (.fork 26 27 31)))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8004000002010 : Winning 29 0x21009 0x8004000002010 :=
  nodePacked 21 1 false
    [(0x7ff7bbbbddddcfe6, .force 63 42 (.fork 29 25 46)),
    (0x22000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8000440400000000, .force 1 2 (.force 9 6 (.force 25 29 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8004000002100 : Winning 29 0x21009 0x8004000002100 :=
  nodePacked 21 1 false
    [(0x77f7bbbbddddcef6, .force 63 42 (.fork 29 25 46)),
    (0x22000000, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x8800440400000000, .force 1 2 (.force 9 6 (.force 25 29 (.fork 41 57 61))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8004000008002 : Winning 29 0x21009 0x8004000008002 :=
  nodePacked 48 2 false
    [(0xfff6ff3cf7f06ff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 24 36 (.force 9 6 (.force 8 4 (.force 11 10 (.force 56 40 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 18 33 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))),
    (0x100000000, .force 24 36 (.force 18 33 (.force 16 19 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_1000020004020800,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_1000124000000020,
     True.intro⟩

public theorem win_21009_8004000008004 : Winning 29 0x21009 0x8004000008004 :=
  nodePacked 24 1 false
    [(0xfff6ff0cf6f06ff2, .force 48 36 (.force 18 33 (.fork 16 19 32))),
    (0x10000000d0000, .force 8 4 (.force 40 56 (.force 60 20 (.force 41 22 (.force 42 43 (.force 21 63 (.fork 25 29 59))))))),
    (0x100000000, .force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 19 (.fork 48 33 36)))))),
    (0x200000000, .force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 19 (.fork 48 32 36)))))),
    (0x3000000000, .force 8 4 (.force 40 56 (.force 20 60 (.force 16 28 (.force 18 19 (.fork 48 32 33))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_141009_1000020040008100,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_141009_1000220000008100,
     True.intro⟩

public theorem win_21009_8004000008010 : Winning 29 0x21009 0x8004000008010 :=
  nodePacked 21 1 false
    [(0x7ff7bb3fd5dd6fe6, .force 29 25 (.fork 63 42 46)),
    (0x8000440022000000, .force 1 2 (.force 9 6 (.force 5 13 (.force 33 49 (.force 37 53 (.fork 41 45 61))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_8004008008010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_800c000008010,
     True.intro⟩

public theorem win_21009_8004008008000 : Winning 29 0x21009 0x8004008008000 :=
  nodePacked 39 1 false
    [(0x7777b33bd55d4004, .force 6 9 (.force 4 8 (.force 7 5 (.force 23 55 (.force 63 43 (.force 29 46 (.fork 21 25 42))))))),
    (0x202026e0, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.force 36 24 (.force 40 44 (.force 4 8 (.fork 20 52 60)))))))),
    (0x88804c0400800900, .force 1 2 (.force 9 6 (.force 13 5 (.force 49 33 (.force 25 37 (.force 21 29 (.fork 41 57 61))))))),
    (0x2000000, .force 1 2 (.force 8 4 (.force 33 49 (.force 48 18 (.force 16 32 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))]
    [1, 4] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_1001004001002,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_20100800b_1001004001804),
     True.intro⟩

public theorem win_21009_8004200008000 : Winning 29 0x21009 0x8004200008000 :=
  nodePacked 41 1 false
    [(0xa000440022200006, .force 4 8 (.force 60 22 (.force 20 40 (.force 28 44 (.force 24 16 (.fork 36 48 52)))))),
    (0x5ff7b93dd5dd6ff0, .force 1 2 (.force 21 61 (.force 29 25 (.fork 63 42 46))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_1001004021000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200208009_1000005021000,
     True.intro⟩

public theorem win_21009_8005000008000 : Winning 29 0x21009 0x8005000008000 :=
  nodePacked 37 1 false
    [(0x2000200002006, .force 4 8 (.force 6 9 (.force 5 7 (.force 21 53 (.force 63 42 (.fork 29 25 46)))))),
    (0xfff5ff0df5fd4d90, .force 1 2 (.force 49 33 (.force 13 25 (.fork 9 5 6)))),
    (0x2000260, .force 1 2 (.force 33 49 (.force 41 45 (.force 48 18 (.force 32 16 (.force 42 47 (.fork 21 61 63)))))))]
    [27, 39] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_100100c001000,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_202008009_100000d001000,
     True.intro⟩

public theorem win_21009_8006000000002 : Winning 29 0x21009 0x8006000000002 :=
  nodePacked 36 2 false
    [(0xfff67b8cfef0eff4, .force 48 24 (.force 16 32 (.fork 18 19 33))),
    (0x1000000010000, .force 4 8 (.force 20 52 (.force 60 40 (.force 22 41 (.force 21 23 (.force 25 29 (.fork 28 19 44))))))),
    (0x8403000c0000, .force 4 8 (.force 20 52 (.force 60 40 (.force 28 44 (.fork 24 16 48)))))]
    [24] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200101009_1000022000040010,
     True.intro⟩

public theorem win_21009_8006000000004 : Winning 29 0x21009 0x8006000000004 :=
  nodePacked 48 1 false
    [(0xfff67b0cfff0eff2, .force 16 32 (.fork 18 19 33)),
    (0x100010000, .force 8 4 (.force 9 6 (.force 10 11 (.force 5 15 (.force 1 13 (.fork 33 18 49)))))),
    (0x8482000c0000, .force 36 24 (.force 4 8 (.force 20 52 (.force 32 16 (.fork 40 44 60)))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym80 (by decide +kernel) (by decide +kernel) win_2002600002_1011020020000000,
     True.intro⟩

public theorem win_21009_8006000000010 : Winning 29 0x21009 0x8006000000010 :=
  nodePacked 21 1 false
    [(0x7ff5bb0fddddcfe6, .force 29 25 (.fork 63 42 46)),
    (0x8002440000002000, .force 9 6 (.force 25 29 (.force 41 57 (.fork 1 2 61)))),
    (0x22000000, .force 42 63 (.force 1 2 (.force 41 61 (.force 40 43 (.fork 60 20 22)))))]
    [36, 39] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_8007000000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_221009_800e000000010,
     True.intro⟩

public theorem win_21009_8006000000100 : Winning 29 0x21009 0x8006000000100 :=
  nodePacked 48 1 false
    [(0x2000000000006, .force 16 32 (.fork 18 19 33)),
    (0xfff4ff0dfff9eef0, .force 1 2 (.fork 33 18 49)),
    (0x8200040000, .force 36 24 (.force 32 16 (.force 40 44 (.force 20 60 (.force 4 52 (.force 6 9 (.force 2 1 (.force 10 14 (.fork 5 7 15)))))))))]
    [36] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_1000020010801000,
     True.intro⟩

public theorem win_21009_8007000000000 : Winning 29 0x21009 0x8007000000000 :=
  nodePacked 39 1 false
    [(0xc004, .force 6 9 (.force 4 8 (.force 7 5 (.force 23 55 (.force 63 43 (.force 29 46 (.fork 21 25 42))))))),
    (0x80, .force 1 2 (.force 9 6 (.force 5 13 (.force 10 15 (.fork 8 4 11))))),
    (0xfff3ff0ffbfd0800, .force 2 1 (.force 6 9 (.force 10 14 (.force 4 8 (.fork 5 7 15))))),
    (0x4000004002000, .force 2 1 (.force 4 8 (.force 6 9 (.force 5 7 (.fork 10 14 15)))))]
    [1, 4, 5, 6, 8, 9, 10] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000002,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000800,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000200,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000400,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000080,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_201008009_100000e000040,
     True.intro⟩

public theorem win_21009_800c000008000 : Winning 29 0x21009 0x800c000008000 :=
  nodePacked 27 1 false
    [(0x7737b30bd51d2002, .force 9 6 (.force 8 4 (.force 11 10 (.force 43 59 (.force 63 23 (.force 29 46 (.fork 21 25 42))))))),
    (0x88c04c0022e04ee0, .force 1 2 (.force 4 8 (.force 33 49 (.force 48 18 (.force 32 16 (.force 36 24 (.force 20 52 (.fork 40 44 60)))))))),
    (0x400000000, .force 2 1 (.force 9 6 (.force 8 4 (.force 11 10 (.force 59 43 (.force 42 25 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))))))))]
    [2, 4, 8, 36, 37] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1048009_1003000001002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1048009_1003000001080,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1048009_1003000001800,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1048009_100b000001000,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_1048009_1007000001000,
     True.intro⟩

public theorem win_21009_800e000000000 : Winning 29 0x21009 0x800e000000000 :=
  nodePacked 36 1 false
    [(0xfff67b0cf6f06ff6, .force 48 24 (.force 16 32 (.fork 18 19 33))),
    (0x18403010d0000, .force 4 8 (.force 2 1 (.force 6 9 (.force 10 14 (.fork 5 7 15)))))]
    [15, 27] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200101009_1000222000008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_200101009_1000222040000000,
     True.intro⟩

public theorem win_21009_8040000080002 : Winning 29 0x21009 0x8040000080002 :=
  nodePacked 60 2 false
    [(0xeee0eaeeeee5eee4, .force 8 4 (.force 40 20 (.force 24 56 (.force 36 48 (.fork 44 28 32))))),
    (0x110, .force 9 6 (.force 41 22 (.force 25 57 (.force 29 21 (.force 28 44 (.force 63 46 (.force 30 31 (.force 45 15 (.fork 61 13 62))))))))),
    (0x117011101100000, .force 9 6 (.force 4 8 (.force 41 22 (.force 25 57 (.force 44 28 (.force 38 35 (.fork 21 29 55))))))),
    (0x100010000000, .force 4 8 (.force 22 41 (.force 6 9 (.force 5 7 (.force 38 54 (.force 21 55 (.fork 20 23 40)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8040000800002 : Winning 29 0x21009 0x8040000800002 :=
  nodePacked 60 2 false
    [(0xeee6eaeeee0deee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x110, .force 9 6 (.force 41 22 (.force 25 57 (.force 20 40 (.force 28 44 (.force 24 16 (.force 26 27 (.force 56 11 (.fork 48 36 52))))))))),
    (0x100000, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.force 25 19 (.force 21 29 (.fork 4 8 55))))))),
    (0x100000000600000, .force 20 40 (.force 28 44 (.force 24 16 (.force 4 8 (.fork 36 48 52))))),
    (0x11011101000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 4 8 (.force 44 28 (.fork 38 35 55))))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 25 57 (.force 21 29 (.force 8 4 (.force 40 20 (.force 11 10 (.fork 56 24 26))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80c0000000002 : Winning 29 0x21009 0x80c0000000002 :=
  nodePacked 41 2 false
    [(0x4100011001110004, .force 9 6 (.force 4 8 (.force 25 57 (.force 21 29 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))),
    (0xaef6e0eceea0eef0, .force 60 22 (.force 20 40 (.force 28 44 (.force 16 24 (.force 18 19 (.fork 48 32 33)))))),
    (0x100, .force 9 6 (.force 25 57 (.force 29 21 (.force 63 46 (.force 60 22 (.force 28 44 (.force 30 31 (.force 45 15 (.fork 61 13 62))))))))),
    (0x11003000c0000, .force 9 6 (.force 8 4 (.force 60 22 (.force 40 20 (.force 56 24 (.fork 11 10 26)))))),
    (0x1000000010400000, .force 9 6 (.force 8 4 (.force 11 10 (.force 7 15 (.force 57 25 (.force 56 26 (.force 58 59 (.force 24 40 (.force 48 36 (.force 18 33 (.fork 16 19 32)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80d0000000000 : Winning 29 0x21009 0x80d0000000000 :=
  nodePacked 41 1 false
    [(0x6, .force 9 6 (.force 4 8 (.force 25 57 (.force 21 29 (.force 38 55 (.force 44 35 (.fork 60 22 28))))))),
    (0xcdb7f0ffddddedb0, .force 9 6 (.force 25 57 (.force 21 29 (.fork 1 2 61)))),
    (0x240, .force 4 8 (.force 60 22 (.force 44 28 (.force 38 35 (.force 21 55 (.fork 1 2 61)))))),
    (0x3240000022200000, .force 2 1 (.force 6 9 (.force 10 14 (.force 5 15 (.fork 4 7 8)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_80e0000000000 : Winning 29 0x21009 0x80e0000000000 :=
  nodePacked 40 1 false
    [(0xeef660ceeeeceee6, .force 60 20 (.force 44 28 (.force 36 32 (.force 8 4 (.fork 24 48 56))))),
    (0x110, .force 1 2 (.force 33 49 (.force 48 18 (.force 32 16 (.fork 36 24 44))))),
    (0x1101903111110000, .force 1 2 (.force 9 6 (.force 8 4 (.force 5 13 (.fork 10 11 15)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8140000000002 : Winning 29 0x21009 0x8140000000002 :=
  nodePacked 48 2 false
    [(0xfff6ebfcfff0eff4, .force 18 33 (.fork 16 19 32)),
    (0x2000c0000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.fork 16 28 32))))),
    (0x100000000, .force 8 4 (.force 24 36 (.force 40 56 (.force 20 60 (.force 16 28 (.fork 18 19 33))))))]
    [16] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002600002_8000020040020020,
     True.intro⟩

public theorem win_21009_8240000000002 : Winning 29 0x21009 0x8240000000002 :=
  nodePacked 60 2 false
    [(0xeee6caeeeeedeee4, .force 8 4 (.force 44 28 (.force 40 20 (.force 24 56 (.fork 36 32 48))))),
    (0x111001101000110, .force 28 44 (.force 22 41 (.force 25 19 (.force 21 29 (.fork 20 23 40))))),
    (0x10000100000, .force 9 6 (.force 4 8 (.force 44 28 (.force 41 22 (.force 25 57 (.force 38 35 (.fork 21 29 55))))))),
    (0x100010000000, .force 9 6 (.force 41 22 (.force 40 20 (.force 8 4 (.force 11 10 (.fork 56 24 26))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_21009_8400020000002 : Winning 29 0x21009 0x8400020000002 :=
  nodePacked 48 2 false
    [(0xfff6bffcdff0eff4, .force 16 32 (.fork 18 19 33)),
    (0x200050000, .force 9 6 (.force 24 36 (.force 8 4 (.force 56 40 (.force 11 10 (.force 41 26 (.fork 60 22 52))))))),
    (0x80000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 28 32)))))),
    (0x100000000, .force 24 36 (.force 8 4 (.force 40 56 (.force 20 60 (.force 18 33 (.fork 16 19 28))))))]
    [] (by decide +kernel)
    True.intro

end TicTacToe.Qubic
