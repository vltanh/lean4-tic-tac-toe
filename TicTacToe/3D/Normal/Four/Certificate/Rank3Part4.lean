module
public import TicTacToe.«3D».Normal.Four.Certificate.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_29_6000004 : Winning 30 0x29 0x6000004 :=
  nodePacked 12 1 false
    [(0xf7fffbfff0ffec02, .force 4 8 (.fork 6 7 9)),
    (0x800040000000190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 24, 27] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 8 4 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_142b_22000008054)),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4440100,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000004,
     True.intro⟩

public theorem win_29_6000010 : Winning 30 0x29 0x6000010 :=
  nodePacked 21 1 false
    [(0xe000000000000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xffff8fff00fffc0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 37 53 (.force 41 61 (.force 22 60 (.force 7 52 (.fork 15 10 11))))))),
    (0x1000000000000000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000010,
     True.intro⟩

public theorem win_29_6000040 : Winning 30 0x29 0x6000040 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0xffff8fff00fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x10000d00000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0xd000040000000000, .force 1 2 (.force 13 9 (.force 41 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_7000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000040,
     True.intro⟩

public theorem win_29_6000200 : Winning 30 0x29 0x6000200 :=
  nodePacked 41 1 false
    [(0x2000000000000006, .force 15 10 (.force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.fork 45 30 33))))))),
    (0xffff0fff08ffdd0, .force 1 2 (.force 21 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0xd0000100000, .force 22 60 (.force 1 2 (.force 21 61 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0x200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 22 60 (.force 42 62 (.force 38 54 (.force 35 44 (.force 51 19 (.fork 34 17 46))))))))),
    (0x400000, .force 1 2 (.force 21 61 (.force 42 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18))))))),
    (0x1000000000000000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0xc000000000000000, .force 1 2 (.force 15 10 (.force 11 7 (.force 21 61 (.force 37 53 (.force 45 33 (.fork 60 22 30)))))))]
    [24, 27] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_e000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_7000000020,
     True.intro⟩

public theorem win_29_6000400 : Winning 30 0x29 0x6000400 :=
  nodePacked 42 1 false
    [(0x7000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0xffff8fff00ffbd0, .force 2 1 (.force 22 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x10000d00000, .force 1 2 (.force 21 63 (.force 41 61 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_46000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_7000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_e000000020,
     True.intro⟩

public theorem win_29_6001000 : Winning 30 0x29 0x6001000 :=
  nodePacked 51 1 false
    [(0x7002600072006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0ffd1f0f0cfd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [19, 24, 27] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1006000000080,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_1007000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_100e000000000,
     True.intro⟩

public theorem win_29_6008000 : Winning 30 0x29 0x6008000 :=
  nodePacked 48 1 false
    [(0xfff0ffb8f0f03fd0, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x2004000004000, .force 2 1 (.force 16 32 (.force 18 33 (.force 17 19 (.fork 34 50 51))))),
    (0xc0006000e0000, .force 1 2 (.force 16 32 (.force 9 13 (.force 12 6 (.force 8 4 (.force 24 36 (.force 40 56 (.fork 20 28 60))))))))]
    [1, 2, 16, 24, 27, 32] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8006000000002,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8006000000004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8006000000010,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8007000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_800e000000000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_8006000000100,
     True.intro⟩

public theorem win_29_7000000 : Winning 30 0x29 0x7000000 :=
  nodePacked 27 1 false
    [(0x2002000007356, .force 15 10 (.force 51 39 (.force 19 35 (.force 23 31 (.force 17 34 (.force 43 63 (.fork 11 7 59))))))),
    (0xfffdffdff0ff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15))))),
    (0x400, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 11 (.force 51 39 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49)))))))))),
    (0x800, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.force 15 10 (.force 51 39 (.force 19 35 (.force 17 34 (.force 18 16 (.fork 33 48 49))))))))))]
    [15] (by decide +kernel)
    ⟨transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_28408_22200001,
     True.intro⟩

public theorem win_29_8200010 : Winning 30 0x29 0x8200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbff7dfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8200210,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4008200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000008200010,
     True.intro⟩

public theorem win_29_8200400 : Winning 30 0x29 0x8200400 :=
  nodePacked 12 1 false
    [(0xfffffffff7dfe006, .force 4 8 (.fork 6 7 9)),
    (0x990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8200440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8200600,
     True.intro⟩

public theorem win_29_8201000 : Winning 30 0x29 0x8201000 :=
  nodePacked 48 1 false
    [(0xa0005000b0006, .force 18 33 (.force 15 10 (.force 11 7 (.force 26 37 (.force 41 56 (.fork 22 30 60)))))),
    (0xfff4fff073d0efd0, .force 1 2 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51))))),
    (0x200040000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 26 (.force 22 52 (.force 42 62 (.fork 32 16 47))))))),
    (0x884000000, .force 2 1 (.force 16 32 (.force 18 33 (.force 34 50 (.fork 17 19 51)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_8208000 : Winning 30 0x29 0x8208000 :=
  nodePacked 12 1 false
    [(0xfff7ff7ff7df6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8208200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8008208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8000008208000,
     True.intro⟩

public theorem win_29_c000002 : Winning 30 0x29 0xc000002 :=
  nodePacked 12 2 false
    [(0xfffffffff0ffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 24, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c000012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c000042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000002,
     True.intro⟩

public theorem win_29_c000004 : Winning 30 0x29 0xc000004 :=
  nodePacked 12 1 false
    [(0xfffffffff0ffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 24, 25] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_902d_50000004442)),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e000004,
     True.intro⟩

public theorem win_29_c000010 : Winning 30 0x29 0xc000010 :=
  nodePacked 21 1 false
    [(0xa000000040040006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x4ffff0ffb08bffc0, .force 1 2 (.force 41 61 (.force 42 63 (.force 60 22 (.fork 40 20 43))))),
    (0xb0000100000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 41 61 (.force 25 57 (.fork 42 59 63))))))),
    (0x1000040000000000, .force 1 2 (.force 9 13 (.force 12 6 (.force 41 61 (.force 25 57 (.force 51 38 (.fork 17 29 34)))))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000010,
     True.intro⟩

public theorem win_29_c000040 : Winning 30 0x29 0xc000040 :=
  nodePacked 21 1 false
    [(0x20000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0x2efff8fff00ff790, .force 2 1 (.force 42 63 (.force 22 62 (.force 60 41 (.fork 20 23 40))))),
    (0xd100050000d00800, .force 10 15 (.force 37 53 (.force 1 2 (.force 13 9 (.force 25 49 (.force 29 17 (.fork 61 41 45)))))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_d000040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_e000040,
     True.intro⟩

public theorem win_29_c000200 : Winning 30 0x29 0xc000200 :=
  nodePacked 41 1 false
    [(0x6000000000000006, .force 60 22 (.force 40 20 (.force 42 43 (.force 21 63 (.force 37 53 (.force 45 33 (.fork 15 10 30))))))),
    (0xffff1fff00ffdd0, .force 1 2 (.force 21 61 (.force 22 60 (.force 23 20 (.fork 63 42 43))))),
    (0x1000080000900000, .force 1 2 (.force 21 61 (.force 37 53 (.force 33 45 (.force 48 18 (.force 32 16 (.fork 42 47 63))))))),
    (0x8000040000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 22 60 (.force 38 54 (.force 35 44 (.fork 51 19 25))))))))),
    (0x400000, .force 1 2 (.force 21 61 (.force 42 63 (.force 37 53 (.force 33 45 (.force 32 47 (.fork 48 16 18)))))))]
    [24, 25] (by decide +kernel)
    ⟨transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_d000000020,
     transportedSparse sym7 (by decide +kernel) (by decide +kernel) win_200209_7000000020,
     True.intro⟩

public theorem win_29_c000400 : Winning 30 0x29 0xc000400 :=
  nodePacked 42 1 false
    [(0x7000020000000006, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 51 17 25)))))))))),
    (0xffff0fff01ffbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x90000c00000, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 1 2 (.force 41 61 (.fork 33 18 45))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21, 24, 25] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_4a000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_b000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_e000000020,
     True.intro⟩

public theorem win_29_c001000 : Winning 30 0x29 0xc001000 :=
  nodePacked 25 1 false
    [(0xdddddddfd1ddcdd0, .force 1 2 (.force 13 9 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))),
    (0x22202020020000, .force 1 2 (.force 9 13 (.force 41 57 (.force 60 22 (.force 40 20 (.force 42 43 (.fork 21 61 63))))))),
    (0x200000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.force 41 57 (.force 22 60 (.force 37 52 (.force 33 45 (.force 17 49 (.force 51 34 (.fork 19 28 35))))))))))),
    (0x20000000000, .force 15 10 (.force 1 2 (.force 13 9 (.force 37 49 (.force 21 53 (.force 17 29 (.force 51 34 (.force 19 35 (.force 22 28 (.fork 7 11 52)))))))))),
    (0x2200000000000000, .force 1 2 (.force 13 9 (.force 49 37 (.force 17 33 (.force 21 29 (.force 63 42 (.force 23 43 (.force 22 20 (.force 19 28 (.fork 51 34 35))))))))))]
    [1, 2, 9, 13] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_22000081,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_22000801,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_22000021,
     moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_209048_22000211),
     True.intro⟩

public theorem win_29_c008000 : Winning 30 0x29 0xc008000 :=
  nodePacked 12 1 false
    [(0xfff6ff5ff0ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 24, 25, 37, 39, 48, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_c008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_e008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_200c008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800c008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100000c008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_800000c008000,
     True.intro⟩

public theorem win_29_d000000 : Winning 30 0x29 0xd000000 :=
  nodePacked 25 1 false
    [(0x2006, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 41 57 (.force 22 60 (.force 37 52 (.force 21 53 (.force 17 29 (.force 51 34 (.fork 19 28 35))))))))))),
    (0xdd50, .force 1 2 (.force 13 9 (.force 37 49 (.force 21 53 (.force 29 17 (.fork 61 41 45)))))),
    (0xfffffffff0ff0080, .force 1 2 (.force 9 13 (.force 12 6 (.force 8 4 (.fork 10 11 15)))))]
    [9] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208048_22020020,
     True.intro⟩

public theorem win_29_e000000 : Winning 30 0x29 0xe000000 :=
  nodePacked 24 1 false
    [(0x20000008190, .force 1 2 (.force 9 13 (.force 12 6 (.force 48 36 (.force 32 16 (.force 33 18 (.force 34 35 (.fork 17 49 51)))))))),
    (0x40, .force 1 2 (.force 9 13 (.force 10 15 (.force 8 11 (.force 12 4 (.force 48 36 (.force 16 32 (.force 20 28 (.fork 40 56 60))))))))),
    (0x200, .force 10 15 (.force 2 1 (.force 6 14 (.force 4 7 (.force 12 8 (.force 48 36 (.force 16 32 (.force 28 20 (.force 18 33 (.force 17 19 (.fork 34 50 51))))))))))),
    (0xd000c0000002800, .force 10 15 (.force 2 1 (.force 6 14 (.force 12 9 (.fork 4 7 8))))),
    (0xf2fff1fff0ff4000, .force 15 10 (.force 7 11 (.force 1 2 (.force 6 4 (.fork 9 12 13)))))]
    [1, 2, 10, 12] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_22200080,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_22200800,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_22200200,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_28048_22200001,
     True.intro⟩

public theorem win_29_10200010 : Winning 30 0x29 0x10200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfefdfcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9029_280412),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_280042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4010200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000010200010,
     True.intro⟩

public theorem win_29_10208000 : Winning 30 0x29 0x10208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffefdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_288200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_288040,
     True.intro⟩

public theorem win_29_14000002 : Winning 30 0x29 0x14000002 :=
  nodePacked 21 2 false
    [(0xea0ff8dfeb0f7054, .force 37 53 (.force 15 10 (.force 7 11 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0x80000000000480, .force 42 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0x1100000000008b00, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.force 4 6 (.fork 55 38 39))))))),
    (0x470012000d00000, .force 42 63 (.force 15 10 (.force 7 11 (.force 4 6 (.force 38 55 (.force 34 46 (.force 51 17 (.fork 12 8 25)))))))),
    (0x20000000000, .force 53 37 (.force 63 42 (.force 43 23 (.force 15 10 (.force 58 48 (.force 47 31 (.force 39 35 (.force 27 51 (.fork 11 7 59)))))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40014000002,
     True.intro⟩

public theorem win_29_14000004 : Winning 30 0x29 0x14000004 :=
  nodePacked 12 1 false
    [(0xffffffffebffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_4088300),
     True.intro⟩

public theorem win_29_14000010 : Winning 30 0x29 0x14000010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fff1ebf0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 1 2 (.force 17 34 (.force 9 13 (.force 12 6 (.force 25 38 (.force 41 57 (.fork 21 29 61)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000040 : Winning 30 0x29 0x14000040 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8ffeb0fff90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x70000d00000, .force 1 2 (.force 13 9 (.force 37 53 (.force 25 49 (.force 17 29 (.force 51 34 (.force 38 12 (.force 39 36 (.fork 15 10 27))))))))),
    (0x8000000000000000, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000200 : Winning 30 0x29 0x14000200 :=
  nodePacked 21 1 false
    [(0x7000000000000006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xffff8ffeb0ffdd0, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x400000, .force 1 2 (.force 37 53 (.force 41 61 (.force 33 45 (.force 42 63 (.force 32 47 (.fork 48 16 18))))))),
    (0x8000040000000000, .force 1 2 (.force 10 15 (.force 37 53 (.force 41 61 (.force 33 45 (.force 48 18 (.force 32 16 (.force 34 35 (.fork 17 49 51)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_14000400 : Winning 30 0x29 0x14000400 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 38 46 (.force 4 55 (.force 12 8 (.fork 36 24 39)))))))))),
    (0xffff8ffeb0ffbd0, .force 42 63 (.force 2 1 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0xd000010000d00000, .force 37 53 (.force 1 2 (.force 41 61 (.force 33 45 (.force 49 17 (.fork 13 9 25))))))]
    [42] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_40014000400,
     True.intro⟩

public theorem win_29_14001000 : Winning 30 0x29 0x14001000 :=
  nodePacked 21 1 false
    [(0xe000480020000006, .force 15 10 (.force 7 11 (.force 37 53 (.force 22 52 (.force 20 23 (.fork 60 40 41)))))),
    (0xfffa0ffcb8fefd0, .force 1 2 (.force 41 61 (.force 42 63 (.force 40 43 (.fork 60 20 22))))),
    (0x50000500000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 25 49 (.force 29 17 (.fork 61 41 45))))))),
    (0x20000000000, .force 2 1 (.force 10 15 (.force 37 53 (.force 42 63 (.force 22 62 (.force 7 52 (.fork 6 4 14)))))))]
    [44, 60] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_100014001000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_1000000014001000,
     True.intro⟩

public theorem win_29_20200010 : Winning 30 0x29 0x20200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbfddddcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 6 9 (.force 10 15 (.fork 2 1 14)))]
    [1, 9, 17, 25, 38, 55] (by decide +kernel)
    ⟨moveForcesPacked 15 10 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_9029_a00412),
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a00042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b00002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e00002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4020200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000020200010,
     True.intro⟩

public theorem win_29_20200400 : Winning 30 0x29 0x20200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffdddd8990, .force 1 2 (.fork 9 6 13))]
    [6, 9, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a00600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a00440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b00400,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e00400,
     True.intro⟩

public theorem win_29_20201000 : Winning 30 0x29 0x20201000 :=
  nodePacked 17 1 false
    [(0x7000200050006, .force 15 10 (.force 7 11 (.force 51 34 (.force 35 19 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))),
    (0x7ff0bff1dfd0efd0, .force 51 34 (.force 1 2 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x8000800080000, .force 1 2 (.force 9 13 (.force 15 10 (.force 7 11 (.force 33 49 (.force 48 18 (.force 37 26 (.force 22 52 (.fork 41 45 60))))))))),
    (0x400000000, .force 1 2 (.force 9 13 (.force 15 10 (.force 11 7 (.force 33 49 (.force 18 48 (.force 19 16 (.force 51 35 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [46, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20029_400020201000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_20029_8000000020201000,
     True.intro⟩

public theorem win_29_20208000 : Winning 30 0x29 0x20208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffdddd4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 17, 25] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a08200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_a08040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_b08000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e08000,
     True.intro⟩

public theorem win_29_24000002 : Winning 30 0x29 0x24000002 :=
  nodePacked 12 2 false
    [(0xffffffffdbffec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4800012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4800210,
     True.intro⟩

public theorem win_29_24000004 : Winning 30 0x29 0x24000004 :=
  nodePacked 12 1 false
    [(0xffffffffdbffec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨moveForcesPacked 10 15 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1429_4808300),
     True.intro⟩

public theorem win_29_24000010 : Winning 30 0x29 0x24000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffffffffdbffcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4800012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4800042,
     True.intro⟩

public theorem win_29_24000040 : Winning 30 0x29 0x24000040 :=
  nodePacked 21 1 false
    [(0x7000400000001006, .force 37 53 (.force 63 42 (.force 23 43 (.force 22 20 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffb8ffdb0fef90, .force 2 1 (.force 42 63 (.force 22 62 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 37 53 (.force 42 63 (.force 22 62 (.fork 7 11 52)))))),
    (0x8000040000400000, .force 1 2 (.force 10 15 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_24000200 : Winning 30 0x29 0x24000200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 19 35 (.fork 23 31 63)))))),
    (0xfff0fff1dbf0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x800080000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 25 (.force 21 55 (.force 22 54 (.fork 42 62 63)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_24000400 : Winning 30 0x29 0x24000400 :=
  nodePacked 42 1 false
    [(0x6, .force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.force 41 45 (.force 40 43 (.fork 60 20 22)))))))),
    (0xffff0ffdb1ffbd0, .force 2 1 (.force 22 62 (.force 41 60 (.force 43 40 (.fork 63 21 23))))),
    (0x5000090000c00000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 49 25 (.force 33 17 (.fork 41 45 61))))))),
    (0x2000020000000000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 32 47 (.force 48 16 (.force 33 18 (.fork 49 17 25)))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [21] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_442000000020,
     True.intro⟩

public theorem win_29_24001000 : Winning 30 0x29 0x24001000 :=
  nodePacked 21 1 false
    [(0x2000020000000006, .force 15 10 (.force 11 7 (.force 53 37 (.force 63 42 (.force 58 48 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35))))))))),
    (0x4bfff0ffdb0febd0, .force 63 42 (.force 23 43 (.force 22 20 (.force 1 2 (.fork 41 60 61))))),
    (0x14000d0000d00400, .force 1 2 (.force 13 9 (.force 37 53 (.force 41 61 (.force 33 45 (.fork 49 17 25))))))]
    [63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_200029_8000000024001000,
     True.intro⟩

public theorem win_29_40200002 : Winning 30 0x29 0x40200002 :=
  nodePacked 12 2 false
    [(0xdffffdffbfdfec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8200210,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4008200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000008200010,
     True.intro⟩

public theorem win_29_40200004 : Winning 30 0x29 0x40200004 :=
  nodePacked 12 1 false
    [(0xffffffffbfdfec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8200300,
     True.intro⟩

public theorem win_29_40200010 : Winning 30 0x29 0x40200010 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xff70ffb1bfd0ffc0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [38, 55] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_40000004210000,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_28009_40000080210000,
     True.intro⟩

public theorem win_29_40200040 : Winning 30 0x29 0x40200040 :=
  nodePacked 51 1 false
    [(0x3000784070002, .force 15 10 (.force 7 11 (.force 39 27 (.force 23 55 (.force 43 63 (.fork 35 19 47)))))),
    (0x4, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.force 1 49 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))),
    (0xfff4fff03bd0ff90, .force 17 34 (.force 19 35 (.force 18 16 (.force 33 48 (.fork 1 2 49))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 25 37 (.force 12 38 (.fork 15 10 14))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 13 9 (.force 15 10 (.force 14 12 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40200200 : Winning 30 0x29 0x40200200 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.force 23 63 (.fork 19 31 35)))))),
    (0xfff0fff1bfd0fdd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 2 1 (.force 34 17 (.force 18 50 (.force 33 48 (.force 35 32 (.force 15 10 (.force 39 27 (.force 43 47 (.force 23 63 (.fork 7 11 55)))))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40200400 : Winning 30 0x29 0x40200400 :=
  nodePacked 12 1 false
    [(0x6006, .force 4 8 (.fork 6 7 9)),
    (0xffffffffbfdf8990, .force 1 2 (.fork 9 6 13))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8200600,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8200440,
     True.intro⟩

public theorem win_29_40201000 : Winning 30 0x29 0x40201000 :=
  nodePacked 51 1 false
    [(0x7000600070006, .force 19 35 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))),
    (0xfff0fff1bfd0efd0, .force 1 2 (.force 17 34 (.force 19 35 (.force 33 49 (.fork 18 16 48))))),
    (0x80000, .force 1 2 (.force 17 34 (.force 49 33 (.force 13 9 (.force 37 25 (.force 15 10 (.fork 48 26 50))))))),
    (0x800000000, .force 1 2 (.force 17 34 (.force 33 49 (.force 18 48 (.force 19 16 (.force 9 13 (.force 15 10 (.force 11 7 (.force 27 39 (.force 43 59 (.fork 23 31 63)))))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_40208000 : Winning 30 0x29 0x40208000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xefffdfffbfdf4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 45, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8208200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8008208000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_8000008208000,
     True.intro⟩

public theorem win_29_44000002 : Winning 30 0x29 0x44000002 :=
  nodePacked 6 2 false
    [(0xffffffffbbbbec04, .force 4 7 (.fork 12 8 9)),
    (0x1300, .force 7 4 (.fork 15 10 11))]
    [4, 7, 18, 22] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_22000084,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_22000014,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_22020004,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_69_22200004,
     True.intro⟩

public theorem win_29_44000004 : Winning 30 0x29 0x44000004 :=
  nodePacked 22 1 false
    [(0x7a0ff1cfbb0f3002, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43)))))),
    (0x40000000004750, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))),
    (0x80, .force 15 10 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 42 63 (.force 32 47 (.force 48 16 (.force 33 18 (.force 34 35 (.force 17 51 (.force 25 29 (.fork 49 1 13))))))))))))),
    (0x400000000008000, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 52 7 (.force 4 36 (.force 12 8 (.force 6 9 (.fork 38 54 55))))))))),
    (0x80b0083000b00000, .force 15 10 (.force 7 11 (.force 6 4 (.force 38 54 (.force 41 60 (.force 35 44 (.force 51 19 (.fork 12 9 25)))))))),
    (0x100000000000000, .force 15 10 (.force 7 11 (.force 41 60 (.force 6 4 (.force 9 12 (.force 1 13 (.force 21 61 (.fork 37 52 53))))))))]
    [11, 41, 42] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_22000102,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_40022000002,
     transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_200049_20022000002,
     True.intro⟩

public theorem win_29_44000010 : Winning 30 0x29 0x44000010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xffffffffbbbbcd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 18, 22] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_c000012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_c000042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_d000002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e000002,
     True.intro⟩

public theorem win_29_44000040 : Winning 30 0x29 0x44000040 :=
  nodePacked 22 1 false
    [(0xe000400000004006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffb8ffbb0fbf90, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x1000010000900000, .force 2 1 (.force 15 10 (.force 7 11 (.force 37 52 (.force 42 62 (.fork 21 53 63)))))),
    (0x40000200000, .force 1 2 (.force 9 13 (.force 41 60 (.force 25 57 (.force 19 28 (.force 51 35 (.force 17 34 (.force 33 49 (.fork 18 16 48))))))))),
    (0x20000000000, .force 2 1 (.force 15 10 (.force 42 62 (.force 21 63 (.force 23 20 (.force 37 53 (.fork 7 11 52)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_44000200 : Winning 30 0x29 0x44000200 :=
  nodePacked 22 1 false
    [(0xe000400000004006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))),
    (0xfffb8ffbb0fbdd0, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0x30000900000, .force 2 1 (.force 15 10 (.force 42 62 (.force 21 63 (.force 37 53 (.fork 7 11 52)))))),
    (0x40000200000, .force 2 1 (.force 10 15 (.force 6 14 (.force 4 7 (.force 12 8 (.force 38 54 (.force 25 51 (.force 28 19 (.fork 60 41 44))))))))),
    (0x1000000000000000, .force 2 1 (.force 15 10 (.force 11 7 (.force 42 62 (.force 63 21 (.force 43 23 (.force 27 59 (.force 39 51 (.fork 47 31 35)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_44000400 : Winning 30 0x29 0x44000400 :=
  nodePacked 42 1 false
    [(0x2ffff0ff3b0afbd0, .force 63 21 (.force 43 23 (.force 2 1 (.force 41 40 (.fork 22 60 62))))),
    (0x50000b0080910000, .force 1 2 (.force 13 9 (.force 21 63 (.force 37 53 (.force 25 49 (.force 8 59 (.force 12 4 (.force 51 38 (.fork 17 29 34))))))))),
    (0x8000000000000000, .force 2 1 (.force 22 62 (.force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 32 47 (.force 48 16 (.fork 52 7 56)))))))))]
    [1, 2, 18, 21, 22] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_202000000024,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_202000000022,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_202200000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_242000000020,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_200409_222000000020,
     True.intro⟩

public theorem win_29_44001000 : Winning 30 0x29 0x44001000 :=
  nodePacked 22 1 false
    [(0x5000010000000006, .force 15 10 (.force 7 11 (.force 37 52 (.force 21 53 (.force 23 20 (.fork 63 42 43)))))),
    (0x2efff0ffbb0fe7d0, .force 60 41 (.force 20 40 (.force 21 23 (.force 2 1 (.fork 42 62 63))))),
    (0x100020000100800, .force 2 1 (.force 10 15 (.force 42 62 (.force 21 63 (.force 37 53 (.force 7 52 (.fork 6 4 14))))))),
    (0x8000080000a00000, .force 15 10 (.force 7 11 (.force 52 37 (.force 4 6 (.force 20 36 (.fork 60 40 41)))))),
    (0x40000000000, .force 1 2 (.force 9 13 (.force 41 60 (.force 21 61 (.force 37 53 (.force 7 52 (.fork 15 10 11)))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_44008000 : Winning 30 0x29 0x44008000 :=
  nodePacked 12 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xeffedfdfbbbb4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 18, 22, 37, 45, 48, 60] (by decide +kernel)
    ⟨transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_c008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_c008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_d008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_e008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_200c008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800c008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_100000c008000,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_800000c008000,
     True.intro⟩

public theorem win_29_44040000 : Winning 30 0x29 0x44040000 :=
  nodePacked 22 1 false
    [(0x4006, .force 60 41 (.force 20 40 (.force 21 23 (.force 37 53 (.force 15 10 (.fork 7 11 52)))))),
    (0x400040000bed0, .force 2 1 (.force 42 62 (.force 21 63 (.force 20 23 (.fork 60 40 41))))),
    (0xfffbfffbbbbb0100, .force 1 2 (.force 9 13 (.force 6 12 (.force 7 4 (.fork 15 10 11)))))]
    [] (by decide +kernel)
    True.intro

public theorem win_29_44400000 : Winning 30 0x29 0x44400000 :=
  nodePacked 18 1 false
    [(0x4, .force 15 10 (.force 7 11 (.force 6 4 (.force 9 12 (.force 1 13 (.force 33 48 (.force 17 49 (.force 19 16 (.fork 51 34 35))))))))),
    (0xfff2ffb8bbb0bfd0, .force 2 1 (.force 34 50 (.force 17 51 (.force 48 33 (.fork 16 19 32))))),
    (0xd0047000b4000, .force 1 2 (.force 9 13 (.force 6 12 (.force 15 10 (.fork 7 4 11)))))]
    [1] (by decide +kernel)
    ⟨transportedSparse sym15 (by decide +kernel) (by decide +kernel) win_20049_22200004,
     True.intro⟩

public theorem win_29_80200002 : Winning 30 0x29 0x80200002 :=
  nodePacked 12 2 false
    [(0xdffffdff7bdeec04, .force 4 8 (.fork 6 7 9)),
    (0x80, .force 8 4 (.force 9 6 (.fork 10 11 15))),
    (0x100, .force 6 9 (.force 7 4 (.fork 15 10 11))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [4, 6, 16, 26, 41, 61] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80200012,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80200042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_4080200010,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80000080200010,
     True.intro⟩

public theorem win_29_80200004 : Winning 30 0x29 0x80200004 :=
  nodePacked 12 1 false
    [(0xffffffff7bdeec02, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x200, .force 4 8 (.force 7 6 (.fork 15 10 11)))]
    [6, 16, 26] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80200044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80210004,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_84200004,
     True.intro⟩

public theorem win_29_80200010 : Winning 30 0x29 0x80200010 :=
  nodePacked 12 1 false
    [(0x4, .force 9 6 (.force 13 1 (.fork 15 10 14))),
    (0x40, .force 1 2 (.force 13 9 (.fork 15 10 14))),
    (0xff7fffbf7bdecd80, .force 1 2 (.fork 9 6 13)),
    (0x2000, .force 2 1 (.force 6 9 (.fork 10 14 15)))]
    [1, 9, 16, 26, 38, 55] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80200012,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80200042,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_80210002,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_84200002,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_4080200010,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_80000080200010,
     True.intro⟩

public theorem win_29_80200040 : Winning 30 0x29 0x80200040 :=
  nodePacked 48 1 false
    [(0x200e0005000a0002, .force 15 10 (.force 11 7 (.force 26 37 (.force 18 33 (.force 41 56 (.fork 22 30 60)))))),
    (0xdff0fdf87fd0ff90, .force 16 32 (.force 2 1 (.force 18 33 (.force 34 50 (.fork 17 19 51))))),
    (0x20200040000, .force 16 32 (.force 10 15 (.force 1 2 (.force 9 13 (.force 8 11 (.force 12 4 (.force 24 36 (.force 20 28 (.fork 40 56 60)))))))))]
    [2, 16] (by decide +kernel)
    ⟨transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80000000240004,
     transportedSparse sym32 (by decide +kernel) (by decide +kernel) win_21009_80000000240010,
     True.intro⟩

end TicTacToe.Qubic
