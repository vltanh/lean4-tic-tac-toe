module
public import TicTacToe.«3D».Normal.Four.Certificate.Edge.Rank4

namespace TicTacToe.Qubic

set_option maxRecDepth 12000
set_option maxHeartbeats 0

public theorem win_100a_8000020000000020 : Winning 30 0x100a 0x8000020000000020 :=
  nodePacked 25 0 false
    [(0x7bd0a9b1fdf0efd0, .force 0 2 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x4025008000d0000, .force 38 51 (.force 2 0 (.force 6 9 (.force 14 10 (.force 15 13 (.force 26 50 (.force 48 37 (.fork 24 27 36)))))))),
    (0x25000600020000, .force 0 2 (.force 4 8 (.force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.fork 21 23 55))))))))),
    (0x40000000000, .force 0 2 (.force 8 4 (.force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 40 20 (.force 24 56 (.force 26 27 (.force 14 50 (.force 15 13 (.fork 30 18 45)))))))))))))]
    [0, 2, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000002000000048,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000002000000840,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000042000000040,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_9000002000000040,
     True.intro⟩

public theorem win_100a_8000020000000040 : Winning 30 0x100a 0x8000020000000040 :=
  nodePacked 48 0 false
    [(0x100004401, .force 33 18 (.force 49 17 (.force 24 36 (.force 51 50 (.force 25 38 (.force 26 27 (.fork 37 13 15))))))),
    (0x7ff0fdf0fff8abb0, .force 33 18 (.force 17 49 (.force 0 2 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 33 18 (.force 17 49 (.force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 40 60 (.force 34 51 (.fork 32 35 44))))))))),
    (0xe000e00060000, .force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 32 16 (.fork 40 44 60))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_22040000008000,
     True.intro⟩

public theorem win_100a_8000020000000100 : Winning 30 0x100a 0x8000020000000100 :=
  nodePacked 51 0 false
    [(0x400000005, .force 9 6 (.force 13 5 (.force 25 38 (.force 49 37 (.force 33 17 (.fork 48 18 50)))))),
    (0x7bd0fdf1fff0eef0, .force 0 2 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35))))),
    (0x421000000090000, .force 9 6 (.force 13 5 (.force 0 2 (.force 17 34 (.force 49 33 (.fork 25 37 38)))))),
    (0x4000200060000, .force 9 6 (.force 13 5 (.force 15 14 (.force 27 39 (.force 25 38 (.force 26 24 (.fork 37 48 49))))))),
    (0x800000000, .force 38 25 (.force 9 6 (.force 13 5 (.force 0 2 (.force 14 15 (.force 50 26 (.force 17 34 (.fork 49 33 48)))))))),
    (0x2000000000000, .force 35 19 (.force 38 25 (.force 0 2 (.force 34 17 (.force 32 33 (.force 42 46 (.force 37 47 (.force 36 39 (.fork 48 16 24)))))))))]
    [] (by decide +kernel)
    True.intro

public theorem win_100a_8000020000000200 : Winning 30 0x100a 0x8000020000000200 :=
  nodePacked 48 0 false
    [(0x100000001, .force 33 18 (.force 49 17 (.force 24 36 (.force 51 50 (.force 25 38 (.force 37 13 (.fork 26 15 27))))))),
    (0x7df0fdf0fdf8edf0, .force 33 18 (.force 17 49 (.force 0 2 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 33 18 (.force 17 49 (.force 36 24 (.force 0 2 (.force 4 8 (.force 20 52 (.force 40 60 (.force 34 51 (.fork 32 35 44))))))))),
    (0xe000e00060000, .force 24 36 (.force 0 2 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60))))))]
    [2, 25, 57] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_20040000008080,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_40000008088,
     transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_40000008880,
     True.intro⟩

public theorem win_100a_8000020000000400 : Winning 30 0x100a 0x8000020000000400 :=
  nodePacked 48 0 false
    [(0x1100010110104151, .force 33 18 (.force 49 17 (.force 24 36 (.force 51 50 (.force 25 38 (.force 26 27 (.fork 37 13 15))))))),
    (0x6efeeceeeeeeaaa0, .force 24 36 (.force 0 2 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))),
    (0x101001010000, .force 9 6 (.force 13 5 (.force 33 18 (.force 15 14 (.force 2 0 (.force 37 26 (.fork 49 17 25)))))))]
    [2] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_a0040000008000,
     True.intro⟩

public theorem win_100a_8000020000000800 : Winning 30 0x100a 0x8000020000000800 :=
  nodePacked 25 0 false
    [(0x420540e000f0005, .force 9 6 (.force 13 5 (.force 37 49 (.force 38 51 (.force 36 39 (.force 48 24 (.fork 15 14 26))))))),
    (0x7ad0a9b1f9f0e7f0, .force 0 2 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x8004000000000, .force 0 2 (.force 4 8 (.force 9 6 (.force 13 5 (.force 49 37 (.force 33 17 (.force 48 18 (.force 36 24 (.force 20 52 (.force 40 60 (.fork 32 16 44))))))))))),
    (0x7000000000000, .force 0 2 (.force 6 9 (.force 38 51 (.force 22 54 (.force 28 19 (.force 60 44 (.force 20 40 (.force 21 23 (.fork 4 8 55)))))))))]
    [26, 56] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000002002002000,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1002002000002000,
     True.intro⟩

public theorem win_100a_8000020000002000 : Winning 30 0x100a 0x8000020000002000 :=
  nodePacked 25 0 false
    [(0x7bd0a9b1fdf0cff0, .force 0 2 (.force 51 38 (.force 17 34 (.force 33 49 (.force 18 48 (.fork 19 16 35)))))),
    (0x427540e000f0000, .force 0 2 (.force 4 8 (.force 6 9 (.force 7 5 (.force 38 51 (.force 22 54 (.force 37 52 (.force 55 21 (.fork 39 23 36)))))))))]
    [0, 2, 38, 51] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000002000000018,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000002000000810,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_1000042000000010,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208081_9000002000000010,
     True.intro⟩

public theorem win_100a_8000020000008000 : Winning 30 0x100a 0x8000020000008000 :=
  nodePacked 48 0 false
    [(0x1, .force 33 18 (.force 9 6 (.force 49 17 (.force 51 50 (.force 25 38 (.fork 13 5 37)))))),
    (0xd00000004, .force 9 6 (.force 13 5 (.force 33 18 (.force 49 17 (.force 25 37 (.fork 51 38 50)))))),
    (0x7ff07df07ff86ff0, .force 33 18 (.force 17 49 (.force 0 2 (.force 32 16 (.fork 34 35 51))))),
    (0x10000, .force 18 33 (.force 2 0 (.force 50 34 (.force 51 49 (.force 38 25 (.force 14 26 (.fork 6 9 10))))))),
    (0xe000200060000, .force 9 6 (.force 24 36 (.force 0 2 (.force 16 32 (.force 20 28 (.force 8 4 (.fork 40 56 60)))))))]
    [31, 47] (by decide +kernel)
    ⟨transportedSparse sym144 (by decide +kernel) (by decide +kernel) win_2002400020_44400008000,
     transportedSparse sym176 (by decide +kernel) (by decide +kernel) win_2002400020_e0000008000,
     True.intro⟩

public theorem win_1028_1000000000003 : Winning 30 0x1028 0x1000000000003 :=
  nodePacked 51 2 false
    [(0xedf6edb6edb6ed94, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 6 9 (.force 7 4 (.force 15 11 (.force 38 25 (.force 22 54 (.force 39 27 (.fork 37 36 52))))))),
    (0x1200124012400000, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [6, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000c10000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000c00040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20002020200,
     True.intro⟩

public theorem win_1028_1000000000005 : Winning 30 0x1028 0x1000000000005 :=
  nodePacked 60 1 false
    [(0xedb6edbeedb6ed92, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x40, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 14 15 (.force 26 50 (.force 49 37 (.force 27 24 (.force 11 56 (.force 8 10 (.fork 59 42 43))))))))))))),
    (0x200, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 4 (.force 15 11 (.force 13 14 (.fork 37 49 52))))))))),
    (0x248024002480000, .force 28 44 (.force 6 9 (.force 7 4 (.force 15 11 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))),
    (0x100010000000, .force 22 41 (.force 6 9 (.force 7 4 (.force 15 11 (.force 30 45 (.force 26 18 (.force 14 13 (.fork 38 50 54))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4040400040,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20003000200,
     True.intro⟩

public theorem win_1028_1000000000041 : Winning 30 0x1028 0x1000000000041 :=
  nodePacked 51 1 false
    [(0x400200400cc84, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 1 13 (.force 21 61 (.force 29 17 (.force 63 46 (.fork 23 20 43)))))))))),
    (0xece0ec96e9a60110, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x2000000000000, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 27 39 (.force 26 24 (.fork 11 7 56))))))))))]
    [1, 9, 13, 16, 19, 20, 22, 25, 28, 32, 35, 38, 40, 41, 44, 52, 56, 57, 60] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000c10000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4080410000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4008410000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410040,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410020,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410004,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000418000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410400,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082000200,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082000020,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082008000,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082000100,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082000001,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20082000400,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4400410000,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_30082000000,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20182000000,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_44000410000,
     True.intro⟩

public theorem win_1028_1000000000081 : Winning 30 0x1028 0x1000000000081 :=
  nodePacked 60 1 false
    [(0xefb6edb6edb6ed16, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.fork 38 51 54))))),
    (0x40, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x48024802480000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 9 6 (.force 13 1 (.force 15 14 (.force 41 22 (.force 25 57 (.force 45 30 (.fork 37 33 49)))))))]
    [9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4008410000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4008400040,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20002040200,
     True.intro⟩

public theorem win_1028_1000000000401 : Winning 30 0x1028 0x1000000000401 :=
  nodePacked 15 1 false
    [(0x8cee8cee8cee6006, .force 7 11 (.fork 6 4 9)),
    (0x7310731073100990, .force 13 14 (.fork 9 1 6))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨moveForcesPacked 14 13 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_102d_8000000000008442),
     moveForcesPacked 11 7 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_102d_8000000000008442),
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000800000008400,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000000080008400,
     True.intro⟩

public theorem win_1028_1000000000801 : Winning 30 0x1028 0x1000000000801 :=
  nodePacked 60 1 false
    [(0xedb6edb6edbee596, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x40, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x200, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 4 7 (.force 21 55 (.force 23 20 (.force 53 37 (.force 63 43 (.fork 29 17 46))))))))))),
    (0x248024802400000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 9 6 (.force 13 1 (.force 15 14 (.force 41 22 (.force 25 57 (.force 45 30 (.fork 37 33 49)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4001400040,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20042000200,
     True.intro⟩

public theorem win_1028_1000000008001 : Winning 30 0x1028 0x1000000008001 :=
  nodePacked 37 1 false
    [(0x8d909c948cb40c94, .force 9 6 (.force 13 1 (.force 25 49 (.force 41 57 (.force 51 38 (.force 19 35 (.fork 22 28 60))))))),
    (0x6006610a61026102, .force 6 9 (.force 7 4 (.force 22 52 (.force 38 54 (.force 60 41 (.force 28 44 (.fork 25 19 51))))))),
    (0x10000000, .force 6 9 (.force 7 4 (.force 22 52 (.force 38 54 (.force 51 25 (.force 35 19 (.fork 41 44 60))))))),
    (0x80000, .force 9 6 (.force 13 1 (.force 25 49 (.force 41 57 (.force 60 22 (.force 44 28 (.fork 38 35 51))))))),
    (0x4000000000, .force 9 6 (.force 13 1 (.force 25 49 (.force 41 57 (.force 22 60 (.force 19 28 (.force 53 21 (.force 52 7 (.force 55 54 (.force 51 35 (.force 63 59 (.force 29 46 (.fork 45 33 61))))))))))))),
    (0x20000000000, .force 6 9 (.force 7 4 (.force 22 52 (.force 38 54 (.force 25 51 (.force 28 19 (.force 53 21 (.force 49 13 (.force 61 57 (.force 60 44 (.force 63 62 (.force 23 43 (.fork 39 36 55))))))))))))),
    (0x1000000000000000, .force 6 9 (.force 4 7 (.force 21 53 (.force 38 55 (.force 39 36 (.force 51 25 (.force 35 19 (.force 47 43 (.force 41 44 (.force 32 42 (.fork 33 34 45))))))))))),
    (0x8000000000000, .force 9 6 (.force 1 13 (.force 21 53 (.force 41 61 (.force 45 33 (.force 60 22 (.force 44 28 (.force 47 46 (.force 38 35 (.force 32 42 (.fork 36 40 39))))))))))),
    (0x20000000000000, .force 6 9 (.force 7 4 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54))))))),
    (0x40000000000000, .force 9 6 (.force 13 1 (.force 25 49 (.force 41 57 (.force 22 60 (.force 51 38 (.fork 19 28 35))))))),
    (0x200000000000000, .force 6 9 (.force 7 4 (.force 22 52 (.force 38 54 (.force 25 51 (.force 60 41 (.fork 28 19 44)))))))]
    [6, 9, 16, 22, 25, 32] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000000000008041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000000000008041,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000800000008001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000004000008001,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000004000008001,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000000080008001,
     True.intro⟩

public theorem win_1028_1000000008004 : Winning 30 0x1028 0x1000000008004 :=
  nodePacked 25 0 false
    [(0xece6cd97a9b76d93, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.fork 9 6 57))))),
    (0x40, .force 51 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 1 13 (.force 21 61 (.force 29 17 (.force 23 20 (.fork 63 43 46)))))))))),
    (0x1310320850480000, .force 6 9 (.force 4 7 (.force 0 8 (.force 38 51 (.force 21 55 (.force 29 17 (.fork 63 42 46))))))),
    (0x8004000000000, .force 9 6 (.force 1 13 (.force 41 57 (.force 21 61 (.force 29 17 (.force 63 46 (.force 23 43 (.fork 22 20 60))))))))]
    [9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208041_8000000001820,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208041_8000002001800,
     transportedSparse sym66 (by decide +kernel) (by decide +kernel) win_208041_8004000001800,
     True.intro⟩

public theorem win_1028_1000000008040 : Winning 30 0x1028 0x1000000008040 :=
  nodePacked 0 1 false
    []
    [1, 2, 4, 7, 8, 9, 10, 11, 13, 14, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008042,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008044,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008050,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_10000000080c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008140,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008240,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008840,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008280,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000088040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000028200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000408040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000048200,
     moveForcesPacked 1 2 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_102b_1000002008044),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000008008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000088200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000808200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000080008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000100008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000200008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000400008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000800008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000200008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000400008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1040000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1080000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000800008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1008000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1080000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1800000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_3000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_21000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_41000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_81000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_5000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_41000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_401000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_801000000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_9000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_81000000008200,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_801000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001000000008040,
     True.intro⟩

public theorem win_1028_1000000008080 : Winning 30 0x1028 0x1000000008080 :=
  nodePacked 0 1 false
    [(0xfffeffdffbff4d10, .force 1 2 (.fork 9 6 13))]
    [1, 2, 6, 9, 13, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008082,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008084,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_10000000080c0,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008280,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100000000a080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008080,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008080,
     True.intro⟩

public theorem win_1028_1000000008400 : Winning 30 0x1028 0x1000000008400 :=
  nodePacked 0 1 false
    [(0x8cee8ccf88ef6006, .force 4 8 (.fork 6 7 9)),
    (0x7310731073100990, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008440,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000008440,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008400,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008400,
     True.intro⟩

public theorem win_1028_1000000008800 : Winning 30 0x1028 0x1000000008800 :=
  nodePacked 0 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffdffbff4590, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008840,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000008a00,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004008800,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000008800,
     True.intro⟩

public theorem win_1028_1000000010001 : Winning 30 0x1028 0x1000000010001 :=
  nodePacked 32 1 false
    []
    [1, 4, 2, 8, 6, 9, 7, 13, 10, 11, 14, 15, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000005,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100000005,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000003,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100000003,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100000041,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000041,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000801,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100000801,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000021,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100000081,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100000081,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100008001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000500000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000500000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000300000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000300000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000900000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000900000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1040100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1004100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1004100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1080100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1080100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1002100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1008100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1008100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1800100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100040001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100040001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100020001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100020001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100080001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100080001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000104000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100400001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100400001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000108000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000108000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100200001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000100800001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_1000100800001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_1000180000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_5000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_5000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_3000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_3000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_9000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_9000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_401000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_41000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_41000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_801000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_801000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_21000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_81000100000001,
     transportedSparse sym72 (by decide +kernel) (by decide +kernel) win_11408_81000100000001,
     transportedSparse sym8 (by decide +kernel) (by decide +kernel) win_11408_8001000100000001,
     True.intro⟩

public theorem win_1028_1000000018000 : Winning 30 0x1028 0x1000000018000 :=
  nodePacked 0 1 false
    [(0x8cee8ccf88ee2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000018040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004018000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000018000,
     True.intro⟩

public theorem win_1028_1000000020001 : Winning 30 0x1028 0x1000000020001 :=
  nodePacked 51 1 false
    [(0xedf6edb6edb4ed96, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 6 9 (.force 7 4 (.force 15 11 (.force 38 25 (.force 22 54 (.force 39 27 (.fork 37 36 52))))))),
    (0x1200124012400000, .force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 35 19 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_40004000c0,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_2020002000200,
     True.intro⟩

public theorem win_1028_1000000028000 : Winning 30 0x1028 0x1000000028000 :=
  nodePacked 0 1 false
    [(0xfffeffdffbfd6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000028200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004028000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000028000,
     True.intro⟩

public theorem win_1028_1000000040001 : Winning 30 0x1028 0x1000000040001 :=
  nodePacked 51 1 false
    [(0xedf6edb6edb2ed96, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 6 9 (.force 7 4 (.force 15 11 (.force 38 25 (.force 22 54 (.force 39 27 (.fork 37 36 52))))))),
    (0x1200124012400000, .force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 35 19 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000400050,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_40004000400010,
     True.intro⟩

public theorem win_1028_1000000048000 : Winning 30 0x1028 0x1000000048000 :=
  nodePacked 0 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeffdffbfb4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000048200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004048000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000048000,
     True.intro⟩

public theorem win_1028_1000000080001 : Winning 30 0x1028 0x1000000080001 :=
  nodePacked 60 1 false
    [(0xedb6edb6edb6ed96, .force 9 6 (.force 41 22 (.force 25 57 (.force 44 28 (.fork 38 35 51))))),
    (0x240024002400000, .force 28 44 (.force 6 9 (.force 7 4 (.force 15 11 (.force 30 45 (.force 29 31 (.force 14 13 (.fork 46 62 63)))))))),
    (0x8100810000000, .force 9 6 (.force 13 1 (.force 15 14 (.force 41 22 (.force 25 57 (.force 45 30 (.fork 37 33 49)))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4080400400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4000410400,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4000400440,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_40004000400400,
     True.intro⟩

public theorem win_1028_1000000088000 : Winning 30 0x1028 0x1000000088000 :=
  nodePacked 0 1 false
    [(0xfffeffdffbf76c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000088040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000088200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004088000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000088000,
     True.intro⟩

public theorem win_1028_1000000200001 : Winning 30 0x1028 0x1000000200001 :=
  nodePacked 63 1 false
    [(0x7466762674466006, .force 23 43 (.force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 27 19 (.fork 39 51 55))))))),
    (0xb9809d80b980990, .force 29 46 (.force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 30 28 (.fork 45 60 61))))))),
    (0x80008400, .force 23 43 (.force 6 9 (.force 7 4 (.force 55 39 (.force 51 59 (.force 38 25 (.force 22 54 (.force 35 19 (.fork 41 44 60))))))))),
    (0x800000000000, .force 23 43 (.force 6 9 (.force 7 4 (.force 29 46 (.force 15 11 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.force 27 19 (.fork 39 51 55)))))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_60000002008,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_60000002008,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_e0000000008,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_70000000008,
     True.intro⟩

public theorem win_1028_1000000208000 : Winning 30 0x1028 0x1000000208000 :=
  nodePacked 0 1 false
    [(0x8cee8ccf88cf2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000000208040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004208000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000208000,
     True.intro⟩

public theorem win_1028_1000000400001 : Winning 30 0x1028 0x1000000400001 :=
  nodePacked 51 1 false
    [(0x7f76777665366006, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63))))))),
    (0x80000012000110, .force 19 35 (.force 9 6 (.force 13 1 (.force 15 14 (.force 27 39 (.force 23 31 (.force 11 7 (.fork 43 59 63)))))))),
    (0x880, .force 9 6 (.force 13 1 (.force 15 14 (.force 38 25 (.force 39 27 (.force 37 36 (.force 21 53 (.force 55 4 (.force 63 59 (.force 43 23 (.fork 35 19 47))))))))))),
    (0x80080000, .force 25 38 (.force 6 9 (.force 7 4 (.force 15 11 (.force 13 14 (.force 39 27 (.force 37 49 (.force 23 55 (.force 21 53 (.force 29 17 (.fork 63 43 46))))))))))),
    (0x88008800000, .force 19 35 (.force 25 38 (.force 6 9 (.force 7 4 (.force 15 11 (.force 13 14 (.force 37 49 (.force 21 53 (.force 29 17 (.force 63 46 (.force 59 55 (.force 47 31 (.fork 42 8 32))))))))))))),
    (0x8000800800000000, .force 9 6 (.force 38 25 (.force 13 1 (.force 15 14 (.force 39 27 (.force 37 36 (.force 7 11 (.force 55 23 (.fork 21 4 53)))))))))]
    [6, 9, 10, 15, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000410001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4080400001,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4010400001,
     moveForcesPacked 25 38 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004288000_1004002400001),
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000400041,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_40004000400001,
     True.intro⟩

public theorem win_1028_1000000408000 : Winning 30 0x1028 0x1000000408000 :=
  nodePacked 0 1 false
    [(0xfffeffdffbbf6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000408040,
     moveForcesPacked 4 8 (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_102b_1000002008044),
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004408000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000408000,
     True.intro⟩

public theorem win_1028_1000000800001 : Winning 30 0x1028 0x1000000800001 :=
  nodePacked 60 1 false
    [(0xedb6edbeed36ed96, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x40, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x200, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 4 (.force 15 11 (.force 13 14 (.fork 37 49 52))))))))),
    (0x248024002480000, .force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 44 28 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 9 6 (.force 13 1 (.force 15 14 (.force 41 22 (.force 25 57 (.force 45 30 (.fork 37 33 49)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4000400840,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_4020002000200,
     True.intro⟩

public theorem win_1028_1000000808000 : Winning 30 0x1028 0x1000000808000 :=
  nodePacked 0 1 false
    [(0xfffeffdffb7f6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000000808200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000004808000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002000808000,
     True.intro⟩

public theorem win_1028_1000004000001 : Winning 30 0x1028 0x1000004000001 :=
  nodePacked 15 1 false
    [(0x8cee8cee88ee6406, .force 6 9 (.fork 7 4 11)),
    (0x7310731073100990, .force 9 6 (.fork 13 1 14))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1029_8000040000008040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000840000008000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000040080008000,
     True.intro⟩

public theorem win_1028_1000004008000 : Winning 30 0x1028 0x1000004008000 :=
  nodePacked 37 0 false
    [(0x8ca68c8788a76407, .force 6 9 (.force 7 4 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54))))))),
    (0x6110611061100990, .force 9 6 (.force 13 1 (.force 25 49 (.force 51 38 (.force 19 35 (.force 22 28 (.fork 41 60 57))))))),
    (0x1040020800480000, .force 6 9 (.force 4 7 (.force 0 8 (.force 21 53 (.force 63 42 (.force 29 46 (.force 25 17 (.fork 38 51 55)))))))),
    (0x208104012000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 21 53 (.force 63 42 (.force 23 43 (.force 22 20 (.fork 41 60 61))))))))]
    [6, 9] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_201028_8000040000000041,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000040000000041,
     True.intro⟩

public theorem win_1028_1000008000001 : Winning 30 0x1028 0x1000008000001 :=
  nodePacked 60 1 false
    [(0xedb6edbee5b6ed96, .force 6 9 (.force 28 44 (.force 22 41 (.force 38 54 (.fork 25 19 51))))),
    (0x40, .force 41 22 (.force 44 28 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x200, .force 28 44 (.force 22 41 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 4 (.force 15 11 (.force 13 14 (.fork 37 49 52))))))))),
    (0x248024002480000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 9 6 (.force 13 1 (.force 15 14 (.force 41 22 (.force 25 57 (.force 45 30 (.fork 37 33 49)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_4000400140,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_40004000400100,
     True.intro⟩

public theorem win_1028_1000008008000 : Winning 30 0x1028 0x1000008008000 :=
  nodePacked 0 1 false
    [(0xfff6ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37, 39, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000008008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000008008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100000c008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000008008000,
     True.intro⟩

public theorem win_1028_1000080000001 : Winning 30 0x1028 0x1000080000001 :=
  nodePacked 51 1 false
    [(0xedb6fdb66db6ed96, .force 9 6 (.force 19 35 (.force 25 38 (.force 41 57 (.fork 22 28 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 15 14 (.force 7 11 (.fork 37 49 52))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 14 13 (.force 39 27 (.force 23 55 (.fork 37 36 52))))))))))),
    (0x810080000, .force 6 9 (.force 7 4 (.force 15 11 (.force 38 25 (.force 22 54 (.force 37 52 (.fork 39 27 36))))))),
    (0x1240024002400000, .force 9 6 (.force 13 1 (.force 15 14 (.force 7 11 (.force 39 27 (.force 23 55 (.force 35 19 (.fork 43 47 63))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_4000400240,
     transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_40004000400200,
     True.intro⟩

public theorem win_1028_1000080008000 : Winning 30 0x1028 0x1000080008000 :=
  nodePacked 0 1 false
    [(0xcee0ccf08ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37, 47, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000080008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000080008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000084008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1800080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001000080008000,
     True.intro⟩

public theorem win_1028_1000100000001 : Winning 30 0x1028 0x1000100000001 :=
  nodePacked 16 1 false
    []
    [1, 4, 2, 8, 6, 9, 7, 13, 10, 11, 14, 15, 17, 20, 18, 24, 19, 28, 21, 22, 25, 23, 29, 26, 27, 30, 31, 33, 36, 34, 40, 35, 44, 37, 38, 41, 39, 45, 42, 43, 46, 47, 49, 52, 50, 56, 51, 60, 53, 54, 57, 55, 61, 58, 59, 62, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000003,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100000003,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000005,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100000005,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000041,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100000041,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000081,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100000081,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000401,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100000801,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100000801,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100008001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100020001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100020001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100040001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100040001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100080001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100080001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100200001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100400001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100400001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000100800001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000100800001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000104000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000108000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000108000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000180000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000300000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000300000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000500000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000500000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1000900000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1000900000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1002100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1004100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1004100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1008100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1008100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1040100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1080100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_1080100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_1800100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_3000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_3000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_5000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_5000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_9000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_9000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_21000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_41000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_41000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_81000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_81000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_401000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_801000100000001,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_11028_801000100000001,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_11028_8001000100000001,
     True.intro⟩

public theorem win_1028_1000100008000 : Winning 30 0x1028 0x1000100008000 :=
  nodePacked 0 1 false
    [(0x8cee8cce88ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000100008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1000100008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000104008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002100008000,
     True.intro⟩

public theorem win_1028_1000200000001 : Winning 30 0x1028 0x1000200000001 :=
  nodePacked 37 1 false
    [(0xeda6ed84eda6ed06, .force 6 9 (.force 7 4 (.force 22 52 (.force 60 41 (.force 28 44 (.force 25 19 (.fork 38 51 54))))))),
    (0x248001000100010, .force 9 6 (.force 13 1 (.force 15 14 (.force 7 11 (.force 22 52 (.force 60 41 (.force 28 44 (.fork 25 19 49)))))))),
    (0x10000000000080, .force 21 53 (.force 9 6 (.force 1 13 (.force 41 61 (.force 60 22 (.force 44 28 (.force 38 35 (.fork 25 51 57)))))))),
    (0x104810080000, .force 9 6 (.force 13 1 (.force 15 14 (.force 7 11 (.force 21 53 (.force 25 49 (.force 17 29 (.force 22 52 (.fork 41 57 60))))))))),
    (0x1000020000400000, .force 6 9 (.force 7 4 (.force 15 11 (.force 13 14 (.force 21 53 (.force 25 49 (.force 51 38 (.force 39 27 (.force 35 19 (.force 43 47 (.fork 23 55 63))))))))))),
    (0x2000000, .force 6 9 (.force 7 4 (.force 15 11 (.force 14 13 (.force 22 52 (.force 38 54 (.force 26 50 (.force 30 18 (.fork 60 41 45)))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000000000808200,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000000000808040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000800000808000,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_201028_8000000080808000,
     True.intro⟩

public theorem win_1028_1000200008000 : Winning 30 0x1028 0x1000200008000 :=
  nodePacked 0 1 false
    [(0xfffeffddfbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000200008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000200008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000204008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002200008000,
     True.intro⟩

public theorem win_1028_1000400000001 : Winning 30 0x1028 0x1000400000001 :=
  nodePacked 51 1 false
    [(0xedb6edb2fdb6ed96, .force 6 9 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x40, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 37 49 (.force 15 14 (.fork 7 11 52))))))))),
    (0x200, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 38 25 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 22 54 (.fork 37 36 52))))))),
    (0x1240124002400000, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_10004000400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20002002200,
     True.intro⟩

public theorem win_1028_1000400008000 : Winning 30 0x1028 0x1000400008000 :=
  nodePacked 0 1 false
    [(0xfffeffdbfbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000400008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000400008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000404008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002400008000,
     True.intro⟩

public theorem win_1028_1000800000001 : Winning 30 0x1028 0x1000800000001 :=
  nodePacked 60 1 false
    [(0xedb6edb6edb6ed96, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x248024002480000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 41 22 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 25 57 (.fork 37 33 49)))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20002010400,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20082000400,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_200020002000400,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20002000600,
     True.intro⟩

public theorem win_1028_1000800008000 : Winning 30 0x1028 0x1000800008000 :=
  nodePacked 0 1 false
    [(0xfffeffd7fbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000800008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000800008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1000804008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1002800008000,
     True.intro⟩

public theorem win_1028_1002000000001 : Winning 30 0x1028 0x1002000000001 :=
  nodePacked 15 1 false
    [(0x8cee8cce8cee6406, .force 7 11 (.fork 6 4 9)),
    (0x7310731073100990, .force 13 14 (.fork 9 1 6))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000000000208040,
     transportedSparse sym69 (by decide +kernel) (by decide +kernel) win_1029_8000000000208040,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000800000208000,
     transportedSparse sym5 (by decide +kernel) (by decide +kernel) win_1029_8000000080208000,
     True.intro⟩

public theorem win_1028_1002000008000 : Winning 30 0x1028 0x1002000008000 :=
  nodePacked 26 0 false
    [(0x51708b8b89d90080, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 10 11 (.force 42 58 (.force 63 21 (.force 46 29 (.force 38 34 (.fork 25 51 59)))))))))),
    (0xa0e705472062000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 10 14 (.force 42 58 (.force 63 21 (.force 43 23 (.force 41 40 (.fork 22 60 62)))))))))),
    (0x200000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 27 24 (.force 38 51 (.force 46 34 (.force 63 29 (.force 43 23 (.fork 41 40 57))))))))))))),
    (0x80000000000000, .force 6 9 (.force 4 7 (.force 0 8 (.force 2 1 (.force 10 14 (.force 42 58 (.force 22 62 (.force 30 18 (.force 41 60 (.force 63 21 (.fork 43 23 40))))))))))),
    (0x2000000000000000, .force 9 6 (.force 1 13 (.force 0 2 (.force 8 4 (.force 10 11 (.force 42 58 (.force 25 59 (.force 27 24 (.force 38 51 (.force 63 21 (.fork 46 29 34)))))))))))]
    [0, 1, 4, 2, 8, 6, 9, 10, 11, 14, 42, 58, 63] (by decide +kernel)
    ⟨transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000008001,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000040000000801,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000000801,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000040000000081,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000000081,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000000041,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000000021,
     transportedSparse sym77 (by decide +kernel) (by decide +kernel) win_201408_8000040000000003,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000040000000003,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8000042000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8020040000000001,
     transportedSparse sym13 (by decide +kernel) (by decide +kernel) win_201408_8001040000000001,
     True.intro⟩

public theorem win_1028_1004000000001 : Winning 30 0x1028 0x1004000000001 :=
  nodePacked 63 1 false
    [(0x7f76773677566006, .force 6 9 (.force 7 4 (.force 15 11 (.force 31 47 (.force 23 43 (.force 27 19 (.fork 39 51 55))))))),
    (0x88088808a80990, .force 9 6 (.force 13 1 (.force 15 14 (.force 31 47 (.force 29 46 (.force 30 28 (.fork 45 60 61))))))),
    (0x80008400, .force 23 43 (.force 29 46 (.force 9 6 (.force 13 1 (.force 61 45 (.force 60 62 (.force 22 41 (.force 21 20 (.force 37 53 (.fork 25 17 49)))))))))),
    (0x800000000000, .force 23 43 (.force 6 9 (.force 7 4 (.force 29 46 (.force 15 11 (.force 13 14 (.force 45 61 (.force 30 60 (.force 31 28 (.force 27 19 (.fork 39 51 55)))))))))))]
    [6, 9, 16, 32] (by decide +kernel)
    ⟨transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_60000003000,
     transportedSparse sym185 (by decide +kernel) (by decide +kernel) win_2002400002_1060000002000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_e0000001000,
     transportedSparse sym121 (by decide +kernel) (by decide +kernel) win_2002400002_70000001000,
     True.intro⟩

public theorem win_1028_1004000008000 : Winning 30 0x1028 0x1004000008000 :=
  nodePacked 0 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfffeff9ffbff4d90, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1004004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1006000008000,
     True.intro⟩

public theorem win_1028_1008000000001 : Winning 30 0x1028 0x1008000000001 :=
  nodePacked 60 1 false
    [(0xedb6ed3eedb6ed96, .force 6 9 (.force 22 41 (.force 38 54 (.force 28 44 (.fork 25 19 51))))),
    (0x40, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x200, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 4 (.force 37 52 (.force 15 11 (.fork 13 14 49))))))))),
    (0x248024002480000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100010000000, .force 41 22 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 25 57 (.fork 37 33 49)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_200020002000004,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20002000204,
     True.intro⟩

public theorem win_1028_1008000008000 : Winning 30 0x1028 0x1008000008000 :=
  nodePacked 0 1 false
    [(0xfff6ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 27, 37, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1008008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_100a000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9008000008000,
     True.intro⟩

public theorem win_1028_1080000000001 : Winning 30 0x1028 0x1080000000001 :=
  nodePacked 60 1 false
    [(0xedb6e5b6edbeed96, .force 9 6 (.force 44 28 (.force 41 22 (.force 25 57 (.fork 38 35 51))))),
    (0x40, .force 44 28 (.force 41 22 (.force 38 35 (.force 25 51 (.force 9 57 (.force 13 1 (.force 15 14 (.force 45 30 (.fork 37 33 49))))))))),
    (0x200, .force 22 41 (.force 28 44 (.force 25 19 (.force 38 51 (.force 6 54 (.force 7 4 (.force 37 52 (.force 15 11 (.fork 13 14 49))))))))),
    (0x248024002400000, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x100810000000, .force 41 22 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 25 57 (.fork 37 33 49)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_100004000400040,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_20002004200,
     True.intro⟩

public theorem win_1028_1080000008000 : Winning 30 0x1028 0x1080000008000 :=
  nodePacked 0 1 false
    [(0xfffef7dffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1080000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1080000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1080004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1082000008000,
     True.intro⟩

public theorem win_1028_1800000000001 : Winning 30 0x1028 0x1800000000001 :=
  nodePacked 51 1 false
    [(0xedb66db6fdb6ed96, .force 6 9 (.force 35 19 (.force 38 25 (.force 22 54 (.fork 41 44 60))))),
    (0x40, .force 25 38 (.force 19 35 (.force 22 28 (.force 41 60 (.force 9 57 (.force 13 1 (.force 37 49 (.force 15 14 (.fork 7 11 52))))))))),
    (0x200, .force 35 19 (.force 38 25 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x1000100800080000, .force 38 25 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 22 54 (.fork 37 36 52))))))),
    (0x240024002400000, .force 9 6 (.force 13 1 (.force 15 14 (.force 11 7 (.force 27 39 (.force 43 59 (.force 19 35 (.fork 23 31 63))))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_200004000400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20002000240,
     True.intro⟩

public theorem win_1028_1800000008000 : Winning 30 0x1028 0x1800000008000 :=
  nodePacked 0 1 false
    [(0xcee0ccf08ef2c06, .force 4 8 (.fork 6 7 9)),
    (0x7310731073104190, .force 1 2 (.fork 9 13 6))]
    [6, 9, 26, 31, 37, 63] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1800000008040,
     transportedSparse sym64 (by decide +kernel) (by decide +kernel) win_1029_1800000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1800004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1800080008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_1802000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_8001800000008000,
     True.intro⟩

public theorem win_1028_3000000000001 : Winning 30 0x1028 0x3000000000001 :=
  nodePacked 51 1 false
    [(0xedf4edb6edb6ed96, .force 19 35 (.force 25 38 (.force 22 28 (.force 9 6 (.fork 41 57 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 1 13 (.force 21 61 (.force 53 37 (.force 29 17 (.force 63 46 (.fork 23 20 43))))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 38 25 (.force 6 9 (.force 22 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))),
    (0x1200124012400000, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_c000400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_20202000200,
     True.intro⟩

public theorem win_1028_3000000008000 : Winning 30 0x1028 0x3000000008000 :=
  nodePacked 0 1 false
    [(0xfff0ffdffbff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 37, 50, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_3002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_7000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b000000008000,
     True.intro⟩

public theorem win_1028_5000000000001 : Winning 30 0x1028 0x5000000000001 :=
  nodePacked 51 1 false
    [(0xefb2edb6edb6ed96, .force 35 19 (.force 6 9 (.force 38 25 (.force 41 44 (.fork 22 54 60))))),
    (0x40, .force 19 35 (.force 25 38 (.force 22 28 (.force 41 60 (.force 9 57 (.force 1 13 (.force 21 61 (.force 29 17 (.force 53 37 (.force 63 46 (.fork 23 20 43))))))))))),
    (0x200, .force 38 25 (.force 35 19 (.force 41 44 (.force 22 60 (.force 6 54 (.force 7 4 (.force 15 11 (.force 39 27 (.fork 37 36 52))))))))),
    (0x800080000, .force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 38 25 (.force 37 36 (.fork 22 52 54))))))),
    (0x1040124012400000, .force 35 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 39 27 (.force 43 47 (.fork 23 55 63)))))))]
    [16, 32] (by decide +kernel)
    ⟨transportedSparse sym31 (by decide +kernel) (by decide +kernel) win_2004280000_5000400040,
     transportedSparse sym91 (by decide +kernel) (by decide +kernel) win_2004280000_220002000200,
     True.intro⟩

public theorem win_1028_5000000008000 : Winning 30 0x1028 0x5000000008000 :=
  nodePacked 0 1 false
    [(0x2006, .force 4 8 (.fork 6 7 9)),
    (0xfff0ffdffbff4d90, .force 9 6 (.fork 1 2 13))]
    [6, 9, 26, 37, 49, 51] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_5002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_7000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000000008000,
     True.intro⟩

public theorem win_1028_9000000000001 : Winning 30 0x1028 0x9000000000001 :=
  nodePacked 60 1 false
    [(0xa000e000e0000006, .force 28 44 (.force 22 41 (.force 25 19 (.force 6 9 (.force 7 4 (.force 15 11 (.force 13 14 (.fork 37 49 52)))))))),
    (0x4ff00ffa0ffc0990, .force 44 28 (.force 9 6 (.force 13 1 (.force 15 14 (.force 45 30 (.force 46 47 (.fork 29 61 63))))))),
    (0x10001000e400, .force 22 41 (.force 6 9 (.force 4 7 (.force 38 54 (.force 21 55 (.force 23 20 (.force 63 43 (.force 62 61 (.force 42 2 (.fork 46 29 34))))))))))]
    [6, 9, 16, 17, 32, 34, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_44080400000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_44000410000,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_44000400040,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_44000400004,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_60002000200,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_60002000100,
     transportedSparse sym82 (by decide +kernel) (by decide +kernel) win_2004280000_44400400000,
     transportedSparse sym22 (by decide +kernel) (by decide +kernel) win_2004280000_70002000000,
     True.intro⟩

public theorem win_1028_9000000008000 : Winning 30 0x1028 0x9000000008000 :=
  nodePacked 0 1 false
    [(0xfff0ff5ff3ff6c06, .force 4 8 (.fork 6 7 9)),
    (0x190, .force 1 2 (.fork 9 6 13))]
    [6, 9, 26, 27, 37, 39, 49, 50] (by decide +kernel)
    ⟨transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008040,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000000008200,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000004008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9000008008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9002000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_9008000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_b000000008000,
     transportedSparse sym0 (by decide +kernel) (by decide +kernel) win_1029_d000000008000,
     True.intro⟩

end TicTacToe.Qubic
